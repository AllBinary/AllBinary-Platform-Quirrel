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

::StartIntermissionProcessor <- class(::Processor) {
    static jclassname = "StartIntermissionProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    gameCanvas = null;
    WAIT = 0;

    function initFields_StartIntermissionProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        this.WAIT = 5000;
    }
    

    function jinit_StartIntermissionProcessor_1(gameCanvas) {
        ::Processor.jinit_Processor_0.call(this);
        this.initFields_StartIntermissionProcessor();
        this.gameCanvas = gameCanvas;
        return this;
    }
    

    function process_0() {
        if (this.gameCanvas.getStartIntermissionInterface_0().getTimeDelayHelper_0().isElapsedTNT_1(this.WAIT)) {
            this.logUtil.putF_3("Intermission End", this, this.commonStrings.PROCESS);
            this.gameCanvas.getStartIntermissionInterface_0().setEnabled_1(false);
        }
    }
}


