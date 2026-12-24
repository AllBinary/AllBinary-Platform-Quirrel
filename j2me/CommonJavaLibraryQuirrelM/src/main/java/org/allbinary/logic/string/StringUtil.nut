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
// package org.allbinary.logic.string

::StringUtil <- class(::JObject) {
    static jclassname = "StringUtil";
    static jpackage = "org.allbinary.logic.string";
    static jinterfaces = " ";
    static jclinitstate = [0, "StringUtil"];
    INIT_STRING = null;
    NULL_STRING = null;
    EMPTY_STRING = null;
    ONE_EMPTY_STRING_ARRAY = null;
    ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = null;
    stringArray = null;

    function initFields_StringUtil() {
        this.INIT_STRING = ::jnewstring("");
        this.NULL_STRING = "null";
        this.EMPTY_STRING = "";
        this.ONE_EMPTY_STRING_ARRAY = [this.EMPTY_STRING];
        this.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = ::jnewarray2(0, 0, null);
        this.stringArray = ::jnewarray(0, null);
    }
    function staticGet_instance() {
        if (::StringUtil.jclinitstate[0] != 3) {
            ::jclinit(::StringUtil);
            if (!("StringUtil.instance" in ::jstatic)) {
                ::jstatic["StringUtil.instance"] <- null;
                ::jstatic["StringUtil.instance"] <- ::StringUtil().jinit_StringUtil_0();
            }
        }
        return ::jstatic["StringUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::StringUtil.jclinitstate[0] != 3) ::jclinit(::StringUtil);
        ::jstatic["StringUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StringUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StringUtil.staticGet_instance();
    }
    

    function jinit_StringUtil_0() {
        if (::StringUtil.jclinitstate[0] != 3) ::jclinit(::StringUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StringUtil();
        return this;
    }
    

    function getNonNull_1(string) {
        return string;
    }
    

    function getArrayInstance_0() {
        return this.stringArray;
    }
    

    function count_2(string, aChar) {
        local count = 0;
        local size = ::jcall(string, "length_0");
        for (local index = 0; (index < size); index++) {
            if ((::jcall(string, "charAt_1", index) == aChar)) {
                count += (count != 2147483647 ? 1 : -4294967295);
            }
        }
        return count;
    }
    

    function toString_1(anyType) {
        if ((anyType != null)) {
            return ::jcall(anyType, "toString_0");
        } else {
            return this.NULL_STRING;
        }
    }
}


