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
// package org.allbinary.logic.communication.sql

::AbSqlData <- class(::JObject) {
    static jclassname = "AbSqlData";
    static jpackage = "org.allbinary.logic.communication.sql";
    static jinterfaces = " ";

    function initFields_AbSqlData() {
    }
    function staticGet_ANYSINGLECHARACTERMATCH() {
        if (!("AbSqlData.ANYSINGLECHARACTERMATCH" in ::jstatic)) {
            ::jstatic["AbSqlData.ANYSINGLECHARACTERMATCH"] <- null;
            ::jstatic["AbSqlData.ANYSINGLECHARACTERMATCH"] <- "_";
        }
        return ::jstatic["AbSqlData.ANYSINGLECHARACTERMATCH"];
    }
    function staticSet_ANYSINGLECHARACTERMATCH(value) {
        ::jstatic["AbSqlData.ANYSINGLECHARACTERMATCH"] <- value;
        return value;
    };
    function staticGet_ANYMULTICHARACTERMATCH() {
        if (!("AbSqlData.ANYMULTICHARACTERMATCH" in ::jstatic)) {
            ::jstatic["AbSqlData.ANYMULTICHARACTERMATCH"] <- null;
            ::jstatic["AbSqlData.ANYMULTICHARACTERMATCH"] <- "%";
        }
        return ::jstatic["AbSqlData.ANYMULTICHARACTERMATCH"];
    }
    function staticSet_ANYMULTICHARACTERMATCH(value) {
        ::jstatic["AbSqlData.ANYMULTICHARACTERMATCH"] <- value;
        return value;
    };
    function staticGet_MAXNUM() {
        if (!("AbSqlData.MAXNUM" in ::jstatic)) {
            ::jstatic["AbSqlData.MAXNUM"] <- 0;
            ::jstatic["AbSqlData.MAXNUM"] <- 19;
        }
        return ::jstatic["AbSqlData.MAXNUM"];
    }
    function staticSet_MAXNUM(value) {
        ::jstatic["AbSqlData.MAXNUM"] <- value;
        return value;
    };
    function staticGet_MINSTRING() {
        if (!("AbSqlData.MINSTRING" in ::jstatic)) {
            ::jstatic["AbSqlData.MINSTRING"] <- 0;
            ::jstatic["AbSqlData.MINSTRING"] <- 1;
        }
        return ::jstatic["AbSqlData.MINSTRING"];
    }
    function staticSet_MINSTRING(value) {
        ::jstatic["AbSqlData.MINSTRING"] <- value;
        return value;
    };
    function staticGet_MAXSTRING() {
        if (!("AbSqlData.MAXSTRING" in ::jstatic)) {
            ::jstatic["AbSqlData.MAXSTRING"] <- 0;
            ::jstatic["AbSqlData.MAXSTRING"] <- 255;
        }
        return ::jstatic["AbSqlData.MAXSTRING"];
    }
    function staticSet_MAXSTRING(value) {
        ::jstatic["AbSqlData.MAXSTRING"] <- value;
        return value;
    };
    function staticGet_MAXBLOB() {
        if (!("AbSqlData.MAXBLOB" in ::jstatic)) {
            ::jstatic["AbSqlData.MAXBLOB"] <- 0;
            ::jstatic["AbSqlData.MAXBLOB"] <- 32000;
        }
        return ::jstatic["AbSqlData.MAXBLOB"];
    }
    function staticSet_MAXBLOB(value) {
        ::jstatic["AbSqlData.MAXBLOB"] <- value;
        return value;
    };
    

    function jinit_AbSqlData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbSqlData();
        return this;
    }
}


