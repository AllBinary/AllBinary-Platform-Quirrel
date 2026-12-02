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

::GameCommandCanvas <- class(::MyCanvas) {
    static jclassname = "GameCommandCanvas";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " MenuListener DisplayChangeEventListener UpdateMyFontInterface ";
    repaintProcessor = null;
    gameInputStrings = null;
    foregroundBasicColor = null;
    backgroundBasicColor = null;
    inputToGameKeyMapping = null;
    gameKeyFactory = null;
    gameKeyEventFactory = null;
    downGameKeyEventHandler = null;
    upGameKeyEventHandler = null;
    repaintBehavior = null;
    updateMyFontProcessor = null;
    myFontProcessor = null;
    foregroundColor = 0;
    backgroundColor = 0;
    menuInputProcessor = null;
    menuPaintable = null;
    menuForm = null;
    isSingleKeyRepeatableProcessing = false;
    fontHeight = 0;

    function initFields_GameCommandCanvas() {
        this.repaintProcessor = ::ScreenRepaintProcessorFactory.getInstance_0().create_1(this);
        this.gameInputStrings = ::GameInputStrings.getInstance_0();
        ;
        ;
        this.inputToGameKeyMapping = ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0();
        this.gameKeyFactory = ::GameKeyFactory.getInstance_0();
        this.gameKeyEventFactory = ::GameKeyEventFactory.getInstance_0();
        this.downGameKeyEventHandler = ::DownGameKeyEventHandler.getInstance_0();
        this.upGameKeyEventHandler = ::UpGameKeyEventHandler.getInstance_0();
        ;
        this.updateMyFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.myFontProcessor = this.updateMyFontProcessor;
        ;
        ;
        this.menuInputProcessor = ::NoMenuInputProcessor.getInstance_0();
        this.menuPaintable = ::NullPaintable.getInstance_0();
        this.menuForm = ::PaintableForm.getNullPaintableForm_0();
        this.isSingleKeyRepeatableProcessing = ::Features.getInstance_0().isFeature_1(::InputFeatureFactory.getInstance_0().SINGLE_KEY_REPEAT_PRESS);
        this.fontHeight = 0;
    }
    function staticGet_id() {
        if (!("GameCommandCanvas.id" in ::jstatic)) {
            ::jstatic["GameCommandCanvas.id"] <- 0;
            ::jstatic["GameCommandCanvas.id"] <- 0;
        }
        return ::jstatic["GameCommandCanvas.id"];
    }
    function staticSet_id(value) {
        ::jstatic["GameCommandCanvas.id"] <- value;
        return value;
    };
    

    function jinit_GameCommandCanvas_4(cmdListener, name, backgroundBasicColor, foregroundBasicColor) {
        ::MyCanvas.jinit_MyCanvas_2.call(this, name, ::CanvasStrings.getInstance_0().EMPTY_CHILD_NAME_LIST);
        this.initFields_GameCommandCanvas();
        this.repaintBehavior = ::RepaintBehavior.getInstance_0();
        this.foregroundBasicColor = foregroundBasicColor;
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundColor = ::jcall(this.foregroundBasicColor, "intValue_0");
        this.backgroundColor = ::jcall(this.backgroundBasicColor, "intValue_0");
        this.initCommands_1(cmdListener);
        if ((cmdListener != ::NullCommandListener.staticGet_NULL_COMMAND_LISTENER())) {
            try {
                this.initMenu_0();
                this.repaintProcessor.process_0();
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                throw ::RuntimeException().jinit_RuntimeException_0();
                } else {
                    throw jcaught0;
                }
            }
        }
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        try {
            local font = graphics.getFont_0();
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.START).append_1(this.canvasStrings.FD_WIDTH).appendint_1(::MyFontProcessor.defaultCharWidth_1(font)).append_1(this.canvasStrings.FD_HEIGHT).appendint_1(font.getHeight_0()), "toString_0"), this, this.canvasStrings.UPDATE_MEASUREMENT);
            this.fontHeight = font.getHeight_0();
            local rectangle = this.createRectangle_1(this.menuForm.size_0());
            this.menuForm.init_2(rectangle, ::FormTypeFactory.getInstance_0().VERTICAL_CENTER_FORM);
            this.update_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
            } else {
                throw jcaught1;
            }
        }
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onDisplayChangeEvent_1(displayChangeEvent) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.START).append_1(::jcall(::DisplayInfoSingleton.getInstance_0(), "toString_0")), "toString_0"), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT);
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function initCommands_1(cmdListener) {
        this.removeAllCommands_0();
        this.addCommand_1(::GameCommandsFactory.getInstance_0().CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener_1(cmdListener);
    }
    

    function initMenu_0() {
        local form = this.createForm_0();
        this.menuForm = form;
        if ((form != ::ScrollSelectionFormNoneFactory.getInstance_0())) {
            this.setMenuInputProcessor_1(::ImmediateCommandFormInputProcessor().jinit_ImmediateCommandFormInputProcessor_4(::BasicArrayListD().jinit_BasicArrayListD_0(), ::jint(-1), this, form));
            this.menuPaintable = ::FormPaintable().jinit_FormPaintable_1(form);
        }
        this.repaintBehavior.onChangeRepaint_1(this);
    }
    

    function createForm_0() {
        local items = ::CommandTextItemArrayFactory().jinit_CommandTextItemArrayFactory_1(::AllCommandsVisitor().jinit_AllCommandsVisitor_0()).getInstance_3(this.getCommandStack_0(), this.backgroundBasicColor, this.foregroundBasicColor);
        local rectangle = this.createRectangle_1(items.len());
        return ::CommandCurrentSelectionFormFactory.getInstance_8(::StringUtil.getInstance_0().EMPTY_STRING, items, rectangle, ::FormTypeFactory.getInstance_0().VERTICAL_CENTER_FORM, 15, false, this.backgroundBasicColor, this.foregroundBasicColor);
    }
    

    function createRectangle_1(size) {
        local height = ::jint(size * this.fontHeight);
        local startY = ::jint((::jint(::jint(this.displayInfo.getLastHeight_0() * 2) / 3)) - height);
        local pointFactory = ::PointFactory.getInstance_0();
        local rectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.createXY_2(30, startY), ::jint(this.displayInfo.getLastWidth_0() - 30), startY);
        return rectangle;
    }
    

    function open_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "open");
        ::BasicMotionGesturesHandler.getInstance_0().addListenerInterface_1(this.getMenuInputProcessor_0());
        ::GameKeyEventHandler.getInstance_0().addListener_1(this.getMenuInputProcessor_0());
        ::DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(this);
    }
    

    function close_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CLOSE);
        ::BasicMotionGesturesHandler.getInstance_0().removeListener_1(this.getMenuInputProcessor_0());
        ::GameKeyEventHandler.getInstance_0().removeListener_1(this.getMenuInputProcessor_0());
        ::DisplayChangeEventHandler.getInstance_0().removeListener_1(this);
    }
    

    function update_0() {
        this.repaintProcessor.process_0();
    }
    

    function getSourceId_0() {
        return ::GameCommandCanvas.staticGet_id();
    }
    

    function keyPressed_1(keyCode) {
        this.keyPressedByDevice_2(keyCode, 0);
    }
    

    function keyReleased_1(keyCode) {
        this.keyReleasedByDevice_2(keyCode, 0);
    }
    

    function keyRepeated_1(keyCode) {
        this.keyRepeatedByDevice_2(keyCode, 0);
    }
    

    function keyPressedByDevice_2(keyCode, deviceId) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonSeps.getInstance_0().SPACE).appendint_1(keyCode), "toString_0"), this, this.gameInputStrings.KEY_PRESSED);
        this.addGameKeyEvent_3(keyCode, 0, false);
    }
    

    function keyReleasedByDevice_2(keyCode, deviceId) {
        this.removeGameKeyEvent_3(keyCode, deviceId, false);
    }
    

    function keyRepeatedByDevice_2(keyCode, deviceId) {
        if (this.isSingleKeyRepeatableProcessing) {
            this.addGameKeyEvent_3(keyCode, deviceId, true);
        }
    }
    

    function addGameKeyEvent_3(keyCode, deviceId, repeated) {
        try {
            local gameKey = this.inputToGameKeyMapping.getInstanceForCanvas_2(this, keyCode);
            if ((gameKey != this.gameKeyFactory.NONE)) {
                local gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput_2(this, gameKey);
                this.downGameKeyEventHandler.fireEvent_1(gameKeyEvent);
                this.downGameKeyEventHandler.getInstanceForDevice_1(deviceId).fireEvent_1(gameKeyEvent);
            } else {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.gameInputStrings.NO_KEY).appendint_1(keyCode), "toString_0"), this, this.gameInputStrings.ADD_KEY_EVENT);
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function removeGameKeyEvent_3(keyCode, deviceId, repeated) {
        try {
            local gameKey = this.inputToGameKeyMapping.getInstanceForCanvas_2(this, keyCode);
            if ((gameKey != this.gameKeyFactory.NONE)) {
                local gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput_2(this, gameKey);
                this.upGameKeyEventHandler.fireEvent_1(gameKeyEvent);
                this.upGameKeyEventHandler.getInstanceForDevice_1(deviceId).fireEvent_1(gameKeyEvent);
            } else {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.gameInputStrings.NO_KEY).appendint_1(keyCode), "toString_0"), this, this.gameInputStrings.REMOVE_KEY_EVENT);
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4("Key Event Error", this, this.gameInputStrings.REMOVE_KEY_EVENT, e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        this.menuPaintable.paint_1(graphics);
        this.repaintBehavior.repaint_1(this);
    }
    

    function setMenuInputProcessor_1(menuInputProcessor) {
        this.menuInputProcessor = menuInputProcessor;
    }
    

    function getMenuInputProcessor_0() {
        return this.menuInputProcessor;
    }
}


