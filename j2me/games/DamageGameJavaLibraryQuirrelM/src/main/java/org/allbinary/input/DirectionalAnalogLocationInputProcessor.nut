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
// package org.allbinary.input

::DirectionalAnalogLocationInputProcessor <- class(::AnalogLocationInputProcessor) {
    static jclassname = "DirectionalAnalogLocationInputProcessor";
    static jpackage = "org.allbinary.input";
    static jinterfaces = " GameKeyEventSourceInterface ";
    logUtil = null;
    inputProcessorArray = null;
    gameKeyFactory = null;
    leftGameKeyEvent = null;
    rightGameKeyEvent = null;
    upGameKeyEvent = null;
    downGameKeyEvent = null;
    leftTriggerGameKeyEvent = null;
    rightTriggerGameKeyEvent = null;

    function initFields_DirectionalAnalogLocationInputProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.gameKeyFactory = ::GameKeyFactory.getInstance_0();
        this.leftGameKeyEvent = ::GameKeyEvent.staticGet_NONE();
        this.rightGameKeyEvent = ::GameKeyEvent.staticGet_NONE();
        this.upGameKeyEvent = ::GameKeyEvent.staticGet_NONE();
        this.downGameKeyEvent = ::GameKeyEvent.staticGet_NONE();
        this.leftTriggerGameKeyEvent = ::GameKeyEvent.staticGet_NONE();
        this.rightTriggerGameKeyEvent = ::GameKeyEvent.staticGet_NONE();
    }
    

    function jinit_DirectionalAnalogLocationInputProcessor_1(inputProcessorArray) {
        ::AnalogLocationInputProcessor.jinit_AnalogLocationInputProcessor_0.call(this);
        this.initFields_DirectionalAnalogLocationInputProcessor();
        this.inputProcessorArray = inputProcessorArray;
        try {
            this.leftGameKeyEvent = ::GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.gameKeyFactory.LEFT);
            this.rightGameKeyEvent = ::GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.gameKeyFactory.RIGHT);
            this.upGameKeyEvent = ::GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.gameKeyFactory.UP);
            this.downGameKeyEvent = ::GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.gameKeyFactory.DOWN);
            this.leftTriggerGameKeyEvent = ::GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.gameKeyFactory.KEY_NUM0);
            this.rightTriggerGameKeyEvent = ::GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.gameKeyFactory.KEY_NUM5);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function process_2(allbinaryLayerManager, analogLocationInput) {
        try {
            local customGPoint = null;
            customGPoint = analogLocationInput.getCustomGPoint_0();
            local x = customGPoint.getX_0();
            local y = customGPoint.getY_0();
            local leftTrigger = analogLocationInput.getLeftTrigger_0();
            local rightTrigger = analogLocationInput.getRightTrigger_0();
            if ((x < 0)) {
                this.inputProcessorArray[this.leftGameKeyEvent.getKey_0()].processAnalog_3(allbinaryLayerManager, this.leftGameKeyEvent, x);
            } else if ((x > 0)) {
                this.inputProcessorArray[this.rightGameKeyEvent.getKey_0()].processAnalog_3(allbinaryLayerManager, this.rightGameKeyEvent, x);
            }
            if ((y < 0)) {
                this.inputProcessorArray[this.downGameKeyEvent.getKey_0()].processAnalog_3(allbinaryLayerManager, this.downGameKeyEvent, y);
            } else if ((y > 0)) {
                this.inputProcessorArray[this.upGameKeyEvent.getKey_0()].processAnalog_3(allbinaryLayerManager, this.upGameKeyEvent, y);
            }
            if ((leftTrigger > 0)) {
                this.inputProcessorArray[this.leftTriggerGameKeyEvent.getKey_0()].processAnalog_3(allbinaryLayerManager, this.leftTriggerGameKeyEvent, leftTrigger);
            }
            if ((rightTrigger > 0)) {
                this.inputProcessorArray[this.rightTriggerGameKeyEvent.getKey_0()].processAnalog_3(allbinaryLayerManager, this.rightTriggerGameKeyEvent, rightTrigger);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4("Unable to process analog input", this, commonStrings.PROCESS, e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getSourceId_0() {
        return 0;
    }
}


