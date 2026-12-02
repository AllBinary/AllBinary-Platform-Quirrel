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
// package org.allbinary.input.automation.module.generic

::GenericConfigData <- class(::JObject) {
    static jclassname = "GenericConfigData";
    static jpackage = "org.allbinary.input.automation.module.generic";
    static jinterfaces = " ";

    function initFields_GenericConfigData() {
    }
    function staticGet_RELATIVE_PATH() {
        if (!("GenericConfigData.RELATIVE_PATH" in ::jstatic)) {
            ::jstatic["GenericConfigData.RELATIVE_PATH"] <- null;
            ::jstatic["GenericConfigData.RELATIVE_PATH"] <- "./";
        }
        return ::jstatic["GenericConfigData.RELATIVE_PATH"];
    }
    function staticSet_RELATIVE_PATH(value) {
        ::jstatic["GenericConfigData.RELATIVE_PATH"] <- value;
        return value;
    };
    function staticGet_CONFIG_PATH() {
        if (!("GenericConfigData.CONFIG_PATH" in ::jstatic)) {
            ::jstatic["GenericConfigData.CONFIG_PATH"] <- null;
            ::jstatic["GenericConfigData.CONFIG_PATH"] <- "modules/configs/";
        }
        return ::jstatic["GenericConfigData.CONFIG_PATH"];
    }
    function staticSet_CONFIG_PATH(value) {
        ::jstatic["GenericConfigData.CONFIG_PATH"] <- value;
        return value;
    };
    function staticGet_MODULE_RELATIVE_PATH() {
        if (!("GenericConfigData.MODULE_RELATIVE_PATH" in ::jstatic)) {
            ::jstatic["GenericConfigData.MODULE_RELATIVE_PATH"] <- null;
            ::jstatic["GenericConfigData.MODULE_RELATIVE_PATH"] <- ((::GenericConfigData.staticGet_RELATIVE_PATH() + ::GenericConfigData.staticGet_CONFIG_PATH()) + "allbinary/input/automation/module/");
        }
        return ::jstatic["GenericConfigData.MODULE_RELATIVE_PATH"];
    }
    function staticSet_MODULE_RELATIVE_PATH(value) {
        ::jstatic["GenericConfigData.MODULE_RELATIVE_PATH"] <- value;
        return value;
    };
    function staticGet_GAME_MODULE_RELATIVE_PATH() {
        if (!("GenericConfigData.GAME_MODULE_RELATIVE_PATH" in ::jstatic)) {
            ::jstatic["GenericConfigData.GAME_MODULE_RELATIVE_PATH"] <- null;
            ::jstatic["GenericConfigData.GAME_MODULE_RELATIVE_PATH"] <- (::GenericConfigData.staticGet_MODULE_RELATIVE_PATH() + "game/");
        }
        return ::jstatic["GenericConfigData.GAME_MODULE_RELATIVE_PATH"];
    }
    function staticSet_GAME_MODULE_RELATIVE_PATH(value) {
        ::jstatic["GenericConfigData.GAME_MODULE_RELATIVE_PATH"] <- value;
        return value;
    };
    function staticGet_MMO_GAME_MODULE_RELATIVE_PATH() {
        if (!("GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH" in ::jstatic)) {
            ::jstatic["GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH"] <- null;
            ::jstatic["GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH"] <- (::GenericConfigData.staticGet_GAME_MODULE_RELATIVE_PATH() + "mmog/");
        }
        return ::jstatic["GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH"];
    }
    function staticSet_MMO_GAME_MODULE_RELATIVE_PATH(value) {
        ::jstatic["GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH"] <- value;
        return value;
    };
    function staticGet_FREE_MMO_GAME_MODULE_RELATIVE_PATH() {
        if (!("GenericConfigData.FREE_MMO_GAME_MODULE_RELATIVE_PATH" in ::jstatic)) {
            ::jstatic["GenericConfigData.FREE_MMO_GAME_MODULE_RELATIVE_PATH"] <- null;
            ::jstatic["GenericConfigData.FREE_MMO_GAME_MODULE_RELATIVE_PATH"] <- "free/";
        }
        return ::jstatic["GenericConfigData.FREE_MMO_GAME_MODULE_RELATIVE_PATH"];
    }
    function staticSet_FREE_MMO_GAME_MODULE_RELATIVE_PATH(value) {
        ::jstatic["GenericConfigData.FREE_MMO_GAME_MODULE_RELATIVE_PATH"] <- value;
        return value;
    };
    

    function jinit_GenericConfigData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericConfigData();
        return this;
    }
}


