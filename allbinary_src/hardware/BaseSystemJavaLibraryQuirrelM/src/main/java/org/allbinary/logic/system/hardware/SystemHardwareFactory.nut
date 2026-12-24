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

::SystemHardwareFactory <- class(::JObject) {
    static jclassname = "SystemHardwareFactory";
    static jpackage = "org.allbinary.logic.system.hardware";
    static jinterfaces = " ";
    static jclinitstate = [0, "SystemHardwareFactory"];
    logUtil = null;
    commonStrings = null;
    hardwareInterface = null;

    function initFields_SystemHardwareFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.hardwareInterface = ::NoHardware.getInstance_0();
    }
    function staticGet_instance() {
        if (::SystemHardwareFactory.jclinitstate[0] != 3) {
            ::jclinit(::SystemHardwareFactory);
            if (!("SystemHardwareFactory.instance" in ::jstatic)) {
                ::jstatic["SystemHardwareFactory.instance"] <- null;
                ::jstatic["SystemHardwareFactory.instance"] <- ::SystemHardwareFactory().jinit_SystemHardwareFactory_0();
            }
        }
        return ::jstatic["SystemHardwareFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::SystemHardwareFactory.jclinitstate[0] != 3) ::jclinit(::SystemHardwareFactory);
        ::jstatic["SystemHardwareFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SystemHardwareFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SystemHardwareFactory.staticGet_instance();
    }
    

    function jinit_SystemHardwareFactory_0() {
        if (::SystemHardwareFactory.jclinitstate[0] != 3) ::jclinit(::SystemHardwareFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SystemHardwareFactory();
        return this;
    }
    

    function getInstance_1(operatingSystemInterface) {
        try {
            if ((this.hardwareInterface == ::NoHardware.getInstance_0())) {
                this.hardwareInterface = ::HardwareFactory.getInstance_0().getInstance_1(operatingSystemInterface);
            }
            this.logUtil.putF_3("Found Hardware", this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this.hardwareInterface;
    }
    

    function static_toString_0() {
        if (::SystemHardwareFactory.jclinitstate[0] != 3) ::jclinit(::SystemHardwareFactory);
        local systemHardwareFactory = ::SystemHardwareFactory.getInstance_0();
        local osBuffer = ::StringMaker().jinit_StringMaker_0();
        osBuffer.append_1("Hardware Info: \n");
        if ((systemHardwareFactory.hardwareInterface != null)) {
            osBuffer.append_1(::jcall(systemHardwareFactory.hardwareInterface, "toString_0"));
        } else {
            osBuffer.append_1(::StringUtil.getInstance_0().NULL_STRING);
        }
        return ::jcall(osBuffer, "toString_0");
    }
}


