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
// package org.allbinary.input.automation.robot

::TempInputRobotNames <- class(::JObject) {
    static jclassname = "TempInputRobotNames";
    static jpackage = "org.allbinary.input.automation.robot";
    static jinterfaces = " ";

    function initFields_TempInputRobotNames() {
    }
    function staticGet_LOW_NAME() {
        if (!("TempInputRobotNames.LOW_NAME" in ::jstatic)) {
            ::jstatic["TempInputRobotNames.LOW_NAME"] <- null;
            ::jstatic["TempInputRobotNames.LOW_NAME"] <- "Low Level";
        }
        return ::jstatic["TempInputRobotNames.LOW_NAME"];
    }
    function staticSet_LOW_NAME(value) {
        ::jstatic["TempInputRobotNames.LOW_NAME"] <- value;
        return value;
    };
    function staticGet_SYS_NAME() {
        if (!("TempInputRobotNames.SYS_NAME" in ::jstatic)) {
            ::jstatic["TempInputRobotNames.SYS_NAME"] <- null;
            ::jstatic["TempInputRobotNames.SYS_NAME"] <- "System Drivers";
        }
        return ::jstatic["TempInputRobotNames.SYS_NAME"];
    }
    function staticSet_SYS_NAME(value) {
        ::jstatic["TempInputRobotNames.SYS_NAME"] <- value;
        return value;
    };
    function staticGet_DX_NAME() {
        if (!("TempInputRobotNames.DX_NAME" in ::jstatic)) {
            ::jstatic["TempInputRobotNames.DX_NAME"] <- null;
            ::jstatic["TempInputRobotNames.DX_NAME"] <- "DirectX";
        }
        return ::jstatic["TempInputRobotNames.DX_NAME"];
    }
    function staticSet_DX_NAME(value) {
        ::jstatic["TempInputRobotNames.DX_NAME"] <- value;
        return value;
    };
    

    function jinit_TempInputRobotNames_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TempInputRobotNames();
        return this;
    }
}


