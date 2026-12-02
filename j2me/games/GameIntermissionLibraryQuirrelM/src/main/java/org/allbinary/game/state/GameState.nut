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
// package org.allbinary.game.state

::GameState <- class(::JObject) {
    static jclassname = "GameState";
    static jpackage = "org.allbinary.game.state";
    static jinterfaces = " ";
    name = null;

    function initFields_GameState() {
        ;
    }
    

    function jinit_GameState_2(name, state) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameState();
        this.name = name;
        return this;
    }
    

    function toString_0() {
        return this.name;
    }
}


