using UnityEngine;
using UnityEngine.SceneManagement;

/// <summary>Single entry point for validated travel between authored realm scenes.</summary>
[DisallowMultipleComponent]
public sealed class RealmTravelCoordinator : MonoBehaviour
{
    public static RealmTravelCoordinator Instance { get; private set; }
    public RealmId CurrentRealm { get; private set; } = RealmId.Nexus;
    public event System.Action<RealmDefinition> TravelStarted;

    private void Awake()
    {
        if (Instance != null && Instance != this) { Destroy(gameObject); return; }
        Instance = this;
        DontDestroyOnLoad(gameObject);
    }

    private void OnDestroy()
    {
        if (Instance == this) Instance = null;
    }

    public bool TryTravel(RealmDefinition destination)
    {
        if (destination == null || string.IsNullOrWhiteSpace(destination.SceneName))
        {
            Debug.LogWarning("LAST SURVIVOR: Realm travel was blocked because its destination is not configured.");
            return false;
        }
        if (!Application.CanStreamedLevelBeLoaded(destination.SceneName))
        {
            Debug.LogWarning("LAST SURVIVOR: Scene is not yet included in Build Settings: " + destination.SceneName);
            return false;
        }
        if (destination.Id == CurrentRealm) return false;

        TravelStarted?.Invoke(destination);
        CurrentRealm = destination.Id;
        SceneManager.LoadScene(destination.SceneName, LoadSceneMode.Single);
        return true;
    }
}
