using UnityEngine;
public class GameManager : MonoBehaviour {
    public int score = 0;
    public bool isGameOver = false;
    public void AddScore(int amount) { score += amount; }
}
