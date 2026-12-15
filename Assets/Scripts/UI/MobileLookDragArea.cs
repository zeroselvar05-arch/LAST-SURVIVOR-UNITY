using UnityEngine;
using UnityEngine.EventSystems;

/// <summary>Routes touch drags from a UI region into the third-person camera rig.</summary>
[DisallowMultipleComponent]
public sealed class MobileLookDragArea : MonoBehaviour, IPointerDownHandler, IDragHandler
{
    [SerializeField] private ThirdPersonCameraRig cameraRig;
    [SerializeField] private float dragScale = 1f;
    private Vector2 previousPosition;

    public void OnPointerDown(PointerEventData eventData)
    {
        previousPosition = eventData.position;
    }

    public void OnDrag(PointerEventData eventData)
    {
        if (cameraRig == null) return;
        Vector2 current = eventData.position;
        cameraRig.AddLookDelta((current - previousPosition) * dragScale);
        previousPosition = current;
    }
}
