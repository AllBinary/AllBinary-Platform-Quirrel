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
// package org.allbinary.game.configuration.event

::GameFeatureEvent <- class(::AllBinaryEventObject) {
    static jclassname = "GameFeatureEvent";
    static jpackage = "org.allbinary.game.configuration.event";
    static jinterfaces = " ";
    whatChanged = null;

    function initFields_GameFeatureEvent() {
        ;
    }
    

    function jinit_GameFeatureEvent_2(anyType, whatChanged) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_GameFeatureEvent();
        this.whatChanged = whatChanged;
        return this;
    }
    

    function getWhatChanged_0() {
        return this.whatChanged;
    }
    

    function getGameOption_0() {
        return this.getSource_0();
    }
}


