using UnityEngine;
using Vuforia;

public class ARPlayAnimation : MonoBehaviour
{
    public Animator anim;

    void Start()
    {
        // Get the Vuforia Observer
        var observer = GetComponent<ObserverBehaviour>();
        if (observer != null)
            observer.OnTargetStatusChanged += OnTargetStatusChanged;
    }

    void OnTargetStatusChanged(ObserverBehaviour behaviour, TargetStatus status)
    {
        // When image target is detected
        if (status.Status == Status.TRACKED || status.Status == Status.EXTENDED_TRACKED)
        {
            anim.Play("Scene");  // "Scene" is your animation clip name
        }
    }
}
