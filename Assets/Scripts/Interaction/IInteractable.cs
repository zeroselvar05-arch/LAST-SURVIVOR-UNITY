/// <summary>Implemented by world objects that the player can interact with.</summary>
public interface IInteractable
{
    string GetInteractionPrompt();
    void Interact(UnityEngine.GameObject interactor);
}
