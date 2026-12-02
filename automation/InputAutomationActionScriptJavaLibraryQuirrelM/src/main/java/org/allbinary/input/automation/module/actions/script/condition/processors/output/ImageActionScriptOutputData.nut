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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output

::ImageActionScriptOutputData <- class(::JObject) {
    static jclassname = "ImageActionScriptOutputData";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ";

    function initFields_ImageActionScriptOutputData() {
    }
    function staticGet_NAME() {
        if (!("ImageActionScriptOutputData.NAME" in ::jstatic)) {
            ::jstatic["ImageActionScriptOutputData.NAME"] <- null;
            ::jstatic["ImageActionScriptOutputData.NAME"] <- "IMAGE_ACTION_OUTPUT_NAME";
        }
        return ::jstatic["ImageActionScriptOutputData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["ImageActionScriptOutputData.NAME"] <- value;
        return value;
    };
    function staticGet_SAVE() {
        if (!("ImageActionScriptOutputData.SAVE" in ::jstatic)) {
            ::jstatic["ImageActionScriptOutputData.SAVE"] <- null;
            ::jstatic["ImageActionScriptOutputData.SAVE"] <- "SAVE_IMAGE_ACTION_OUTPUT_NAME";
        }
        return ::jstatic["ImageActionScriptOutputData.SAVE"];
    }
    function staticSet_SAVE(value) {
        ::jstatic["ImageActionScriptOutputData.SAVE"] <- value;
        return value;
    };
    function staticGet_DISPLAY() {
        if (!("ImageActionScriptOutputData.DISPLAY" in ::jstatic)) {
            ::jstatic["ImageActionScriptOutputData.DISPLAY"] <- null;
            ::jstatic["ImageActionScriptOutputData.DISPLAY"] <- "DISPLAY_IMAGE_ACTION_OUTPUT_NAME";
        }
        return ::jstatic["ImageActionScriptOutputData.DISPLAY"];
    }
    function staticSet_DISPLAY(value) {
        ::jstatic["ImageActionScriptOutputData.DISPLAY"] <- value;
        return value;
    };
    function staticGet_TYPE() {
        if (!("ImageActionScriptOutputData.TYPE" in ::jstatic)) {
            ::jstatic["ImageActionScriptOutputData.TYPE"] <- null;
            ::jstatic["ImageActionScriptOutputData.TYPE"] <- "TYPE_IMAGE_ACTION_OUTPUT_NAME";
        }
        return ::jstatic["ImageActionScriptOutputData.TYPE"];
    }
    function staticSet_TYPE(value) {
        ::jstatic["ImageActionScriptOutputData.TYPE"] <- value;
        return value;
    };
    function staticGet_TYPES() {
        if (!("ImageActionScriptOutputData.TYPES" in ::jstatic)) {
            ::jstatic["ImageActionScriptOutputData.TYPES"] <- null;
            ::jstatic["ImageActionScriptOutputData.TYPES"] <- "TYPES_IMAGE_ACTION_OUTPUT_NAME";
        }
        return ::jstatic["ImageActionScriptOutputData.TYPES"];
    }
    function staticSet_TYPES(value) {
        ::jstatic["ImageActionScriptOutputData.TYPES"] <- value;
        return value;
    };
    

    function jinit_ImageActionScriptOutputData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageActionScriptOutputData();
        return this;
    }
}


