package com.tamas.berdo.finalprojectapplication

import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.os.Bundle
import android.widget.TextView
import androidx.activity.enableEdgeToEdge
import androidx.appcompat.app.AppCompatActivity

class SensorActivity : AppCompatActivity(), SensorEventListener {
    private lateinit var sensorManager: SensorManager
    private var mySensor: Sensor? = null
    private lateinit var textViewX: TextView

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContentView(R.layout.activity_sensor)

        textViewX = findViewById(R.id.textViewX)


        sensorManager = getSystemService(SENSOR_SERVICE) as SensorManager
        mySensor = if(sensorManager.getDefaultSensor(Sensor.TYPE_LIGHT) != null) {
            sensorManager.getDefaultSensor(Sensor.TYPE_LIGHT)
        } else {
            null
        }

    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {

    }

    override fun onSensorChanged(event: SensorEvent?) {
        val x = event?.values?.get(0)

        textViewX.text = x.toString()

    }

    override fun onResume() {
        super.onResume()
        mySensor?.also {
            sensorManager.registerListener(this, mySensor, SensorManager.SENSOR_DELAY_NORMAL)
        }
    }

    override fun onPause() {
        super.onPause()
        mySensor?.also {
            sensorManager.unregisterListener(this)
        }
    }
}