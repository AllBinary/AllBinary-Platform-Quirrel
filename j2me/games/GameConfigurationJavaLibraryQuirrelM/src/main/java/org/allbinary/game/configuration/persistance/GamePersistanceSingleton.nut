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
// package org.allbinary.game.configuration.persistance

::GamePersistanceSingleton <- class(::KeyValuePersistance) {
    static jclassname = "GamePersistanceSingleton";
    static jpackage = "org.allbinary.game.configuration.persistance";
    static jinterfaces = " ";

    function initFields_GamePersistanceSingleton() {
    }
    function staticGet_GAME_PERSISTANCE() {
        if (!("GamePersistanceSingleton.GAME_PERSISTANCE" in ::jstatic)) {
            ::jstatic["GamePersistanceSingleton.GAME_PERSISTANCE"] <- null;
            ::jstatic["GamePersistanceSingleton.GAME_PERSISTANCE"] <- ::GamePersistanceSingleton().jinit_GamePersistanceSingleton_0();
        }
        return ::jstatic["GamePersistanceSingleton.GAME_PERSISTANCE"];
    }
    function staticSet_GAME_PERSISTANCE(value) {
        ::jstatic["GamePersistanceSingleton.GAME_PERSISTANCE"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::GamePersistanceSingleton.staticGet_GAME_PERSISTANCE();
    }
    

    function jinit_GamePersistanceSingleton_0() {
        ::KeyValuePersistance.jinit_KeyValuePersistance_1.call(this, ::GamePersistanceStrings.getInstance_0().SAVED_GAME_RECORD_ID);
        this.initFields_GamePersistanceSingleton();
        return this;
    }
}


