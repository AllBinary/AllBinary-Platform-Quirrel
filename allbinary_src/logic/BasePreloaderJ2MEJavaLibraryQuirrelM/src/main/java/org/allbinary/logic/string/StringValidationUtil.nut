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

::StringValidationUtil <- class(::JObject) {
    static jclassname = "StringValidationUtil";
    static jpackage = "org.allbinary.logic.string";
    static jinterfaces = " ";
    static jclinitstate = [0, "StringValidationUtil"];
    stringUtil = null;
    tsUtil = null;

    function initFields_StringValidationUtil() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.tsUtil = ::TsUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::StringValidationUtil.jclinitstate[0] != 3) {
            ::jclinit(::StringValidationUtil);
            if (!("StringValidationUtil.instance" in ::jstatic)) {
                ::jstatic["StringValidationUtil.instance"] <- null;
                ::jstatic["StringValidationUtil.instance"] <- ::StringValidationUtil().jinit_StringValidationUtil_0();
            }
        }
        return ::jstatic["StringValidationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::StringValidationUtil.jclinitstate[0] != 3) ::jclinit(::StringValidationUtil);
        ::jstatic["StringValidationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StringValidationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StringValidationUtil.staticGet_instance();
    }
    

    function jinit_StringValidationUtil_0() {
        if (::StringValidationUtil.jclinitstate[0] != 3) ::jclinit(::StringValidationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StringValidationUtil();
        return this;
    }
    

    function containsSpaces_1(value) {
        if ((::jcall(value, "indexOf_1", ' ') >= 0)) {
            return true;
        }
        return false;
    }
    

    function isNumber_1(value) {
        local numberOfDecimalPoints = 0;
        for (local index = 0; (index < ::jcall(value, "length_0")); index++) {
            local digit = ::jcall(value, "charAt_1", index);
            if ((!this.isNumberFromChar_1(digit) && (digit != '.'))) {
                return false;
            }
            if ((digit == '.')) {
                numberOfDecimalPoints += (numberOfDecimalPoints != 2147483647 ? 1 : -4294967295);
                if ((numberOfDecimalPoints > 1)) {
                    return false;
                }
            }
        }
        return true;
    }
    

    function isNumberFromChar_1(digit) {
        if (((((((((((digit != '0') && (digit != '1')) && (digit != '2')) && (digit != '3')) && (digit != '4')) && (digit != '5')) && (digit != '6')) && (digit != '7')) && (digit != '8')) && (digit != '9'))) {
            return false;
        }
        return true;
    }
    

    function isValidRequired_3(value, min, max) {
        if (((::jcall(value, "length_0") < min) || (::jcall(value, "length_0") > max))) {
            return false;
        }
        return true;
    }
    

    function isValidRequiredNumber_3(value, min, max) {
        if (((this.isEmpty_1(value) || (::jcall(value, "length_0") < min)) || (::jcall(value, "length_0") > max))) {
            return false;
        }
        if (!this.isNumber_1(value)) {
            return false;
        }
        return true;
    }
    

    function isValidNotRequired_3(value, min, max) {
        if ((::jcall(value, "length_0") > 0)) {
            if (((::jcall(value, "length_0") < min) || (::jcall(value, "length_0") > max))) {
                return false;
            }
        }
        return true;
    }
    

    function isValidNotRequiredNumber_3(value, min, max) {
        if ((::jcall(value, "length_0") > 0)) {
            if ((((::jcall(this.tsUtil, "compareTo_2", value, this.stringUtil.NULL_STRING) == 0) || (::jcall(value, "length_0") < min)) || (::jcall(value, "length_0") > max))) {
                return false;
            }
            if (!this.isNumber_1(value)) {
                return false;
            }
        }
        return true;
    }
    

    function isEmpty_1(string) {
        if (((::jcall(this.tsUtil, "compareTo_2", string, this.stringUtil.NULL_STRING) != 0) && (::jcall(this.tsUtil, "compareTo_2", string, this.stringUtil.EMPTY_STRING) != 0))) {
            return false;
        } else {
            return true;
        }
    }
}


