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

::RTSPlayerRightGameInputProcessor <- class(::RTSPlayerGameInputProcessor) {
    static jclassname = "RTSPlayerRightGameInputProcessor";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_RTSPlayerRightGameInputProcessor() {
    }
    

    function jinit_RTSPlayerRightGameInputProcessor_1(rtsPlayerGameInput) {
        ::RTSPlayerGameInputProcessor.jinit_RTSPlayerGameInputProcessor_1.call(this, rtsPlayerGameInput);
        this.initFields_RTSPlayerRightGameInputProcessor();
        return this;
    }
    

    function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
        this.rtsPlayerGameInput.right_0();
    }
}


