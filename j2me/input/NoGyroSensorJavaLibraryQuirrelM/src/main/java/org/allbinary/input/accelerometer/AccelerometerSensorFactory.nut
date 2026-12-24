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

::AccelerometerSensorFactory <- class(::JObject) {
    static jclassname = "AccelerometerSensorFactory";
    static jpackage = "org.allbinary.input.accelerometer";
    static jinterfaces = " ";
    static jclinitstate = [0, "AccelerometerSensorFactory"];

    function initFields_AccelerometerSensorFactory() {
    }

    function jinit_AccelerometerSensorFactory_0() {
        if (::AccelerometerSensorFactory.jclinitstate[0] != 3) ::jclinit(::AccelerometerSensorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AccelerometerSensorFactory();
        return this;
    }
    function staticGet_allBinaryAccelerometerSensor() {
        if (::AccelerometerSensorFactory.jclinitstate[0] != 3) {
            ::jclinit(::AccelerometerSensorFactory);
            if (!("AccelerometerSensorFactory.allBinaryAccelerometerSensor" in ::jstatic)) {
                ::jstatic["AccelerometerSensorFactory.allBinaryAccelerometerSensor"] <- null;
                ::jstatic["AccelerometerSensorFactory.allBinaryAccelerometerSensor"] <- ::AllBinaryOrientationSensor.staticGet_NULL_ALLBINARY_ORIENTATION_SENSOR();
            }
        }
        return ::jstatic["AccelerometerSensorFactory.allBinaryAccelerometerSensor"];
    }
    function staticSet_allBinaryAccelerometerSensor(value) {
        if (::AccelerometerSensorFactory.jclinitstate[0] != 3) ::jclinit(::AccelerometerSensorFactory);
        ::jstatic["AccelerometerSensorFactory.allBinaryAccelerometerSensor"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AccelerometerSensorFactory, ["allBinaryAccelerometerSensor"]);
    }
    

    function init_0() {
        if (::AccelerometerSensorFactory.jclinitstate[0] != 3) ::jclinit(::AccelerometerSensorFactory);
        local features = ::Features.getInstance_0();
        local sensorFeatureFactory = ::SensorFeatureFactory.getInstance_0();
        if (features.isFeature_1(sensorFeatureFactory.ORIENTATION_SENSORS)) {
            throw ::Exception().jinit_Exception_1("No Orientation Sensors");
        } else if (features.isFeature_1(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)) {
            throw ::Exception().jinit_Exception_1("No Simulation Sensors");
        } else if (features.isFeature_1(sensorFeatureFactory.NO_ORIENTATION)) {
            ::AccelerometerSensorFactory.staticSet_allBinaryAccelerometerSensor(::NoAccelerometerSensor().jinit_NoAccelerometerSensor_0());
        } else {
            throw ::Exception().jinit_Exception_1("Not Such SensorFeature");
        }
    }
    

    function getInstance_0() {
        return ::AccelerometerSensorFactory.staticGet_allBinaryAccelerometerSensor();
    }
}


