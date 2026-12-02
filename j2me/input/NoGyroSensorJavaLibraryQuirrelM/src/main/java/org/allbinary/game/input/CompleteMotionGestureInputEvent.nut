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
// package org.allbinary.game.input

::CompleteMotionGestureInputEvent <- class(::AllBinaryEventObject) {
    static jclassname = "CompleteMotionGestureInputEvent";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " CompleteMotionGestureInputInterface ";
    logUtil = null;
    name = null;
    motionGestureInput = null;

    function initFields_CompleteMotionGestureInputEvent() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.motionGestureInput = ::TouchMotionGestureFactory.getInstance_0().NO_MOTION;
    }
    

    function jinit_CompleteMotionGestureInputEvent_2(name, motionGestureInput) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, motionGestureInput);
        this.initFields_CompleteMotionGestureInputEvent();
        this.setName_1(name);
        try {
            this.setMotionGestureInput_1(motionGestureInput);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "InputToGameKeyEventAction", e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setMotionGestureInput_1(motionGestureInput) {
        this.motionGestureInput = motionGestureInput;
    }
    

    function getMotionGestureInput_0() {
        return this.motionGestureInput;
    }
}


