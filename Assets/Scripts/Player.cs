using UnityEngine;

[RequireComponent(typeof(CharacterController))]
public class Player : MonoBehaviour
{
    public float speed = 6f;
    public float gravity = -20f;
    CharacterController controller;
    Vector3 verticalVelocity;
    Vector2 touchMove;
    bool touchMode;

    void Awake() { controller = GetComponent<CharacterController>(); }

    void Update()
    {
        if (GameManager.Instance != null && GameManager.Instance.isGameOver) return;
        float x = Input.GetAxisRaw("Horizontal");
        float z = Input.GetAxisRaw("Vertical");
        if (touchMode) { x = touchMove.x; z = touchMove.y; }
        Vector3 direction = new Vector3(x, 0, z);
        if (direction.sqrMagnitude > 1) direction.Normalize();
        controller.Move(transform.TransformDirection(direction) * speed * Time.deltaTime);
        if (controller.isGrounded && verticalVelocity.y < 0) verticalVelocity.y = -2f;
        verticalVelocity.y += gravity * Time.deltaTime;
        controller.Move(verticalVelocity * Time.deltaTime);
        if (direction.sqrMagnitude > .02f) transform.forward = Vector3.Slerp(transform.forward, direction, 12f * Time.deltaTime);
    }

    void OnGUI()
    {
        if (GameManager.Instance != null && GameManager.Instance.isGameOver) return;
        float s = Mathf.Clamp(Screen.width * .105f, 58f, 100f);
        float x = 24f, y = Screen.height - s * 2.35f;
        GUIStyle style = new GUIStyle(GUI.skin.button) { fontSize = Mathf.RoundToInt(s * .32f) };
        if (GUI.RepeatButton(new Rect(x + s, y, s, s), "▲", style)) { touchMode = true; touchMove = new Vector2(0, 1); }
        else if (GUI.RepeatButton(new Rect(x + s, y + s * 1.35f, s, s), "▼", style)) { touchMode = true; touchMove = new Vector2(0, -1); }
        else if (GUI.RepeatButton(new Rect(x, y + s * .68f, s, s), "◀", style)) { touchMode = true; touchMove = new Vector2(-1, 0); }
        else if (GUI.RepeatButton(new Rect(x + s * 2, y + s * .68f, s, s), "▶", style)) { touchMode = true; touchMove = new Vector2(1, 0); }
        else { touchMove = Vector2.zero; }
    }
}