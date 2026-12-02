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
// package org.allbinary.logic.control.contraints.display.browser

::DisplayInBrowserContraintsData <- class(::JObject) {
    static jclassname = "DisplayInBrowserContraintsData";
    static jpackage = "org.allbinary.logic.control.contraints.display.browser";
    static jinterfaces = " ";

    function initFields_DisplayInBrowserContraintsData() {
    }
    function staticGet_NAME() {
        if (!("DisplayInBrowserContraintsData.NAME" in ::jstatic)) {
            ::jstatic["DisplayInBrowserContraintsData.NAME"] <- null;
            ::jstatic["DisplayInBrowserContraintsData.NAME"] <- "DISPLAYBROWSERCONSTRAINTS_NAME";
        }
        return ::jstatic["DisplayInBrowserContraintsData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["DisplayInBrowserContraintsData.NAME"] <- value;
        return value;
    };
    function staticGet_FRAMEABLE() {
        if (!("DisplayInBrowserContraintsData.FRAMEABLE" in ::jstatic)) {
            ::jstatic["DisplayInBrowserContraintsData.FRAMEABLE"] <- null;
            ::jstatic["DisplayInBrowserContraintsData.FRAMEABLE"] <- "DISPLAYBROWSERCONSTRAINTS_FRAMEABLE";
        }
        return ::jstatic["DisplayInBrowserContraintsData.FRAMEABLE"];
    }
    function staticSet_FRAMEABLE(value) {
        ::jstatic["DisplayInBrowserContraintsData.FRAMEABLE"] <- value;
        return value;
    };
    function staticGet_MOUNTABLE() {
        if (!("DisplayInBrowserContraintsData.MOUNTABLE" in ::jstatic)) {
            ::jstatic["DisplayInBrowserContraintsData.MOUNTABLE"] <- null;
            ::jstatic["DisplayInBrowserContraintsData.MOUNTABLE"] <- "DISPLAYBROWSERCONSTRAINTS_MOUNTABLE";
        }
        return ::jstatic["DisplayInBrowserContraintsData.MOUNTABLE"];
    }
    function staticSet_MOUNTABLE(value) {
        ::jstatic["DisplayInBrowserContraintsData.MOUNTABLE"] <- value;
        return value;
    };
    function staticGet_QUICKFRAMEABLE() {
        if (!("DisplayInBrowserContraintsData.QUICKFRAMEABLE" in ::jstatic)) {
            ::jstatic["DisplayInBrowserContraintsData.QUICKFRAMEABLE"] <- null;
            ::jstatic["DisplayInBrowserContraintsData.QUICKFRAMEABLE"] <- "DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE";
        }
        return ::jstatic["DisplayInBrowserContraintsData.QUICKFRAMEABLE"];
    }
    function staticSet_QUICKFRAMEABLE(value) {
        ::jstatic["DisplayInBrowserContraintsData.QUICKFRAMEABLE"] <- value;
        return value;
    };
    function staticGet_MOUNTABLELINK() {
        if (!("DisplayInBrowserContraintsData.MOUNTABLELINK" in ::jstatic)) {
            ::jstatic["DisplayInBrowserContraintsData.MOUNTABLELINK"] <- null;
            ::jstatic["DisplayInBrowserContraintsData.MOUNTABLELINK"] <- "DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK";
        }
        return ::jstatic["DisplayInBrowserContraintsData.MOUNTABLELINK"];
    }
    function staticSet_MOUNTABLELINK(value) {
        ::jstatic["DisplayInBrowserContraintsData.MOUNTABLELINK"] <- value;
        return value;
    };
    

    function jinit_DisplayInBrowserContraintsData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DisplayInBrowserContraintsData();
        return this;
    }
}


