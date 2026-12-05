using UnityEngine;
public class Zombie : MonoBehaviour {
    public float speed = 2f;
    public int health = 50;
    Transform player;
    void Start() { player = GameObject.FindWithTag("Player").transform; }
    void Update() {
        if (player != null) transform.position = Vector3.MoveTowards(transform.position, player.position, speed * Time.deltaTime);
    }
}
