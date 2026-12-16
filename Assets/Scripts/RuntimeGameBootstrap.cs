using UnityEngine;

public class RuntimeGameBootstrap : MonoBehaviour
{
    [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
    static void StartGame()
    {
        if (Object.FindObjectOfType<RuntimeGameBootstrap>() != null) return;
        new GameObject("LAST SURVIVOR Runtime").AddComponent<RuntimeGameBootstrap>();
    }

    void Start()
    {
        if (Object.FindObjectOfType<GameManager>() == null) new GameObject("Game Manager").AddComponent<GameManager>();
        BuildArena();
        BuildPlayer();
        if (Object.FindObjectOfType<WaveManager>() == null) new GameObject("Wave Manager").AddComponent<WaveManager>();
    }

    void BuildArena()
    {
        GameObject floor = GameObject.CreatePrimitive(PrimitiveType.Plane);
        floor.name = "Arena Ground";
        floor.transform.localScale = new Vector3(4, 1, 4);
        floor.GetComponent<Renderer>().material.color = new Color(.18f, .23f, .25f);
        for (int i = 0; i < 4; i++)
        {
            GameObject wall = GameObject.CreatePrimitive(PrimitiveType.Cube);
            wall.name = "Arena Boundary";
            wall.transform.position = i < 2 ? new Vector3(i == 0 ? -20 : 20, 2, 0) : new Vector3(0, 2, i == 2 ? -20 : 20);
            wall.transform.localScale = i < 2 ? new Vector3(1, 4, 40) : new Vector3(40, 4, 1);
            wall.GetComponent<Renderer>().material.color = new Color(.12f, .16f, .2f);
        }
        if (Object.FindObjectOfType<Light>() == null)
        {
            GameObject lightObject = new GameObject("Arena Sun");
            Light light = lightObject.AddComponent<Light>();
            light.type = LightType.Directional;
            light.intensity = 1.15f;
            lightObject.transform.rotation = Quaternion.Euler(50, -30, 0);
        }
    }

    void BuildPlayer()
    {
        GameObject player = GameObject.CreatePrimitive(PrimitiveType.Capsule);
        player.name = "Player";
        player.tag = "Player";
        player.transform.position = new Vector3(0, 1.1f, 0);
        player.GetComponent<Renderer>().material.color = new Color(.12f, .55f, .9f);
        Destroy(player.GetComponent<CapsuleCollider>());
        CharacterController controller = player.AddComponent<CharacterController>();
        controller.height = 2f;
        controller.radius = .45f;
        player.AddComponent<Player>();
        player.AddComponent<Weapon>();

        GameObject cameraObject = new GameObject("Main Camera");
        cameraObject.tag = "MainCamera";
        Camera camera = cameraObject.AddComponent<Camera>();
        camera.fieldOfView = 65;
        cameraObject.AddComponent<AudioListener>();
        cameraObject.AddComponent<ThirdPersonCamera>().target = player.transform;
    }
}