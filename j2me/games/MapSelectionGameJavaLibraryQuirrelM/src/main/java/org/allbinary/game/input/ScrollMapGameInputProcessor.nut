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
// package org.allbinary.game.input

::ScrollMapGameInputProcessor <- class(::GameInputProcessor) {
    static jclassname = "ScrollMapGameInputProcessor";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    scrollMapPlayerGameInput = null;

    function initFields_ScrollMapGameInputProcessor() {
        ;
    }
    

    function jinit_ScrollMapGameInputProcessor_1(scrollMapPlayerGameInput) {
        ::GameInputProcessor.jinit_GameInputProcessor_0.call(this);
        this.initFields_ScrollMapGameInputProcessor();
        this.scrollMapPlayerGameInput = scrollMapPlayerGameInput;
        return this;
    }
}


