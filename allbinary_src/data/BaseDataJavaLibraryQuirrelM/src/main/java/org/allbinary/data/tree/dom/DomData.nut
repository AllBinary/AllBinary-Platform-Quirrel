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
// package org.allbinary.data.tree.dom

::DomData <- class(::JObject) {
    static jclassname = "DomData";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";

    function initFields_DomData() {
    }
    function staticGet_ID() {
        if (!("DomData.ID" in ::jstatic)) {
            ::jstatic["DomData.ID"] <- null;
            ::jstatic["DomData.ID"] <- "id";
        }
        return ::jstatic["DomData.ID"];
    }
    function staticSet_ID(value) {
        ::jstatic["DomData.ID"] <- value;
        return value;
    };
    function staticGet_CHILD() {
        if (!("DomData.CHILD" in ::jstatic)) {
            ::jstatic["DomData.CHILD"] <- null;
            ::jstatic["DomData.CHILD"] <- "child";
        }
        return ::jstatic["DomData.CHILD"];
    }
    function staticSet_CHILD(value) {
        ::jstatic["DomData.CHILD"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("DomData.NAME" in ::jstatic)) {
            ::jstatic["DomData.NAME"] <- null;
            ::jstatic["DomData.NAME"] <- "name";
        }
        return ::jstatic["DomData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["DomData.NAME"] <- value;
        return value;
    };
    function staticGet_VALUE() {
        if (!("DomData.VALUE" in ::jstatic)) {
            ::jstatic["DomData.VALUE"] <- null;
            ::jstatic["DomData.VALUE"] <- "value";
        }
        return ::jstatic["DomData.VALUE"];
    }
    function staticSet_VALUE(value) {
        ::jstatic["DomData.VALUE"] <- value;
        return value;
    };
    function staticGet_INDEX() {
        if (!("DomData.INDEX" in ::jstatic)) {
            ::jstatic["DomData.INDEX"] <- null;
            ::jstatic["DomData.INDEX"] <- "index";
        }
        return ::jstatic["DomData.INDEX"];
    }
    function staticSet_INDEX(value) {
        ::jstatic["DomData.INDEX"] <- value;
        return value;
    };
    

    function jinit_DomData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DomData();
        return this;
    }
}


