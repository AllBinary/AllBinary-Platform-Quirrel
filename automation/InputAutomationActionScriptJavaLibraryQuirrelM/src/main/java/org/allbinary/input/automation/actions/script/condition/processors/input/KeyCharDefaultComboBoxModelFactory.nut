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

::KeyCharDefaultComboBoxModelFactory <- class(::JObject) {
    static jclassname = "KeyCharDefaultComboBoxModelFactory";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ";

    function initFields_KeyCharDefaultComboBoxModelFactory() {
    }
    

    function jinit_KeyCharDefaultComboBoxModelFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_KeyCharDefaultComboBoxModelFactory();
        return this;
    }
    

    function getInstance_0() {
        local defaultComboBoxModel = ::DefaultComboBoxModel().jinit_DefaultComboBoxModel_0();
        local keyArray = ::KeySingletonFactory.getArray_0();
        for (local index = 0; (index < keyArray.len()); index++) {
            local nextKey = keyArray[index];
            local keyStroke = ::KeyStroke.getKeyStroke_2(::jcall(nextKey, "intValue_0"), 0);
            local keyChar = ::KeyStrokeMap.getChar_1(keyStroke);
            defaultComboBoxModel.addElement_1(::Character.toString_1(keyChar));
        }
        return defaultComboBoxModel;
    }
}


