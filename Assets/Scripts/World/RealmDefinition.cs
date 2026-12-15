using UnityEngine;

/// <summary>Authored data for a realm. Create one asset per realm in the Unity Editor.</summary>
[CreateAssetMenu(fileName = "RealmDefinition", menuName = "LAST SURVIVOR/World/Realm Definition")]
public sealed class RealmDefinition : ScriptableObject
{
    [SerializeField] private RealmId realmId;
    [SerializeField] private string displayName;
    [TextArea(2, 5)] [SerializeField] private string description;
    [SerializeField] private string sceneName;

    public RealmId Id => realmId;
    public string DisplayName => displayName;
    public string Description => description;
    public string SceneName => sceneName;

    private void OnValidate()
    {
        if (string.IsNullOrWhiteSpace(displayName)) displayName = realmId.ToString();
    }
}
