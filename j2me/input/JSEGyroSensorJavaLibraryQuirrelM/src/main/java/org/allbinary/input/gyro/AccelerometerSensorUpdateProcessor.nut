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

::AccelerometerSensorUpdateProcessor <- class(::Processor) {
    static jclassname = "AccelerometerSensorUpdateProcessor";
    static jpackage = "org.allbinary.input.gyro";
    static jinterfaces = " ";

    function initFields_AccelerometerSensorUpdateProcessor() {
    }

    function jinit_AccelerometerSensorUpdateProcessor_0() {
        ::Processor.jinit_Processor_0.call(this);
        this.initFields_AccelerometerSensorUpdateProcessor();
        return this;
    }
    

    function process_0() {
        local sensorFeatureFactory = ::SensorFeatureFactory.getInstance_0();
        if (::Features.getInstance_0().isFeature_1(sensorFeatureFactory.ORIENTATION_SENSORS)) {
            ::AccelerometerSensorFactory.getInstance_0().setCompleteMotionGestureInputEventListener_1(::SingleKeyPressGameKeyFromMotionGestureEventListener().jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0());
        } else if (::Features.getInstance_0().isFeature_1(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)) {
            ::AccelerometerSensorFactory.getInstance_0().setCompleteMotionGestureInputEventListener_1(::SingleKeyPressGameKeyFromMotionGestureEventListener().jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0());
        } else if (::Features.getInstance_0().isFeature_1(sensorFeatureFactory.NO_ORIENTATION)) {
            ::AccelerometerSensorFactory.getInstance_0().setCompleteMotionGestureInputEventListener_1(::NoCompleteMotionGestureInputEventListener.getInstance_0());
        } else {
            throw ::Exception().jinit_Exception_1("Sensor Feature Not Set");
        }
    }
}


