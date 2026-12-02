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
// package org.allbinary.game.input.mapping.event

::InputMappingEvent <- class(::AllBinaryEventObject) {
    static jclassname = "InputMappingEvent";
    static jpackage = "org.allbinary.game.input.mapping.event";
    static jinterfaces = " ";
    inputToGameKeyMapping = null;

    function initFields_InputMappingEvent() {
        this.inputToGameKeyMapping = ::InputToGameKeyMapping.getNullInstance_0();
    }
    

    function jinit_InputMappingEvent_1(anyType) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_InputMappingEvent();
        return this;
    }
    

    function setInputToGameKeyMapping_1(inputToGameKeyMapping) {
        this.inputToGameKeyMapping = inputToGameKeyMapping;
    }
    

    function getInputToGameKeyMapping_0() {
        return this.inputToGameKeyMapping;
    }
}


