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
// package org.allbinary.logic.system.security

::AbCryptUtil <- class(::JObject) {
    static jclassname = "AbCryptUtil";
    static jpackage = "org.allbinary.logic.system.security";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbCryptUtil"];
    streamUtil = null;

    function initFields_AbCryptUtil() {
        this.streamUtil = ::StreamUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::AbCryptUtil.jclinitstate[0] != 3) {
            ::jclinit(::AbCryptUtil);
            if (!("AbCryptUtil.instance" in ::jstatic)) {
                ::jstatic["AbCryptUtil.instance"] <- null;
                ::jstatic["AbCryptUtil.instance"] <- ::AbCryptUtil().jinit_AbCryptUtil_0();
            }
        }
        return ::jstatic["AbCryptUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::AbCryptUtil.jclinitstate[0] != 3) ::jclinit(::AbCryptUtil);
        ::jstatic["AbCryptUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbCryptUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AbCryptUtil.staticGet_instance();
    }
    

    function jinit_AbCryptUtil_0() {
        if (::AbCryptUtil.jclinitstate[0] != 3) ::jclinit(::AbCryptUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbCryptUtil();
        return this;
    }
    

    function decrypt_2(inputStream, key) {
        local outputStream = null;
        local jthrown0 = null; local jfin0 = null; local jret0 = null;
        try {
            try {
            outputStream = this.streamUtil.get_3(inputStream, ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0(), ::jnewarray(16384, 0));
            local abCrypt = ::AbCrypt().jinit_AbCrypt_1(::KeySpecFactory.getInstance_0().DESEDE);
            abCrypt.init_1(key);
            { jret0 = abCrypt.decrypt_1(outputStream.toByteArray_0()); jfin0 = "r:"; throw ::jfinallyjump; }
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            if (jfinally0 != ::jfinallyjump) jthrown0 = jfinally0;
        }
            this.streamUtil.close_1(outputStream);
            this.streamUtil.close_1(inputStream);
        if (jthrown0 != null) throw jthrown0;
        if (jfin0 != null) {
            if (jfin0 == "r:") return jret0;
        }
    }
}


