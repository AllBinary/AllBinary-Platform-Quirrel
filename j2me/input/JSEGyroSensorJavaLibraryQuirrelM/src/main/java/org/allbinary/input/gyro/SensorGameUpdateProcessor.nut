/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.input.gyro

::SensorGameUpdateProcessor <- class(::JObject) {
    static jclassname = "SensorGameUpdateProcessor";
    static jpackage = "org.allbinary.input.gyro";
    static jinterfaces = " ";
    inputSensor = null;

    function initFields_SensorGameUpdateProcessor() {
        this.inputSensor = null;
    }

    function jinit_SensorGameUpdateProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SensorGameUpdateProcessor();
        return this;
    }
    

    function setInputSensor_1(inputSensor) {
        this.inputSensor = inputSensor;
    }
    

    function getInputSensor_0() {
        return this.inputSensor;
    }
    

    function process_1(anyType) {
    }
    

    function sendNotifications_1(anyType) {
    }
    

    function isAnySensor_0() {
        if ((this.inputSensor == ::NoAllBinarySensor.getInstance_0())) {
            return false;
        } else {
            return true;
        }
    }
    

    function setNoSensors_0() {
        ::GyroSensorFactory.getInstance_0().setCompleteMotionGestureInputEventListener_1(::NoCompleteMotionGestureInputEventListener.getInstance_0());
        ::AccelerometerSensorFactory.getInstance_0().setCompleteMotionGestureInputEventListener_1(::NoCompleteMotionGestureInputEventListener.getInstance_0());
        this.setInputSensor_1(::NoAllBinarySensor.getInstance_0());
    }
}


