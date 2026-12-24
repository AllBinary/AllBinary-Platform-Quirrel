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
// package org.allbinary.input.motion.touch.action

::ReleaseTouchInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "ReleaseTouchInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.touch.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "ReleaseTouchInputToGameKeyEventAction"];
    NONE = null;

    function initFields_ReleaseTouchInputToGameKeyEventAction() {
        this.NONE = ::GameKeyFactory.getInstance_0().NONE;
    }
    function staticGet_instance() {
        if (::ReleaseTouchInputToGameKeyEventAction.jclinitstate[0] != 3) {
            ::jclinit(::ReleaseTouchInputToGameKeyEventAction);
            if (!("ReleaseTouchInputToGameKeyEventAction.instance" in ::jstatic)) {
                ::jstatic["ReleaseTouchInputToGameKeyEventAction.instance"] <- null;
                ::jstatic["ReleaseTouchInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["ReleaseTouchInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        if (::ReleaseTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::ReleaseTouchInputToGameKeyEventAction);
        ::jstatic["ReleaseTouchInputToGameKeyEventAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ReleaseTouchInputToGameKeyEventAction, ["instance"]);
    }
    

    function getInstance_0() {
        if (::ReleaseTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::ReleaseTouchInputToGameKeyEventAction);
        if ((::ReleaseTouchInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::ReleaseTouchInputToGameKeyEventAction.staticSet_instance(::ReleaseTouchInputToGameKeyEventAction().jinit_ReleaseTouchInputToGameKeyEventAction_0());
        }
        return ::ReleaseTouchInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_ReleaseTouchInputToGameKeyEventAction_0() {
        if (::ReleaseTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::ReleaseTouchInputToGameKeyEventAction);
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Release Action", ::TouchMotionGestureFactory.getInstance_0().RELEASED, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_ReleaseTouchInputToGameKeyEventAction();
        try {
            this.setGameKey_1(this.NONE);
            this.setGameKeyEvent_1(::GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.NONE));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function update_0() {
    }
}


