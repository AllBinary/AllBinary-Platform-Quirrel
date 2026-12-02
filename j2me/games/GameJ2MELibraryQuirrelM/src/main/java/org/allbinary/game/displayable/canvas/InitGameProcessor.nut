/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2026 AllBinary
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

::InitGameProcessor <- class(::Processor) {
    static jclassname = "InitGameProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    gameCanvas = null;

    function initFields_InitGameProcessor() {
        ;
    }
    

    function jinit_InitGameProcessor_1(gameCanvas) {
        ::Processor.jinit_Processor_0.call(this);
        this.initFields_InitGameProcessor();
        this.gameCanvas = gameCanvas;
        return this;
    }
    

    function process_0() {
        if (::ProgressCanvasFactory.getInstance_0().isInGame_0()) {
            this.gameCanvas.setProcessGameProcessorInit_0();
        }
    }
}


