package com.tamas.berdo.finalprojectapplication

import android.annotation.SuppressLint
import android.content.Intent
import android.os.Bundle
import android.view.KeyEvent
import android.widget.Button
import android.widget.EditText
import android.widget.TextView
import androidx.activity.enableEdgeToEdge
import androidx.appcompat.app.AppCompatActivity
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView

class SecondActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContentView(R.layout.activity_second)

        val textView2 = findViewById<TextView>(R.id.textView2)
        val editText4 = findViewById<EditText>(R.id.editText4)

        textView2.text = intent.getStringExtra("editText1")
        editText4.setText(intent.getStringExtra("editText2"))

        val dataset = mutableListOf(
            "Oh, the weather outside is frightful",
            "But the fire is so delightful",
            "And since we've no place to go",
            "Let It Snow! Let It Snow! Let It Snow!",
            "Man it doesn't show signs of stopping",
            "And I brought me some corn for popping",
            "The lights are turned way down low",
            "Let It Snow! Let It Snow!",
            "When we finally kiss goodnight",
            "How I'll hate going out in the storm",
            "But if you'll really hold me tight",
            "All the way home I'll be warm",
            "And the fire is slowly dying",
            "And, my dear, we're still goodbying",
            "But as long as you'd love me so",
            "Let It Snow! Let It Snow and snow!"
        )

        val recyclerViewAdapter = RecyclerViewAdapter(dataset)
        val recyclerView: RecyclerView = findViewById(R.id.recyclerView)
        recyclerView.layoutManager = LinearLayoutManager(this)
        recyclerView.adapter = recyclerViewAdapter

        editText4.setOnKeyListener { _, keyCode, event ->
            if(keyCode == KeyEvent.KEYCODE_ENTER && event.action == KeyEvent.ACTION_DOWN) {

                dataset.add(editText4.text.toString())
                recyclerViewAdapter.notifyItemInserted(dataset.size - 1)
                editText4.text.clear()

                true
            } else {
                false
            }

        }

        val button3 = findViewById<Button>(R.id.button3)
        button3.setOnClickListener {
            val sensorActivity = Intent(this, SensorActivity::class.java)
            startActivity(sensorActivity)
        }
    }
}
