using UnityEngine;

public class Weapon : MonoBehaviour
{
    public int damage = 35;
    public float fireRate = .28f;
    public float range = 32f;
    float nextShot;

    void Update()
    {
        if (GameManager.Instance != null && GameManager.Instance.isGameOver) return;
        bool fire = Input.GetMouseButton(0) || Input.GetKey(KeyCode.Space);
        if (fire && Time.time >= nextShot) Shoot();
    }

    void Shoot()
    {
        nextShot = Time.time + fireRate;
        Camera cam = Camera.main;
        if (cam == null) return;
        Ray ray = new Ray(cam.transform.position, cam.transform.forward);
        RaycastHit hit;
        if (Physics.Raycast(ray, out hit, range))
        {
            Zombie enemy = hit.collider.GetComponentInParent<Zombie>();
            if (enemy != null) enemy.TakeDamage(damage);
        }
    }

    void OnGUI()
    {
        if (GameManager.Instance != null && GameManager.Instance.isGameOver) return;
        float size = Mathf.Clamp(Screen.width * .14f, 82f, 125f);
        Rect r = new Rect(Screen.width - size - 24f, Screen.height - size - 35f, size, size);
        if (GUI.RepeatButton(r, "FIRE")) { if (Time.time >= nextShot) Shoot(); }
    }
}