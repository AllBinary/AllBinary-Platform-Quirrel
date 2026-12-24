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

::GameInputMappingCanvas <- class(::GameCommandCanvas) {
    static jclassname = "GameInputMappingCanvas";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " InputMappingInterface ";
    static jclinitstate = [0, "GameInputMappingCanvas"];
    paintable = null;
    helpPaintable = null;
    colorFillPaintable = null;
    inputMapping = null;
    NONE = null;
    abeClientInformation = null;
    selectedGameKey = null;
    selectedInput = null;
    inputFactory = null;

    function initFields_GameInputMappingCanvas() {
        ;
        ;
        ;
        ;
        this.NONE = ::GameKeyFactory.getInstance_0().NONE;
        ;
        this.selectedGameKey = this.NONE;
        this.selectedInput = this.NONE;
        this.inputFactory = ::InputFactory.getInstance_0();
    }
    function staticGet_NAME() {
        if (!("GameInputMappingCanvas.NAME" in ::jstatic)) ::jstatic["GameInputMappingCanvas.NAME"] <- "GameInputMappingCanvas";
        return ::jstatic["GameInputMappingCanvas.NAME"];
    }
    function staticSet_NAME(value) {
        if (::GameInputMappingCanvas.jclinitstate[0] != 3) ::jclinit(::GameInputMappingCanvas);
        ::jstatic["GameInputMappingCanvas.NAME"] <- value;
        return value;
    };
    function staticGet_DISPLAY() {
        if (::GameInputMappingCanvas.jclinitstate[0] != 3) {
            ::jclinit(::GameInputMappingCanvas);
            if (!("GameInputMappingCanvas.DISPLAY" in ::jstatic)) {
                ::jstatic["GameInputMappingCanvas.DISPLAY"] <- null;
                ::jstatic["GameInputMappingCanvas.DISPLAY"] <- ::Command().jinit_Command_4("Controls", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 2);
            }
        }
        return ::jstatic["GameInputMappingCanvas.DISPLAY"];
    }
    function staticSet_DISPLAY(value) {
        if (::GameInputMappingCanvas.jclinitstate[0] != 3) ::jclinit(::GameInputMappingCanvas);
        ::jstatic["GameInputMappingCanvas.DISPLAY"] <- value;
        return value;
    };
    function staticGet_DEFAULT() {
        if (::GameInputMappingCanvas.jclinitstate[0] != 3) {
            ::jclinit(::GameInputMappingCanvas);
            if (!("GameInputMappingCanvas.DEFAULT" in ::jstatic)) {
                ::jstatic["GameInputMappingCanvas.DEFAULT"] <- null;
                ::jstatic["GameInputMappingCanvas.DEFAULT"] <- ::Command().jinit_Command_4("Default", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 2);
            }
        }
        return ::jstatic["GameInputMappingCanvas.DEFAULT"];
    }
    function staticSet_DEFAULT(value) {
        if (::GameInputMappingCanvas.jclinitstate[0] != 3) ::jclinit(::GameInputMappingCanvas);
        ::jstatic["GameInputMappingCanvas.DEFAULT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameInputMappingCanvas, ["NAME", "DISPLAY", "DEFAULT"]);
    }
    

    function jinit_GameInputMappingCanvas_4(abeClientInformation, commandListener, allBinaryGameLayerManager, helpPaintable) {
        if (::GameInputMappingCanvas.jclinitstate[0] != 3) ::jclinit(::GameInputMappingCanvas);
        ::GameCommandCanvas.jinit_GameCommandCanvas_4.call(this, commandListener, ::GameInputMappingCanvas.staticGet_NAME(), allBinaryGameLayerManager.getBackgroundBasicColor_0(), allBinaryGameLayerManager.getForegroundBasicColor_0());
        this.initFields_GameInputMappingCanvas();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        if ((helpPaintable == null)) {
            throw ::Exception().jinit_Exception_1("Help Paintable Exception");
        }
        this.abeClientInformation = abeClientInformation;
        this.helpPaintable = helpPaintable;
        this.inputMapping = ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0();
        this.paintable = ::ProcessPaintable().jinit_ProcessPaintable_0();
        this.colorFillPaintable = ::ColorFillPaintableFactory.getInstance_0().getInstance_2(allBinaryGameLayerManager.getBackgroundBasicColor_0(), false);
        return this;
    }
    

    function close_0() {
        ::GameCommandCanvas.close_0.call(this);
        this.paintable.process_0();
        this.selectedGameKey = this.NONE;
        this.selectedInput = this.NONE;
        this.update_0();
    }
    

    function initCommands_1(cmdListener) {
        this.removeAllCommands_0();
        this.addCommand_1(::GameCommandsFactory.getInstance_0().CLOSE_AND_SHOW_GAME_CANVAS);
        this.addCommand_1(::GameInputMappingCanvas.staticGet_DEFAULT());
        this.addCommand_1(::GameInputMappingInstructionsCanvas.staticGet_DISPLAY());
        this.setCommandListener_1(cmdListener);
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
        this.addGameKey_2(keyCode, false);
        ::GameCommandCanvas.keyPressedByDevice_2.call(this, keyCode, 0);
    }
    

    function addGameKey_2(keyCode, repeated) {
        try {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Raw Device Key Code: ").append_1(::Integer.toHexString_1(keyCode)), "toString_0"), this, this.gameInputStrings.ADD_KEY_EVENT);
            local gameKey = this.inputToGameKeyMapping.getInstanceForCanvas_2(this, keyCode);
            local input = this.inputFactory.getInstanceById_1(keyCode);
            this.processInputMapping_2(gameKey, input);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function processInputMapping_2(gameKey, input) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Start Passed GameKey: ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", gameKey));
        stringBuffer.append_1(" Input: ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", input));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.PROCESS);
        if ((this.selectedGameKey != this.NONE)) {
            this.gameActionCrud_2(gameKey, input);
        } else {
            this.setSelectedAction_1(gameKey);
        }
    }
    

    function setSelectedAction_1(gameKey) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Selected GameKey: ").append_1(::jcall(this.stringUtil, "toString_1", gameKey)), "toString_0"), this, "setSelectedAction");
        this.selectedGameKey = gameKey;
        this.selectedInput = this.NONE;
        this.helpPaintable.update_2(this.selectedGameKey, this.selectedInput);
        this.repaintBehavior.onChangeRepaint_1(this);
    }
    

    function gameActionCrud_2(gameKey, input) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Start GameKey: ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", this.selectedGameKey));
        stringBuffer.append_1(" Input: ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", this.selectedInput));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "gameActionCrud");
        if ((this.selectedInput == this.NONE)) {
            local list = this.inputMapping.getInputMapping_0().getMappedInput_1(this.selectedGameKey);
            local isInputAlreadyMappedToSelectedAction = ::jcall(list, "contains_1", input);
            if (isInputAlreadyMappedToSelectedAction) {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Already Mapped Input: ").append_1(::jcall(this.stringUtil, "toString_1", input)), "toString_0"), this, "gameActionCrud");
                this.selectedInput = input;
                this.helpPaintable.update_2(this.selectedGameKey, this.selectedInput);
                this.repaintBehavior.onChangeRepaint_1(this);
            } else {
                this.addNewMapping_2(gameKey, input);
            }
        } else if (this.inputMapping.isDelete_1(input)) {
            this.deleteCurrentMapping_0();
        } else {
            this.setSelectedAction_1(gameKey);
        }
    }
    

    function addNewMapping_2(gameKey, input) {
        local METHOD_NAME = "addNewMapping";
        this.logUtil.putF_3(this.commonStrings.START, this, METHOD_NAME);
        local isInputAlreadyMapped = this.inputMapping.getInputMapping_0().isMapped_1(input);
        if ((!isInputAlreadyMapped && !this.inputMapping.isSystemInput_1(input))) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Add Key Mapping : GameKey: ");
            stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", this.selectedGameKey));
            stringBuffer.append_1(" Input: ");
            stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", this.selectedInput));
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, METHOD_NAME);
            this.inputMapping.getInputMapping_0().add_2(this.selectedGameKey, input);
            this.selectedInput = input;
            this.update_0();
        } else {
            this.logUtil.putF_3("Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to", this, METHOD_NAME);
            this.setSelectedAction_1(gameKey);
        }
    }
    

    function deleteCurrentMapping_0() {
        local METHOD_NAME = "deleteCurrentMapping";
        local list = this.inputMapping.getInputMapping_0().getMappedInput_1(this.selectedGameKey);
        if ((list.size_0() > 1)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Start GameKey: ");
            stringBuffer.append_1("Remove Key Mapping: GameKey: ");
            stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", this.selectedGameKey));
            stringBuffer.append_1(" Input: ");
            stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", this.selectedInput));
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, METHOD_NAME);
            this.inputMapping.getInputMapping_0().remove_2(this.selectedGameKey, this.selectedInput);
            this.selectedInput = this.NONE;
            this.update_0();
        } else {
            this.logUtil.putF_3("Can't Remove Last Key Mapping", this, METHOD_NAME);
        }
    }
    

    function setDefault_0() {
        this.inputMapping.setDefault_1(this.abeClientInformation);
        this.helpPaintable.update_2(this.NONE, this.NONE);
        this.repaintBehavior.onChangeRepaint_1(this);
    }
    

    function update_0() {
        this.inputMapping.update_1(this.abeClientInformation);
        this.helpPaintable.update_2(this.selectedGameKey, this.selectedInput);
        this.repaintBehavior.onChangeRepaint_1(this);
    }
    

    function paint_1(graphics) {
        this.colorFillPaintable.paint_1(graphics);
        this.helpPaintable.paint_1(graphics);
        this.paintable.paint_1(graphics);
        ::GameCommandCanvas.paint_1.call(this, graphics);
    }
}


