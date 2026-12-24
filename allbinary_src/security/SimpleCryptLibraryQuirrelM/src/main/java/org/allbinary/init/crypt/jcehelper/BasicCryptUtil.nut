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
// package org.allbinary.init.crypt.jcehelper

::BasicCryptUtil <- class(::JObject) {
    static jclassname = "BasicCryptUtil";
    static jpackage = "org.allbinary.init.crypt.jcehelper";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicCryptUtil"];
    logUtil = null;
    tsUtil = null;
    XML_START = null;

    function initFields_BasicCryptUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tsUtil = ::TsUtil.getInstance_0();
        this.XML_START = "<?xml";
    }

    function jinit_BasicCryptUtil_0() {
        if (::BasicCryptUtil.jclinitstate[0] != 3) ::jclinit(::BasicCryptUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicCryptUtil();
        return this;
    }
    function staticGet_instance() {
        if (::BasicCryptUtil.jclinitstate[0] != 3) {
            ::jclinit(::BasicCryptUtil);
            if (!("BasicCryptUtil.instance" in ::jstatic)) {
                ::jstatic["BasicCryptUtil.instance"] <- null;
                ::jstatic["BasicCryptUtil.instance"] <- ::BasicCryptUtil().jinit_BasicCryptUtil_0();
            }
        }
        return ::jstatic["BasicCryptUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicCryptUtil.jclinitstate[0] != 3) ::jclinit(::BasicCryptUtil);
        ::jstatic["BasicCryptUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicCryptUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicCryptUtil.staticGet_instance();
    }
    

    function getDecryptedInputStream_2(inputStream, cryptInterface) {
        local buffer = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
        local ch = 0;
        while (true) {
            ch = inputStream.read_0();
            if ((ch == ::jint(-1))) {
                break;
            }
            buffer.write_1(ch);
        }
        local decrypted = cryptInterface.decrypt_1(buffer.toByteArray_0());
        local decryptedString = ::jnewstring(decrypted);
        local index = ::jcall(decryptedString, "indexOf_1", this.XML_START);
        if ((index > 0)) {
            decryptedString = ::jcall(decryptedString, "substring_1", index);
        }
        return ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(this.tsUtil.getByteArray_1(decryptedString));
    }
}


