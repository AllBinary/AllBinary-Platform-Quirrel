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
// package org.allbinary.canvas

::RunnableCanvasRefreshHelper <- class(::Processor) {
    static jclassname = "RunnableCanvasRefreshHelper";
    static jpackage = "org.allbinary.canvas";
    static jinterfaces = " ";
    runnableCanvas = null;

    function initFields_RunnableCanvasRefreshHelper() {
        ;
    }
    

    function jinit_RunnableCanvasRefreshHelper_1(runnableCanvas) {
        ::Processor.jinit_Processor_0.call(this);
        this.initFields_RunnableCanvasRefreshHelper();
        this.runnableCanvas = runnableCanvas;
        return this;
    }
    

    function process_0() {
        this.runnableCanvas.repaint_0();
    }
}


