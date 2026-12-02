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
// package org.allbinary.game.displayable.canvas

::PopupMenuInputProcessor <- class(::BasicMenuInputProcessor) {
    static jclassname = "PopupMenuInputProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    rectangleCollisionUtil = null;
    CLICK_DELAY = 0;
    clickTimeHelper = null;
    rectangle = null;

    function initFields_PopupMenuInputProcessor() {
        this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        this.CLICK_DELAY = 120;
        this.clickTimeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(this.CLICK_DELAY);
        ;
    }
    

    function jinit_PopupMenuInputProcessor_4(gameKeyEventList, playerInputId, gameCanvas, rectangle) {
        ::BasicMenuInputProcessor.jinit_BasicMenuInputProcessor_3.call(this, gameKeyEventList, playerInputId, gameCanvas);
        this.initFields_PopupMenuInputProcessor();
        this.rectangle = rectangle;
        return this;
    }
    

    function init_1(rectangle) {
        this.rectangle = rectangle;
    }
    

    function processInput_1(key) {
        if ((key == ::Canvas.staticGet_KEY_STAR())) {
            local gameCanvas = this.getCanvas_0();
            gameCanvas.toggleMenu_0();
            return 1;
        }
        return 0;
    }
    

    function processInputList_0() {
        try {
            local motionInputsIndex = this.processMotionInputs_0();
            local list = this.getGameKeyEventList_0();
            local size = list.size_0();
            local key = 0;
            local gameKeyEvent = null;
            for (local index = 0; (index < size); index++) {
                gameKeyEvent = list.objectArray[index];
                if ((gameKeyEvent != null)) {
                    key = gameKeyEvent.getKey_0();
                    if ((this.processInput_1(key) == 1)) {
                        break;
                    }
                }
            }
            this.clear_0();
            if (((size > 0) || (motionInputsIndex >= 0))) {
                return 1;
            } else {
                return ::jint(-1);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, ::GameInputStrings.getInstance_0().PROCESS_INPUT, e);
            return ::jint(-1);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function processMotionInputs_0() {
        local lastIndex = ::jint(this.motionGestureEventList.size_0() - 1);
        if ((lastIndex >= 0)) {
            local motionGestureEvent = this.motionGestureEventList.objectArray[lastIndex];
            this.processMotionInput_1(motionGestureEvent);
        }
        this.motionGestureEventList.clear_0();
        return lastIndex;
    }
    

    function processMotionInput_1(motionGestureEvent) {
        if ((motionGestureEvent == null)) {
            this.logUtil.putF_3("Exception: Bug", this, this.gameInputStrings.PROCESS_MOTION_INPUT);
            return;
        }
        local touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        local motionGestureInput = motionGestureEvent.getMotionGesture_0();
        if ((motionGestureInput == touchMotionGestureFactory.RELEASED)) {
            local point = motionGestureEvent.getCurrentPoint_0();
            local rectPoint = this.rectangle.getPoint_0();
            if (this.rectangleCollisionUtil.isInside_6(rectPoint.getX_0(), rectPoint.getY_0(), ::jint(this.rectangle.getMaxX_0() + 20), this.rectangle.getMaxY_0(), point.getX_0(), point.getY_0())) {
                if (this.clickTimeHelper.isTimeTNT_0()) {
                    local gameCanvas = this.getCanvas_0();
                    gameCanvas.toggleMenu_0();
                }
            }
        }
    }
}


