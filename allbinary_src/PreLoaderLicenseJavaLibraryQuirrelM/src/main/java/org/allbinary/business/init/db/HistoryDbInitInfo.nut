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
// package org.allbinary.business.init.db

::HistoryDbInitInfo <- class(::DbInitInfo) {
    static jclassname = "HistoryDbInitInfo";
    static jpackage = "org.allbinary.business.init.db";
    static jinterfaces = " ";

    function initFields_HistoryDbInitInfo() {
    }
    function staticGet_INITFILE() {
        if (!("HistoryDbInitInfo.INITFILE" in ::jstatic)) {
            ::jstatic["HistoryDbInitInfo.INITFILE"] <- null;
            ::jstatic["HistoryDbInitInfo.INITFILE"] <- "historydbinitdata.dat";
        }
        return ::jstatic["HistoryDbInitInfo.INITFILE"];
    }
    function staticSet_INITFILE(value) {
        ::jstatic["HistoryDbInitInfo.INITFILE"] <- value;
        return value;
    };
    

    function jinit_HistoryDbInitInfo_0() {
        ::DbInitInfo.jinit_DbInitInfo_2.call(this, ::HistoryDbInitInfo.staticGet_INITFILE(), true);
        this.initFields_HistoryDbInitInfo();
        return this;
    }
    

    function jinit_HistoryDbInitInfo_1(read) {
        ::DbInitInfo.jinit_DbInitInfo_2.call(this, ::HistoryDbInitInfo.staticGet_INITFILE(), read);
        this.initFields_HistoryDbInitInfo();
        return this;
    }
}


