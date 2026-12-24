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

::AllBinarySensorManager <- class(::JObject) {
    static jclassname = "AllBinarySensorManager";
    static jpackage = "org.allbinary.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "AllBinarySensorManager"];
    logUtil = null;
    commonStrings = null;
    ORIENTATION_SENSOR_INPUT = null;
    ORIENTATION_TYPE = null;
    list = null;

    function initFields_AllBinarySensorManager() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.ORIENTATION_SENSOR_INPUT = "Orientation Sensor Input";
        this.ORIENTATION_TYPE = "Orientation Type";
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::AllBinarySensorManager.jclinitstate[0] != 3) {
            ::jclinit(::AllBinarySensorManager);
            if (!("AllBinarySensorManager.instance" in ::jstatic)) {
                ::jstatic["AllBinarySensorManager.instance"] <- null;
                ::jstatic["AllBinarySensorManager.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["AllBinarySensorManager.instance"];
    }
    function staticSet_instance(value) {
        if (::AllBinarySensorManager.jclinitstate[0] != 3) ::jclinit(::AllBinarySensorManager);
        ::jstatic["AllBinarySensorManager.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AllBinarySensorManager, ["instance"]);
    }
    

    function getInstance_0() {
        if (::AllBinarySensorManager.jclinitstate[0] != 3) ::jclinit(::AllBinarySensorManager);
        if ((::AllBinarySensorManager.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::AllBinarySensorManager.staticSet_instance(::AllBinarySensorManager().jinit_AllBinarySensorManager_0());
        }
        return ::AllBinarySensorManager.staticGet_instance();
    }
    

    function jinit_AllBinarySensorManager_0() {
        if (::AllBinarySensorManager.jclinitstate[0] != 3) ::jclinit(::AllBinarySensorManager);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinarySensorManager();
        try {
            ::GyroSensorFactory.init_0();
            ::AccelerometerSensorFactory.init_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function init_0() {
    }
    

    function getSensorNamesList_0() {
        return this.list;
    }
    

    function shutdown_0() {
    }
}


