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

::TouchButtonRecognizer <- class(::JObject) {
    static jclassname = "TouchButtonRecognizer";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    logUtil = null;
    rectangleCollisionUtil = null;
    upGameKeyEventHandler = null;
    downGameKeyEventHandler = null;
    lastPressedTouchButtonInput = null;
    currentlyPressedTouchButtonSingleton = null;
    releaseHelper = null;

    function initFields_TouchButtonRecognizer() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        this.upGameKeyEventHandler = ::UpGameKeyEventHandler.getInstance_0();
        this.downGameKeyEventHandler = ::DownGameKeyEventHandler.getInstance_0();
        this.lastPressedTouchButtonInput = ::BasicTouchInputFactory.getInstance_0().NONE;
        this.currentlyPressedTouchButtonSingleton = ::CurrentlyPressedTouchButtonSingleton.getInstance_0();
        this.releaseHelper = null;
    }
    

    function jinit_TouchButtonRecognizer_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchButtonRecognizer();
        if (::TouchScreenFactory.getInstance_0().isMultiTouch_0()) {
            this.releaseHelper = ::MultitouchReleaseHelper().jinit_MultitouchReleaseHelper_1(this);
        } else {
            this.releaseHelper = ::ReleaseHelper().jinit_ReleaseHelper_1(this);
        }
        return this;
    }
    

    function processRelease_2(touchButtonInput, deviceId) {
        this.releaseHelper.release_2(touchButtonInput, deviceId);
        local gameKeyEvent = touchButtonInput.getGameKeyEvent_0();
        this.upGameKeyEventHandler.fireEvent_1(gameKeyEvent);
        this.upGameKeyEventHandler.getInstanceForDevice_1(deviceId).fireEvent_1(gameKeyEvent);
        this.currentlyPressedTouchButtonSingleton.remove_1(touchButtonInput);
    }
    

    function releaseTouchButtonInput_3(x, y, deviceId) {
        local touchButtonInput = this.lastPressedTouchButtonInput;
        if (::jcall(this.currentlyPressedTouchButtonSingleton, "contains_1", touchButtonInput)) {
            this.lastPressedTouchButtonInput = ::BasicTouchInputFactory.getInstance_0().NONE;
            this.processRelease_2(touchButtonInput, deviceId);
            return true;
        } else {
            local list = ::TouchButtonFactory.getInstance_0().getList_0();
            local rectangle = null;
            local point = null;
            local touchButton = null;
            for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
                touchButton = list.objectArray[index];
                rectangle = touchButton.getRectangle_0();
                point = rectangle.getPoint_0();
                if (this.rectangleCollisionUtil.isInside_6(point.getX_0(), point.getY_0(), rectangle.getMaxX_0(), rectangle.getMaxY_0(), x, y)) {
                    touchButtonInput = touchButton.getTouchButtonInput_0();
                    this.processRelease_2(touchButtonInput, deviceId);
                    return true;
                }
            }
        }
        return false;
    }
    

    function pressTouchButtonInput_3(x, y, deviceId) {
        local list = ::TouchButtonFactory.getInstance_0().getList_0();
        local rectangle = null;
        local point = null;
        local touchButton = null;
        local touchButtonInput = null;
        local gameKeyEvent = null;
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            touchButton = list.objectArray[index];
            rectangle = touchButton.getRectangle_0();
            point = rectangle.getPoint_0();
            if (this.rectangleCollisionUtil.isInside_6(point.getX_0(), point.getY_0(), rectangle.getMaxX_0(), rectangle.getMaxY_0(), x, y)) {
                touchButtonInput = touchButton.getTouchButtonInput_0();
                if (!::jcall(this.currentlyPressedTouchButtonSingleton, "contains_1", touchButtonInput)) {
                    this.releaseHelper.release_2(touchButtonInput, deviceId);
                    this.lastPressedTouchButtonInput = touchButtonInput;
                    this.currentlyPressedTouchButtonSingleton.add_1(touchButtonInput);
                    gameKeyEvent = touchButtonInput.getGameKeyEvent_0();
                    this.downGameKeyEventHandler.fireEvent_1(gameKeyEvent);
                    this.downGameKeyEventHandler.getInstanceForDevice_1(deviceId).fireEvent_1(gameKeyEvent);
                }
                return true;
            }
        }
        return false;
    }
}


