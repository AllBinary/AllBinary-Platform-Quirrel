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

::MultitouchReleaseHelper <- class(::ReleaseHelper) {
    static jclassname = "MultitouchReleaseHelper";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";

    function initFields_MultitouchReleaseHelper() {
    }
    

    function jinit_MultitouchReleaseHelper_1(touchButtonRecognizer) {
        ::ReleaseHelper.jinit_ReleaseHelper_1.call(this, touchButtonRecognizer);
        this.initFields_MultitouchReleaseHelper();
        return this;
    }
    

    function release_2(touchButtonInput, deviceId) {
        local cancelTouchButtonInput = ::CancelTouchButtonInputFactory.getInstance_0().getCancel_1(touchButtonInput);
        local nextTouchButtonInput = null;
        local gameKeyEvent = null;
        for (local index = ::jint(this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.size_0() - 1); (index >= 0); index--) {
            nextTouchButtonInput = this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.get_1(index);
            if ((cancelTouchButtonInput == nextTouchButtonInput)) {
                gameKeyEvent = nextTouchButtonInput.getGameKeyEvent_0();
                this.touchButtonRecognizer.upGameKeyEventHandler.fireEvent_1(gameKeyEvent);
                this.touchButtonRecognizer.upGameKeyEventHandler.getInstanceForDevice_1(deviceId).fireEvent_1(gameKeyEvent);
                this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.removeAt_1(index);
            }
        }
    }
}


