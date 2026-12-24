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
// package org.allbinary.game.configuration

::SaveGameForm <- class(::CommandForm) {
    static jclassname = "SaveGameForm";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "SaveGameForm"];
    meUtil = null;

    function initFields_SaveGameForm() {
        this.meUtil = ::MIDPUtil.getInstance_0();
    }
    function staticGet_FORM() {
        if (::SaveGameForm.jclinitstate[0] != 3) {
            ::jclinit(::SaveGameForm);
            if (!("SaveGameForm.FORM" in ::jstatic)) {
                ::jstatic["SaveGameForm.FORM"] <- null;
                ::jstatic["SaveGameForm.FORM"] <- ::CommandForm.getNullCommandForm_0();
            }
        }
        return ::jstatic["SaveGameForm.FORM"];
    }
    function staticSet_FORM(value) {
        if (::SaveGameForm.jclinitstate[0] != 3) ::jclinit(::SaveGameForm);
        ::jstatic["SaveGameForm.FORM"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SaveGameForm, ["FORM"]);
    }
    

    function createForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor) {
        if (::SaveGameForm.jclinitstate[0] != 3) ::jclinit(::SaveGameForm);
        ::SaveGameForm.staticSet_FORM(::SaveGameForm().jinit_SaveGameForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor));
        return ::SaveGameForm.staticGet_FORM();
    }
    

    function getInstance_0() {
        return ::SaveGameForm.staticGet_FORM();
    }
    

    function jinit_SaveGameForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor) {
        if (::SaveGameForm.jclinitstate[0] != 3) ::jclinit(::SaveGameForm);
        ::CommandForm.jinit_CommandForm_4.call(this, commandListener, title, backgrounBasicColor, foregroundBasicColor);
        this.initFields_SaveGameForm();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        local timeString = ::Long.toString_1(::ABSystemWrapper.getInstance_0().currentTimeMillis_0());
        this.meUtil.appendItem_2(this, ::TextField().jinit_TextField_4("Name: ", timeString, 30, ::TextField.staticGet_ANY()));
        this.initCommands_1(commandListener);
        return this;
    }
    

    function initCommands_1(cmdListener) {
        local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
        this.removeAllCommands_0();
        this.addCommand_1(gameCommandsFactory.SAVE);
        this.addCommand_1(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener_1(cmdListener);
    }
}


