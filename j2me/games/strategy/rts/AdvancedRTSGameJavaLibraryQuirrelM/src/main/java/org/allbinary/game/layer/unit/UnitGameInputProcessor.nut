/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.unit

::UnitGameInputProcessor <- class(::GameInputProcessor) {
    static jclassname = "UnitGameInputProcessor";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " ";
    unitLayer = null;

    function initFields_UnitGameInputProcessor() {
        ;
    }
    

    function jinit_UnitGameInputProcessor_1(unitLayer) {
        ::GameInputProcessor.jinit_GameInputProcessor_0.call(this);
        this.initFields_UnitGameInputProcessor();
        this.unitLayer = unitLayer;
        return this;
    }
}


