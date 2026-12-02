/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.input

::SelectedRTSLayersPlayerGameInputProcessor <- class(::GameInputProcessor) {
    static jclassname = "SelectedRTSLayersPlayerGameInputProcessor";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    selectedRTSLayersPlayerGameInput = null;

    function initFields_SelectedRTSLayersPlayerGameInputProcessor() {
        ;
    }
    

    function jinit_SelectedRTSLayersPlayerGameInputProcessor_1(selectedRTSLayersPlayerGameInput) {
        ::GameInputProcessor.jinit_GameInputProcessor_0.call(this);
        this.initFields_SelectedRTSLayersPlayerGameInputProcessor();
        this.selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput;
        return this;
    }
}


