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

::LogDbInitInfo <- class(::DbInitInfo) {
    static jclassname = "LogDbInitInfo";
    static jpackage = "org.allbinary.business.init.db";
    static jinterfaces = " ";

    function initFields_LogDbInitInfo() {
    }
    function staticGet_INITFILE() {
        if (!("LogDbInitInfo.INITFILE" in ::jstatic)) {
            ::jstatic["LogDbInitInfo.INITFILE"] <- null;
            ::jstatic["LogDbInitInfo.INITFILE"] <- "logdbinitdata.dat";
        }
        return ::jstatic["LogDbInitInfo.INITFILE"];
    }
    function staticSet_INITFILE(value) {
        ::jstatic["LogDbInitInfo.INITFILE"] <- value;
        return value;
    };
    

    function jinit_LogDbInitInfo_0() {
        ::DbInitInfo.jinit_DbInitInfo_2.call(this, ::LogDbInitInfo.staticGet_INITFILE(), true);
        this.initFields_LogDbInitInfo();
        return this;
    }
    

    function jinit_LogDbInitInfo_1(read) {
        ::DbInitInfo.jinit_DbInitInfo_2.call(this, ::LogDbInitInfo.staticGet_INITFILE(), read);
        this.initFields_LogDbInitInfo();
        return this;
    }
}


