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
// package org.allbinary.game.combat.destroy.event

::DestroyEventFactory <- class(::JObject) {
    static jclassname = "DestroyEventFactory";
    static jpackage = "org.allbinary.game.combat.destroy.event";
    static jinterfaces = " AllBinaryEventObjectFactoryInterface ";
    combatGameCanvas = null;

    function initFields_DestroyEventFactory() {
        ;
    }
    

    function jinit_DestroyEventFactory_1(combatGameCanvas) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DestroyEventFactory();
        this.combatGameCanvas = combatGameCanvas;
        return this;
    }
    

    function getInstance_0() {
        return ::DestroyedEvent().jinit_DestroyedEvent_1(this.combatGameCanvas);
    }
}


