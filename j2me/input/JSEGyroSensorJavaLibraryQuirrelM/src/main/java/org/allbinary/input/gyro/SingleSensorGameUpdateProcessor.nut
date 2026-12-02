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

::SingleSensorGameUpdateProcessor <- class(::SensorGameUpdateProcessor) {
    static jclassname = "SingleSensorGameUpdateProcessor";
    static jpackage = "org.allbinary.input.gyro";
    static jinterfaces = " ";
    accelerometerSensorUpdateProcessor = null;
    gyroSensorUpdateProcessor = null;

    function initFields_SingleSensorGameUpdateProcessor() {
        this.accelerometerSensorUpdateProcessor = ::AccelerometerSensorUpdateProcessor().jinit_AccelerometerSensorUpdateProcessor_0();
        this.gyroSensorUpdateProcessor = ::GyroSensorUpdateProcessor().jinit_GyroSensorUpdateProcessor_0();
    }

    function jinit_SingleSensorGameUpdateProcessor_0() {
        ::SensorGameUpdateProcessor.jinit_SensorGameUpdateProcessor_0.call(this);
        this.initFields_SingleSensorGameUpdateProcessor();
        return this;
    }
    

    function process_1(anyType) {
        this.setNoSensors_0();
    }
    

    function sendNotifications_1(anyType) {
    }
}


