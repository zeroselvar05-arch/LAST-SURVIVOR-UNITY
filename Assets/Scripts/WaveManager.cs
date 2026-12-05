using UnityEngine;
public class WaveManager : MonoBehaviour {
    public int wave = 1;
    public int zombiesPerWave = 5;
    void Start() { Debug.Log("Wave " + wave + " started"); }
}
