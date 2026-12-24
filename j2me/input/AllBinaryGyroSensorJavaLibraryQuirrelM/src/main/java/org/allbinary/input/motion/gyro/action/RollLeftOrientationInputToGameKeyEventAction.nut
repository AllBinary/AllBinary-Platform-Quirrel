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

::RollLeftOrientationInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "RollLeftOrientationInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.gyro.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "RollLeftOrientationInputToGameKeyEventAction"];

    function initFields_RollLeftOrientationInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (::RollLeftOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) {
            ::jclinit(::RollLeftOrientationInputToGameKeyEventAction);
            if (!("RollLeftOrientationInputToGameKeyEventAction.instance" in ::jstatic)) {
                ::jstatic["RollLeftOrientationInputToGameKeyEventAction.instance"] <- null;
                ::jstatic["RollLeftOrientationInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["RollLeftOrientationInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        if (::RollLeftOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::RollLeftOrientationInputToGameKeyEventAction);
        ::jstatic["RollLeftOrientationInputToGameKeyEventAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RollLeftOrientationInputToGameKeyEventAction, ["instance"]);
    }
    

    function getInstance_0() {
        if (::RollLeftOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::RollLeftOrientationInputToGameKeyEventAction);
        if ((::RollLeftOrientationInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::RollLeftOrientationInputToGameKeyEventAction.staticSet_instance(::RollLeftOrientationInputToGameKeyEventAction().jinit_RollLeftOrientationInputToGameKeyEventAction_0());
        }
        return ::RollLeftOrientationInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_RollLeftOrientationInputToGameKeyEventAction_0() {
        if (::RollLeftOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::RollLeftOrientationInputToGameKeyEventAction);
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Roll Left Action", ::OrientationMotionGestureFactory.getInstance_0().ROLL_LEFT, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_RollLeftOrientationInputToGameKeyEventAction();
        return this;
    }
}


