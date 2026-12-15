using UnityEngine;

/// <summary>Interactable gateway that requests travel to one configured realm.</summary>
[DisallowMultipleComponent]
public sealed class RealmPortal : MonoBehaviour, IInteractable
{
    [SerializeField] private RealmDefinition destination;
    [SerializeField] private string promptPrefix = "Enter";

    public string GetInteractionPrompt()
    {
        string name = destination != null && !string.IsNullOrWhiteSpace(destination.DisplayName)
            ? destination.DisplayName : "unknown realm";
        return promptPrefix + " " + name;
    }

    public void Interact(GameObject interactor)
    {
        RealmTravelCoordinator coordinator = RealmTravelCoordinator.Instance;
        if (coordinator == null)
        {
            Debug.LogWarning("LAST SURVIVOR: Add RealmTravelCoordinator to the Nexus scene before using portals.");
            return;
        }
        coordinator.TryTravel(destination);
    }
}
