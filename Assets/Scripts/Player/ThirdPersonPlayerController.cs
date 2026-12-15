using UnityEngine;

/// <summary>
/// CharacterController-based movement foundation.
/// Mobile UI can drive this through SetMoveInput; desktop uses legacy axes.
/// </summary>
[RequireComponent(typeof(CharacterController))]
[DisallowMultipleComponent]
public sealed class ThirdPersonPlayerController : MonoBehaviour
{
    [Header("Movement")]
    [SerializeField, Min(0f)] private float moveSpeed = 5f;
    [SerializeField, Min(0f)] private float rotationSpeed = 720f;
    [SerializeField] private float gravity = -22f;
    [SerializeField] private Transform cameraTransform;

    private CharacterController characterController;
    private Vector2 externalMoveInput;
    private bool hasExternalMoveInput;
    private float verticalVelocity;

    private void Awake()
    {
        characterController = GetComponent<CharacterController>();
        if (cameraTransform == null && Camera.main != null)
            cameraTransform = Camera.main.transform;
    }

    /// <summary>Connect a mobile joystick to this method.</summary>
    public void SetMoveInput(Vector2 input)
    {
        externalMoveInput = Vector2.ClampMagnitude(input, 1f);
        hasExternalMoveInput = true;
    }

    /// <summary>Release external control to use desktop input axes.</summary>
    public void ClearExternalMoveInput()
    {
        hasExternalMoveInput = false;
        externalMoveInput = Vector2.zero;
    }

    private void Update()
    {
        Vector2 input = hasExternalMoveInput
            ? externalMoveInput
            : new Vector2(Input.GetAxisRaw("Horizontal"), Input.GetAxisRaw("Vertical"));

        Vector3 forward = cameraTransform != null ? cameraTransform.forward : transform.forward;
        Vector3 right = cameraTransform != null ? cameraTransform.right : transform.right;
        forward.y = 0f;
        right.y = 0f;
        forward.Normalize();
        right.Normalize();

        Vector3 desiredDirection = Vector3.ClampMagnitude(forward * input.y + right * input.x, 1f);
        if (desiredDirection.sqrMagnitude > 0.001f)
        {
            Quaternion targetRotation = Quaternion.LookRotation(desiredDirection, Vector3.up);
            transform.rotation = Quaternion.RotateTowards(
                transform.rotation, targetRotation, rotationSpeed * Time.deltaTime);
        }

        if (characterController.isGrounded && verticalVelocity < 0f)
            verticalVelocity = -2f;
        verticalVelocity += gravity * Time.deltaTime;

        Vector3 velocity = desiredDirection * moveSpeed;
        velocity.y = verticalVelocity;
        characterController.Move(velocity * Time.deltaTime);
    }
}
