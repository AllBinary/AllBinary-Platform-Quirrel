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
// package org.allbinary.input.motion.gyro.action

::LeftOrientationInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "LeftOrientationInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.gyro.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "LeftOrientationInputToGameKeyEventAction"];

    function initFields_LeftOrientationInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (::LeftOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) {
            ::jclinit(::LeftOrientationInputToGameKeyEventAction);
            if (!("LeftOrientationInputToGameKeyEventAction.instance" in ::jstatic)) {
                ::jstatic["LeftOrientationInputToGameKeyEventAction.instance"] <- null;
                ::jstatic["LeftOrientationInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["LeftOrientationInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        if (::LeftOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::LeftOrientationInputToGameKeyEventAction);
        ::jstatic["LeftOrientationInputToGameKeyEventAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LeftOrientationInputToGameKeyEventAction, ["instance"]);
    }
    

    function getInstance_0() {
        if (::LeftOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::LeftOrientationInputToGameKeyEventAction);
        if ((::LeftOrientationInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::LeftOrientationInputToGameKeyEventAction.staticSet_instance(::LeftOrientationInputToGameKeyEventAction().jinit_LeftOrientationInputToGameKeyEventAction_0());
        }
        return ::LeftOrientationInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_LeftOrientationInputToGameKeyEventAction_0() {
        if (::LeftOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::LeftOrientationInputToGameKeyEventAction);
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Left Action", ::OrientationMotionGestureFactory.getInstance_0().LEFT, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_LeftOrientationInputToGameKeyEventAction();
        return this;
    }
}


