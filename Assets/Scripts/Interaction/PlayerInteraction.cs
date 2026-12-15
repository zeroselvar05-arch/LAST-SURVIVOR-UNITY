using UnityEngine;

/// <summary>
/// Reusable camera-forward interaction probe. UI interaction buttons call TryInteract.
/// </summary>
[DisallowMultipleComponent]
public sealed class PlayerInteraction : MonoBehaviour
{
    [SerializeField] private Camera viewCamera;
    [SerializeField, Min(0.5f)] private float interactionRange = 3f;
    [SerializeField] private LayerMask interactionLayers = ~0;

    public string CurrentPrompt { get; private set; }

    private void Awake()
    {
        if (viewCamera == null) viewCamera = Camera.main;
    }

    private void Update()
    {
#if UNITY_EDITOR || UNITY_STANDALONE
        if (Input.GetKeyDown(KeyCode.E)) TryInteract();
#endif
        RefreshPrompt();
    }

    public void TryInteract()
    {
        if (viewCamera == null) return;
        if (!Physics.Raycast(viewCamera.transform.position, viewCamera.transform.forward,
                out RaycastHit hit, interactionRange, interactionLayers, QueryTriggerInteraction.Collide))
            return;

        IInteractable interactable = hit.collider.GetComponentInParent<IInteractable>();
        if (interactable != null)
            interactable.Interact(gameObject);
    }

    private void RefreshPrompt()
    {
        CurrentPrompt = string.Empty;
        if (viewCamera == null) return;

        if (Physics.Raycast(viewCamera.transform.position, viewCamera.transform.forward,
                out RaycastHit hit, interactionRange, interactionLayers, QueryTriggerInteraction.Collide))
        {
            IInteractable interactable = hit.collider.GetComponentInParent<IInteractable>();
            if (interactable != null) CurrentPrompt = interactable.GetInteractionPrompt();
        }
    }
}
