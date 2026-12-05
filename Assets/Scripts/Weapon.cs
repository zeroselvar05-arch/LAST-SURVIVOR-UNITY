using UnityEngine;
public class Weapon : MonoBehaviour {
    public int damage = 25;
    public float fireRate = 0.5f;
    float timer;
    void Update() {
        timer += Time.deltaTime;
        if (Input.GetMouseButton(0) && timer >= fireRate) { timer = 0; Shoot(); }
    }
    void Shoot() { Debug.Log("Shoot!"); }
}
