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
// package org.allbinary.input

::AllBinarySensor <- class(::JObject) {
    static jclassname = "AllBinarySensor";
    static jpackage = "org.allbinary.input";
    static jinterfaces = " AllBinarySensorListener ";
    static jclinitstate = [0, "AllBinarySensor"];
    logUtil = null;
    commonStrings = null;

    function initFields_AllBinarySensor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    function staticGet_NULL_ALLBINARY_SENSOR() {
        if (::AllBinarySensor.jclinitstate[0] != 3) {
            ::jclinit(::AllBinarySensor);
            if (!("AllBinarySensor.NULL_ALLBINARY_SENSOR" in ::jstatic)) {
                ::jstatic["AllBinarySensor.NULL_ALLBINARY_SENSOR"] <- null;
                ::jstatic["AllBinarySensor.NULL_ALLBINARY_SENSOR"] <- ::AllBinarySensor().jinit_AllBinarySensor_0();
            }
        }
        return ::jstatic["AllBinarySensor.NULL_ALLBINARY_SENSOR"];
    }
    function staticSet_NULL_ALLBINARY_SENSOR(value) {
        if (::AllBinarySensor.jclinitstate[0] != 3) ::jclinit(::AllBinarySensor);
        ::jstatic["AllBinarySensor.NULL_ALLBINARY_SENSOR"] <- value;
        return value;
    };
    function staticGet_max() {
        if (::AllBinarySensor.jclinitstate[0] != 3) {
            ::jclinit(::AllBinarySensor);
            if (!("AllBinarySensor.max" in ::jstatic)) {
                ::jstatic["AllBinarySensor.max"] <- 0;
                ::jstatic["AllBinarySensor.max"] <- 100;
            }
        }
        return ::jstatic["AllBinarySensor.max"];
    }
    function staticSet_max(value) {
        if (::AllBinarySensor.jclinitstate[0] != 3) ::jclinit(::AllBinarySensor);
        ::jstatic["AllBinarySensor.max"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AllBinarySensor, ["NULL_ALLBINARY_SENSOR", "max"]);
    }
    

    function jinit_AllBinarySensor_0() {
        if (::AllBinarySensor.jclinitstate[0] != 3) ::jclinit(::AllBinarySensor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinarySensor();
        return this;
    }
    

    function init_0() {
    }
    

    function update_0() {
    }
    

    function setMax_1(max) {
        if (::AllBinarySensor.jclinitstate[0] != 3) ::jclinit(::AllBinarySensor);
        ::AllBinarySensor.staticSet_max(max);
    }
    

    function getMax_0() {
        return ::AllBinarySensor.staticGet_max();
    }
    

    function getId_0() {
        return ::AllBinarySensor.getMax_0();
    }
    

    function shutdown_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "shutdown");
    }
    

    function onSensorChange_0() {
        ::ForcedLogUtil.log_2(this.commonStrings.NOT_IMPLEMENTED, this);
    }
}


