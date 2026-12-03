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

::LoadGameForm <- class(::CommandForm) {
    static jclassname = "LoadGameForm";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";
    meUtil = null;
    areChoices = false;

    function initFields_LoadGameForm() {
        this.meUtil = ::MIDPUtil.getInstance_0();
        this.areChoices = false;
    }
    

    function jinit_LoadGameForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor) {
        ::CommandForm.jinit_CommandForm_4.call(this, commandListener, title, backgrounBasicColor, foregroundBasicColor);
        this.initFields_LoadGameForm();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.update_0();
        this.initCommands_1(commandListener);
        return this;
    }
    

    function initCommands_1(cmdListener) {
        local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
        this.removeAllCommands_0();
        this.addCommand_1(gameCommandsFactory.LOAD_FILE);
        this.addCommand_1(gameCommandsFactory.DELETE_FILE);
        this.addCommand_1(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener_1(cmdListener);
    }
    

    function update_0() {
        local list = ::GamePersistanceSingleton.getInstance_0().getIds_0();
        this.deleteAll_0();
        if ((list.size_0() > 0)) {
            this.add_3(list, "Select A Saved Game", ::Choice.staticGet_EXCLUSIVE());
            this.areChoices = true;
        } else {
            this.meUtil.appendItem_2(this, ::StringItem().jinit_StringItem_3("No Saved Games", ::StringUtil.getInstance_0().EMPTY_STRING, ::LcduiItem.staticGet_PLAIN()));
            this.areChoices = false;
        }
        ::CommandForm.update_0.call(this);
    }
    

    function add_3(list, name, option) {
        local choiceGroup = this.getChoiceGroup_3(list, name, option);
        if ((list.size_0() > 0)) {
            choiceGroup.setSelectedIndex_2(0, true);
        }
        this.meUtil.appendItem_2(this, choiceGroup);
    }
    

    function getChoiceGroup_3(list, name, option) {
        local METHOD_NAME = "getChoiceGroup";
        local ADDING_CHOICE = "Adding Choice: ";
        local choiceGroup = ::ChoiceGroup().jinit_ChoiceGroup_4(name, option, ::StringUtil.getInstance_0().getArrayInstance_0(), ::NullImage.staticGet_NULL_IMAGE_ARRAY());
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            local anyType = list.objectArray[index];
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(ADDING_CHOICE).append_1(::jcall(anyType, "toString_0")), "toString_0"), this, METHOD_NAME);
            choiceGroup.append_2(::jcall(anyType, "toString_0"), ::NullImage.staticGet_NULL_IMAGE());
        }
        return choiceGroup;
    }
    

    function getSelectedId_0() {
        if (this.areChoices) {
            local choiceGroup = this.get_1(0);
            return choiceGroup.getSelectedIndex_0();
        } else {
            return ::jint(-1);
        }
    }
    

    function getSelectedText_0() {
        if (this.areChoices) {
            local choiceGroup = this.get_1(0);
            local value = ::jcall(::Integer.valueOf_1(choiceGroup.getString_1(choiceGroup.getSelectedIndex_0())), "intValue_0");
            return value;
        } else {
            return ::jint(-1);
        }
    }
}


