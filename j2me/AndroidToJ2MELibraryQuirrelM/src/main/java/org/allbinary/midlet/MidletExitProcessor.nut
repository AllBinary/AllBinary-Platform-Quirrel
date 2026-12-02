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
// package org.allbinary.midlet

::MidletExitProcessor <- class(::Processor) {
    static jclassname = "MidletExitProcessor";
    static jpackage = "org.allbinary.midlet";
    static jinterfaces = " ";
    midlet = null;

    function initFields_MidletExitProcessor() {
        ;
    }
    

    function jinit_MidletExitProcessor_1(midlet) {
        ::Processor.jinit_Processor_0.call(this);
        this.initFields_MidletExitProcessor();
        this.midlet = midlet;
        return this;
    }
    

    function process_0() {
        this.midlet.exit_0();
    }
}


