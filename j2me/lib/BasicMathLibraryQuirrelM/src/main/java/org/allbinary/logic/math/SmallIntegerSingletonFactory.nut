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

::SmallIntegerSingletonFactory <- class(::JObject) {
    static jclassname = "SmallIntegerSingletonFactory";
    static jpackage = "org.allbinary.logic.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "SmallIntegerSingletonFactory"];
    NEGATIVE_MAX = 0;
    POSITIVE_MAX = 0;
    INTEGER_ARRAY = null;
    STRING_ARRAY = null;
    MIN = 0;
    lastMin = 0;
    lastNegativeMin = 0;

    function initFields_SmallIntegerSingletonFactory() {
        this.NEGATIVE_MAX = 500;
        this.POSITIVE_MAX = 0x2D1;
        this.INTEGER_ARRAY = ::jnewarray(::jint(this.NEGATIVE_MAX + this.POSITIVE_MAX), null);
        this.STRING_ARRAY = ::jnewarray(::jint(this.NEGATIVE_MAX + this.POSITIVE_MAX), null);
        this.MIN = 0;
        this.lastMin = 0;
        this.lastNegativeMin = 0;
    }
    function staticGet_instance() {
        if (::SmallIntegerSingletonFactory.jclinitstate[0] != 3) {
            ::jclinit(::SmallIntegerSingletonFactory);
            if (!("SmallIntegerSingletonFactory.instance" in ::jstatic)) {
                ::jstatic["SmallIntegerSingletonFactory.instance"] <- null;
                ::jstatic["SmallIntegerSingletonFactory.instance"] <- ::SmallIntegerSingletonFactory().jinit_SmallIntegerSingletonFactory_0();
            }
        }
        return ::jstatic["SmallIntegerSingletonFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::SmallIntegerSingletonFactory.jclinitstate[0] != 3) ::jclinit(::SmallIntegerSingletonFactory);
        ::jstatic["SmallIntegerSingletonFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SmallIntegerSingletonFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SmallIntegerSingletonFactory.staticGet_instance();
    }
    

    function getMin_0() {
        local minAllowed = this.getMinAllowed_0();
        if ((this.MIN <= minAllowed)) {
            if (::J2MEUtil.isJ2ME_0()) {
            } else if (::AndroidUtil.isAndroid_0()) {
                local logUtil = ::LogUtil.getInstance_0();
                logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Android InputFactory was initialized before GameMidlet: ").appendint_1(this.MIN), "toString_0"), this, "getMin");
                this.initWithRange_2(0x291, 6);
            } else {
                local logUtil = ::LogUtil.getInstance_0();
                logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ").appendint_1(this.MIN), "toString_0"), this, "getMin");
                this.initWithRange_2(0x2D0, 6);
            }
        }
        if ((this.MIN <= minAllowed)) {
            local logUtil = ::LogUtil.getInstance_0();
            logUtil.put_4("This means you loaded the InputFactory before determining the platform input size requirements.", this, "getMin", ::Exception().jinit_Exception_0());
        }
        return this.MIN;
    }
    

    function getMinAllowed_0() {
        if (::J2MEUtil.isJ2ME_0()) {
            return 0;
        } else {
            if (::AndroidUtil.isAndroid_0()) {
                return 0x101;
            } else {
                return 23;
            }
        }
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
        if (((this.lastMin < this.POSITIVE_MAX) || (this.lastNegativeMin < this.NEGATIVE_MAX))) {
            for (local index = ::jint(this.POSITIVE_MAX - 1); (index >= this.lastMin); index--) {
                this.INTEGER_ARRAY[::jint(index + this.NEGATIVE_MAX)] = index;
            }
            for (local index = ::jint(this.NEGATIVE_MAX - 1); (index >= this.lastNegativeMin); index--) {
                this.INTEGER_ARRAY[index] = ::jint(-index);
            }
            this.lastMin = this.POSITIVE_MAX;
            this.MIN = this.lastMin;
            this.lastNegativeMin = this.NEGATIVE_MAX;
        }
    }
    

    function jinit_SmallIntegerSingletonFactory_0() {
        if (::SmallIntegerSingletonFactory.jclinitstate[0] != 3) ::jclinit(::SmallIntegerSingletonFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SmallIntegerSingletonFactory();
        this.initWithRange_2(23, 0);
        return this;
    }
    

    function getAt_1(index) {
        return this.INTEGER_ARRAY[::jint(index + this.NEGATIVE_MAX)];
    }
    

    function getAtNoThrow_1(index) {
        if ((::jint(index + this.NEGATIVE_MAX) > ::jint(this.INTEGER_ARRAY.len() - 1))) {
            return this.INTEGER_ARRAY[::jint(::jint(-1) + this.NEGATIVE_MAX)];
        }
        return this.INTEGER_ARRAY[::jint(index + this.NEGATIVE_MAX)];
    }
    

    function createInstance_1(index) {
        local integer = this.getAt_1(index);
        if ((integer == null)) {
            integer = index;
        }
        return integer;
    }
    

    function getString_1(index) {
        local i = ::jint(index + this.NEGATIVE_MAX);
        if ((this.STRING_ARRAY[i] == null)) {
            this.STRING_ARRAY[i] = ::jcall(this.INTEGER_ARRAY[i], "toString_0");
        }
        return this.STRING_ARRAY[i];
    }
}


