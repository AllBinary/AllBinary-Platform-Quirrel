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

::TrackballMotionGestureFactory <- class(::JObject) {
    static jclassname = "TrackballMotionGestureFactory";
    static jpackage = "org.allbinary.input.motion.gesture";
    static jinterfaces = " ";
    static jclinitstate = [0, "TrackballMotionGestureFactory"];
    LEFT = null;
    RIGHT = null;
    UP = null;
    DOWN = null;

    function initFields_TrackballMotionGestureFactory() {
        ;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::TrackballMotionGestureFactory.jclinitstate[0] != 3) {
            ::jclinit(::TrackballMotionGestureFactory);
            if (!("TrackballMotionGestureFactory.instance" in ::jstatic)) {
                ::jstatic["TrackballMotionGestureFactory.instance"] <- null;
                ::jstatic["TrackballMotionGestureFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["TrackballMotionGestureFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TrackballMotionGestureFactory.jclinitstate[0] != 3) ::jclinit(::TrackballMotionGestureFactory);
        ::jstatic["TrackballMotionGestureFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TrackballMotionGestureFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::TrackballMotionGestureFactory.jclinitstate[0] != 3) ::jclinit(::TrackballMotionGestureFactory);
        if ((::TrackballMotionGestureFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::TrackballMotionGestureFactory.staticSet_instance(::TrackballMotionGestureFactory().jinit_TrackballMotionGestureFactory_0());
        }
        return ::TrackballMotionGestureFactory.staticGet_instance();
    }
    

    function jinit_TrackballMotionGestureFactory_0() {
        if (::TrackballMotionGestureFactory.jclinitstate[0] != 3) ::jclinit(::TrackballMotionGestureFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TrackballMotionGestureFactory();
        local MAX = ::InputFactory.getInstance_0().MAX;
        this.LEFT = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 26), "L Trackball");
        this.RIGHT = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 27), "R Trackball");
        this.UP = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 28), "Up Trackball");
        this.DOWN = ::MotionGestureInput().jinit_MotionGestureInput_2(::jint(MAX - 29), "D Trackball");
        return this;
    }
}


