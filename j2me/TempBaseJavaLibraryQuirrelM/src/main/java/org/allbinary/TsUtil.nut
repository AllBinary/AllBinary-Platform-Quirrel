/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary

//TempBase
::TsUtil <- class(::JObject) {
    static jclassname = "TsUtil";
    static jpackage = "org.allbinary";
    static jinterfaces = " ";
    static jclinitstate = [0, "TsUtil"];

    function initFields_TsUtil() {
    }

    function jinit_TsUtil_0() {
        if (::TsUtil.jclinitstate[0] != 3) ::jclinit(::TsUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TsUtil();
        return this;
    }
    function staticGet_instance() {
        if (::TsUtil.jclinitstate[0] != 3) {
            ::jclinit(::TsUtil);
            if (!("TsUtil.instance" in ::jstatic)) {
                ::jstatic["TsUtil.instance"] <- null;
                ::jstatic["TsUtil.instance"] <- ::TsUtil().jinit_TsUtil_0();
            }
        }
        return ::jstatic["TsUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::TsUtil.jclinitstate[0] != 3) ::jclinit(::TsUtil);
        ::jstatic["TsUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TsUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TsUtil.staticGet_instance();
    }
    

    function longBitsToDouble_1(bits) {
        return ::Double.longBitsToDouble_1(bits);
    }
    

    function intBitsToFloat_1(bits) {
        return ::Float.intBitsToFloat_1(bits);
    }
    

    function hashCode_1(anyType) {
        return ::jcall(anyType, "hashCode_0");
    }
    

    function waitFor_2(any, timeoutMillis) {
        local anyType = any;
        anyType.wait_1(timeoutMillis);
    }
    

    function compareTo_2(a, b) {
        return ::jcall(a, "compareTo_1", b);
    }
}


