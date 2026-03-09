import json
import requests
import os
import time
from http.server import HTTPServer, BaseHTTPRequestHandler
from urllib.parse import parse_qs, urlparse
from datetime import datetime
import logging
import re
import random

logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(message)s')
logger = logging.getLogger(__name__)


class VASUChatbot:
    def __init__(self, ollama_model="llama3.2:1b"):
        self.ollama_model = ollama_model
        self.ollama_url = "http://localhost:11434/api/generate"
        self.knowledge_base = []
        self.topic_index = {}
        
    def load_knowledge_base(self, json_path):
        logger.info(f"Loading {json_path}")
        with open(json_path, 'r') as f:
            data = json.load(f)
        self.knowledge_base = data.get('training_data', [])
        
        # Simple keyword index
        for idx, item in enumerate(self.knowledge_base):
            if not isinstance(item, dict):
                continue
            topic = item.get('topic', '').lower()
            query = item.get('user_query', '').lower()
            for word in (topic + ' ' + query).split():
                if len(word) > 2:
                    self.topic_index.setdefault(word, []).append(idx)
        
        logger.info(f"✓ Loaded {len(self.knowledge_base)} entries")
    
    def search(self, query):
        """Simple keyword search"""
        query_lower = query.lower()
        words = [w for w in query_lower.split() if len(w) > 2]
        
        scores = {}
        for word in words:
            if word in self.topic_index:
                for idx in self.topic_index[word]:
                    scores[idx] = scores.get(idx, 0) + 1
        
        if not scores:
            return []
        
        # Get top matches
        sorted_results = sorted(scores.items(), key=lambda x: x[1], reverse=True)[:3]
        return [self.knowledge_base[idx] for idx, _ in sorted_results]
    
    def generate(self, prompt):
        """Call Ollama"""
        payload = {
            "model": self.ollama_model,
            "prompt": prompt,
            "stream": False,
            "options": {"temperature": 0.3, "num_predict": 200}
        }
        try:
            response = requests.post(self.ollama_url, json=payload, timeout=30)
            if response.status_code == 200:
                return response.json().get('response', '').strip()
            return f"Ollama error: {response.status_code}"
        except Exception as e:
            return f"Error: {str(e)}"
    
    def chat(self, query):
        start = time.time()
        
        if not query.strip():
            return "Please ask a question!", {}
        
        # Greetings
        if re.search(r'\b(hi|hello|hey)\b', query.lower()):
            greetings = [
                "Hi! How can I help you with chemistry today?",
                "Hello! What chemistry topic would you like to explore?",
                "Hey! Ask me anything about chemistry!"
            ]
            return random.choice(greetings), {'intent': 'greeting'}
        
        # Search knowledge base
        results = self.search(query)
        
        if not results:
            return "I couldn't find relevant information. Try rephrasing?", {}
        
        # Build prompt with context
        context = results[0].get('assistant_response', '')[:500]
        topic = results[0].get('topic', '')
        
        prompt = f"""You are a chemistry tutor. Using this reference:
{context}

Answer this question briefly (2-3 sentences):
{query}

Your answer:"""
        
        response = self.generate(prompt)
        
        return response, {
            'topic': topic,
            'time': f"{time.time()-start:.1f}s"
        }


chatbot = None


class RequestHandler(BaseHTTPRequestHandler):
    def _send_json(self, data, status=200):
        self.send_response(status)
        self.send_header('Content-type', 'application/json')
        self.send_header('Access-Control-Allow-Origin', '*')
        self.end_headers()
        self.wfile.write(json.dumps(data).encode())
    
    def do_GET(self):
        parsed = urlparse(self.path)
        path = parsed.path.lstrip('/')
        
        # Serve files
        file_path = path if path else 'index.html'
        if not os.path.exists(file_path):
            file_path = os.path.join('frontend', file_path)
        if os.path.exists(file_path):
            with open(file_path, 'rb') as f:
                self.send_response(200)
                if file_path.endswith('.html'):
                    self.send_header('Content-type', 'text/html')
                elif file_path.endswith('.css'):
                    self.send_header('Content-type', 'text/css')
                elif file_path.endswith('.js'):
                    self.send_header('Content-type', 'application/javascript')
                self.end_headers()
                self.wfile.write(f.read())
            return
        
        # Chat endpoint
        if path.startswith('chat'):
            params = parse_qs(parsed.query)
            query = params.get('query', [''])[0]
            if query:
                try:
                    response, meta = chatbot.chat(query)
                    self._send_json({'status': 'success', 'response': response, 'meta': meta})
                except Exception as e:
                    self._send_json({'status': 'error', 'response': str(e)}, 500)
            else:
                self._send_json({'status': 'error', 'response': 'No query'}, 400)
            return
        
        # Health
        if path == 'health':
            self._send_json({'status': 'healthy', 'service': 'V.A.H.N.I'})
            return
        
        self._send_json({'status': 'error', 'message': 'Not found'}, 404)
    
    def log_message(self, format, *args):
        pass


if __name__ == "__main__":
    import sys
    dataset = sys.argv[1] if len(sys.argv) > 1 else "chemistry_dataset.json"
    port = int(sys.argv[2]) if len(sys.argv) > 2 else 8000
    
    if not os.path.exists(dataset):
        logger.error(f"Dataset not found: {dataset}")
        sys.exit(1)
    
    logger.info("="*60)
    logger.info("V.A.H.N.I - FAST MODE (No Embeddings)")
    logger.info("="*60)
    
    chatbot = VASUChatbot()
    chatbot.load_knowledge_base(dataset)
    
    logger.info(f"🚀 Server starting on http://localhost:{port}")
    logger.info("Press Ctrl+C to stop")
    
    server = HTTPServer(('', port), RequestHandler)
    
    import webbrowser
    webbrowser.open(f"http://localhost:{port}")
    
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        logger.info("Stopping...")
        server.shutdown()