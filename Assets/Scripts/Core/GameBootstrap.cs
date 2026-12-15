using UnityEngine;

/// <summary>
/// Minimal runtime bootstrap for LAST SURVIVOR.
/// Place on a root object in the future boot scene.
/// It deliberately does not generate placeholder geometry or export builds.
/// </summary>
[DisallowMultipleComponent]
public sealed class GameBootstrap : MonoBehaviour
{
    [SerializeField] private bool showDevelopmentStatus = true;

    private void Awake()
    {
        Application.targetFrameRate = 60;
        QualitySettings.vSyncCount = 0;
        if (showDevelopmentStatus)
            Debug.Log("LAST SURVIVOR: Unity runtime initialized. Content scene is not yet configured.");
    }
}
