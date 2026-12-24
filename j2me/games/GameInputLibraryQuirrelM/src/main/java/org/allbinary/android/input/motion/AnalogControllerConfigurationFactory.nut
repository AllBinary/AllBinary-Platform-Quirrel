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
// package org.allbinary.android.input.motion

::AnalogControllerConfigurationFactory <- class(::JObject) {
    static jclassname = "AnalogControllerConfigurationFactory";
    static jpackage = "org.allbinary.android.input.motion";
    static jinterfaces = " ";
    static jclinitstate = [0, "AnalogControllerConfigurationFactory"];
    SCALE_FACTOR = 0;
    SCALE_VALUE = 0;
    available = false;
    analogControllerConfigurationEvent = null;

    function initFields_AnalogControllerConfigurationFactory() {
        this.SCALE_FACTOR = ::ScaleFactorFactory.getInstance_0().DEFAULT_SCALE_FACTOR;
        this.SCALE_VALUE = ::ScaleFactorFactory.getInstance_0().DEFAULT_SCALE_VALUE;
        ;
        this.analogControllerConfigurationEvent = ::AnalogControllerConfigurationEvent().jinit_AnalogControllerConfigurationEvent_1(this);
    }
    function staticGet_instance() {
        if (::AnalogControllerConfigurationFactory.jclinitstate[0] != 3) {
            ::jclinit(::AnalogControllerConfigurationFactory);
            if (!("AnalogControllerConfigurationFactory.instance" in ::jstatic)) {
                ::jstatic["AnalogControllerConfigurationFactory.instance"] <- null;
                ::jstatic["AnalogControllerConfigurationFactory.instance"] <- ::AnalogControllerConfigurationFactory().jinit_AnalogControllerConfigurationFactory_0();
            }
        }
        return ::jstatic["AnalogControllerConfigurationFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AnalogControllerConfigurationFactory.jclinitstate[0] != 3) ::jclinit(::AnalogControllerConfigurationFactory);
        ::jstatic["AnalogControllerConfigurationFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AnalogControllerConfigurationFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AnalogControllerConfigurationFactory.staticGet_instance();
    }
    

    function jinit_AnalogControllerConfigurationFactory_0() {
        if (::AnalogControllerConfigurationFactory.jclinitstate[0] != 3) ::jclinit(::AnalogControllerConfigurationFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AnalogControllerConfigurationFactory();
        return this;
    }
    

    function isAvailable_0() {
        return this.available;
    }
    

    function setAvailable_1(available) {
        this.available = available;
        ::AnalogControllerConfigurationEventHandler.getInstance_0().fireEvent_1(this.analogControllerConfigurationEvent);
    }
}


