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
// package org.allbinary.graphics.form

::FormPlayerGameInputProcessor <- class(::Processor) {
    static jclassname = "FormPlayerGameInputProcessor";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    playerGameInputCompositeInterface = null;

    function initFields_FormPlayerGameInputProcessor() {
        ;
    }
    

    function jinit_FormPlayerGameInputProcessor_1(playerGameInputCompositeInterface) {
        ::Processor.jinit_Processor_0.call(this);
        this.initFields_FormPlayerGameInputProcessor();
        this.playerGameInputCompositeInterface = playerGameInputCompositeInterface;
        return this;
    }
    

    function process_0() {
        this.playerGameInputCompositeInterface.getPlayerGameInput_0().update_0();
    }
}


