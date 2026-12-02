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

::ScrollMapDownGameInputProcessor <- class(::ScrollMapGameInputProcessor) {
    static jclassname = "ScrollMapDownGameInputProcessor";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_ScrollMapDownGameInputProcessor() {
    }
    

    function jinit_ScrollMapDownGameInputProcessor_1(scrollMapPlayerGameInput) {
        ::ScrollMapGameInputProcessor.jinit_ScrollMapGameInputProcessor_1.call(this, scrollMapPlayerGameInput);
        this.initFields_ScrollMapDownGameInputProcessor();
        return this;
    }
    

    function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
        this.scrollMapPlayerGameInput.down_0();
    }
}


