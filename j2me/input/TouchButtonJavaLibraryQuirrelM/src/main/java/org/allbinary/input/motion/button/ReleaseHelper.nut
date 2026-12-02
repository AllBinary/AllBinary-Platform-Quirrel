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

::ReleaseHelper <- class(::JObject) {
    static jclassname = "ReleaseHelper";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    touchButtonRecognizer = null;

    function initFields_ReleaseHelper() {
        ;
    }
    

    function jinit_ReleaseHelper_1(touchButtonRecognizer) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ReleaseHelper();
        this.touchButtonRecognizer = touchButtonRecognizer;
        return this;
    }
    

    function release_2(touchButtonInput, deviceId) {
        local nextTouchButtonInput = null;
        local gameKeyEvent = null;
        for (local index = ::jint(this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.size_0() - 1); (index >= 0); index--) {
            nextTouchButtonInput = this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.get_1(index);
            gameKeyEvent = nextTouchButtonInput.getGameKeyEvent_0();
            this.touchButtonRecognizer.upGameKeyEventHandler.fireEvent_1(gameKeyEvent);
            this.touchButtonRecognizer.upGameKeyEventHandler.getInstanceForDevice_1(deviceId).fireEvent_1(gameKeyEvent);
            this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.removeAt_1(index);
        }
    }
}


