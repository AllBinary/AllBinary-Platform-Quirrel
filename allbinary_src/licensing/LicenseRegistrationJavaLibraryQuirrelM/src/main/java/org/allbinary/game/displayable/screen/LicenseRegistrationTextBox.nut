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
// package org.allbinary.game.displayable.screen

::LicenseRegistrationTextBox <- class(::CustomTextBox) {
    static jclassname = "LicenseRegistrationTextBox";
    static jpackage = "org.allbinary.game.displayable.screen";
    static jinterfaces = " ";
    static jclinitstate = [0, "LicenseRegistrationTextBox"];
    logUtil = null;
    pleaseWaitPaintable = null;
    paintable = null;

    function initFields_LicenseRegistrationTextBox() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.pleaseWaitPaintable = ::SimpleTextPaintable().jinit_SimpleTextPaintable_2(this.commonStrings.PLEASE_WAIT, ::BasicColorFactory.getInstance_0().WHITE);
        this.paintable = ::NullPaintable.getInstance_0();
    }
    function staticGet_DISPLAY_COMMAND() {
        if (::LicenseRegistrationTextBox.jclinitstate[0] != 3) {
            ::jclinit(::LicenseRegistrationTextBox);
            if (!("LicenseRegistrationTextBox.DISPLAY_COMMAND" in ::jstatic)) {
                ::jstatic["LicenseRegistrationTextBox.DISPLAY_COMMAND"] <- null;
                ::jstatic["LicenseRegistrationTextBox.DISPLAY_COMMAND"] <- ::Command().jinit_Command_4("Register", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 3);
            }
        }
        return ::jstatic["LicenseRegistrationTextBox.DISPLAY_COMMAND"];
    }
    function staticSet_DISPLAY_COMMAND(value) {
        if (::LicenseRegistrationTextBox.jclinitstate[0] != 3) ::jclinit(::LicenseRegistrationTextBox);
        ::jstatic["LicenseRegistrationTextBox.DISPLAY_COMMAND"] <- value;
        return value;
    };
    function staticGet_SUBMIT_COMMAND() {
        if (::LicenseRegistrationTextBox.jclinitstate[0] != 3) {
            ::jclinit(::LicenseRegistrationTextBox);
            if (!("LicenseRegistrationTextBox.SUBMIT_COMMAND" in ::jstatic)) {
                ::jstatic["LicenseRegistrationTextBox.SUBMIT_COMMAND"] <- null;
                ::jstatic["LicenseRegistrationTextBox.SUBMIT_COMMAND"] <- ::Command().jinit_Command_4("Submit", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 3);
            }
        }
        return ::jstatic["LicenseRegistrationTextBox.SUBMIT_COMMAND"];
    }
    function staticSet_SUBMIT_COMMAND(value) {
        if (::LicenseRegistrationTextBox.jclinitstate[0] != 3) ::jclinit(::LicenseRegistrationTextBox);
        ::jstatic["LicenseRegistrationTextBox.SUBMIT_COMMAND"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LicenseRegistrationTextBox, ["DISPLAY_COMMAND", "SUBMIT_COMMAND"]);
    }
    

    function jinit_LicenseRegistrationTextBox_3(cmdListener, backgrounBasicColor, foregroundBasicColor) {
        if (::LicenseRegistrationTextBox.jclinitstate[0] != 3) ::jclinit(::LicenseRegistrationTextBox);
        ::CustomTextBox.jinit_CustomTextBox_8.call(this, cmdListener, "Enter Registration Code:", ::StringUtil.getInstance_0().EMPTY_STRING, 60, ::TextField.staticGet_ANY(), ::Font.getDefaultFont_0(), backgrounBasicColor, foregroundBasicColor);
        this.initFields_LicenseRegistrationTextBox();
        return this;
    }
    

    function initCommands_1(cmdListener) {
        this.removeAllCommands_0();
        this.addCommand_1(::GameCommandsFactory.getInstance_0().CLOSE_AND_SHOW_GAME_CANVAS);
        this.addCommand_1(::GameCommandsFactory.getInstance_0().TOGGLE_KEYBOARD);
        this.addCommand_1(::LicenseRegistrationTextBox.staticGet_SUBMIT_COMMAND());
        this.setCommandListener_1(cmdListener);
    }
    

    function open_0() {
        try {
            local virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            virtualKeyboardEventHandler.fireEvent_1(virtualKeyboardEventHandler.SHOW_EVENT);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "open", e);
            } else {
                throw jcaught0;
            }
        }
        ::CustomTextBox.open_0.call(this);
        this.paintable = ::NullPaintable.getInstance_0();
        this.repaint_0();
    }
    

    function close_0() {
        try {
            local virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
            virtualKeyboardEventHandler.fireEvent_1(virtualKeyboardEventHandler.HIDE_EVENT);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "open", e);
            } else {
                throw jcaught1;
            }
        }
        this.paintable = this.pleaseWaitPaintable;
        this.repaint_0();
        ::CustomTextBox.close_0.call(this);
    }
    

    function paint_1(graphics) {
        ::CustomTextBox.paint_1.call(this, graphics);
        this.paintable.paint_1(graphics);
    }
    

    function submit_0() {
        local commandListener = this.getCustomCommandListener_0();
        commandListener.commandAction_2(::LicenseRegistrationTextBox.staticGet_SUBMIT_COMMAND(), this);
    }
}


