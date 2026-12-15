using UnityEngine;

/// <summary>
/// Lightweight orbit camera rig. Assign a target (usually the player chest).
/// Touch UI can call AddLookDelta from drag gestures.
/// </summary>
[DisallowMultipleComponent]
public sealed class ThirdPersonCameraRig : MonoBehaviour
{
    [SerializeField] private Transform target;
    [SerializeField, Min(0.1f)] private float distance = 4.5f;
    [SerializeField, Min(0f)] private float sensitivity = 0.12f;
    [SerializeField] private float minPitch = -25f;
    [SerializeField] private float maxPitch = 65f;
    [SerializeField] private Vector3 targetOffset = new Vector3(0f, 1.45f, 0f);
    [SerializeField, Min(0f)] private float followSharpness = 14f;

    private float yaw;
    private float pitch = 15f;
    private Vector2 pendingLookDelta;

    public void SetTarget(Transform value) => target = value;

    /// <summary>Call from a mobile right-side drag area.</summary>
    public void AddLookDelta(Vector2 delta) => pendingLookDelta += delta;

    private void LateUpdate()
    {
        if (target == null) return;

        Vector2 look = pendingLookDelta;
        pendingLookDelta = Vector2.zero;
#if UNITY_EDITOR || UNITY_STANDALONE
        look += new Vector2(Input.GetAxis("Mouse X"), Input.GetAxis("Mouse Y")) * 4f;
#endif
        yaw += look.x * sensitivity;
        pitch = Mathf.Clamp(pitch - look.y * sensitivity, minPitch, maxPitch);

        Quaternion orbit = Quaternion.Euler(pitch, yaw, 0f);
        Vector3 focus = target.position + targetOffset;
        Vector3 desiredPosition = focus - orbit * Vector3.forward * distance;

        float blend = 1f - Mathf.Exp(-followSharpness * Time.deltaTime);
        transform.position = Vector3.Lerp(transform.position, desiredPosition, blend);
        transform.rotation = Quaternion.Slerp(transform.rotation, Quaternion.LookRotation(focus - transform.position), blend);
    }
}
