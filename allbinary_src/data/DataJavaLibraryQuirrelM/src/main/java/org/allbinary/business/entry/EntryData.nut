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
// package org.allbinary.business.entry

::EntryData <- class(::JObject) {
    static jclassname = "EntryData";
    static jpackage = "org.allbinary.business.entry";
    static jinterfaces = " ";
    static jclinitstate = [0, "EntryData"];
    ID = null;
    ENCRYPTION = null;
    TIMECREATED = null;
    LASTMODIFIED = null;
    DEFAULT = null;
    SPECIAL = null;
    ENABLE = null;
    YES = null;
    NO = null;

    function initFields_EntryData() {
        this.ID = "ENTRY_ID";
        this.ENCRYPTION = "ENTRY_ENCRYPTION";
        this.TIMECREATED = "ENTRY_TIMECREATED";
        this.LASTMODIFIED = "ENTRY_LASTMODIFIED";
        this.DEFAULT = "ENTRY_DEFAULT";
        this.SPECIAL = "ENTRY_SPECIAL";
        this.ENABLE = "ENTRY_ENABLE";
        this.YES = "Yes";
        this.NO = "No";
    }
    function staticGet_instance() {
        if (::EntryData.jclinitstate[0] != 3) {
            ::jclinit(::EntryData);
            if (!("EntryData.instance" in ::jstatic)) {
                ::jstatic["EntryData.instance"] <- null;
                ::jstatic["EntryData.instance"] <- ::EntryData().jinit_EntryData_0();
            }
        }
        return ::jstatic["EntryData.instance"];
    }
    function staticSet_instance(value) {
        if (::EntryData.jclinitstate[0] != 3) ::jclinit(::EntryData);
        ::jstatic["EntryData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::EntryData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::EntryData.staticGet_instance();
    }
    

    function jinit_EntryData_0() {
        if (::EntryData.jclinitstate[0] != 3) ::jclinit(::EntryData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EntryData();
        return this;
    }
}


