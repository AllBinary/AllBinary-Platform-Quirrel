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
    static jclinitstate = [0, "GenericConfigData"];

    function initFields_GenericConfigData() {
    }
    function staticGet_RELATIVE_PATH() {
        if (::GenericConfigData.jclinitstate[0] != 3) {
            ::jclinit(::GenericConfigData);
            if (!("GenericConfigData.RELATIVE_PATH" in ::jstatic)) {
                ::jstatic["GenericConfigData.RELATIVE_PATH"] <- null;
                ::jstatic["GenericConfigData.RELATIVE_PATH"] <- "./";
            }
        }
        return ::jstatic["GenericConfigData.RELATIVE_PATH"];
    }
    function staticSet_RELATIVE_PATH(value) {
        if (::GenericConfigData.jclinitstate[0] != 3) ::jclinit(::GenericConfigData);
        ::jstatic["GenericConfigData.RELATIVE_PATH"] <- value;
        return value;
    };
    function staticGet_CONFIG_PATH() {
        if (::GenericConfigData.jclinitstate[0] != 3) {
            ::jclinit(::GenericConfigData);
            if (!("GenericConfigData.CONFIG_PATH" in ::jstatic)) {
                ::jstatic["GenericConfigData.CONFIG_PATH"] <- null;
                ::jstatic["GenericConfigData.CONFIG_PATH"] <- "modules/configs/";
            }
        }
        return ::jstatic["GenericConfigData.CONFIG_PATH"];
    }
    function staticSet_CONFIG_PATH(value) {
        if (::GenericConfigData.jclinitstate[0] != 3) ::jclinit(::GenericConfigData);
        ::jstatic["GenericConfigData.CONFIG_PATH"] <- value;
        return value;
    };
    function staticGet_MODULE_RELATIVE_PATH() {
        if (::GenericConfigData.jclinitstate[0] != 3) {
            ::jclinit(::GenericConfigData);
            if (!("GenericConfigData.MODULE_RELATIVE_PATH" in ::jstatic)) {
                ::jstatic["GenericConfigData.MODULE_RELATIVE_PATH"] <- null;
                ::jstatic["GenericConfigData.MODULE_RELATIVE_PATH"] <- ((::GenericConfigData.staticGet_RELATIVE_PATH() + ::GenericConfigData.staticGet_CONFIG_PATH()) + "allbinary/input/automation/module/");
            }
        }
        return ::jstatic["GenericConfigData.MODULE_RELATIVE_PATH"];
    }
    function staticSet_MODULE_RELATIVE_PATH(value) {
        if (::GenericConfigData.jclinitstate[0] != 3) ::jclinit(::GenericConfigData);
        ::jstatic["GenericConfigData.MODULE_RELATIVE_PATH"] <- value;
        return value;
    };
    function staticGet_GAME_MODULE_RELATIVE_PATH() {
        if (::GenericConfigData.jclinitstate[0] != 3) {
            ::jclinit(::GenericConfigData);
            if (!("GenericConfigData.GAME_MODULE_RELATIVE_PATH" in ::jstatic)) {
                ::jstatic["GenericConfigData.GAME_MODULE_RELATIVE_PATH"] <- null;
                ::jstatic["GenericConfigData.GAME_MODULE_RELATIVE_PATH"] <- (::GenericConfigData.staticGet_MODULE_RELATIVE_PATH() + "game/");
            }
        }
        return ::jstatic["GenericConfigData.GAME_MODULE_RELATIVE_PATH"];
    }
    function staticSet_GAME_MODULE_RELATIVE_PATH(value) {
        if (::GenericConfigData.jclinitstate[0] != 3) ::jclinit(::GenericConfigData);
        ::jstatic["GenericConfigData.GAME_MODULE_RELATIVE_PATH"] <- value;
        return value;
    };
    function staticGet_MMO_GAME_MODULE_RELATIVE_PATH() {
        if (::GenericConfigData.jclinitstate[0] != 3) {
            ::jclinit(::GenericConfigData);
            if (!("GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH" in ::jstatic)) {
                ::jstatic["GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH"] <- null;
                ::jstatic["GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH"] <- (::GenericConfigData.staticGet_GAME_MODULE_RELATIVE_PATH() + "mmog/");
            }
        }
        return ::jstatic["GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH"];
    }
    function staticSet_MMO_GAME_MODULE_RELATIVE_PATH(value) {
        if (::GenericConfigData.jclinitstate[0] != 3) ::jclinit(::GenericConfigData);
        ::jstatic["GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH"] <- value;
        return value;
    };
    function staticGet_FREE_MMO_GAME_MODULE_RELATIVE_PATH() {
        if (::GenericConfigData.jclinitstate[0] != 3) {
            ::jclinit(::GenericConfigData);
            if (!("GenericConfigData.FREE_MMO_GAME_MODULE_RELATIVE_PATH" in ::jstatic)) {
                ::jstatic["GenericConfigData.FREE_MMO_GAME_MODULE_RELATIVE_PATH"] <- null;
                ::jstatic["GenericConfigData.FREE_MMO_GAME_MODULE_RELATIVE_PATH"] <- "free/";
            }
        }
        return ::jstatic["GenericConfigData.FREE_MMO_GAME_MODULE_RELATIVE_PATH"];
    }
    function staticSet_FREE_MMO_GAME_MODULE_RELATIVE_PATH(value) {
        if (::GenericConfigData.jclinitstate[0] != 3) ::jclinit(::GenericConfigData);
        ::jstatic["GenericConfigData.FREE_MMO_GAME_MODULE_RELATIVE_PATH"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GenericConfigData, ["RELATIVE_PATH", "CONFIG_PATH", "MODULE_RELATIVE_PATH", "GAME_MODULE_RELATIVE_PATH", "MMO_GAME_MODULE_RELATIVE_PATH", "FREE_MMO_GAME_MODULE_RELATIVE_PATH"]);
    }
    

    function jinit_GenericConfigData_0() {
        if (::GenericConfigData.jclinitstate[0] != 3) ::jclinit(::GenericConfigData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericConfigData();
        return this;
    }
}


