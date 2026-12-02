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

::KeyNameDefaultComboBoxModelFactory <- class(::JObject) {
    static jclassname = "KeyNameDefaultComboBoxModelFactory";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ";

    function initFields_KeyNameDefaultComboBoxModelFactory() {
    }
    

    function jinit_KeyNameDefaultComboBoxModelFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_KeyNameDefaultComboBoxModelFactory();
        return this;
    }
    

    function getInstance_0() {
        local defaultComboBoxModel = ::DefaultComboBoxModel().jinit_DefaultComboBoxModel_0();
        local keyArray = ::KeySingletonFactory.getArray_0();
        for (local index = 0; (index < keyArray.len()); index++) {
            local keyAsString = ::KeyEvent.getKeyText_1(keyArray[index]);
            defaultComboBoxModel.addElement_1(keyAsString);
        }
        return defaultComboBoxModel;
    }
}


