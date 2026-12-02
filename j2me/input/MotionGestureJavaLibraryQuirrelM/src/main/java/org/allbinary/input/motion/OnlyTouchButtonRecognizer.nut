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

::OnlyTouchButtonRecognizer <- class(::MotionRecognizer) {
    static jclassname = "OnlyTouchButtonRecognizer";
    static jpackage = "org.allbinary.input.motion";
    static jinterfaces = " ";
    touchButtonRecognizer = null;
    touchButtonProcessing = false;

    function initFields_OnlyTouchButtonRecognizer() {
        ;
        this.touchButtonProcessing = false;
    }
    

    function jinit_OnlyTouchButtonRecognizer_0() {
        ::MotionRecognizer.jinit_MotionRecognizer_0.call(this);
        this.initFields_OnlyTouchButtonRecognizer();
        this.touchButtonRecognizer = ::TouchButtonRecognizer().jinit_TouchButtonRecognizer_0();
        return this;
    }
    

    function processStartMotionEvent_4(x, y, deviceId, modifiers) {
        if (this.touchButtonRecognizer.pressTouchButtonInput_3(x, y, deviceId)) {
            this.touchButtonProcessing = true;
        }
    }
    

    function processEndMotionEvent_4(x, y, deviceId, modifiers) {
        if (this.touchButtonProcessing) {
            this.touchButtonProcessing = false;
        }
        if (this.touchButtonRecognizer.releaseTouchButtonInput_3(x, y, deviceId)) {
            return;
        }
    }
    

    function processDraggedMotionEvent_4(x, y, deviceId, modifiers) {
        if (this.touchButtonProcessing) {
            this.touchButtonRecognizer.pressTouchButtonInput_3(x, y, deviceId);
        }
    }
}


