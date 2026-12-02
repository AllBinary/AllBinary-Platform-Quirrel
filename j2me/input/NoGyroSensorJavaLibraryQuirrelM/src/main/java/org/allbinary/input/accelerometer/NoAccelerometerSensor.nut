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
// package org.allbinary.input.accelerometer

::NoAccelerometerSensor <- class(::AllBinaryOrientationSensor) {
    static jclassname = "NoAccelerometerSensor";
    static jpackage = "org.allbinary.input.accelerometer";
    static jinterfaces = " ";

    function initFields_NoAccelerometerSensor() {
    }
    

    function jinit_NoAccelerometerSensor_0() {
        ::AllBinaryOrientationSensor.jinit_AllBinaryOrientationSensor_0.call(this);
        this.initFields_NoAccelerometerSensor();
        return this;
    }
    

    function getOrientation_0() {
        return ::Orientation.staticGet_NONE();
    }
    

    function onSensorChange_0() {
    }
}


