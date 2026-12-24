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
// package org.allbinary.logic.system.security.licensing.registration

::RegistrationConfiguration <- class(::JObject) {
    static jclassname = "RegistrationConfiguration";
    static jpackage = "org.allbinary.logic.system.security.licensing.registration";
    static jinterfaces = " ";
    static jclinitstate = [0, "RegistrationConfiguration"];
    logUtil = null;
    registrationCode = null;
    NAME = null;
    FILE = null;

    function initFields_RegistrationConfiguration() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.registrationCode = "No Registration Code";
        this.NAME = "registrationid";
        this.FILE = "Registration.dat";
    }
    function staticGet_SINGLETON() {
        if (::RegistrationConfiguration.jclinitstate[0] != 3) {
            ::jclinit(::RegistrationConfiguration);
            if (!("RegistrationConfiguration.SINGLETON" in ::jstatic)) {
                ::jstatic["RegistrationConfiguration.SINGLETON"] <- null;
                ::jstatic["RegistrationConfiguration.SINGLETON"] <- ::RegistrationConfiguration().jinit_RegistrationConfiguration_0();
            }
        }
        return ::jstatic["RegistrationConfiguration.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::RegistrationConfiguration.jclinitstate[0] != 3) ::jclinit(::RegistrationConfiguration);
        ::jstatic["RegistrationConfiguration.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RegistrationConfiguration, ["SINGLETON"]);
    }
    

    function jinit_RegistrationConfiguration_0() {
        if (::RegistrationConfiguration.jclinitstate[0] != 3) ::jclinit(::RegistrationConfiguration);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RegistrationConfiguration();
        try {
            if (::FileFactory.getInstance_0().isFile_1(this.FILE)) {
                this.read_0();
            } else {
                this.write_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function getInstance_0() {
        return ::RegistrationConfiguration.staticGet_SINGLETON();
    }
    

    function read_0() {
        local fileInputStreamFactory = ::FileStreamFactory.getInstance_0();
        local fileInputStream = fileInputStreamFactory.getFileInputStreamInstance_2(::StringUtil.getInstance_0().EMPTY_STRING, this.FILE);
        local dataInputStream = ::DataInputStream().jinit_DataInputStream_1(fileInputStream);
        this.setRegistrationCode_1(dataInputStream.readUTF_0());
        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Read Configuration: ").append_1(this.toString_0()), "toString_0"), this, "read");
    }
    

    function write_0() {
        local dataOutputStream = null;
        local jthrown1 = null;
        try {
            try {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Write Configuration: ").append_1(this.toString_0()), "toString_0"), this, "write");
            local fileInputStreamFactory = ::FileStreamFactory.getInstance_0();
            local fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance_2(::StringUtil.getInstance_0().EMPTY_STRING, this.FILE);
            dataOutputStream = ::AbDataOutputStream().jinit_AbDataOutputStream_1(fileOutputStream);
            dataOutputStream.writeUTF_1(this.getRegistrationCode_0());
            dataOutputStream.flush_0();
        } catch (jcaught1) {
            throw jcaught1;
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            ::StreamUtil.getInstance_0().close_1(dataOutputStream);
        if (jthrown1 != null) throw jthrown1;
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1("Registration Code: ").append_1(this.getRegistrationCode_0()), "toString_0");
    }
    

    function setRegistrationCode_1(registrationCode) {
        this.registrationCode = registrationCode;
    }
    

    function getRegistrationCode_0() {
        return this.registrationCode;
    }
}


