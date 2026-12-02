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
// package org.allbinary.graphics.j2me.workarea

::WorkAreaDom <- class(::JObject) {
    static jclassname = "WorkAreaDom";
    static jpackage = "org.allbinary.graphics.j2me.workarea";
    static jinterfaces = " ";
    name = null;
    canvasNodeList = null;

    function initFields_WorkAreaDom() {
        this.name = null;
        this.canvasNodeList = null;
    }
    function staticGet_WORKAREA() {
        if (!("WorkAreaDom.WORKAREA" in ::jstatic)) {
            ::jstatic["WorkAreaDom.WORKAREA"] <- null;
            ::jstatic["WorkAreaDom.WORKAREA"] <- "workArea";
        }
        return ::jstatic["WorkAreaDom.WORKAREA"];
    }
    function staticSet_WORKAREA(value) {
        ::jstatic["WorkAreaDom.WORKAREA"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("WorkAreaDom.NAME" in ::jstatic)) {
            ::jstatic["WorkAreaDom.NAME"] <- null;
            ::jstatic["WorkAreaDom.NAME"] <- "name";
        }
        return ::jstatic["WorkAreaDom.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["WorkAreaDom.NAME"] <- value;
        return value;
    };
    function staticGet_FRAMES() {
        if (!("WorkAreaDom.FRAMES" in ::jstatic)) {
            ::jstatic["WorkAreaDom.FRAMES"] <- null;
            ::jstatic["WorkAreaDom.FRAMES"] <- "frames";
        }
        return ::jstatic["WorkAreaDom.FRAMES"];
    }
    function staticSet_FRAMES(value) {
        ::jstatic["WorkAreaDom.FRAMES"] <- value;
        return value;
    };
    

    function jinit_WorkAreaDom_1(document) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WorkAreaDom();
        local workAreaNodeList = document.getElementsByTagName_1(::WorkAreaDom.staticGet_WORKAREA());
        if ((workAreaNodeList != null)) {
            local numberOfworkAreas = workAreaNodeList.getLength_0();
            if ((numberOfworkAreas == 1)) {
                local numberOfNodes = workAreaNodeList.getLength_0();
                local nameNode = ::DomHelper.getInstance_0().searchNodeList_2(::WorkAreaDom.staticGet_NAME(), workAreaNodeList.item_1(0).getChildNodes_0());
                local nameTextNode = nameNode.getFirstChild_0();
                this.name = nameTextNode.getNodeValue_0();
            } else {
                throw ::Exception().jinit_Exception_1(("Wrong Number of WorkAreas: " + ::jstr(numberOfworkAreas)));
            }
            this.canvasNodeList = ::DomHelper.getInstance_0().getChildrenWithoutTextNodes_2(::WorkAreaDom.staticGet_FRAMES(), workAreaNodeList.item_1(0).getChildNodes_0());
        } else {
            throw ::Exception().jinit_Exception_1("workArea Node Not Found");
        }
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getCanvasNodes_0() {
        return this.canvasNodeList;
    }
}


