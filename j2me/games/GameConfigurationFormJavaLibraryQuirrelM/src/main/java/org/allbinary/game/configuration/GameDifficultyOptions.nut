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

::GameDifficultyOptions <- class(::CommandForm) {
    static jclassname = "GameDifficultyOptions";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";
    meUtil = null;
    list = null;

    function initFields_GameDifficultyOptions() {
        this.meUtil = ::MIDPUtil.getInstance_0();
        ;
    }
    

    function jinit_GameDifficultyOptions_5(commandListener, title, list, backgrounBasicColor, foregroundBasicColor) {
        ::CommandForm.jinit_CommandForm_4.call(this, commandListener, title, backgrounBasicColor, foregroundBasicColor);
        this.initFields_GameDifficultyOptions();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.list = list;
        this.update_0();
        this.initCommands_1(commandListener);
        local gameDifficultyFactory = ::GameDifficultyFactory.getInstance_0();
        this.setSelectedId_1(gameDifficultyFactory.getLevel_0());
        return this;
    }
    

    function open_0() {
        ::CommandForm.open_0.call(this);
    }
    

    function close_0() {
        ::CommandForm.close_0.call(this);
        this.save_0();
    }
    

    function save_0() {
        local gameDifficultyFactory = ::GameDifficultyFactory.getInstance_0();
        gameDifficultyFactory.setLevel_1(this.getSelectedId_0());
    }
    

    function initCommands_1(cmdListener) {
        local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
        this.removeAllCommands_0();
        this.addCommand_1(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener_1(cmdListener);
    }
    

    function update_0() {
        this.deleteAll_0();
        this.add_3(this.list, "Difficulty", ::Choice.staticGet_EXCLUSIVE());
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
        local METHOD_NAME = "addChoiceGroup";
        local NAME = "Adding Choice: ";
        local choiceGroup = ::ChoiceGroup().jinit_ChoiceGroup_4(name, option, ::StringUtil.getInstance_0().getArrayInstance_0(), ::NullImage.staticGet_NULL_IMAGE_ARRAY());
        local size = list.size_0();
        local anyType = null;
        for (local index = 0; (index < size); index++) {
            anyType = list.objectArray[index];
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(NAME).append_1(::jcall(anyType, "toString_0")), "toString_0"), this, METHOD_NAME);
            choiceGroup.append_2(::jcall(anyType, "toString_0"), ::NullImage.staticGet_NULL_IMAGE());
        }
        return choiceGroup;
    }
    

    function setSelectedId_1(id) {
        local choiceGroup = this.get_1(0);
        choiceGroup.setSelectedIndex_2(id, true);
    }
    

    function getSelectedId_0() {
        local choiceGroup = this.get_1(0);
        return choiceGroup.getSelectedIndex_0();
    }
    

    function getSelectedText_0() {
        local choiceGroup = this.get_1(0);
        local value = ::jcall(::Integer.valueOf_1(choiceGroup.getString_1(choiceGroup.getSelectedIndex_0())), "intValue_0");
        return value;
    }
}


