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
// package org.allbinary.logic.system.os.linux

::LinuxOperatingSystemFactory <- class(::JObject) {
    static jclassname = "LinuxOperatingSystemFactory";
    static jpackage = "org.allbinary.logic.system.os.linux";
    static jinterfaces = " ";
    static jclinitstate = [0, "LinuxOperatingSystemFactory"];
    logUtil = null;

    function initFields_LinuxOperatingSystemFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::LinuxOperatingSystemFactory.jclinitstate[0] != 3) {
            ::jclinit(::LinuxOperatingSystemFactory);
            if (!("LinuxOperatingSystemFactory.instance" in ::jstatic)) {
                ::jstatic["LinuxOperatingSystemFactory.instance"] <- null;
                ::jstatic["LinuxOperatingSystemFactory.instance"] <- ::LinuxOperatingSystemFactory().jinit_LinuxOperatingSystemFactory_0();
            }
        }
        return ::jstatic["LinuxOperatingSystemFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::LinuxOperatingSystemFactory.jclinitstate[0] != 3) ::jclinit(::LinuxOperatingSystemFactory);
        ::jstatic["LinuxOperatingSystemFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LinuxOperatingSystemFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LinuxOperatingSystemFactory.staticGet_instance();
    }
    

    function jinit_LinuxOperatingSystemFactory_0() {
        if (::LinuxOperatingSystemFactory.jclinitstate[0] != 3) ::jclinit(::LinuxOperatingSystemFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LinuxOperatingSystemFactory();
        return this;
    }
    

    function getOperatingSystemInstance_0() {
        try {
            local operatingSystems = ::OperatingSystems.getInstance_0();
            local osName = ::jcall(::SystemProperties.getInstance_0(), "getName_0");
            local operatingSystemInterface = null;
            if ((::jcall(osName, "compareTo_1", operatingSystems.LINUX) == 0)) {
                operatingSystemInterface = ::LinuxOS().jinit_LinuxOS_0();
            } else {
                if (operatingSystems.isUnknownSpecificOSAllowed_0()) {
                    operatingSystemInterface = ::LinuxOS().jinit_LinuxOS_0();
                } else {
                    throw ::Exception().jinit_Exception_1(("Specific Linux OS Not Supported: " + osName));
                }
            }
            return operatingSystemInterface;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().FACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return ::NoOperatingSystem.staticGet_NO_OPERATING_SYSTEM();
            } else {
                throw jcaught0;
            }
        }
    }
}


