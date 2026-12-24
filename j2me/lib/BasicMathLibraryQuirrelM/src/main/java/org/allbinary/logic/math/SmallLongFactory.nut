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

::SmallLongFactory <- class(::JObject) {
    static jclassname = "SmallLongFactory";
    static jpackage = "org.allbinary.logic.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "SmallLongFactory"];
    NEGATIVE_MAX = 0;
    POSITIVE_MAX = 0;
    INTEGER_ARRAY = null;
    STRING_ARRAY = null;
    MIN = 0;
    lastMin = 0;
    lastNegativeMin = 0;

    function initFields_SmallLongFactory() {
        this.NEGATIVE_MAX = 500;
        this.POSITIVE_MAX = 0x2D1;
        this.INTEGER_ARRAY = ::jnewarray(::jint(this.NEGATIVE_MAX + this.POSITIVE_MAX), null);
        this.STRING_ARRAY = ::jnewarray(::jint(this.NEGATIVE_MAX + this.POSITIVE_MAX), null);
        this.MIN = 0;
        this.lastMin = 0;
        this.lastNegativeMin = 0;
    }
    function staticGet_instance() {
        if (::SmallLongFactory.jclinitstate[0] != 3) {
            ::jclinit(::SmallLongFactory);
            if (!("SmallLongFactory.instance" in ::jstatic)) {
                ::jstatic["SmallLongFactory.instance"] <- null;
                ::jstatic["SmallLongFactory.instance"] <- ::SmallLongFactory().jinit_SmallLongFactory_0();
            }
        }
        return ::jstatic["SmallLongFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::SmallLongFactory.jclinitstate[0] != 3) ::jclinit(::SmallLongFactory);
        ::jstatic["SmallLongFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SmallLongFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SmallLongFactory.staticGet_instance();
    }
    

    function initWithRange_2(value, negativeValue) {
        for (local index = ::jint(value - 1); (index >= this.lastMin); index--) {
            this.INTEGER_ARRAY[::jint(index + this.NEGATIVE_MAX)] = index;
        }
        for (local index = ::jint(negativeValue - 1); (index >= this.lastNegativeMin); index--) {
            this.INTEGER_ARRAY[index] = ::jint(-index);
        }
        if ((this.lastMin < value)) {
            this.lastMin = value;
            this.MIN = value;
        }
        if ((this.lastNegativeMin < negativeValue)) {
            this.lastNegativeMin = negativeValue;
        }
    }
    

    function init_0() {
        if ((this.INTEGER_ARRAY[0] == null)) {
            if (((this.lastMin < this.POSITIVE_MAX) || (this.lastNegativeMin < this.NEGATIVE_MAX))) {
                for (local index = ::jint(this.POSITIVE_MAX - 1); (index >= this.lastMin); index--) {
                    this.INTEGER_ARRAY[::jint(index + this.NEGATIVE_MAX)] = index;
                }
                for (local index = ::jint(this.NEGATIVE_MAX - 1); (index >= this.lastNegativeMin); index--) {
                    this.INTEGER_ARRAY[index] = ::jint(-index);
                }
                this.lastMin = this.POSITIVE_MAX;
                this.lastNegativeMin = this.NEGATIVE_MAX;
            }
        }
    }
    

    function jinit_SmallLongFactory_0() {
        if (::SmallLongFactory.jclinitstate[0] != 3) ::jclinit(::SmallLongFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SmallLongFactory();
        return this;
    }
    

    function getInstanceNoThrow_1(index) {
        if (((index + this.NEGATIVE_MAX) > ::jint(this.INTEGER_ARRAY.len() - 1))) {
            return this.INTEGER_ARRAY[::jint(::jint(-1) + this.NEGATIVE_MAX)];
        }
        return this.INTEGER_ARRAY[::jint((::jint(index)) + this.NEGATIVE_MAX)];
    }
    

    function getString_1(index) {
        local i = ::jint(index + this.NEGATIVE_MAX);
        if ((this.STRING_ARRAY[i] == null)) {
            this.STRING_ARRAY[i] = ::jcall(this.INTEGER_ARRAY[i], "toString_0");
        }
        return this.STRING_ARRAY[i];
    }
}


