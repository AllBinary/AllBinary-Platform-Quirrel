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

::UserDbInitInfo <- class(::DbInitInfo) {
    static jclassname = "UserDbInitInfo";
    static jpackage = "org.allbinary.business.init.db";
    static jinterfaces = " ";

    function initFields_UserDbInitInfo() {
    }
    function staticGet_INITFILE() {
        if (!("UserDbInitInfo.INITFILE" in ::jstatic)) {
            ::jstatic["UserDbInitInfo.INITFILE"] <- null;
            ::jstatic["UserDbInitInfo.INITFILE"] <- "userdbinitdata.dat";
        }
        return ::jstatic["UserDbInitInfo.INITFILE"];
    }
    function staticSet_INITFILE(value) {
        ::jstatic["UserDbInitInfo.INITFILE"] <- value;
        return value;
    };
    

    function jinit_UserDbInitInfo_0() {
        ::DbInitInfo.jinit_DbInitInfo_2.call(this, ::UserDbInitInfo.staticGet_INITFILE(), true);
        this.initFields_UserDbInitInfo();
        return this;
    }
    

    function jinit_UserDbInitInfo_1(read) {
        ::DbInitInfo.jinit_DbInitInfo_2.call(this, ::UserDbInitInfo.staticGet_INITFILE(), read);
        this.initFields_UserDbInitInfo();
        return this;
    }
}


