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
// package org.allbinary.input.automation.actions.script.condition.processors.input

::InputAutomationTypeDefaultComboBoxModelFactory <- class(::JObject) {
    static jclassname = "InputAutomationTypeDefaultComboBoxModelFactory";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ";

    function initFields_InputAutomationTypeDefaultComboBoxModelFactory() {
    }
    

    function jinit_InputAutomationTypeDefaultComboBoxModelFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationTypeDefaultComboBoxModelFactory();
        return this;
    }
    

    function getInstance_0() {
        local defaultComboBoxModel = ::DefaultComboBoxModel().jinit_DefaultComboBoxModel_0();
        local set = ::InputRobotFactory.getInstance_0().get_0().keySet_0();
        local nameArray = set.toArray_0();
        local size = nameArray.len();
        for (local index = 0; (index < size); index++) {
            defaultComboBoxModel.addElement_1(nameArray[index]);
        }
        return defaultComboBoxModel;
    }
}


