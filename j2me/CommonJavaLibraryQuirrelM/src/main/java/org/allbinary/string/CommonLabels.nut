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
// package org.allbinary.string

::CommonLabels <- class(::JObject) {
    static jclassname = "CommonLabels";
    static jpackage = "org.allbinary.string";
    static jinterfaces = " ";
    static jclinitstate = [0, "CommonLabels"];
    WIDTH_LABEL = null;
    HEIGHT_LABEL = null;
    END_LABEL = null;
    TOTAL_LABEL = null;
    INDEX_LABEL = null;
    START_LABEL = null;
    COMMAND_LABEL = null;
    NAME_LABEL = null;
    START = null;
    ELAPSED = null;
    CURRENT = null;
    NEXT = null;
    ITEM_LABEL = null;
    RESULT_ = null;
    COLON_SEP = null;

    function initFields_CommonLabels() {
        this.WIDTH_LABEL = " Width: ";
        this.HEIGHT_LABEL = " Height: ";
        this.END_LABEL = "End: ";
        this.TOTAL_LABEL = "Total: ";
        this.INDEX_LABEL = "index: ";
        this.START_LABEL = "Start: ";
        this.COMMAND_LABEL = "Command: ";
        this.NAME_LABEL = "Name: ";
        this.START = this.START_LABEL;
        this.ELAPSED = " Elapsed: ";
        this.CURRENT = " Current: ";
        this.NEXT = "Next";
        this.ITEM_LABEL = "Item: ";
        this.RESULT_ = "Result: ";
        this.COLON_SEP = ": ";
    }

    function jinit_CommonLabels_0() {
        if (::CommonLabels.jclinitstate[0] != 3) ::jclinit(::CommonLabels);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CommonLabels();
        return this;
    }
    function staticGet_instance() {
        if (::CommonLabels.jclinitstate[0] != 3) {
            ::jclinit(::CommonLabels);
            if (!("CommonLabels.instance" in ::jstatic)) {
                ::jstatic["CommonLabels.instance"] <- null;
                ::jstatic["CommonLabels.instance"] <- ::CommonLabels().jinit_CommonLabels_0();
            }
        }
        return ::jstatic["CommonLabels.instance"];
    }
    function staticSet_instance(value) {
        if (::CommonLabels.jclinitstate[0] != 3) ::jclinit(::CommonLabels);
        ::jstatic["CommonLabels.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CommonLabels, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CommonLabels.staticGet_instance();
    }
}


