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
// package org.allbinary.business.user.commerce.money

::Money <- class(::JObject) {
    static jclassname = "Money";
    static jpackage = "org.allbinary.business.user.commerce.money";
    static jinterfaces = " ";
    units = null;
    DEFAULT_CURRENCY = null;

    function initFields_Money() {
        ;
        this.DEFAULT_CURRENCY = "USD";
    }
    

    // jquirrel overload: Money
    function jinit_Money_1_jo1(money) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Money();
        this.units = money.getUnits_0();
        return this;
    }
    

    function jinit_Money_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Money();
        this.units = 0;
        return this;
    }
    

    // jquirrel overload: String
    function jinit_Money_1_jo2(usDollarStr) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Money();
        if (((usDollarStr != null) && ::StringValidationUtil.getInstance_0().isNumber_1(usDollarStr))) {
            this.units = this.convertUsdToUnits_1(usDollarStr);
        }
        return this;
    }
    

    // jquirrel overload: long
    function jinit_Money_1_jo3(units) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Money();
        this.units = units;
        return this;
    }

    // Quirrel: Java overloads of jinit_Money_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_Money_1(jarg0) {
        if (::jquirreloverload([jarg0], "Money")) return this.jinit_Money_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "String")) return this.jinit_Money_1_jo2(jarg0);
        return this.jinit_Money_1_jo3(jarg0);
    }
    

    function isValid_0() {
        if ((((this.units != null) && (::jcall(this.units, "longValue_0") > 0)) && (::jcall(this.units, "longValue_0") < ::Long.staticGet_MAX_VALUE()))) {
            return true;
        } else {
            return false;
        }
    }
    

    // jquirrel overload: Money
    function add_1_jo1(moreMoney) {
        this.add_1(::jcall(moreMoney, "toString_0"));
    }
    

    // jquirrel overload: String
    function add_1_jo2(usDollarStr) {
        this.units = (::jcall(this.units, "longValue_0") + this.convertUsdToUnits_1(usDollarStr));
    }

    // Quirrel: Java overloads of add_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function add_1(jarg0) {
        if (::jquirreloverload([jarg0], "Money")) return this.add_1_jo1(jarg0);
        return this.add_1_jo2(jarg0);
    }
    

    function subtract_1(usDollarStr) {
        this.units = (::jcall(this.units, "longValue_0") - this.convertUsdToUnits_1(usDollarStr));
    }
    

    // jquirrel overload: Float
    function multiply_1_jo1(multiplier) {
        this.units = ::jcall(::jtofloat(::jtofloat(::jtofloat(::jcall(this.units, "longValue_0")) * ::jcall(multiplier, "floatValue_0"))), "longValue_0");
    }
    

    // jquirrel overload: int
    function multiply_1_jo2(multiplier) {
        this.units = (::jcall(this.units, "longValue_0") * multiplier);
    }

    // Quirrel: Java overloads of multiply_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function multiply_1(jarg0) {
        if (::jquirreloverload([jarg0], "Float")) return this.multiply_1_jo1(jarg0);
        return this.multiply_1_jo2(jarg0);
    }
    

    function convertUnitsTo_1(currency) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        if ((::jcall(currency, "compareTo_1", this.DEFAULT_CURRENCY) == 0)) {
            local dollar = (::jcall(this.units, "longValue_0") / 100);
            local cents = (::jcall(this.units, "longValue_0") - ((dollar * 100)));
            stringBuffer.append_1(::jcall(dollar, "toString_0"));
            stringBuffer.append_1(::AbPathData.getInstance_0().EXTENSION_SEP);
            if ((cents < 10)) {
                stringBuffer.append_1(::CommonPhoneStrings.getInstance_0().ZERO);
            }
            stringBuffer.append_1(::jcall(cents, "toString_0"));
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function convertUsdToUnits_1(usDollarStr) {
        local localUnit = 0;
        local index = ::jcall(usDollarStr, "indexOf_1", ::AbPathData.getInstance_0().EXTENSION_SEP);
        local stringUtil = ::StringUtil.getInstance_0();
        local dollarStr = stringUtil.EMPTY_STRING;
        local centsStr = stringUtil.EMPTY_STRING;
        if ((index < 1)) {
            dollarStr = ::jnewstring(usDollarStr);
            centsStr = "00";
        } else {
            dollarStr = ::jnewstring(::jcall(usDollarStr, "substring_2", 0, index));
            centsStr = ::jnewstring(::jcall(usDollarStr, "substring_1", ::jint(index + 1)));
        }
        localUnit = ::jcall((::jcall(dollarStr, "longValue_0") * 100), "longValue_0");
        localUnit = (localUnit + ::jcall(centsStr, "longValue_0"));
        return localUnit;
    }
    

    function getUnits_0() {
        return ::jcall(this.units, "longValue_0");
    }
    

    function getUnitsLong_0() {
        return this.units;
    }
    

    function toString_0() {
        return ::jnewstring(this.convertUnitsTo_1(this.DEFAULT_CURRENCY));
    }
}


