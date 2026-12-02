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

::OrientationToGameKeyEvent <- class(::JObject) {
    static jclassname = "OrientationToGameKeyEvent";
    static jpackage = "org.allbinary.input.gyro";
    static jinterfaces = " ";
    allBinaryGyroSensor = null;
    MIN = 0;

    function initFields_OrientationToGameKeyEvent() {
        this.allBinaryGyroSensor = null;
        this.MIN = 15;
    }
    

    function jinit_OrientationToGameKeyEvent_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrientationToGameKeyEvent();
        if (::Features.getInstance_0().isFeature_1(::SensorFeatureFactory.getInstance_0().NO_ORIENTATION)) {
            this.allBinaryGyroSensor = ::NoGyroSensor().jinit_NoGyroSensor_0();
        } else {
            throw ::Exception().jinit_Exception_1("Not Such Feature");
        }
        return this;
    }
    

    function setAllBinaryGyroSensor_1(allBinaryGyroSensor) {
        this.allBinaryGyroSensor = allBinaryGyroSensor;
    }
    

    function getAllBinaryGyroSensor_0() {
        return this.allBinaryGyroSensor;
    }
    

    function process_0() {
    }
    

    function updateGameKeyEvents_4(orientation, yaw, pitch, roll) {
    }
}


