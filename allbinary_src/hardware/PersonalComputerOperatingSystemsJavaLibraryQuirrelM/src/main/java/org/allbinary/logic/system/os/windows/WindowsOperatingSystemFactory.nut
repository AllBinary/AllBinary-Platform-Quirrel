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
// package org.allbinary.logic.system.os.windows

::WindowsOperatingSystemFactory <- class(::JObject) {
    static jclassname = "WindowsOperatingSystemFactory";
    static jpackage = "org.allbinary.logic.system.os.windows";
    static jinterfaces = " ";
    static jclinitstate = [0, "WindowsOperatingSystemFactory"];
    logUtil = null;

    function initFields_WindowsOperatingSystemFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::WindowsOperatingSystemFactory.jclinitstate[0] != 3) {
            ::jclinit(::WindowsOperatingSystemFactory);
            if (!("WindowsOperatingSystemFactory.instance" in ::jstatic)) {
                ::jstatic["WindowsOperatingSystemFactory.instance"] <- null;
                ::jstatic["WindowsOperatingSystemFactory.instance"] <- ::WindowsOperatingSystemFactory().jinit_WindowsOperatingSystemFactory_0();
            }
        }
        return ::jstatic["WindowsOperatingSystemFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::WindowsOperatingSystemFactory.jclinitstate[0] != 3) ::jclinit(::WindowsOperatingSystemFactory);
        ::jstatic["WindowsOperatingSystemFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WindowsOperatingSystemFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::WindowsOperatingSystemFactory.staticGet_instance();
    }
    

    function jinit_WindowsOperatingSystemFactory_0() {
        if (::WindowsOperatingSystemFactory.jclinitstate[0] != 3) ::jclinit(::WindowsOperatingSystemFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WindowsOperatingSystemFactory();
        return this;
    }
    

    function getOperatingSystemInstance_0() {
        try {
            local operatingSystems = ::OperatingSystems.getInstance_0();
            local osName = ::jcall(::SystemProperties.getInstance_0(), "getName_0");
            local operatingSystemInterface = null;
            if ((::jcall(osName, "compareTo_1", operatingSystems.WINDOWS_NT) == 0)) {
                operatingSystemInterface = ::WindowsOS().jinit_WindowsOS_0();
            } else if ((::jcall(osName, "compareTo_1", operatingSystems.WINDOWS_10) == 0)) {
                operatingSystemInterface = ::WindowsOS().jinit_WindowsOS_0();
            } else if ((::jcall(osName, "compareTo_1", operatingSystems.WINDOWS_11) == 0)) {
                operatingSystemInterface = ::WindowsOS().jinit_WindowsOS_0();
            } else if ((::jcall(osName, "compareTo_1", operatingSystems.WINDOWS2000) == 0)) {
                operatingSystemInterface = ::WindowsOS().jinit_WindowsOS_0();
            } else if ((::jcall(osName, "compareTo_1", operatingSystems.WINDOWS_XP) == 0)) {
                operatingSystemInterface = ::WindowsOS().jinit_WindowsOS_0();
            } else if ((::jcall(osName, "compareTo_1", operatingSystems.WINDOWS_VISTA) == 0)) {
                operatingSystemInterface = ::WindowsOS().jinit_WindowsOS_0();
            } else {
                if (operatingSystems.isUnknownSpecificOSAllowed_0()) {
                    operatingSystemInterface = ::WindowsOS().jinit_WindowsOS_0();
                } else {
                    throw ::Exception().jinit_Exception_1(("Specific Windows OS Not Supported: " + osName));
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


