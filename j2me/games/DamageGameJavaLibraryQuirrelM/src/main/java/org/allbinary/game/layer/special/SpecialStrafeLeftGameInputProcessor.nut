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

::SpecialStrafeLeftGameInputProcessor <- class(::SpecialGameInputProcessor) {
    static jclassname = "SpecialStrafeLeftGameInputProcessor";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";

    function initFields_SpecialStrafeLeftGameInputProcessor() {
    }
    

    function jinit_SpecialStrafeLeftGameInputProcessor_1(collidableDestroyableDamageableLayer) {
        ::SpecialGameInputProcessor.jinit_SpecialGameInputProcessor_1.call(this, collidableDestroyableDamageableLayer);
        this.initFields_SpecialStrafeLeftGameInputProcessor();
        return this;
    }
    

    function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
        this.collidableDestroyableDamageableLayer.strafeLeft_0();
    }
}


