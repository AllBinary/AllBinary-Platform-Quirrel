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

::OrientationData <- class(::JObject) {
    static jclassname = "OrientationData";
    static jpackage = "org.allbinary.input.gyro";
    static jinterfaces = " ";
    static jclinitstate = [0, "OrientationData"];
    ORIENTATION_SENSOR_INPUT = null;
    ORIENTATION_TYPE = null;

    function initFields_OrientationData() {
        this.ORIENTATION_SENSOR_INPUT = "Orientation Sensor Input";
        this.ORIENTATION_TYPE = "Orientation Type";
    }
    function staticGet_SINGLETON() {
        if (::OrientationData.jclinitstate[0] != 3) {
            ::jclinit(::OrientationData);
            if (!("OrientationData.SINGLETON" in ::jstatic)) {
                ::jstatic["OrientationData.SINGLETON"] <- null;
                ::jstatic["OrientationData.SINGLETON"] <- ::OrientationData().jinit_OrientationData_0();
            }
        }
        return ::jstatic["OrientationData.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::OrientationData.jclinitstate[0] != 3) ::jclinit(::OrientationData);
        ::jstatic["OrientationData.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OrientationData, ["SINGLETON"]);
    }
    

    function jinit_OrientationData_0() {
        if (::OrientationData.jclinitstate[0] != 3) ::jclinit(::OrientationData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrientationData();
        return this;
    }
    

    function getInstance_0() {
        return ::OrientationData.staticGet_SINGLETON();
    }
}


