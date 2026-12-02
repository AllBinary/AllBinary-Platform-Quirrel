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
// package org.allbinary.graphics.displayable.screen

::ScreenRepaintProcessor <- class(::Processor) {
    static jclassname = "ScreenRepaintProcessor";
    static jpackage = "org.allbinary.graphics.displayable.screen";
    static jinterfaces = " ";
    displayable = null;

    function initFields_ScreenRepaintProcessor() {
        ;
    }
    

    function jinit_ScreenRepaintProcessor_1(displayable) {
        ::Processor.jinit_Processor_0.call(this);
        this.initFields_ScreenRepaintProcessor();
        this.displayable = displayable;
        return this;
    }
    

    function process_0() {
        ::ScreenRepaintUtil.repaint_1(this.displayable);
    }
}


