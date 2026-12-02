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

::TouchButtonsPaintableComposite <- class(::ProcessPaintable) {
    static jclassname = "TouchButtonsPaintableComposite";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " CompleteMotionGestureInputEventListenerInterface ";
    logUtil = null;
    commonStrings = null;
    inputMappingInterface = null;
    touchButtonsPaintable = null;
    timeHelper = null;
    released = false;
    METHOD_NAME = null;
    RELEASE = null;
    FAST_REPEAT = null;
    IGNORE = null;

    function initFields_TouchButtonsPaintableComposite() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        this.timeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(250);
        this.released = true;
        this.METHOD_NAME = "onCompleteMotionGestureInputEvent";
        this.RELEASE = "Ignoring: MotionGestureInput Release";
        this.FAST_REPEAT = "Ignoring: MotionGestureInput Repeated To Quickly";
        this.IGNORE = "Ignoring: Until Released";
    }
    

    function jinit_TouchButtonsPaintableComposite_2(inputMappingInterface, basicColor) {
        ::ProcessPaintable.jinit_ProcessPaintable_0.call(this);
        this.initFields_TouchButtonsPaintableComposite();
        this.inputMappingInterface = inputMappingInterface;
        ::CompleteMotionGestureInputEventHandler.getInstance_0().addListenerInterface_1(this);
        this.touchButtonsPaintable = ::TouchButtonsMappingPaintable().jinit_TouchButtonsMappingPaintable_1(basicColor);
        return this;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onCompleteMotionGestureInputEvent_1(completeMotionGestureInputEvent) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "onCompleteMotionGestureInputEvent");
            local touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
            local gameKeyCompleteMotionGestureInputEvent = completeMotionGestureInputEvent;
            local gameKey = gameKeyCompleteMotionGestureInputEvent.getGameKey_0();
            local motionGestureInput = completeMotionGestureInputEvent.getMotionGestureInput_0();
            if ((motionGestureInput == touchMotionGestureFactory.RELEASED)) {
                this.logUtil.putF_3(this.RELEASE, this, this.METHOD_NAME);
                this.released = true;
                return;
            }
            if (((motionGestureInput == ::TouchMotionGestureFactory.getInstance_0().NO_MOTION) && !this.timeHelper.isTimeTNT_0())) {
                this.logUtil.putF_3(this.FAST_REPEAT, this, this.METHOD_NAME);
                return;
            }
            if (!this.released) {
                this.logUtil.putF_3(this.IGNORE, this, this.METHOD_NAME);
                return;
            }
            this.released = false;
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("GameKey: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", gameKey)).append_1(" MotionGestureInput: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", motionGestureInput)), "toString_0"), this, this.METHOD_NAME);
            this.inputMappingInterface.processInputMapping_2(gameKey, motionGestureInput);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.METHOD_NAME, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function process_0() {
        ::CompleteMotionGestureInputEventHandler.getInstance_0().removeListener_1(this);
    }
}


