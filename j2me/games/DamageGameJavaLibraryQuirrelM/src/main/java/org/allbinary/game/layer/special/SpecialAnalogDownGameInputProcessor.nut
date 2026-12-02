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

::SpecialAnalogDownGameInputProcessor <- class(::SpecialGameInputProcessor) {
    static jclassname = "SpecialAnalogDownGameInputProcessor";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";

    function initFields_SpecialAnalogDownGameInputProcessor() {
    }
    

    function jinit_SpecialAnalogDownGameInputProcessor_1(collidableDestroyableDamageableLayer) {
        ::SpecialGameInputProcessor.jinit_SpecialGameInputProcessor_1.call(this, collidableDestroyableDamageableLayer);
        this.initFields_SpecialAnalogDownGameInputProcessor();
        return this;
    }
    

    function processAnalog_3(allbinaryLayerManager, gameKeyEvent, yAnalogValue) {
        this.collidableDestroyableDamageableLayer.downAnalog_1(yAnalogValue);
    }
}


