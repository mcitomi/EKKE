package com.tamas.berdo.finalprojectapplication

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.widget.Button
import android.widget.EditText
import android.widget.TextView
import androidx.activity.enableEdgeToEdge
import androidx.appcompat.app.AppCompatActivity
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat

class MainActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContentView(R.layout.activity_main)

        val button1 = findViewById<Button>(R.id.button1)
        val button2 = findViewById<Button>(R.id.button2)

        val textView1 = findViewById<TextView>(R.id.textView1)

        val editText1 = findViewById<EditText>(R.id.editText1)
        val editText2 = findViewById<EditText>(R.id.editText2)

        button1.setOnClickListener {
            textView1.text = button1.text

            val callIntent = Intent(Intent.ACTION_DIAL, Uri.parse("tel:1111111111"))
            startActivity(callIntent)
        }

        button2.setOnClickListener {
            textView1.text = button2.text

            val secondActivity = Intent(this, SecondActivity::class.java)
            secondActivity.putExtra("editText1", editText1.text.toString())
            secondActivity.putExtra("editText2", editText2.text.toString())
            startActivity(secondActivity)
        }
    }
}