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

::UrlGlobalsInterface <- class(::JObject) {
    static jclassname = "UrlGlobalsInterface";
    static jpackage = "org.allbinary.globals";
    static jinterfaces = " ";

    function initFields_UrlGlobalsInterface() {
    }

    function jinit_UrlGlobalsInterface_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UrlGlobalsInterface();
        return this;
    }
    

    function getMainPath_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function getTestHtmlPath_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function getWebappPath_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function isTestingMode_0() {
        return false;
    }
}


