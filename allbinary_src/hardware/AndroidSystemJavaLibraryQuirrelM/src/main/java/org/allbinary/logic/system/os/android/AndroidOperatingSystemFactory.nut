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
// package org.allbinary.logic.system.os.android

::AndroidOperatingSystemFactory <- class(::JObject) {
    static jclassname = "AndroidOperatingSystemFactory";
    static jpackage = "org.allbinary.logic.system.os.android";
    static jinterfaces = " ";
    static jclinitstate = [0, "AndroidOperatingSystemFactory"];
    logUtil = null;
    tsUtil = null;

    function initFields_AndroidOperatingSystemFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tsUtil = ::TsUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::AndroidOperatingSystemFactory.jclinitstate[0] != 3) {
            ::jclinit(::AndroidOperatingSystemFactory);
            if (!("AndroidOperatingSystemFactory.instance" in ::jstatic)) {
                ::jstatic["AndroidOperatingSystemFactory.instance"] <- null;
                ::jstatic["AndroidOperatingSystemFactory.instance"] <- ::AndroidOperatingSystemFactory().jinit_AndroidOperatingSystemFactory_0();
            }
        }
        return ::jstatic["AndroidOperatingSystemFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AndroidOperatingSystemFactory.jclinitstate[0] != 3) ::jclinit(::AndroidOperatingSystemFactory);
        ::jstatic["AndroidOperatingSystemFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AndroidOperatingSystemFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AndroidOperatingSystemFactory.staticGet_instance();
    }
    

    function jinit_AndroidOperatingSystemFactory_0() {
        if (::AndroidOperatingSystemFactory.jclinitstate[0] != 3) ::jclinit(::AndroidOperatingSystemFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidOperatingSystemFactory();
        return this;
    }
    

    function getOperatingSystemInstance_0() {
        try {
            local GenericOperatingSystem = null;
            local systemProperties = ::SystemProperties.getInstance_0();
            local osName = ::jcall(systemProperties, "getName_0");
            if ((::jcall(this.tsUtil, "compareTo_2", osName, ::OperatingSystems.getInstance_0().ANDROID) == 0)) {
                GenericOperatingSystem = ::AndroidOS().jinit_AndroidOS_0();
            } else {
                if (::OperatingSystems.getInstance_0().isUnknownSpecificOSAllowed_0()) {
                    GenericOperatingSystem = ::AndroidOS().jinit_AndroidOS_0();
                } else {
                    throw ::Exception().jinit_Exception_1(("Specific Android OS Not Supported: " + osName));
                }
            }
            return GenericOperatingSystem;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4("Failed to get OperatingSystem returning NoOperatingSystem", this, commonStrings.GET_INSTANCE, e);
            return ::NoOperatingSystem.staticGet_NO_OPERATING_SYSTEM();
            } else {
                throw jcaught0;
            }
        }
    }
}


