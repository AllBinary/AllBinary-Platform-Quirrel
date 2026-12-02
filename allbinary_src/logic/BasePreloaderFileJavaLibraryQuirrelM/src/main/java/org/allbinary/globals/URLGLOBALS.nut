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

::URLGLOBALS <- class(::JObject) {
    static jclassname = "URLGLOBALS";
    static jpackage = "org.allbinary.globals";
    static jinterfaces = " ";

    function initFields_URLGLOBALS() {
    }

    function jinit_URLGLOBALS_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_URLGLOBALS();
        return this;
    }
    function staticGet_urlGlobalsInterface() {
        if (!("URLGLOBALS.urlGlobalsInterface" in ::jstatic)) {
            ::jstatic["URLGLOBALS.urlGlobalsInterface"] <- null;
            ::jstatic["URLGLOBALS.urlGlobalsInterface"] <- ::AppUrlGlobals.staticGet_NULL_APP_URL_GLOBALS();
        }
        return ::jstatic["URLGLOBALS.urlGlobalsInterface"];
    }
    function staticSet_urlGlobalsInterface(value) {
        ::jstatic["URLGLOBALS.urlGlobalsInterface"] <- value;
        return value;
    };
    

    function init_1(urlGlobalsInterface) {
        ::URLGLOBALS.staticSet_urlGlobalsInterface(urlGlobalsInterface);
    }
    

    function isTestingMode_0() {
        return ::URLGLOBALS.staticGet_urlGlobalsInterface().isTestingMode_0();
    }
    

    function getWebappPath_0() {
        return ::URLGLOBALS.staticGet_urlGlobalsInterface().getWebappPath_0();
    }
    

    function getTestHtmlPath_0() {
        return ::URLGLOBALS.staticGet_urlGlobalsInterface().getTestHtmlPath_0();
    }
    

    function getMainPath_0() {
        return ::URLGLOBALS.staticGet_urlGlobalsInterface().getMainPath_0();
    }
}


