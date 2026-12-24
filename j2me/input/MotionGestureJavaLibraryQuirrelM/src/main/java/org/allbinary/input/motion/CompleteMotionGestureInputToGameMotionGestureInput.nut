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
// package org.allbinary.input.motion

::CompleteMotionGestureInputToGameMotionGestureInput <- class(::JObject) {
    static jclassname = "CompleteMotionGestureInputToGameMotionGestureInput";
    static jpackage = "org.allbinary.input.motion";
    static jinterfaces = " ";
    static jclinitstate = [0, "CompleteMotionGestureInputToGameMotionGestureInput"];
    logUtil = null;

    function initFields_CompleteMotionGestureInputToGameMotionGestureInput() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_CompleteMotionGestureInputToGameMotionGestureInput_0() {
        if (::CompleteMotionGestureInputToGameMotionGestureInput.jclinitstate[0] != 3) ::jclinit(::CompleteMotionGestureInputToGameMotionGestureInput);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CompleteMotionGestureInputToGameMotionGestureInput();
        return this;
    }
    function staticGet_instance() {
        if (::CompleteMotionGestureInputToGameMotionGestureInput.jclinitstate[0] != 3) {
            ::jclinit(::CompleteMotionGestureInputToGameMotionGestureInput);
            if (!("CompleteMotionGestureInputToGameMotionGestureInput.instance" in ::jstatic)) {
                ::jstatic["CompleteMotionGestureInputToGameMotionGestureInput.instance"] <- null;
                ::jstatic["CompleteMotionGestureInputToGameMotionGestureInput.instance"] <- ::CompleteMotionGestureInputToGameMotionGestureInput().jinit_CompleteMotionGestureInputToGameMotionGestureInput_0();
            }
        }
        return ::jstatic["CompleteMotionGestureInputToGameMotionGestureInput.instance"];
    }
    function staticSet_instance(value) {
        if (::CompleteMotionGestureInputToGameMotionGestureInput.jclinitstate[0] != 3) ::jclinit(::CompleteMotionGestureInputToGameMotionGestureInput);
        ::jstatic["CompleteMotionGestureInputToGameMotionGestureInput.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CompleteMotionGestureInputToGameMotionGestureInput, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CompleteMotionGestureInputToGameMotionGestureInput.staticGet_instance();
    }
    

    function init_0() {
        local commonStrings = ::CommonStrings.getInstance_0();
        try {
            ::PreLogUtil.put_3("Compound Motion Gestures", this, commonStrings.INIT);
            local motionGestureConfiguration = ::MotionGestureConfigurationFactory.getInstance_0();
            local touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
            local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            list.add_1(touchMotionGestureFactory.DIAGONAL_DOWN_LEFT);
            motionGestureConfiguration.addMotionGestureAction_2(list, ::DiagonalDownLeftTouchInputToGameKeyEventAction.getInstance_0());
            list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            list.add_1(touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT);
            motionGestureConfiguration.addMotionGestureAction_2(list, ::DiagonalDownRightTouchInputToGameKeyEventAction.getInstance_0());
            list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            list.add_1(touchMotionGestureFactory.DIAGONAL_UP_LEFT);
            motionGestureConfiguration.addMotionGestureAction_2(list, ::DiagonalUpLeftTouchInputToGameKeyEventAction.getInstance_0());
            list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            list.add_1(touchMotionGestureFactory.DIAGONAL_UP_RIGHT);
            motionGestureConfiguration.addMotionGestureAction_2(list, ::DiagonalUpRightTouchInputToGameKeyEventAction.getInstance_0());
            list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            list.add_1(touchMotionGestureFactory.LEFT);
            motionGestureConfiguration.addMotionGestureAction_2(list, ::LeftTouchInputToGameKeyEventAction.getInstance_0());
            list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            list.add_1(touchMotionGestureFactory.RIGHT);
            motionGestureConfiguration.addMotionGestureAction_2(list, ::RightTouchInputToGameKeyEventAction.getInstance_0());
            list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            list.add_1(touchMotionGestureFactory.DOWN);
            motionGestureConfiguration.addMotionGestureAction_2(list, ::DownTouchInputToGameKeyEventAction.getInstance_0());
            list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            list.add_1(touchMotionGestureFactory.UP);
            motionGestureConfiguration.addMotionGestureAction_2(list, ::UpTouchInputToGameKeyEventAction.getInstance_0());
            list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            list.add_1(touchMotionGestureFactory.RELEASED);
            motionGestureConfiguration.addMotionGestureAction_2(list, ::ReleaseTouchInputToGameKeyEventAction.getInstance_0());
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


