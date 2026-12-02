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

//In general allow scrolling of the menu and selection the center item
::CommandFormInputProcessor <- class(::BasicMenuInputProcessor) {
    static jclassname = "CommandFormInputProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    MOTION_GESTURE_SOURCE_ID = 0;
    CLICK_DELAY = 0;
    clickTimeHelper = null;
    DOUBLE_CLICK_DELAY = 0;
    doubleClickTimeHelper = null;
    isSingleKeyProcessing = false;
    form = null;
    hasPressed = false;
    PROCESS_COMMAND = null;
    NAME_LABEL = null;

    function initFields_CommandFormInputProcessor() {
        this.MOTION_GESTURE_SOURCE_ID = ::GameKeyEventFactory.getInstance_0().MOTION_GESTURE_SOURCE_ID;
        this.CLICK_DELAY = 150;
        this.clickTimeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(this.CLICK_DELAY);
        this.DOUBLE_CLICK_DELAY = 1200;
        this.doubleClickTimeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(this.DOUBLE_CLICK_DELAY);
        this.isSingleKeyProcessing = ::InputFeatureFactory.getInstance_0().isSingleKeyProcessing_0();
        ;
        this.hasPressed = false;
        this.PROCESS_COMMAND = "processCommand";
        this.NAME_LABEL = " ScrollSelectionForm: ";
    }
    

    function jinit_CommandFormInputProcessor_4(gameKeyEventList, playerInputId, gameCanvas, form) {
        ::BasicMenuInputProcessor.jinit_BasicMenuInputProcessor_3.call(this, gameKeyEventList, playerInputId, gameCanvas);
        this.initFields_CommandFormInputProcessor();
        this.form = form;
        return this;
    }
    

    function processInput_1(key) {
        if (((((key == ::Canvas.staticGet_LEFT()) || (key == ::Canvas.staticGet_RIGHT())) || (key == ::Canvas.staticGet_UP())) || (key == ::Canvas.staticGet_DOWN()))) {
            ::PrimaryPlayerQueueFactory.getInstance_0().add_1(::SelectSound.getInstance_0());
            this.form.processInputKey_1(key);
            return 1;
        } else if ((key == ::Canvas.staticGet_FIRE())) {
            ::PrimaryPlayerQueueFactory.getInstance_0().add_1(::SelectSound.getInstance_0());
            return this.processCommand_0();
        }
        return 0;
    }
    

    function processCommand_0() {
        local commandCurrentSelectionForm = this.form;
        local command = commandCurrentSelectionForm.getSelectedCommand_0();
        this.logUtil.putF_3(::jcall(command, "toString_0"), this, this.PROCESS_COMMAND);
        local features = ::Features.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        if (((::SWTUtil.staticGet_isSWT() && features.isFeature_1(openGLFeatureFactory.OPENGL)) && (command != ::GameCommandsFactory.getInstance_0().EXIT_COMMAND))) {
            ::CommandRunnable().jinit_CommandRunnable_2(this, command).run_0();
        } else {
            ::PrimaryThreadPool.getInstance_0().runTask_1(::CommandRunnable().jinit_CommandRunnable_2(this, command));
        }
        if ((command == ::GameCommandsFactory.getInstance_0().QUIT_COMMAND)) {
            return ::jint(-1);
        } else {
            return 1;
        }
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
                key = gameKeyEvent.getKey_0();
                if ((gameKeyEvent.getSourceId_0() != this.MOTION_GESTURE_SOURCE_ID)) {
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
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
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
        local touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        local motionGestureInput = motionGestureEvent.getMotionGesture_0();
        if ((motionGestureInput == touchMotionGestureFactory.RELEASED)) {
            local point = motionGestureEvent.getCurrentPoint_0();
            if (this.form.isInForm_1(point)) {
                local index = this.form.getSelectedIndexForPoint_1(point);
                if ((index != ::jint(-1))) {
                    ::PrimaryPlayerQueueFactory.getInstance_0().add_1(::SelectSound.getInstance_0());
                    if ((index == this.form.getSelectedIndex_0())) {
                        if (this.clickTimeHelper.isTimeTNT_0()) {
                            this.processCommand_0();
                        }
                    } else {
                        this.form.setSelectedIndex_1(index);
                    }
                } else {
                }
            }
            if (this.hasPressed) {
                if (!this.doubleClickTimeHelper.isTimeTNT_0()) {
                    this.logUtil.putF_3("Double Press", this, this.gameInputStrings.PROCESS_MOTION_INPUT);
                    this.processCommand_0();
                }
                this.doubleClickTimeHelper.delay = this.DOUBLE_CLICK_DELAY;
                this.doubleClickTimeHelper.setStartTimeTNT_0();
            }
            this.hasPressed = false;
        } else if ((motionGestureInput == touchMotionGestureFactory.PRESSED)) {
            this.doubleClickTimeHelper.delay = 0;
            this.hasPressed = true;
        }
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::BasicMenuInputProcessor.toString_0.call(this)).append_1(this.NAME_LABEL).append_1(::jcall(this.form, "toString_0")), "toString_0");
    }
}


