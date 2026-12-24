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
// package org.allbinary.logic.java.bool

::BooleanUtil <- class(::JObject) {
    static jclassname = "BooleanUtil";
    static jpackage = "org.allbinary.logic.java.bool";
    static jinterfaces = " ";
    static jclinitstate = [0, "BooleanUtil"];
    tsUtil = null;

    function initFields_BooleanUtil() {
        this.tsUtil = ::TsUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::BooleanUtil.jclinitstate[0] != 3) {
            ::jclinit(::BooleanUtil);
            if (!("BooleanUtil.instance" in ::jstatic)) {
                ::jstatic["BooleanUtil.instance"] <- null;
                ::jstatic["BooleanUtil.instance"] <- ::BooleanUtil().jinit_BooleanUtil_0();
            }
        }
        return ::jstatic["BooleanUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::BooleanUtil.jclinitstate[0] != 3) ::jclinit(::BooleanUtil);
        ::jstatic["BooleanUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BooleanUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BooleanUtil.staticGet_instance();
    }
    

    function jinit_BooleanUtil_0() {
        if (::BooleanUtil.jclinitstate[0] != 3) ::jclinit(::BooleanUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BooleanUtil();
        return this;
    }
    

    function getFromString_1(booleanString) {
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        local booleanFactory = ::BooleanFactory.getInstance_0();
        if (::jcall(stringValidationUtil, "isEmpty_1", booleanString)) {
            return false;
        }
        local booleanStringLowerCase = ::jcall(booleanString, "toLowerCase_0");
        if ((::jcall(this.tsUtil, "compareTo_2", booleanStringLowerCase, booleanFactory.TRUE_STRING) == 0)) {
            return true;
        } else if ((::jcall(this.tsUtil, "compareTo_2", booleanStringLowerCase, booleanFactory.FALSE_STRING) == 0)) {
            return false;
        } else {
            throw ::Exception().jinit_Exception_1("Invalid booleanString - Must be true or false");
        }
    }
    

    function isStringBoolean_1(booleanString) {
        local booleanFactory = ::BooleanFactory.getInstance_0();
        local booleanStringLowerCase = ::jcall(booleanString, "toLowerCase_0");
        if (((::jcall(booleanStringLowerCase, "compareTo_1", booleanFactory.TRUE_STRING) == 0) || (::jcall(booleanStringLowerCase, "compareTo_1", booleanFactory.FALSE_STRING) == 0))) {
            return true;
        }
        return false;
    }
    

    function toStringFromBooleanArray_1(booleanArray) {
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        local size = booleanArray.len();
        for (local index = 0; (index < size); index++) {
            stringMaker.appendboolean_1(booleanArray[index]);
        }
        return ::jcall(stringMaker, "toString_0");
    }
}


