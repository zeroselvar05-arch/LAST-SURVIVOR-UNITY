using UnityEngine;

public class Zombie : MonoBehaviour
{
    public float speed = 2.4f;
    public int health = 60;
    public int contactDamage = 8;
    public float attackInterval = 1.1f;
    Transform player;
    float nextAttack;

    void Start()
    {
        GameObject target = GameObject.FindGameObjectWithTag("Player");
        if (target != null) player = target.transform;
    }

    void Update()
    {
        if (player == null || (GameManager.Instance != null && GameManager.Instance.isGameOver)) return;
        Vector3 delta = player.position - transform.position;
        delta.y = 0;
        if (delta.sqrMagnitude > 1.8f * 1.8f)
        {
            transform.position += delta.normalized * speed * Time.deltaTime;
            if (delta.sqrMagnitude > .01f) transform.forward = delta.normalized;
        }
        else if (Time.time >= nextAttack)
        {
            nextAttack = Time.time + attackInterval;
            if (GameManager.Instance != null) GameManager.Instance.DamagePlayer(contactDamage);
        }
    }

    public void TakeDamage(int amount)
    {
        health -= Mathf.Max(0, amount);
        if (health <= 0)
        {
            if (GameManager.Instance != null) GameManager.Instance.AddScore(10);
            if (WaveManager.Instance != null) WaveManager.Instance.EnemyDefeated();
            Destroy(gameObject);
        }
    }
}