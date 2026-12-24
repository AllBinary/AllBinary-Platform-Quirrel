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

::RollRightOrientationInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "RollRightOrientationInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.gyro.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "RollRightOrientationInputToGameKeyEventAction"];

    function initFields_RollRightOrientationInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (::RollRightOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) {
            ::jclinit(::RollRightOrientationInputToGameKeyEventAction);
            if (!("RollRightOrientationInputToGameKeyEventAction.instance" in ::jstatic)) {
                ::jstatic["RollRightOrientationInputToGameKeyEventAction.instance"] <- null;
                ::jstatic["RollRightOrientationInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["RollRightOrientationInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        if (::RollRightOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::RollRightOrientationInputToGameKeyEventAction);
        ::jstatic["RollRightOrientationInputToGameKeyEventAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RollRightOrientationInputToGameKeyEventAction, ["instance"]);
    }
    

    function getInstance_0() {
        if (::RollRightOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::RollRightOrientationInputToGameKeyEventAction);
        if ((::RollRightOrientationInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::RollRightOrientationInputToGameKeyEventAction.staticSet_instance(::RollRightOrientationInputToGameKeyEventAction().jinit_RollRightOrientationInputToGameKeyEventAction_0());
        }
        return ::RollRightOrientationInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_RollRightOrientationInputToGameKeyEventAction_0() {
        if (::RollRightOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::RollRightOrientationInputToGameKeyEventAction);
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Roll Right Action", ::OrientationMotionGestureFactory.getInstance_0().ROLL_RIGHT, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_RollRightOrientationInputToGameKeyEventAction();
        return this;
    }
}


