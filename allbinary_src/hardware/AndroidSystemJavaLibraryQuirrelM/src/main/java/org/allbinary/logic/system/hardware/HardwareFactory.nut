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
// package org.allbinary.logic.system.hardware

::HardwareFactory <- class(::JObject) {
    static jclassname = "HardwareFactory";
    static jpackage = "org.allbinary.logic.system.hardware";
    static jinterfaces = " ";
    static jclinitstate = [0, "HardwareFactory"];
    logUtil = null;
    tsUtil = null;

    function initFields_HardwareFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tsUtil = ::TsUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::HardwareFactory.jclinitstate[0] != 3) {
            ::jclinit(::HardwareFactory);
            if (!("HardwareFactory.instance" in ::jstatic)) {
                ::jstatic["HardwareFactory.instance"] <- null;
                ::jstatic["HardwareFactory.instance"] <- ::HardwareFactory().jinit_HardwareFactory_0();
            }
        }
        return ::jstatic["HardwareFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::HardwareFactory.jclinitstate[0] != 3) ::jclinit(::HardwareFactory);
        ::jstatic["HardwareFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HardwareFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::HardwareFactory.staticGet_instance();
    }
    

    function jinit_HardwareFactory_0() {
        if (::HardwareFactory.jclinitstate[0] != 3) ::jclinit(::HardwareFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HardwareFactory();
        return this;
    }
    

    function getInstance_1(os) {
        try {
            local operatingSystems = ::OperatingSystems.getInstance_0();
            if ((::jcall(this.tsUtil, "compareTo_2", ::jcall(os, "getName_0"), operatingSystems.ANDROID) == 0)) {
                return ::AndroidHardware().jinit_AndroidHardware_0();
            } else if ((::jcall(this.tsUtil, "compareTo_2", ::jcall(os, "getName_0"), operatingSystems.HARMONY) == 0)) {
                return ::AndroidHardware().jinit_AndroidHardware_0();
            }
            throw ::Exception().jinit_Exception_1(("No Hardware Imp for: " + ::jcall(os, "getName_0")));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4("Ignoring Exception Returning NoHardware", this, commonStrings.GET_INSTANCE, e);
            return ::NoHardware().jinit_NoHardware_0();
            } else {
                throw jcaught0;
            }
        }
    }
}


