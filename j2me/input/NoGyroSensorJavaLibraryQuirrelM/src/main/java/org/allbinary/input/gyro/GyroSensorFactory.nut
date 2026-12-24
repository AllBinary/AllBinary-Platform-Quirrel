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

::GyroSensorFactory <- class(::JObject) {
    static jclassname = "GyroSensorFactory";
    static jpackage = "org.allbinary.input.gyro";
    static jinterfaces = " ";
    static jclinitstate = [0, "GyroSensorFactory"];

    function initFields_GyroSensorFactory() {
    }

    function jinit_GyroSensorFactory_0() {
        if (::GyroSensorFactory.jclinitstate[0] != 3) ::jclinit(::GyroSensorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GyroSensorFactory();
        return this;
    }
    function staticGet_allBinaryGyroSensor() {
        if (::GyroSensorFactory.jclinitstate[0] != 3) {
            ::jclinit(::GyroSensorFactory);
            if (!("GyroSensorFactory.allBinaryGyroSensor" in ::jstatic)) {
                ::jstatic["GyroSensorFactory.allBinaryGyroSensor"] <- null;
                ::jstatic["GyroSensorFactory.allBinaryGyroSensor"] <- ::AllBinaryOrientationSensor.staticGet_NULL_ALLBINARY_ORIENTATION_SENSOR();
            }
        }
        return ::jstatic["GyroSensorFactory.allBinaryGyroSensor"];
    }
    function staticSet_allBinaryGyroSensor(value) {
        if (::GyroSensorFactory.jclinitstate[0] != 3) ::jclinit(::GyroSensorFactory);
        ::jstatic["GyroSensorFactory.allBinaryGyroSensor"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GyroSensorFactory, ["allBinaryGyroSensor"]);
    }
    

    function init_0() {
        if (::GyroSensorFactory.jclinitstate[0] != 3) ::jclinit(::GyroSensorFactory);
        ::GyroSensorFactory.staticSet_allBinaryGyroSensor(::NoGyroSensor().jinit_NoGyroSensor_0());
    }
    

    function getInstance_0() {
        return ::GyroSensorFactory.staticGet_allBinaryGyroSensor();
    }
}


