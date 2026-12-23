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
// package org.allbinary.graphics.canvas.transition.progress

::ProgressCanvas <- class(::RunnableCanvas) {
    static jclassname = "ProgressCanvas";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " PaintableInterface UpdateMyFontInterface ";
    hasPainted = false;
    backgroundBasicColor = null;
    GAUGE_PAINTABLE = null;
    maxValue = 0.0;
    gauge = null;
    TEXT = null;
    updateMyFontProcessor = null;
    myFontProcessor = null;
    allbinaryMidlet = null;
    value = 0.0;
    text = null;
    background = false;
    paintable = null;
    inProgress = false;
    IN_GAME_PROCESSOR = null;
    inGameProcessor = null;
    progressEndListener = null;
    backgroundLabel = null;
    START_BACKGROUND = null;
    ADD_PORTION = null;
    ADD_EARLY_PORTION = null;

    function initFields_ProgressCanvas() {
        ;
        ;
        this.GAUGE_PAINTABLE = ::ProgressPaintable().jinit_ProgressPaintable_1(this);
        this.maxValue = ::jtofloat(100.0);
        ;
        this.TEXT = this.commonStrings.LOADING;
        this.updateMyFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.allbinaryMidlet = ::AllBinaryMidlet.getNullInstance_0();
        ;
        this.text = this.TEXT;
        this.background = true;
        this.paintable = this.GAUGE_PAINTABLE;
        this.inProgress = false;
        this.IN_GAME_PROCESSOR = ::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1().jinit_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_0();
        this.inGameProcessor = ::Processor.getInstance_0();
        this.progressEndListener = ::ProgressEndListener.staticGet_instance();
        this.backgroundLabel = "Background AI Game Loading...";
        this.START_BACKGROUND = "startBackground";
        this.ADD_PORTION = "addPortion";
        this.ADD_EARLY_PORTION = "addEarlyPortion";
    }
    

    function jinit_ProgressCanvas_3(title, backgroundBasicColor, foregroundBasicColor) {
        ::RunnableCanvas.jinit_RunnableCanvas_3.call(this, ::NullCommandListener.staticGet_NULL_COMMAND_LISTENER(), ::CanvasStrings.getInstance_0().EMPTY_CHILD_NAME_LIST, false);
        this.initFields_ProgressCanvas();
        this.backgroundBasicColor = backgroundBasicColor;
        this.gauge = ::ABCustomGaugeItem().jinit_ABCustomGaugeItem_5(::StringUtil.getInstance_0().EMPTY_STRING, ::jd2i(this.maxValue), 0, backgroundBasicColor, foregroundBasicColor);
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.gauge.setHeight_1(::jint(font.getHeight_0() + 2));
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function init_1(gameMidlet) {
        this.allbinaryMidlet = gameMidlet;
    }
    

    function update_1(graphics) {
    }
    

    function initCommands_1(cmdListener) {
    }
    

    function getMaxValue_0() {
        return this.maxValue;
    }
    

    function start_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME);
        this.setBackground_1(true);
        this.gauge.setHeight_1(30);
        this.gauge.setLabel_1(this.commonStrings.PLEASE_WAIT);
        this.setText_1(this.TEXT);
        this.setValue_1(0);
        this.inGameProcessor = ::Processor.getInstance_0();
        this.paintable = this.GAUGE_PAINTABLE;
        this.inProgress = true;
    }
    

    function startBackground_1(background) {
        this.logUtil.putF_3(this.commonStrings.START, this, this.START_BACKGROUND);
        this.setBackground_1(background);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.gauge.setLabel_1(this.backgroundLabel);
        this.setText_1(this.TEXT);
        this.setValue_1(0);
        this.inGameProcessor = ::Processor.getInstance_0();
        this.paintable = this.GAUGE_PAINTABLE;
    }
    

    function endActual_0() {
        this.allbinaryMidlet.commandAction_2(::GameCommandsFactory.getInstance_0().SHOW_GAME_CANVAS, ::NullCanvas.staticGet_NULL_CANVAS());
        this.inProgress = false;
        this.inGame_0();
    }
    

    function inGame_0() {
        this.progressEndListener.onEndEvent_0();
        this.inGameProcessor = this.IN_GAME_PROCESSOR;
    }
    

    function end_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
        this.gauge.setValue_1(this.getMaxValue_0());
        this.endActual_0();
        this.paintable = ::NullPaintable.getInstance_0();
    }
    

    function endFromInitialLazyLoadingComplete_0() {
        this.progressEndListener.onEndEvent_0();
        this.gauge.setValue_1(this.getMaxValue_0());
        this.inGameProcessor = this.IN_GAME_PROCESSOR;
    }
    

    function isInGame_0() {
        if ((this.inGameProcessor == this.IN_GAME_PROCESSOR)) {
            return true;
        }
        return false;
    }
    

    function endIfPaintedSinceStart_0() {
    }
    

    function addEarlyPortion_3(value, text, index) {
        this.setText_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(text).append_1(::jcall(::SmallIntegerSingletonFactory.getInstance_0().getAt_1(index), "toString_0")), "toString_0"));
        this.gauge.setValue_1((this.gauge.getValue_0() + ::jtofloat(::jfdiv(this.getMaxValue_0(), (::jtofloat(value)).tofloat()))));
    }
    

    function addPortion_3(value, text, index) {
        this.setText_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(text).append_1(::jcall(::SmallIntegerSingletonFactory.getInstance_0().getAt_1(index), "toString_0")), "toString_0"));
        ::PreLogUtil.put_3(this.text, this, this.ADD_PORTION);
        this.gauge.setValue_1((this.gauge.getValue_0() + ::jtofloat(::jfdiv(this.getMaxValue_0(), (::jtofloat(value)).tofloat()))));
    }
    

    function addNormalPortion_2(value, text) {
        if ((this.text != text)) {
            ::PreLogUtil.put_3(text, this, this.ADD_PORTION);
        }
        this.setText_1(text);
        this.gauge.setValue_1((this.gauge.getValue_0() + ::jtofloat(::jfdiv(this.getMaxValue_0(), (::jtofloat(value)).tofloat()))));
    }
    

    function setValue_1(value) {
        this.value = ::jtofloat(value);
        this.gauge.setValue_1(::jtofloat(value));
    }
    

    function paint_1(graphics) {
        this.paintable.paint_1(graphics);
    }
    

    function paint2_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        graphics.setColor_1(::jcall(this.backgroundBasicColor, "intValue_0"));
        graphics.fillRect_4(0, 0, this.displayInfo.getLastWidth_0(), this.displayInfo.getLastHeight_0());
        this.gauge.paintXY_3(graphics, 0, 0);
        this.hasPainted = true;
    }
    

    function paintThreed_1(graphics) {
    }
    

    function getValue_0() {
        return this.value;
    }
    

    function setText_1(text) {
        this.text = text;
    }
    

    function getText_0() {
        return this.text;
    }
    

    function setBackground_1(background) {
        this.background = background;
    }
    

    function isBackground_0() {
        return this.background;
    }
}

::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 <- class(::Processor) {
    static jclassname = "ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " ";
    pathFindingThreadPool = null;

    function initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1() {
            ;
    }
        

        function jinit_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_0() {
            ::Processor.jinit_Processor_0.call(this);
            this.initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1();
            this.pathFindingThreadPool = ::PathFindingThreadPool.getInstance_0();
            return this;
        }
        

        function process_0() {
            this.pathFindingThreadPool.runAPriorityTask_0();
        }
}


