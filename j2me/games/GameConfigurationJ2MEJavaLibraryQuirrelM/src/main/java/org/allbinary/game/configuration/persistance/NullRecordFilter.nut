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

::NullRecordFilter <- class(::JObject) {
    static jclassname = "NullRecordFilter";
    static jpackage = "org.allbinary.game.configuration.persistance";
    static jinterfaces = " RecordFilter ";

    function initFields_NullRecordFilter() {
    }

    function jinit_NullRecordFilter_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullRecordFilter();
        return this;
    }
    function staticGet_NULL_RECORD_FILTER() {
        if (!("NullRecordFilter.NULL_RECORD_FILTER" in ::jstatic)) {
            ::jstatic["NullRecordFilter.NULL_RECORD_FILTER"] <- null;
            ::jstatic["NullRecordFilter.NULL_RECORD_FILTER"] <- ::NullRecordFilter().jinit_NullRecordFilter_0();
        }
        return ::jstatic["NullRecordFilter.NULL_RECORD_FILTER"];
    }
    function staticSet_NULL_RECORD_FILTER(value) {
        ::jstatic["NullRecordFilter.NULL_RECORD_FILTER"] <- value;
        return value;
    };
    

    function matches_1(candidate) {
        return true;
    }
}


