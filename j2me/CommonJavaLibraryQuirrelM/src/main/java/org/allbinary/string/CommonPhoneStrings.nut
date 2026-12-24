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
// package org.allbinary.string

::CommonPhoneStrings <- class(::JObject) {
    static jclassname = "CommonPhoneStrings";
    static jpackage = "org.allbinary.string";
    static jinterfaces = " ";
    static jclinitstate = [0, "CommonPhoneStrings"];
    UP = null;
    DOWN = null;
    LEFT = null;
    RIGHT = null;
    ZERO = null;
    ONE = null;
    TWO = null;
    THREE = null;
    FOUR = null;
    FIVE = null;
    SIX = null;
    SEVEN = null;
    EIGHT = null;
    NINE = null;
    POUND = null;
    STAR = null;
    FIRE = null;

    function initFields_CommonPhoneStrings() {
        this.UP = "UP";
        this.DOWN = "DOWN";
        this.LEFT = "LEFT";
        this.RIGHT = "RIGHT";
        this.ZERO = "0";
        this.ONE = "1";
        this.TWO = "2";
        this.THREE = "3";
        this.FOUR = "4";
        this.FIVE = "5";
        this.SIX = "6";
        this.SEVEN = "7";
        this.EIGHT = "8";
        this.NINE = "9";
        this.POUND = "#";
        this.STAR = "*";
        this.FIRE = "FIRE";
    }

    function jinit_CommonPhoneStrings_0() {
        if (::CommonPhoneStrings.jclinitstate[0] != 3) ::jclinit(::CommonPhoneStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CommonPhoneStrings();
        return this;
    }
    function staticGet_instance() {
        if (::CommonPhoneStrings.jclinitstate[0] != 3) {
            ::jclinit(::CommonPhoneStrings);
            if (!("CommonPhoneStrings.instance" in ::jstatic)) {
                ::jstatic["CommonPhoneStrings.instance"] <- null;
                ::jstatic["CommonPhoneStrings.instance"] <- ::CommonPhoneStrings().jinit_CommonPhoneStrings_0();
            }
        }
        return ::jstatic["CommonPhoneStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::CommonPhoneStrings.jclinitstate[0] != 3) ::jclinit(::CommonPhoneStrings);
        ::jstatic["CommonPhoneStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CommonPhoneStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CommonPhoneStrings.staticGet_instance();
    }
}


