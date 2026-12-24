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
// package org.allbinary.logic.system.os

::OperatingSystemFactory <- class(::JObject) {
    static jclassname = "OperatingSystemFactory";
    static jpackage = "org.allbinary.logic.system.os";
    static jinterfaces = " ";
    static jclinitstate = [0, "OperatingSystemFactory"];
    logUtil = null;
    genericOperatingSystem = null;

    function initFields_OperatingSystemFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.genericOperatingSystem = ::NoOperatingSystem.staticGet_NO_OPERATING_SYSTEM();
    }
    function staticGet_instance() {
        if (::OperatingSystemFactory.jclinitstate[0] != 3) {
            ::jclinit(::OperatingSystemFactory);
            if (!("OperatingSystemFactory.instance" in ::jstatic)) {
                ::jstatic["OperatingSystemFactory.instance"] <- null;
                ::jstatic["OperatingSystemFactory.instance"] <- ::OperatingSystemFactory().jinit_OperatingSystemFactory_0();
            }
        }
        return ::jstatic["OperatingSystemFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::OperatingSystemFactory.jclinitstate[0] != 3) ::jclinit(::OperatingSystemFactory);
        ::jstatic["OperatingSystemFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OperatingSystemFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OperatingSystemFactory.staticGet_instance();
    }
    

    function jinit_OperatingSystemFactory_0() {
        if (::OperatingSystemFactory.jclinitstate[0] != 3) ::jclinit(::OperatingSystemFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OperatingSystemFactory();
        return this;
    }
    

    function getOperatingSystemInstance_0() {
        local commonStrings = ::CommonStrings.getInstance_0();
        try {
            local osString = ::jcall(::StringMaker().jinit_StringMaker_0().append_1("OperatingSystem Info: ").append_1(::jcall(this.genericOperatingSystem, "toString_0")), "toString_0");
            ::System.staticGet_out().println_1(osString);
            this.logUtil.putF_3(osString, this, commonStrings.GET_INSTANCE);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            } else {
                throw jcaught0;
            }
        }
        return this.genericOperatingSystem;
    }
}


