using UnityEngine;
using System.Collections;

public class WaveManager : MonoBehaviour
{
    public static WaveManager Instance { get; private set; }
    public int wave = 1;
    public int startingEnemies = 4;
    public float spawnRadius = 13f;
    int alive;
    bool spawning;

    void Awake() { Instance = this; }
    void Start() { StartCoroutine(BeginWave()); }

    IEnumerator BeginWave()
    {
        spawning = true;
        if (GameManager.Instance != null) GameManager.Instance.SetWave(wave);
        yield return new WaitForSeconds(2f);
        int count = startingEnemies + (wave - 1) * 2;
        for (int i = 0; i < count; i++)
        {
            if (GameManager.Instance != null && GameManager.Instance.isGameOver) yield break;
            SpawnEnemy();
            alive++;
            yield return new WaitForSeconds(.65f);
        }
        spawning = false;
        if (alive == 0 && (GameManager.Instance == null || !GameManager.Instance.isGameOver))
        {
            wave++;
            if (GameManager.Instance != null) GameManager.Instance.HealPlayer(12);
            StartCoroutine(BeginWave());
        }
    }

    void SpawnEnemy()
    {
        GameObject enemy = GameObject.CreatePrimitive(PrimitiveType.Capsule);
        enemy.name = "Arena Enemy";
        enemy.transform.localScale = new Vector3(.9f, 1f, .9f);
        Vector2 point = Random.insideUnitCircle.normalized * Random.Range(spawnRadius * .65f, spawnRadius);
        enemy.transform.position = new Vector3(point.x, 1f, point.y);
        enemy.GetComponent<Renderer>().material.color = new Color(.55f, .12f, .18f);
        enemy.AddComponent<Zombie>().speed += Mathf.Min(wave * .08f, 1.2f);
    }

    public void EnemyDefeated()
    {
        alive = Mathf.Max(0, alive - 1);
        if (alive == 0 && !spawning && (GameManager.Instance == null || !GameManager.Instance.isGameOver))
        {
            wave++;
            if (GameManager.Instance != null) GameManager.Instance.HealPlayer(12);
            StartCoroutine(BeginWave());
        }
    }
}