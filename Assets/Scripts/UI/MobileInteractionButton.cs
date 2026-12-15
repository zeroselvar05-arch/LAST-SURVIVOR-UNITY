using UnityEngine;

/// <summary>Connect this component to a Unity UI Button's OnClick event.</summary>
[DisallowMultipleComponent]
public sealed class MobileInteractionButton : MonoBehaviour
{
    [SerializeField] private PlayerInteraction playerInteraction;

    public void Press()
    {
        if (playerInteraction != null) playerInteraction.TryInteract();
    }
}
