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
// package org.allbinary.logic.system.os.solaris

::SolarisOperatingSystemFactory <- class(::JObject) {
    static jclassname = "SolarisOperatingSystemFactory";
    static jpackage = "org.allbinary.logic.system.os.solaris";
    static jinterfaces = " ";
    static jclinitstate = [0, "SolarisOperatingSystemFactory"];
    logUtil = null;

    function initFields_SolarisOperatingSystemFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::SolarisOperatingSystemFactory.jclinitstate[0] != 3) {
            ::jclinit(::SolarisOperatingSystemFactory);
            if (!("SolarisOperatingSystemFactory.instance" in ::jstatic)) {
                ::jstatic["SolarisOperatingSystemFactory.instance"] <- null;
                ::jstatic["SolarisOperatingSystemFactory.instance"] <- ::SolarisOperatingSystemFactory().jinit_SolarisOperatingSystemFactory_0();
            }
        }
        return ::jstatic["SolarisOperatingSystemFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::SolarisOperatingSystemFactory.jclinitstate[0] != 3) ::jclinit(::SolarisOperatingSystemFactory);
        ::jstatic["SolarisOperatingSystemFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SolarisOperatingSystemFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SolarisOperatingSystemFactory.staticGet_instance();
    }
    

    function jinit_SolarisOperatingSystemFactory_0() {
        if (::SolarisOperatingSystemFactory.jclinitstate[0] != 3) ::jclinit(::SolarisOperatingSystemFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SolarisOperatingSystemFactory();
        return this;
    }
    

    function getOperatingSystemInstance_0() {
        try {
            local operatingSystems = ::OperatingSystems.getInstance_0();
            local osName = ::jcall(::SystemProperties.getInstance_0(), "getName_0");
            local operatingSystemInterface = null;
            if ((::jcall(osName, "compareTo_1", operatingSystems.SOLARIS) == 0)) {
                operatingSystemInterface = ::SolarisOS().jinit_SolarisOS_0();
            } else {
                if (operatingSystems.isUnknownSpecificOSAllowed_0()) {
                    operatingSystemInterface = ::SolarisOS().jinit_SolarisOS_0();
                } else {
                    throw ::Exception().jinit_Exception_1(("Specific Solaris OS Not Supported: " + osName));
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


