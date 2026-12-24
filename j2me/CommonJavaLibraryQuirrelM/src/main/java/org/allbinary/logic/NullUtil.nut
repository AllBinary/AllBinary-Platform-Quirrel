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
// package org.allbinary.logic

//ActualPlatform
::NullUtil <- class(::JObject) {
    static jclassname = "NullUtil";
    static jpackage = "org.allbinary.logic";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullUtil"];
    NULL_OBJECT = null;
    NULL_CLASS = null;
    NULL_OBJECT_ARRAY = null;
    NULL_CHAR_ARRAY = null;
    NULL_BYTE_ARRAY = null;
    NULL_SHORT_ARRAY_ARRAY = null;
    NULL_INT_ARRAY = null;
    NULL_INT_ARRAY_ARRAY = null;
    NULL_INT_ARRAY_ARRAY_ARRAY = null;
    NULL_FLOAT_ARRAY = null;

    function initFields_NullUtil() {
        this.NULL_OBJECT = ::JObject().jinit_JObject_0();
        this.NULL_CLASS = ::jgetclass(this.NULL_OBJECT);
        this.NULL_OBJECT_ARRAY = ::jnewarray(0, null);
        this.NULL_CHAR_ARRAY = ::jnewarray(0, 0);
        this.NULL_BYTE_ARRAY = ::jnewarray(0, 0);
        this.NULL_SHORT_ARRAY_ARRAY = ::jnewarray2(0, 0, 0);
        this.NULL_INT_ARRAY = ::jnewarray(0, 0);
        this.NULL_INT_ARRAY_ARRAY = ::jnewarray2(0, 0, 0);
        this.NULL_INT_ARRAY_ARRAY_ARRAY = ::jnewarray3(0, 0, 0, 0);
        this.NULL_FLOAT_ARRAY = ::jnewarray(0, 0.0);
    }

    function jinit_NullUtil_0() {
        if (::NullUtil.jclinitstate[0] != 3) ::jclinit(::NullUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullUtil();
        return this;
    }
    function staticGet_instance() {
        if (::NullUtil.jclinitstate[0] != 3) {
            ::jclinit(::NullUtil);
            if (!("NullUtil.instance" in ::jstatic)) {
                ::jstatic["NullUtil.instance"] <- null;
                ::jstatic["NullUtil.instance"] <- ::NullUtil().jinit_NullUtil_0();
            }
        }
        return ::jstatic["NullUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::NullUtil.jclinitstate[0] != 3) ::jclinit(::NullUtil);
        ::jstatic["NullUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NullUtil.staticGet_instance();
    }
}


