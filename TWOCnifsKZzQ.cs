using UnityEngine;

public class TWOCnifsKZzQ : MonoBehaviour
{
    public float speed = 5.0f; // Speed of movement
    public Vector3 direction = Vector3.forward; // Direction to move (default forward)

    void Update()
    {
        // Move the object forward based on the specified direction and speed
        transform.Translate(direction * speed * Time.deltaTime);
    }
}