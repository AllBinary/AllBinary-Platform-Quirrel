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

::WebAppUrlGlobals <- class(::UrlGlobalsInterface) {
    static jclassname = "WebAppUrlGlobals";
    static jpackage = "org.allbinary.globals";
    static jinterfaces = " ";
    path = null;
    isWebappPathSet = false;

    function initFields_WebAppUrlGlobals() {
        this.path = null;
        this.isWebappPathSet = false;
    }

    function jinit_WebAppUrlGlobals_0() {
        ::UrlGlobalsInterface.jinit_UrlGlobalsInterface_0.call(this);
        this.initFields_WebAppUrlGlobals();
        return this;
    }
    

    function isTestingMode_0() {
        return ::InitInfo.getInstance_0().isTesting_0();
    }
    

    function getWebappPath_0() {
        return this.path;
    }
    

    function setWebappPath_1(path) {
        path = path;
        this.isWebappPathSet = true;
    }
    

    function getTestHtmlPath_0() {
        return ::InitInfo.getInstance_0().getTestHtmlPath_0();
    }
    

    function getMainPath_0() {
        local mainPath = ::InitInfo.getInstance_0().getMainPath_0();
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", mainPath)) {
            return mainPath;
        } else if (this.isWebappPathSet) {
            return this.getWebappPath_0();
        } else {
            throw ::Exception().jinit_Exception_1("Webapp Path is not set");
        }
    }
}


