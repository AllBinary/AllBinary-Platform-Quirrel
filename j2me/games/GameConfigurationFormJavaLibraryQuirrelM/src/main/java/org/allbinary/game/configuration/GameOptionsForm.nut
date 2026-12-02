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

::GameOptionsForm <- class(::CommandForm) {
    static jclassname = "GameOptionsForm";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";
    meUtil = null;

    function initFields_GameOptionsForm() {
        this.meUtil = ::MIDPUtil.getInstance_0();
    }
    

    function jinit_GameOptionsForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor) {
        ::CommandForm.jinit_CommandForm_4.call(this, commandListener, title, backgrounBasicColor, foregroundBasicColor);
        this.initFields_GameOptionsForm();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.addConfiguration_0();
        local gameFeatureFormUtil = ::GameFeatureFormUtil.getInstance_0();
        gameFeatureFormUtil.addChoiceGroup_3(this, ::GameFeatureChoiceGroups.getExclusiveInstance_0().get_0(), ::Choice.staticGet_EXCLUSIVE());
        gameFeatureFormUtil.addChoiceGroup_3(this, ::GameFeatureChoiceGroups.getMultipleInstance_0().get_0(), ::Choice.staticGet_MULTIPLE());
        this.initCommands_1(commandListener);
        this.setItemStateListener_1(::GameFeatureItemStateListener().jinit_GameFeatureItemStateListener_1(this));
        this.addTextFieldsIfSimulated_0();
        return this;
    }
    

    function closeClientInformation_1(abeClientInformation) {
        ::CommandForm.close_0.call(this);
        this.save_1(abeClientInformation);
    }
    

    function addTextFieldsIfSimulated_0() {
        local key = ::OrientationData.getInstance_0().ORIENTATION_SENSOR_INPUT;
        local hashtable = ::GameFeatureChoiceGroups.getExclusiveInstance_0().get_0();
        if ((hashtable != null)) {
            local listCanBeNull = hashtable.get_1(key);
            if ((listCanBeNull != null)) {
                local list = listCanBeNull;
                if (::jcall(list, "contains_1", ::SensorFeatureFactory.getInstance_0().SIMULATED_ORIENTATION_SENSORS)) {
                    this.addTextFields_0();
                }
            }
        }
    }
    

    function addTextFields_0() {
        local hashtable = ::GameConfigurationTextInput.getHashtable_0();
        local size = hashtable.size_0();
        local objectArray = ::HashtableUtil.getInstance_0().getKeysAsArray_1(hashtable);
        local gameConfigurationTextInput = null;
        local textField = null;
        for (local index = 0; (index < size); index++) {
            gameConfigurationTextInput = hashtable.get_1(objectArray[index]);
            textField = ::TextField().jinit_TextField_4(gameConfigurationTextInput.getLabel_0(), gameConfigurationTextInput.getText_0(), 30, ::TextField.staticGet_ANY());
            this.meUtil.appendItem_2(this, textField);
        }
    }
    

    function addConfiguration_0() {
        local METHOD_NAME = "addConfiguration";
        local NAME = "Name: ";
        local list = ::GameConfigurationSingleton.getInstance_0().getOptionsBasicArrayList_0();
        local GAUGE_CHANGE = ::MyCommandsFactory.getInstance_0().GAUGE_CHANGE;
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        local size = list.size_0();
        local gameConfiguration = null;
        local gauge = null;
        for (local index = 0; (index < size); index++) {
            gameConfiguration = list.objectArray[index];
            stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
            this.logUtil.putF_3(::jcall(stringMaker.append_1(NAME).append_1(::jcall(gameConfiguration, "toString_0")), "toString_0"), this, METHOD_NAME);
            gauge = ::GameConfigurationGauge().jinit_GameConfigurationGauge_1(gameConfiguration);
            gauge.setDefaultCommand_1(GAUGE_CHANGE);
            gauge.setItemCommandListener_1(::GameFeatureItemCommandListener().jinit_GameFeatureItemCommandListener_1(this));
            this.meUtil.appendItem_2(this, gauge);
        }
    }
    

    function initCommands_1(cmdListener) {
        local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
        this.removeAllCommands_0();
        this.addCommand_1(gameCommandsFactory.CLOSE_OPTIONS);
        this.addCommand_1(gameCommandsFactory.DEFAULT_OPTIONS);
        this.setCommandListener_1(cmdListener);
    }
    

    function save_1(abeClientInformation) {
        local size = this.size_0();
        local item = null;
        for (local index = 0; (index < size); index++) {
            item = this.get_1(index);
            if (::jinstanceof(item, "GameConfigurationGauge")) {
                ::GameConfigurationUtil.getInstance_0().update_1(item);
            } else if (::jinstanceof(item, "TextField")) {
                ::GameConfigurationTextInput.update_1(item);
            }
        }
        ::GameConfigurationUtil.getInstance_0().updateCompetitionValue_0();
        local hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        local SCALE = ::GameConfigurationCentral.getInstance_0().SCALE;
        hashtable.put_2(::jcall(SCALE, "getName_0"), ::Integer.toString_1(::jcall(SCALE.getValue_0(), "intValue_0")));
        local keyValuePersistance = ::GameConfigurationPersistanceSingleton.getInstance_0();
        keyValuePersistance.clear_0();
        keyValuePersistance.loadAll_1(abeClientInformation);
        local list = keyValuePersistance.getIds_0();
        keyValuePersistance.save_2(abeClientInformation, hashtable);
        local size2 = list.size_0();
        local integer = null;
        for (local index = 0; (index < size2); index++) {
            integer = list.objectArray[index];
            keyValuePersistance.delete_2(abeClientInformation, ::jcall(integer, "intValue_0"));
        }
    }
}


