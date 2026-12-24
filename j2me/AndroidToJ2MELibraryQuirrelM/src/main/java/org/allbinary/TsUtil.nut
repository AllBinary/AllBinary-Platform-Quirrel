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

//Android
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
    

    function getRecord_2(anyType, recordId) {
        local recordStore = anyType;
        local data = null;
        {
            data = ::jnewarray(recordStore.getRecordSize_1(recordId), 0);
            recordStore.getRecord_3(recordId, data, 0);
        }
        return ((data.len() < 1) ? ::NullUtil.getInstance_0().NULL_BYTE_ARRAY : data);
    }
    

    function compareTo_2(a, b) {
        return ::jcall(a, "compareTo_1", b);
    }
    

    function equalIgnoreCase_2(a, b) {
        return ::jcall(a, "equalsIgnoreCase_1", b);
    }
    

    function equalsNotstring_2(anyType, object2) {
        return ::jcall(anyType, "equals_1", object2);
    }
    

    function getClassClassLoader_1(anyType) {
        return ::jcall(::jgetclass(anyType), "getClassLoader_0");
    }
    

    function toNumberFromChar_1(value) {
        return ::jint(value);
    }
    

    function toNumber_1(value) {
        return value;
    }
    

    function getByteArray_1(string) {
        return ::jcall(string, "getBytes_0");
    }
    

    function isItemListener_1(owner) {
        if (::jinstanceof(owner, "Form")) {
            return true;
        } else {
            return false;
        }
    }
    

    function gc_0() {
        ::System.gc_0();
    }
}


