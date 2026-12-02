/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::GamePersistanceStrings <- class(::JObject) {
    static jclassname = "GamePersistanceStrings";
    static jpackage = "org.allbinary.game.configuration.persistance";
    static jinterfaces = " ";
    SAVED_GAME_RECORD_ID = null;
    SAVED_GAME_CONFIGURATION_RECORD_ID = null;
    DEFAULT_INPUT_MAPPING_RECORD_ID = null;
    SAVED_INPUT_CONFIGURATION_RECORD_ID = null;

    function initFields_GamePersistanceStrings() {
        this.SAVED_GAME_RECORD_ID = "_SG";
        this.SAVED_GAME_CONFIGURATION_RECORD_ID = "_SGC";
        this.DEFAULT_INPUT_MAPPING_RECORD_ID = "_DIM";
        this.SAVED_INPUT_CONFIGURATION_RECORD_ID = "_SIC";
    }

    function jinit_GamePersistanceStrings_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GamePersistanceStrings();
        return this;
    }
    function staticGet_instance() {
        if (!("GamePersistanceStrings.instance" in ::jstatic)) {
            ::jstatic["GamePersistanceStrings.instance"] <- null;
            ::jstatic["GamePersistanceStrings.instance"] <- ::GamePersistanceStrings().jinit_GamePersistanceStrings_0();
        }
        return ::jstatic["GamePersistanceStrings.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["GamePersistanceStrings.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::GamePersistanceStrings.staticGet_instance();
    }
}


