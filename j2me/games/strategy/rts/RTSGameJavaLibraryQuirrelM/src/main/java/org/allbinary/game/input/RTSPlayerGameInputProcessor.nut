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

::RTSPlayerGameInputProcessor <- class(::GameInputProcessor) {
    static jclassname = "RTSPlayerGameInputProcessor";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    rtsPlayerGameInput = null;

    function initFields_RTSPlayerGameInputProcessor() {
        ;
    }
    

    function jinit_RTSPlayerGameInputProcessor_1(rtsPlayerGameInput) {
        ::GameInputProcessor.jinit_GameInputProcessor_0.call(this);
        this.initFields_RTSPlayerGameInputProcessor();
        this.rtsPlayerGameInput = rtsPlayerGameInput;
        return this;
    }
}


