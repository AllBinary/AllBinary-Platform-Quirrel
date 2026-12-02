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
// package org.allbinary.game.configuration.feature

::SensorFeatureFactory <- class(::JObject) {
    static jclassname = "SensorFeatureFactory";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    NO_ORIENTATION = null;
    ORIENTATION_SENSORS = null;
    SIMULATED_ORIENTATION_SENSORS = null;
    YAW = null;
    YAW_MINUS_RIGHT_PLUS_LEFT = null;
    YAW_MINUS_LEFT_PLUS_RIGHT = null;
    PITCH = null;
    ROLL = null;

    function initFields_SensorFeatureFactory() {
        this.NO_ORIENTATION = ::SensorFeature().jinit_SensorFeature_1("No Orientation");
        this.ORIENTATION_SENSORS = ::SensorFeature().jinit_SensorFeature_1("Orientation Sensors");
        this.SIMULATED_ORIENTATION_SENSORS = ::SensorFeature().jinit_SensorFeature_1("Simulated Orientation Sensors");
        this.YAW = ::SensorFeature().jinit_SensorFeature_1("Yaw");
        this.YAW_MINUS_RIGHT_PLUS_LEFT = ::SensorFeature().jinit_SensorFeature_1("Yaw -Right +Left");
        this.YAW_MINUS_LEFT_PLUS_RIGHT = ::SensorFeature().jinit_SensorFeature_1("Yaw -Left +Right ");
        this.PITCH = ::SensorFeature().jinit_SensorFeature_1("Pitch");
        this.ROLL = ::SensorFeature().jinit_SensorFeature_1("Roll");
    }
    function staticGet_instance() {
        if (!("SensorFeatureFactory.instance" in ::jstatic)) {
            ::jstatic["SensorFeatureFactory.instance"] <- null;
            ::jstatic["SensorFeatureFactory.instance"] <- ::SensorFeatureFactory().jinit_SensorFeatureFactory_0();
        }
        return ::jstatic["SensorFeatureFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["SensorFeatureFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::SensorFeatureFactory.staticGet_instance();
    }
    

    function jinit_SensorFeatureFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SensorFeatureFactory();
        return this;
    }
}


