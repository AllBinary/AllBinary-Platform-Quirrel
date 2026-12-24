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

//implements
::AppUrlGlobals <- class(::UrlGlobalsInterface) {
    static jclassname = "AppUrlGlobals";
    static jpackage = "org.allbinary.globals";
    static jinterfaces = " ";
    static jclinitstate = [0, "AppUrlGlobals"];
    path = null;

    function initFields_AppUrlGlobals() {
        this.path = ::StringUtil.getInstance_0().EMPTY_STRING;
    }

    function jinit_AppUrlGlobals_0() {
        if (::AppUrlGlobals.jclinitstate[0] != 3) ::jclinit(::AppUrlGlobals);
        ::UrlGlobalsInterface.jinit_UrlGlobalsInterface_0.call(this);
        this.initFields_AppUrlGlobals();
        return this;
    }
    function staticGet_NULL_APP_URL_GLOBALS() {
        if (::AppUrlGlobals.jclinitstate[0] != 3) {
            ::jclinit(::AppUrlGlobals);
            if (!("AppUrlGlobals.NULL_APP_URL_GLOBALS" in ::jstatic)) {
                ::jstatic["AppUrlGlobals.NULL_APP_URL_GLOBALS"] <- null;
                ::jstatic["AppUrlGlobals.NULL_APP_URL_GLOBALS"] <- ::AppUrlGlobals().jinit_AppUrlGlobals_0();
            }
        }
        return ::jstatic["AppUrlGlobals.NULL_APP_URL_GLOBALS"];
    }
    function staticSet_NULL_APP_URL_GLOBALS(value) {
        if (::AppUrlGlobals.jclinitstate[0] != 3) ::jclinit(::AppUrlGlobals);
        ::jstatic["AppUrlGlobals.NULL_APP_URL_GLOBALS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AppUrlGlobals, ["NULL_APP_URL_GLOBALS"]);
    }
    

    function isTestingMode_0() {
        return false;
    }
    

    function getWebappPath_0() {
        return this.path;
    }
    

    function setWebappPath_1(path) {
        this.path = path;
        if (!((::jcall(this.path, "endsWith_1", "\\") || ::jcall(this.path, "endsWith_1", "/")))) {
            this.path = (this.path + "\\");
        }
    }
    

    function getTestHtmlPath_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function getMainPath_0() {
        return this.path;
    }
}


