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

::InGameOptionsForm <- class(::CommandForm) {
    static jclassname = "InGameOptionsForm";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "InGameOptionsForm"];

    function initFields_InGameOptionsForm() {
    }
    function staticGet_DISPLAY() {
        if (::InGameOptionsForm.jclinitstate[0] != 3) {
            ::jclinit(::InGameOptionsForm);
            if (!("InGameOptionsForm.DISPLAY" in ::jstatic)) {
                ::jstatic["InGameOptionsForm.DISPLAY"] <- null;
                ::jstatic["InGameOptionsForm.DISPLAY"] <- ::Command().jinit_Command_4("Options In Game", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
            }
        }
        return ::jstatic["InGameOptionsForm.DISPLAY"];
    }
    function staticSet_DISPLAY(value) {
        if (::InGameOptionsForm.jclinitstate[0] != 3) ::jclinit(::InGameOptionsForm);
        ::jstatic["InGameOptionsForm.DISPLAY"] <- value;
        return value;
    };
    function staticGet_SAVE() {
        if (::InGameOptionsForm.jclinitstate[0] != 3) {
            ::jclinit(::InGameOptionsForm);
            if (!("InGameOptionsForm.SAVE" in ::jstatic)) {
                ::jstatic["InGameOptionsForm.SAVE"] <- null;
                ::jstatic["InGameOptionsForm.SAVE"] <- ::Command().jinit_Command_4("Save", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
            }
        }
        return ::jstatic["InGameOptionsForm.SAVE"];
    }
    function staticSet_SAVE(value) {
        if (::InGameOptionsForm.jclinitstate[0] != 3) ::jclinit(::InGameOptionsForm);
        ::jstatic["InGameOptionsForm.SAVE"] <- value;
        return value;
    };
    function staticGet_DEFAULT() {
        if (::InGameOptionsForm.jclinitstate[0] != 3) {
            ::jclinit(::InGameOptionsForm);
            if (!("InGameOptionsForm.DEFAULT" in ::jstatic)) {
                ::jstatic["InGameOptionsForm.DEFAULT"] <- null;
                ::jstatic["InGameOptionsForm.DEFAULT"] <- ::Command().jinit_Command_4("Default", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
            }
        }
        return ::jstatic["InGameOptionsForm.DEFAULT"];
    }
    function staticSet_DEFAULT(value) {
        if (::InGameOptionsForm.jclinitstate[0] != 3) ::jclinit(::InGameOptionsForm);
        ::jstatic["InGameOptionsForm.DEFAULT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InGameOptionsForm, ["DISPLAY", "SAVE", "DEFAULT"]);
    }
    

    function jinit_InGameOptionsForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor) {
        if (::InGameOptionsForm.jclinitstate[0] != 3) ::jclinit(::InGameOptionsForm);
        ::CommandForm.jinit_CommandForm_4.call(this, commandListener, title, backgrounBasicColor, foregroundBasicColor);
        this.initFields_InGameOptionsForm();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        local gameFeatureFormUtil = ::GameFeatureFormUtil.getInstance_0();
        gameFeatureFormUtil.addChoiceGroup_3(this, ::InGameFeatureChoiceGroups.getExclusiveInstance_0().get_0(), ::Choice.staticGet_EXCLUSIVE());
        gameFeatureFormUtil.addChoiceGroup_3(this, ::InGameFeatureChoiceGroups.getMultipleInstance_0().get_0(), ::Choice.staticGet_MULTIPLE());
        this.initCommands_1(commandListener);
        return this;
    }
    

    function initCommands_1(cmdListener) {
        this.removeAllCommands_0();
        this.addCommand_1(::GameCommandsFactory.getInstance_0().CLOSE_AND_SHOW_GAME_CANVAS);
        this.addCommand_1(::InGameOptionsForm.staticGet_DEFAULT());
        this.setCommandListener_1(cmdListener);
    }
}


