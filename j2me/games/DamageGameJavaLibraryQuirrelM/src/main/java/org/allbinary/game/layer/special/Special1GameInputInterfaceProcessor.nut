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

::Special1GameInputInterfaceProcessor <- class(::SpecialGameInputInterfaceProcessor) {
    static jclassname = "Special1GameInputInterfaceProcessor";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";

    function initFields_Special1GameInputInterfaceProcessor() {
    }
    

    function jinit_Special1GameInputInterfaceProcessor_1(collidableDestroyableDamageableLayer) {
        ::SpecialGameInputInterfaceProcessor.jinit_SpecialGameInputInterfaceProcessor_1.call(this, collidableDestroyableDamageableLayer);
        this.initFields_Special1GameInputInterfaceProcessor();
        return this;
    }
    

    function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
        this.specialGameInputInterface.special1_2(allbinaryLayerManager, gameKeyEvent);
    }
}


