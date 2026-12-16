using UnityEngine;

public class GameManager : MonoBehaviour
{
    public static GameManager Instance { get; private set; }
    public int score { get; private set; }
    public int wave { get; private set; } = 1;
    public int playerHealth { get; private set; } = 100;
    public bool isGameOver { get; private set; }

    void Awake()
    {
        if (Instance != null && Instance != this) { Destroy(gameObject); return; }
        Instance = this;
    }

    public void AddScore(int amount) { if (!isGameOver) score += Mathf.Max(0, amount); }
    public void SetWave(int value) { wave = Mathf.Max(1, value); }
    public void DamagePlayer(int amount)
    {
        if (isGameOver) return;
        playerHealth = Mathf.Max(0, playerHealth - Mathf.Max(0, amount));
        if (playerHealth == 0) isGameOver = true;
    }
    public void HealPlayer(int amount) { if (!isGameOver) playerHealth = Mathf.Min(100, playerHealth + Mathf.Max(0, amount)); }
    public void Restart()
    {
        score = 0; wave = 1; playerHealth = 100; isGameOver = false;
        UnityEngine.SceneManagement.SceneManager.LoadScene(UnityEngine.SceneManagement.SceneManager.GetActiveScene().buildIndex);
    }

    void OnGUI()
    {
        GUI.skin.label.fontSize = Mathf.Max(16, Screen.height / 35);
        GUI.Label(new Rect(18, 14, 260, 34), "HP: " + playerHealth);
        GUI.Label(new Rect(18, 48, 260, 34), "SCORE: " + score);
        GUI.Label(new Rect(18, 82, 260, 34), "WAVE: " + wave);
        if (isGameOver)
        {
            GUI.Box(new Rect(Screen.width * .5f - 150, Screen.height * .5f - 85, 300, 170), "RUN ENDED");
            GUI.Label(new Rect(Screen.width * .5f - 95, Screen.height * .5f - 42, 220, 30), "Final score: " + score);
            if (GUI.Button(new Rect(Screen.width * .5f - 90, Screen.height * .5f + 5, 180, 42), "RESTART")) Restart();
        }
    }
}