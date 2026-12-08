package com.tamas.berdo.tsensorapp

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

        val editText : EditText = findViewById(R.id.editText1)
        val editText2 : EditText = findViewById(R.id.editText2)


        val button1 : Button = findViewById(R.id.button1)
        val button2 : Button = findViewById(R.id.button2)



        button1.setOnClickListener {
            val call = Intent(Intent.ACTION_DIAL)
            call.data = Uri.parse("tel:1111111111");
            startActivity(call)
        }

        button2.setOnClickListener {


            val intent = Intent(this, SecondActivity::class.java)
            intent.putExtra("text1", editText.text.toString())
            intent.putExtra("text2", editText2.text.toString())
            startActivity(intent)

        }

    }
}