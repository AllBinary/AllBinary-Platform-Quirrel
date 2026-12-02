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

::SpecialAnalogLeftGameInputProcessor <- class(::SpecialGameInputProcessor) {
    static jclassname = "SpecialAnalogLeftGameInputProcessor";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";

    function initFields_SpecialAnalogLeftGameInputProcessor() {
    }
    

    function jinit_SpecialAnalogLeftGameInputProcessor_1(collidableDestroyableDamageableLayer) {
        ::SpecialGameInputProcessor.jinit_SpecialGameInputProcessor_1.call(this, collidableDestroyableDamageableLayer);
        this.initFields_SpecialAnalogLeftGameInputProcessor();
        return this;
    }
    

    function processAnalog_3(allbinaryLayerManager, gameKeyEvent, xAnalogValue) {
        this.collidableDestroyableDamageableLayer.leftAnalog_1(xAnalogValue);
    }
}


