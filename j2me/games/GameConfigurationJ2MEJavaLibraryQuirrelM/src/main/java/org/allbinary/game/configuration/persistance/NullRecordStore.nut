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

::NullRecordStore <- class(::RecordStore) {
    static jclassname = "NullRecordStore";
    static jpackage = "org.allbinary.game.configuration.persistance";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullRecordStore"];

    function initFields_NullRecordStore() {
    }

    function jinit_NullRecordStore_0() {
        if (::NullRecordStore.jclinitstate[0] != 3) ::jclinit(::NullRecordStore);
        ::RecordStore.jinit_RecordStore_0.call(this);
        this.initFields_NullRecordStore();
        return this;
    }
    function staticGet_NULL_RECORD_STORE() {
        if (::NullRecordStore.jclinitstate[0] != 3) {
            ::jclinit(::NullRecordStore);
            if (!("NullRecordStore.NULL_RECORD_STORE" in ::jstatic)) {
                ::jstatic["NullRecordStore.NULL_RECORD_STORE"] <- null;
                ::jstatic["NullRecordStore.NULL_RECORD_STORE"] <- ::NullRecordStore().jinit_NullRecordStore_0();
            }
        }
        return ::jstatic["NullRecordStore.NULL_RECORD_STORE"];
    }
    function staticSet_NULL_RECORD_STORE(value) {
        if (::NullRecordStore.jclinitstate[0] != 3) ::jclinit(::NullRecordStore);
        ::jstatic["NullRecordStore.NULL_RECORD_STORE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullRecordStore, ["NULL_RECORD_STORE"]);
    }
}


