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
// package org.allbinary.input.motion.button

::CurrentlyPressedTouchButtonSingletonDebug <- class(::CurrentlyPressedTouchButtonSingleton) {
    static jclassname = "CurrentlyPressedTouchButtonSingletonDebug";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "CurrentlyPressedTouchButtonSingletonDebug"];
    string = null;
    listString = null;
    appendText = null;
    PRESSED_AND_FIRED = null;
    PRESSED_AND_NOT_FIRED = null;
    ASSOCIATED_RELEASED_AND_FIRED = null;
    RELEASED_AND_FIRED = null;
    RELEASED_AND_FIRED_2 = null;
    RELEASED_AND_NOT_FIRED = null;

    function initFields_CurrentlyPressedTouchButtonSingletonDebug() {
        this.string = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.listString = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.appendText = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.PRESSED_AND_FIRED = "pressed & fired";
        this.PRESSED_AND_NOT_FIRED = "pressed in button but not fired";
        this.ASSOCIATED_RELEASED_AND_FIRED = "assoc. rel & fired";
        this.RELEASED_AND_FIRED = "rel & fired 1";
        this.RELEASED_AND_FIRED_2 = "rel & fired 2";
        this.RELEASED_AND_NOT_FIRED = "rel & not fired";
    }

    function jinit_CurrentlyPressedTouchButtonSingletonDebug_0() {
        if (::CurrentlyPressedTouchButtonSingletonDebug.jclinitstate[0] != 3) ::jclinit(::CurrentlyPressedTouchButtonSingletonDebug);
        ::CurrentlyPressedTouchButtonSingleton.jinit_CurrentlyPressedTouchButtonSingleton_0.call(this);
        this.initFields_CurrentlyPressedTouchButtonSingletonDebug();
        return this;
    }
    function staticGet_instanceC() {
        if (::CurrentlyPressedTouchButtonSingletonDebug.jclinitstate[0] != 3) {
            ::jclinit(::CurrentlyPressedTouchButtonSingletonDebug);
            if (!("CurrentlyPressedTouchButtonSingletonDebug.instanceC" in ::jstatic)) {
                ::jstatic["CurrentlyPressedTouchButtonSingletonDebug.instanceC"] <- null;
                ::jstatic["CurrentlyPressedTouchButtonSingletonDebug.instanceC"] <- ::CurrentlyPressedTouchButtonSingletonDebug().jinit_CurrentlyPressedTouchButtonSingletonDebug_0();
            }
        }
        return ::jstatic["CurrentlyPressedTouchButtonSingletonDebug.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::CurrentlyPressedTouchButtonSingletonDebug.jclinitstate[0] != 3) ::jclinit(::CurrentlyPressedTouchButtonSingletonDebug);
        ::jstatic["CurrentlyPressedTouchButtonSingletonDebug.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CurrentlyPressedTouchButtonSingletonDebug, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::CurrentlyPressedTouchButtonSingletonDebug.staticGet_instanceC();
    }
    

    function appendTouchButtonInput_2(append, touchButtonInput) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(touchButtonInput, "toString_0"));
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(append);
        this.appendText = ::jcall(stringBuffer, "toString_0");
        this.string = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.listString).append_1(this.appendText), "toString_0");
    }
    

    function append_1(append) {
        this.appendText = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.appendText).append_1(append), "toString_0");
        this.string = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.listString).append_1(this.appendText), "toString_0");
    }
    

    function clearLog_2(x, y) {
        this.appendText = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::GPoint.toStringStatic_3(x, y, 0)).append_1(::CommonSeps.getInstance_0().SPACE), "toString_0");
        this.string = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.listString).append_1(this.appendText), "toString_0");
    }
    

    function releaseAndNotFired_0() {
        this.append_1(this.RELEASED_AND_NOT_FIRED);
    }
    

    function releaseAndFired_1(touchButtonInput) {
        this.appendTouchButtonInput_2(this.RELEASED_AND_FIRED, touchButtonInput);
    }
    

    function releaseAndFired2_1(touchButtonInput) {
        this.appendTouchButtonInput_2(this.RELEASED_AND_FIRED_2, touchButtonInput);
    }
    

    function releaseAndFiredAssociated_1(touchButtonInput) {
        this.appendTouchButtonInput_2(this.ASSOCIATED_RELEASED_AND_FIRED, touchButtonInput);
    }
    

    function pressedAndFired_1(touchButtonInput) {
        this.appendTouchButtonInput_2(this.PRESSED_AND_FIRED, touchButtonInput);
    }
    

    function pressedAndNotFired_1(touchButtonInput) {
        this.appendTouchButtonInput_2(this.PRESSED_AND_NOT_FIRED, touchButtonInput);
    }
    

    function removeAt_1(index) {
        local touchButtonInput = ::CurrentlyPressedTouchButtonSingleton.removeAt_1.call(this, index);
        this.listString = ::jcall(this.list, "toString_0");
        this.string = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.listString).append_1(this.appendText), "toString_0");
        return touchButtonInput;
    }
    

    function remove_1(touchButtonInput) {
        local isRemoved = ::CurrentlyPressedTouchButtonSingleton.remove_1.call(this, touchButtonInput);
        this.listString = ::jcall(this.list, "toString_0");
        this.string = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.listString).append_1(this.appendText), "toString_0");
        return isRemoved;
    }
    

    function add_1(touchButtonInput) {
        ::CurrentlyPressedTouchButtonSingleton.add_1.call(this, touchButtonInput);
        this.listString = ::jcall(this.list, "toString_0");
        this.string = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.listString).append_1(this.appendText), "toString_0");
    }
    

    function toString_0() {
        return this.string;
    }
}


