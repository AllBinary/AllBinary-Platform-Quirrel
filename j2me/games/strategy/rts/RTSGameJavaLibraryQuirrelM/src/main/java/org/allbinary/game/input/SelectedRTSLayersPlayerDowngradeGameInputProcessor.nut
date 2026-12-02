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

::SelectedRTSLayersPlayerDowngradeGameInputProcessor <- class(::SelectedRTSLayersPlayerGameInputProcessor) {
    static jclassname = "SelectedRTSLayersPlayerDowngradeGameInputProcessor";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_SelectedRTSLayersPlayerDowngradeGameInputProcessor() {
    }
    

    function jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor_1(selectedRTSLayersPlayerGameInput) {
        ::SelectedRTSLayersPlayerGameInputProcessor.jinit_SelectedRTSLayersPlayerGameInputProcessor_1.call(this, selectedRTSLayersPlayerGameInput);
        this.initFields_SelectedRTSLayersPlayerDowngradeGameInputProcessor();
        return this;
    }
    

    function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
        this.selectedRTSLayersPlayerGameInput.downgrade_0();
    }
}


