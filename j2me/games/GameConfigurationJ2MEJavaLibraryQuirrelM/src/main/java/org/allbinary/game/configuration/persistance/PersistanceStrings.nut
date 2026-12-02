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

::PersistanceStrings <- class(::JObject) {
    static jclassname = "PersistanceStrings";
    static jpackage = "org.allbinary.game.configuration.persistance";
    static jinterfaces = " ";
    SAVING = null;
    NUMBER_OF_RECORDS = null;
    LOADING_ID = null;
    LOAD_ALL = null;
    DELETING_WITH_ID = null;
    CLOSING_RECORDSTORE = null;
    NOT_SAVING = null;
    ERROR_LOADING = null;
    ERROR_LOADING_ID = null;
    ID = null;
    GAME_ACTION_INPUT = null;

    function initFields_PersistanceStrings() {
        this.SAVING = "Saving: ";
        this.NUMBER_OF_RECORDS = "Number of records: ";
        this.LOADING_ID = "Loading data with id: ";
        this.LOAD_ALL = "loadAll";
        this.DELETING_WITH_ID = "Deleting data with id: ";
        this.CLOSING_RECORDSTORE = "Closing RecordStore";
        this.NOT_SAVING = "Not Saving: ";
        this.ERROR_LOADING = "Error Loading gameActionInput: ";
        this.ERROR_LOADING_ID = "Error Loading id: ";
        this.ID = " id: ";
        this.GAME_ACTION_INPUT = " GameActionInput: ";
    }

    function jinit_PersistanceStrings_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PersistanceStrings();
        return this;
    }
    function staticGet_instance() {
        if (!("PersistanceStrings.instance" in ::jstatic)) {
            ::jstatic["PersistanceStrings.instance"] <- null;
            ::jstatic["PersistanceStrings.instance"] <- ::PersistanceStrings().jinit_PersistanceStrings_0();
        }
        return ::jstatic["PersistanceStrings.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["PersistanceStrings.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::PersistanceStrings.staticGet_instance();
    }
}


