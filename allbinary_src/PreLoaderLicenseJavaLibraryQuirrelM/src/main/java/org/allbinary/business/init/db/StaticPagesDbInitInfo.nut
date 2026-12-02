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

::StaticPagesDbInitInfo <- class(::DbInitInfo) {
    static jclassname = "StaticPagesDbInitInfo";
    static jpackage = "org.allbinary.business.init.db";
    static jinterfaces = " ";

    function initFields_StaticPagesDbInitInfo() {
    }
    function staticGet_INITFILE() {
        if (!("StaticPagesDbInitInfo.INITFILE" in ::jstatic)) {
            ::jstatic["StaticPagesDbInitInfo.INITFILE"] <- null;
            ::jstatic["StaticPagesDbInitInfo.INITFILE"] <- "staticpagesbinitdata.dat";
        }
        return ::jstatic["StaticPagesDbInitInfo.INITFILE"];
    }
    function staticSet_INITFILE(value) {
        ::jstatic["StaticPagesDbInitInfo.INITFILE"] <- value;
        return value;
    };
    

    function jinit_StaticPagesDbInitInfo_0() {
        ::DbInitInfo.jinit_DbInitInfo_2.call(this, ::StaticPagesDbInitInfo.staticGet_INITFILE(), true);
        this.initFields_StaticPagesDbInitInfo();
        return this;
    }
    

    function jinit_StaticPagesDbInitInfo_1(read) {
        ::DbInitInfo.jinit_DbInitInfo_2.call(this, ::StaticPagesDbInitInfo.staticGet_INITFILE(), read);
        this.initFields_StaticPagesDbInitInfo();
        return this;
    }
}


