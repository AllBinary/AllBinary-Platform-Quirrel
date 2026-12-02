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
// package org.allbinary.game.displayable.canvas

::EndLevelIntermissionProcessor <- class(::Processor) {
    static jclassname = "EndLevelIntermissionProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    gameCanvas = null;

    function initFields_EndLevelIntermissionProcessor() {
        ;
    }
    

    function jinit_EndLevelIntermissionProcessor_1(gameCanvas) {
        ::Processor.jinit_Processor_0.call(this);
        this.initFields_EndLevelIntermissionProcessor();
        this.gameCanvas = gameCanvas;
        return this;
    }
    

    function process_0() {
        this.gameCanvas.processEndLevelIntermissionGameState_0();
    }
}


