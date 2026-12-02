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
// package org.allbinary.globals

::UrlGlobalsData <- class(::JObject) {
    static jclassname = "UrlGlobalsData";
    static jpackage = "org.allbinary.globals";
    static jinterfaces = " ";

    function initFields_UrlGlobalsData() {
    }
    function staticGet_NAME() {
        if (!("UrlGlobalsData.NAME" in ::jstatic)) {
            ::jstatic["UrlGlobalsData.NAME"] <- null;
            ::jstatic["UrlGlobalsData.NAME"] <- "URLGLOBALS_NAME";
        }
        return ::jstatic["UrlGlobalsData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["UrlGlobalsData.NAME"] <- value;
        return value;
    };
    function staticGet_WEBAPPPATH() {
        if (!("UrlGlobalsData.WEBAPPPATH" in ::jstatic)) {
            ::jstatic["UrlGlobalsData.WEBAPPPATH"] <- null;
            ::jstatic["UrlGlobalsData.WEBAPPPATH"] <- "URLGLOBALS_WEBAPPPATH";
        }
        return ::jstatic["UrlGlobalsData.WEBAPPPATH"];
    }
    function staticSet_WEBAPPPATH(value) {
        ::jstatic["UrlGlobalsData.WEBAPPPATH"] <- value;
        return value;
    };
    function staticGet_TESTINGMODE() {
        if (!("UrlGlobalsData.TESTINGMODE" in ::jstatic)) {
            ::jstatic["UrlGlobalsData.TESTINGMODE"] <- null;
            ::jstatic["UrlGlobalsData.TESTINGMODE"] <- "URLGLOBALS_TESTINGMODE";
        }
        return ::jstatic["UrlGlobalsData.TESTINGMODE"];
    }
    function staticSet_TESTINGMODE(value) {
        ::jstatic["UrlGlobalsData.TESTINGMODE"] <- value;
        return value;
    };
    function staticGet_TESTINGHTMLPATH() {
        if (!("UrlGlobalsData.TESTINGHTMLPATH" in ::jstatic)) {
            ::jstatic["UrlGlobalsData.TESTINGHTMLPATH"] <- null;
            ::jstatic["UrlGlobalsData.TESTINGHTMLPATH"] <- "URLGLOBALS_TESTINGHTMLPATH";
        }
        return ::jstatic["UrlGlobalsData.TESTINGHTMLPATH"];
    }
    function staticSet_TESTINGHTMLPATH(value) {
        ::jstatic["UrlGlobalsData.TESTINGHTMLPATH"] <- value;
        return value;
    };
    function staticGet_MAINPATH() {
        if (!("UrlGlobalsData.MAINPATH" in ::jstatic)) {
            ::jstatic["UrlGlobalsData.MAINPATH"] <- null;
            ::jstatic["UrlGlobalsData.MAINPATH"] <- "URLGLOBALS_MAINPATH";
        }
        return ::jstatic["UrlGlobalsData.MAINPATH"];
    }
    function staticSet_MAINPATH(value) {
        ::jstatic["UrlGlobalsData.MAINPATH"] <- value;
        return value;
    };
    

    function jinit_UrlGlobalsData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UrlGlobalsData();
        return this;
    }
}


