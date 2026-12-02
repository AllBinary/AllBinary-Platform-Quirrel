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

::ImmediateCommandFormInputProcessor <- class(::CommandFormInputProcessor) {
    static jclassname = "ImmediateCommandFormInputProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    timeHelper = null;
    gameCommandCanvas = null;

    function initFields_ImmediateCommandFormInputProcessor() {
        this.timeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(25);
        ;
    }
    

    function jinit_ImmediateCommandFormInputProcessor_4(gameKeyEventList, playerInputId, gameCommandCanvas, form) {
        ::CommandFormInputProcessor.jinit_CommandFormInputProcessor_4.call(this, gameKeyEventList, playerInputId, gameCommandCanvas, form);
        this.initFields_ImmediateCommandFormInputProcessor();
        this.gameCommandCanvas = gameCommandCanvas;
        return this;
    }
    

    function onPressGameKeyEvent_1(gameKeyEvent) {
        try {
            ::CommandFormInputProcessor.onPressGameKeyEvent_1.call(this, gameKeyEvent);
            if (this.timeHelper.isTimeTNT_0()) {
                this.processInputList_0();
                this.gameCommandCanvas.repaintBehavior.onChangeRepaint_1(this.getCanvas_0());
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ON_PRESS_GAME_KEY, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function onDownGameKeyEvent_1(gameKeyEvent) {
        try {
            ::CommandFormInputProcessor.onDownGameKeyEvent_1.call(this, gameKeyEvent);
            if (this.timeHelper.isTimeTNT_0()) {
                this.processInputList_0();
                this.gameCommandCanvas.repaintBehavior.onChangeRepaint_1(this.getCanvas_0());
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ON_DOWN_GAME_KEY, e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function onUpGameKeyEvent_1(gameKeyEvent) {
        try {
            ::CommandFormInputProcessor.onUpGameKeyEvent_1.call(this, gameKeyEvent);
            if (this.timeHelper.isTimeTNT_0()) {
                this.processInputList_0();
                this.gameCommandCanvas.repaintBehavior.onChangeRepaint_1(this.getCanvas_0());
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ON_UP_GAME_KEY, e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function onMotionGestureEvent_1(motionGestureEvent) {
        try {
            ::CommandFormInputProcessor.onMotionGestureEvent_1.call(this, motionGestureEvent);
            if (this.timeHelper.isTimeTNT_0()) {
                this.processInputList_0();
                this.gameCommandCanvas.repaintBehavior.onChangeRepaint_1(this.getCanvas_0());
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "onMotionGestureEvent", e);
            } else {
                throw jcaught3;
            }
        }
    }
}


