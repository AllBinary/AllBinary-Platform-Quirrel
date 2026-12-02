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
// package org.allbinary.game.score.displayable

::HighScoreTextBox <- class(::CustomTextBox) {
    static jclassname = "HighScoreTextBox";
    static jpackage = "org.allbinary.game.score.displayable";
    static jinterfaces = " ";
    virtualKeyboardEventHandler = null;
    highScoreUtil = null;
    pleaseWait = null;
    paintable = null;
    submitted = false;

    function initFields_HighScoreTextBox() {
        this.virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
        ;
        this.pleaseWait = ::SimpleTextPaintable().jinit_SimpleTextPaintable_2(this.commonStrings.PLEASE_WAIT, ::BasicColorFactory.getInstance_0().WHITE);
        this.paintable = ::NullPaintable.getInstance_0();
        this.submitted = false;
    }
    

    function jinit_HighScoreTextBox_9(highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore, backgrounBasicColor, foregroundBasicColor) {
        ::CustomTextBox.jinit_CustomTextBox_8.call(this, cmdListener, "New High Score Enter Name:", name, 12, ::TextField.staticGet_ANY(), ::Font.getDefaultFont_0(), backgrounBasicColor, foregroundBasicColor);
        this.initFields_HighScoreTextBox();
        this.highScoreUtil = ::HighScoreUtil().jinit_HighScoreUtil_7(highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore);
        local operatingSystemInterface = ::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
        if (operatingSystemInterface.isOverScan_0()) {
            local username = ::InApplicationPurchaseFactory.getInstance_0().getUserName_0();
            this.getTextFieldItem_0().setString_1(username);
        }
        return this;
    }
    

    function initCommands_1(cmdListener) {
        this.removeAllCommands_0();
        ::PostGameCommandFactory.getInstance_0().addCommands_1(this);
        this.addCommand_1(::HighScoreUtil.staticGet_SUBMIT_TEXTBOX_COMMAND());
        this.setCommandListener_1(cmdListener);
    }
    

    function open_0() {
        this.virtualKeyboardEventHandler.open_0();
        this.paintable = ::NullPaintable.getInstance_0();
        ::CustomTextBox.open_0.call(this);
    }
    

    function close_0() {
        this.virtualKeyboardEventHandler.close_0();
        this.paintable = this.pleaseWait;
        this.repaintBehavior.onChangeRepaint_1(this);
        ::CustomTextBox.close_0.call(this);
        this.removeCommand_1(::HighScoreUtil.staticGet_SUBMIT_TEXTBOX_COMMAND());
        this.update_0();
        if (this.submitted) {
            this.highScoreUtil.saveHighScore_0();
        } else {
        }
        this.paintable = ::NullPaintable.getInstance_0();
        this.repaintBehavior.onChangeRepaint_1(this);
    }
    

    function update_0() {
        local name = this.getTextFieldItem_0().getString_0();
        this.highScoreUtil.update_1(name);
        ::CustomTextBox.update_0.call(this);
    }
    

    function paint_1(graphics) {
        ::CustomTextBox.paint_1.call(this, graphics);
        this.paintable.paint_1(graphics);
    }
    

    function saveHighScore_0() {
        this.highScoreUtil.saveHighScore_0();
    }
    

    function submit_0() {
        this.highScoreUtil.submit_1(this);
    }
}


