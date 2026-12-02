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
// package org.allbinary.game.layer.special

::Special5GameInputProcessor <- class(::SpecialGameInputProcessor) {
    static jclassname = "Special5GameInputProcessor";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";

    function initFields_Special5GameInputProcessor() {
    }
    

    function jinit_Special5GameInputProcessor_1(collidableDestroyableDamageableLayer) {
        ::SpecialGameInputProcessor.jinit_SpecialGameInputProcessor_1.call(this, collidableDestroyableDamageableLayer);
        this.initFields_Special5GameInputProcessor();
        return this;
    }
    

    function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
        this.collidableDestroyableDamageableLayer.special5_2(allbinaryLayerManager, gameKeyEvent);
    }
}


