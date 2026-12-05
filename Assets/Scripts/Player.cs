using UnityEngine;
public class Player : MonoBehaviour {
    public float speed = 5f;
    public int health = 100;
    void Update() {
        float x = Input.GetAxis("Horizontal");
        float z = Input.GetAxis("Vertical");
        transform.Translate(new Vector3(x, 0, z) * speed * Time.deltaTime);
    }
}
