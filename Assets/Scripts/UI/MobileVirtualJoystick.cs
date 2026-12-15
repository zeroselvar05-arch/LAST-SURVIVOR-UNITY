using UnityEngine;
using UnityEngine.EventSystems;

/// <summary>UI joystick adapter for ThirdPersonPlayerController.</summary>
[DisallowMultipleComponent]
public sealed class MobileVirtualJoystick : MonoBehaviour, IPointerDownHandler, IDragHandler, IPointerUpHandler
{
    [SerializeField] private RectTransform joystickArea;
    [SerializeField] private RectTransform handle;
    [SerializeField] private ThirdPersonPlayerController player;
    [SerializeField, Range(10f, 200f)] private float handleTravel = 70f;

    private Vector2 input;
    private Camera uiCamera;

    private void Awake()
    {
        if (joystickArea == null) joystickArea = transform as RectTransform;
        Canvas canvas = GetComponentInParent<Canvas>();
        if (canvas != null && canvas.renderMode != RenderMode.ScreenSpaceOverlay)
            uiCamera = canvas.worldCamera;
    }

    public void OnPointerDown(PointerEventData eventData) => OnDrag(eventData);

    public void OnDrag(PointerEventData eventData)
    {
        if (joystickArea == null) return;
        if (!RectTransformUtility.ScreenPointToLocalPointInRectangle(
                joystickArea, eventData.position, uiCamera, out Vector2 localPoint)) return;

        Vector2 halfSize = joystickArea.rect.size * 0.5f;
        input = new Vector2(
            halfSize.x > 0f ? localPoint.x / halfSize.x : 0f,
            halfSize.y > 0f ? localPoint.y / halfSize.y : 0f);
        input = Vector2.ClampMagnitude(input, 1f);

        if (handle != null) handle.anchoredPosition = input * handleTravel;
        if (player != null) player.SetMoveInput(input);
    }

    public void OnPointerUp(PointerEventData eventData) => ResetJoystick();

    private void OnDisable() => ResetJoystick();

    private void ResetJoystick()
    {
        input = Vector2.zero;
        if (handle != null) handle.anchoredPosition = Vector2.zero;
        if (player != null) player.SetMoveInput(Vector2.zero);
    }
}
