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

::GameConfigurationPersistanceSingleton <- class(::KeyValuePersistance) {
    static jclassname = "GameConfigurationPersistanceSingleton";
    static jpackage = "org.allbinary.game.configuration.persistance";
    static jinterfaces = " ";

    function initFields_GameConfigurationPersistanceSingleton() {
    }
    function staticGet_GAME_PERSISTANCE() {
        if (!("GameConfigurationPersistanceSingleton.GAME_PERSISTANCE" in ::jstatic)) {
            ::jstatic["GameConfigurationPersistanceSingleton.GAME_PERSISTANCE"] <- null;
            ::jstatic["GameConfigurationPersistanceSingleton.GAME_PERSISTANCE"] <- ::GameConfigurationPersistanceSingleton().jinit_GameConfigurationPersistanceSingleton_0();
        }
        return ::jstatic["GameConfigurationPersistanceSingleton.GAME_PERSISTANCE"];
    }
    function staticSet_GAME_PERSISTANCE(value) {
        ::jstatic["GameConfigurationPersistanceSingleton.GAME_PERSISTANCE"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::GameConfigurationPersistanceSingleton.staticGet_GAME_PERSISTANCE();
    }
    

    function jinit_GameConfigurationPersistanceSingleton_0() {
        ::KeyValuePersistance.jinit_KeyValuePersistance_1.call(this, ::GamePersistanceStrings.getInstance_0().SAVED_GAME_CONFIGURATION_RECORD_ID);
        this.initFields_GameConfigurationPersistanceSingleton();
        return this;
    }
}


