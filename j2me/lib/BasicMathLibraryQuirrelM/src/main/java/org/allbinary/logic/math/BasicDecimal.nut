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
// package org.allbinary.logic.math

::BasicDecimal <- class(::JObject) {
    static jclassname = "BasicDecimal";
    static jpackage = "org.allbinary.logic.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicDecimal"];
    units = 0;
    scaled = 0;
    factor = 0;
    factorValue = 0;

    function initFields_BasicDecimal() {
        ;
        ;
        this.factor = ::ScaleFactorFactory.getInstance_0().DEFAULT_SCALE_FACTOR;
        this.factorValue = ::ScaleFactorFactory.getInstance_0().DEFAULT_SCALE_VALUE;
    }
    function staticGet_ZERO_BIGDECIMAL() {
        if (::BasicDecimal.jclinitstate[0] != 3) {
            ::jclinit(::BasicDecimal);
            if (!("BasicDecimal.ZERO_BIGDECIMAL" in ::jstatic)) {
                ::jstatic["BasicDecimal.ZERO_BIGDECIMAL"] <- null;
                ::jstatic["BasicDecimal.ZERO_BIGDECIMAL"] <- ::BasicDecimal().jinit_BasicDecimal_1(0);
            }
        }
        return ::jstatic["BasicDecimal.ZERO_BIGDECIMAL"];
    }
    function staticSet_ZERO_BIGDECIMAL(value) {
        if (::BasicDecimal.jclinitstate[0] != 3) ::jclinit(::BasicDecimal);
        ::jstatic["BasicDecimal.ZERO_BIGDECIMAL"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicDecimal, ["ZERO_BIGDECIMAL"]);
    }
    

    function createBigDecimal_1(bigDecimal) {
        if (::BasicDecimal.jclinitstate[0] != 3) ::jclinit(::BasicDecimal);
        return ::BasicDecimal().jinit_BasicDecimal_1(bigDecimal.getUnscaled_0());
    }
    

    function jinit_BasicDecimal_1(units) {
        if (::BasicDecimal.jclinitstate[0] != 3) ::jclinit(::BasicDecimal);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicDecimal();
        this.units = units;
        this.updateScaled_0();
        return this;
    }
    

    function setint_1(value) {
        this.units = value;
        this.updateScaled_0();
    }
    

    function setlong_1(value) {
        this.units = value;
        this.updateScaled_0();
    }
    

    function set_1(bigDecimal) {
        this.units = bigDecimal.getUnscaled_0();
        this.updateScaled_0();
    }
    

    function addint_1(value) {
        this.units = (this.units + value);
        this.updateScaled_0();
    }
    

    function addlong_1(value) {
        this.units = (this.units + value);
        this.updateScaled_0();
    }
    

    function add_1(bigDecimal) {
        this.units = (this.units + bigDecimal.getUnscaled_0());
        this.updateScaled_0();
    }
    

    function subtractint_1(value) {
        this.units = (this.units - value);
        this.updateScaled_0();
    }
    

    function subtractlong_1(value) {
        this.units = (this.units - value);
        this.updateScaled_0();
    }
    

    function subtract_1(bigDecimal) {
        this.units = (this.units - bigDecimal.getUnscaled_0());
        this.updateScaled_0();
    }
    

    function multiplyint_1(value) {
        this.units = (this.units * value);
        this.updateScaled_0();
    }
    

    function multiplylong_1(value) {
        this.units = (this.units * value);
        this.updateScaled_0();
    }
    

    function multiply_1(bigDecimal) {
        this.units = (this.units * bigDecimal.getUnscaled_0());
        this.updateScaled_0();
    }
    

    function divideint_1(value) {
        this.units = ::jldiv(this.units, value);
        this.updateScaled_0();
    }
    

    function dividelong_1(value) {
        this.units = ::jldiv(this.units, value);
        this.updateScaled_0();
    }
    

    function divide_1(bigDecimal) {
        this.units = ::jldiv(this.units, bigDecimal.getUnscaled_0());
        this.updateScaled_0();
    }
    

    function getUnscaled_0() {
        return this.units;
    }
    

    function updateScaled_0() {
        this.scaled = ::jint((::jldiv(this.units, this.factorValue)));
    }
    

    function getScaled_0() {
        return this.scaled;
    }
    

    function toString_0() {
        return ::Long.toString_1(this.units);
    }
    

    function getScaledFactor_0() {
        return this.factor;
    }
    

    function getScaledFactorValue_0() {
        return this.factorValue;
    }
}


