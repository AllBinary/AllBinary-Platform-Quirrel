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
// package org.allbinary.input.motion.gesture

::TouchMotionGestureFactory <- class(::JObject) {
    static jclassname = "TouchMotionGestureFactory";
    static jpackage = "org.allbinary.input.motion.gesture";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchMotionGestureFactory"];
    LEFT = null;
    RIGHT = null;
    UP = null;
    DOWN = null;
    PRESSED = null;
    RELEASED = null;
    DIAGONAL_DOWN_RIGHT = null;
    DIAGONAL_DOWN_LEFT = null;
    DIAGONAL_UP_RIGHT = null;
    DIAGONAL_UP_LEFT = null;
    SCROLL_UP = null;
    SCROLL_DOWN = null;
    NO_MOTION = null;
    LAST_MOTION = null;

    function initFields_TouchMotionGestureFactory() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::TouchMotionGestureFactory.jclinitstate[0] != 3) {
            ::jclinit(::TouchMotionGestureFactory);
            if (!("TouchMotionGestureFactory.instance" in ::jstatic)) {
                ::jstatic["TouchMotionGestureFactory.instance"] <- null;
                ::jstatic["TouchMotionGestureFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["TouchMotionGestureFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchMotionGestureFactory.jclinitstate[0] != 3) ::jclinit(::TouchMotionGestureFactory);
        ::jstatic["TouchMotionGestureFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchMotionGestureFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::TouchMotionGestureFactory.jclinitstate[0] != 3) ::jclinit(::TouchMotionGestureFactory);
        if ((::TouchMotionGestureFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::TouchMotionGestureFactory.staticSet_instance(::TouchMotionGestureFactory().jinit_TouchMotionGestureFactory_0());
        }
        return ::TouchMotionGestureFactory.staticGet_instance();
    }
    

    function jinit_TouchMotionGestureFactory_0() {
        if (::TouchMotionGestureFactory.jclinitstate[0] != 3) ::jclinit(::TouchMotionGestureFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchMotionGestureFactory();
        local MAX = ::InputFactory.getInstance_0().MAX;
        this.LEFT = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 3), "Left Touch");
        this.RIGHT = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 4), "Right Touch");
        this.UP = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 5), "Up Touch");
        this.DOWN = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 6), "Down Touch");
        this.PRESSED = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 7), "Screen Press");
        this.RELEASED = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 8), "Released");
        this.DIAGONAL_DOWN_RIGHT = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 9), "Diagonal Dn R");
        this.DIAGONAL_DOWN_LEFT = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 10), "Diagonal Dn L");
        this.DIAGONAL_UP_RIGHT = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 11), "Diagonal Up R");
        this.DIAGONAL_UP_LEFT = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 12), "Diagonal Up L");
        this.SCROLL_UP = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 13), "Scroll Up");
        this.SCROLL_DOWN = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 14), "Scroll Down");
        this.NO_MOTION = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 2), "No Motion");
        this.LAST_MOTION = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 19), "Last Motion");
        return this;
    }
}


