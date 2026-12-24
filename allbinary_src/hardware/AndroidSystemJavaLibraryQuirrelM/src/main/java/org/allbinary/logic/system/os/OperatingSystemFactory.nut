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
    hasDetected = false;

    function initFields_OperatingSystemFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.genericOperatingSystem = ::NoOperatingSystem.staticGet_NO_OPERATING_SYSTEM();
        this.hasDetected = false;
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
            local systemProperties = ::SystemProperties.getInstance_0();
            local osName = ::jcall(systemProperties, "getName_0");
            if (!this.hasDetected) {
                this.hasDetected = true;
                if ((::jcall(osName, "indexOf_1", ::OperatingSystems.getInstance_0().ANDROID) >= 0)) {
                    this.logUtil.putF_3("Found a Android OS", this, commonStrings.GET_INSTANCE);
                    this.genericOperatingSystem = ::AndroidOperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
                    this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Operating System Info: ").append_1(::jcall(this.genericOperatingSystem, "toString_0")), "toString_0"), this, commonStrings.GET_INSTANCE);
                } else if ((::jcall(osName, "indexOf_1", ::OperatingSystems.getInstance_0().HARMONY) >= 0)) {
                    this.logUtil.putF_3("Found a Harmony OS", this, commonStrings.GET_INSTANCE);
                    this.genericOperatingSystem = ::AndroidOperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
                    this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Operating System Info: ").append_1(::jcall(this.genericOperatingSystem, "toString_0")), "toString_0"), this, commonStrings.GET_INSTANCE);
                } else {
                    throw ::Exception().jinit_Exception_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1("OS Not Supported: ").append_1(osName), "toString_0"));
                }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.genericOperatingSystem = ::NoOperatingSystem.staticGet_NO_OPERATING_SYSTEM();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            } else {
                throw jcaught0;
            }
        }
        return this.genericOperatingSystem;
    }
}


