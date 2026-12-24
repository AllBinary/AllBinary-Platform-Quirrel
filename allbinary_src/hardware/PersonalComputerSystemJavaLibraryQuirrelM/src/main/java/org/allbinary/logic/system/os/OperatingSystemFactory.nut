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
    commonStrings = null;
    genericOperatingSystem = null;
    hasDetected = false;

    function initFields_OperatingSystemFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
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
        try {
            local operatingSystems = ::OperatingSystems.getInstance_0();
            local systemProperties = ::SystemProperties.getInstance_0();
            local osName = ::jcall(systemProperties, "getName_0");
            local osArch = systemProperties.getArch_0();
            local osVersion = systemProperties.getVersion_0();
            if (!this.hasDetected) {
                this.logUtil.putF_3(("osName: " + osName), this, this.commonStrings.GET_INSTANCE);
                this.hasDetected = true;
                if ((::jcall(osName, "indexOf_1", operatingSystems.LINUX) >= 0)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().FACTORYERROR)) {
                        this.logUtil.putF_3("Found a Linux OS", this, this.commonStrings.GET_INSTANCE);
                    }
                    this.genericOperatingSystem = ::LinuxOperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
                } else if ((::jcall(osName, "indexOf_1", operatingSystems.WINDOWS) >= 0)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().FACTORYERROR)) {
                        this.logUtil.putF_3("Found a Windows OS", this, this.commonStrings.GET_INSTANCE);
                    }
                    this.genericOperatingSystem = ::WindowsOperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
                } else if ((::jcall(osName, "indexOf_1", operatingSystems.SOLARIS) >= 0)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().FACTORYERROR)) {
                        this.logUtil.putF_3("Found a Solaris OS", this, this.commonStrings.GET_INSTANCE);
                    }
                    this.genericOperatingSystem = ::SolarisOperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
                } else {
                    throw ::Exception().jinit_Exception_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1("OS Not Supported: ").append_1(osName), "toString_0"));
                }
                local log = ::LogFactory.getInstanceF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("OperatingSystem Info: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.genericOperatingSystem)), "toString_0"), this, this.commonStrings.GET_INSTANCE);
                ::System.staticGet_out().println_1(::jcall(log, "toString_0"));
                this.logUtil.putL_1(log);
            }
            return this.genericOperatingSystem;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().FACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            return ::NoOperatingSystem.staticGet_NO_OPERATING_SYSTEM();
            } else {
                throw jcaught0;
            }
        }
    }
}


