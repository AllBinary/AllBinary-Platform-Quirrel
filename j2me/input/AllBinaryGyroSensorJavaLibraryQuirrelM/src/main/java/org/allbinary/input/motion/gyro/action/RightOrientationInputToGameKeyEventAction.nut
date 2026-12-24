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

::RightOrientationInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "RightOrientationInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.gyro.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "RightOrientationInputToGameKeyEventAction"];

    function initFields_RightOrientationInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (::RightOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) {
            ::jclinit(::RightOrientationInputToGameKeyEventAction);
            if (!("RightOrientationInputToGameKeyEventAction.instance" in ::jstatic)) {
                ::jstatic["RightOrientationInputToGameKeyEventAction.instance"] <- null;
                ::jstatic["RightOrientationInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["RightOrientationInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        if (::RightOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::RightOrientationInputToGameKeyEventAction);
        ::jstatic["RightOrientationInputToGameKeyEventAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RightOrientationInputToGameKeyEventAction, ["instance"]);
    }
    

    function getInstance_0() {
        if (::RightOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::RightOrientationInputToGameKeyEventAction);
        if ((::RightOrientationInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::RightOrientationInputToGameKeyEventAction.staticSet_instance(::RightOrientationInputToGameKeyEventAction().jinit_RightOrientationInputToGameKeyEventAction_0());
        }
        return ::RightOrientationInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_RightOrientationInputToGameKeyEventAction_0() {
        if (::RightOrientationInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::RightOrientationInputToGameKeyEventAction);
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Right Action", ::OrientationMotionGestureFactory.getInstance_0().RIGHT, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_RightOrientationInputToGameKeyEventAction();
        return this;
    }
}


