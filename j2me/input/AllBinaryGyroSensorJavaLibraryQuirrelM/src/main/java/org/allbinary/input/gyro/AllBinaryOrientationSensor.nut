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

::AllBinaryOrientationSensor <- class(::AllBinarySensor) {
    static jclassname = "AllBinaryOrientationSensor";
    static jpackage = "org.allbinary.input.gyro";
    static jinterfaces = " ";
    static jclinitstate = [0, "AllBinaryOrientationSensor"];
    sensorDataFloatArray = null;
    listener = null;

    function initFields_AllBinaryOrientationSensor() {
        this.sensorDataFloatArray = ::PrimitiveFloatUtil.getArrayInstance_0();
        this.listener = ::NoCompleteMotionGestureInputEventListener.getInstance_0();
    }
    function staticGet_NULL_ALLBINARY_ORIENTATION_SENSOR() {
        if (::AllBinaryOrientationSensor.jclinitstate[0] != 3) {
            ::jclinit(::AllBinaryOrientationSensor);
            if (!("AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR" in ::jstatic)) {
                ::jstatic["AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR"] <- null;
                ::jstatic["AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR"] <- ::AllBinaryOrientationSensor().jinit_AllBinaryOrientationSensor_0();
            }
        }
        return ::jstatic["AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR"];
    }
    function staticSet_NULL_ALLBINARY_ORIENTATION_SENSOR(value) {
        if (::AllBinaryOrientationSensor.jclinitstate[0] != 3) ::jclinit(::AllBinaryOrientationSensor);
        ::jstatic["AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AllBinaryOrientationSensor, ["NULL_ALLBINARY_ORIENTATION_SENSOR"]);
    }
    

    function setCompleteMotionGestureInputEventListener_1(completeMotionGestureInputEventListenerInterface) {
        this.listener = completeMotionGestureInputEventListenerInterface;
    }
    

    function jinit_AllBinaryOrientationSensor_0() {
        if (::AllBinaryOrientationSensor.jclinitstate[0] != 3) ::jclinit(::AllBinaryOrientationSensor);
        ::AllBinarySensor.jinit_AllBinarySensor_0.call(this);
        this.initFields_AllBinaryOrientationSensor();
        return this;
    }
    

    function getOrientation_0() {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
}


