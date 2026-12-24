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
// package org.allbinary.input.gyro

::OrientationMotionGestureFactory <- class(::JObject) {
    static jclassname = "OrientationMotionGestureFactory";
    static jpackage = "org.allbinary.input.gyro";
    static jinterfaces = " ";
    static jclinitstate = [0, "OrientationMotionGestureFactory"];
    LEFT = null;
    RIGHT = null;
    UP = null;
    DOWN = null;
    ROLL_LEFT = null;
    ROLL_RIGHT = null;

    function initFields_OrientationMotionGestureFactory() {
        ;
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::OrientationMotionGestureFactory.jclinitstate[0] != 3) {
            ::jclinit(::OrientationMotionGestureFactory);
            if (!("OrientationMotionGestureFactory.instance" in ::jstatic)) {
                ::jstatic["OrientationMotionGestureFactory.instance"] <- null;
                ::jstatic["OrientationMotionGestureFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["OrientationMotionGestureFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::OrientationMotionGestureFactory.jclinitstate[0] != 3) ::jclinit(::OrientationMotionGestureFactory);
        ::jstatic["OrientationMotionGestureFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OrientationMotionGestureFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::OrientationMotionGestureFactory.jclinitstate[0] != 3) ::jclinit(::OrientationMotionGestureFactory);
        if ((::OrientationMotionGestureFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::OrientationMotionGestureFactory.staticSet_instance(::OrientationMotionGestureFactory().jinit_OrientationMotionGestureFactory_0());
        }
        return ::OrientationMotionGestureFactory.staticGet_instance();
    }
    

    function jinit_OrientationMotionGestureFactory_0() {
        if (::OrientationMotionGestureFactory.jclinitstate[0] != 3) ::jclinit(::OrientationMotionGestureFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrientationMotionGestureFactory();
        local MAX = ::InputFactory.getInstance_0().MAX;
        this.LEFT = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 20), "Left Orient");
        this.RIGHT = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 21), "Right Orient");
        this.UP = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 22), "Up Orient");
        this.DOWN = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 23), "Down Orient");
        this.ROLL_LEFT = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 24), "Roll Left");
        this.ROLL_RIGHT = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 25), "Roll Right");
        return this;
    }
}


