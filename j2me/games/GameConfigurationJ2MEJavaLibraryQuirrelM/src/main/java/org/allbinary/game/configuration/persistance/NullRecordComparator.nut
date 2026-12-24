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

::NullRecordComparator <- class(::JObject) {
    static jclassname = "NullRecordComparator";
    static jpackage = "org.allbinary.game.configuration.persistance";
    static jinterfaces = " RecordComparator ";
    static jclinitstate = [0, "NullRecordComparator"];

    function initFields_NullRecordComparator() {
    }

    function jinit_NullRecordComparator_0() {
        if (::NullRecordComparator.jclinitstate[0] != 3) ::jclinit(::NullRecordComparator);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullRecordComparator();
        return this;
    }
    function staticGet_NULL_RECORD_COMPARATOR() {
        if (::NullRecordComparator.jclinitstate[0] != 3) {
            ::jclinit(::NullRecordComparator);
            if (!("NullRecordComparator.NULL_RECORD_COMPARATOR" in ::jstatic)) {
                ::jstatic["NullRecordComparator.NULL_RECORD_COMPARATOR"] <- null;
                ::jstatic["NullRecordComparator.NULL_RECORD_COMPARATOR"] <- ::NullRecordComparator().jinit_NullRecordComparator_0();
            }
        }
        return ::jstatic["NullRecordComparator.NULL_RECORD_COMPARATOR"];
    }
    function staticSet_NULL_RECORD_COMPARATOR(value) {
        if (::NullRecordComparator.jclinitstate[0] != 3) ::jclinit(::NullRecordComparator);
        ::jstatic["NullRecordComparator.NULL_RECORD_COMPARATOR"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullRecordComparator, ["NULL_RECORD_COMPARATOR"]);
    }
    

    function compare_2(rec1, rec2) {
        return 0;
    }
}


