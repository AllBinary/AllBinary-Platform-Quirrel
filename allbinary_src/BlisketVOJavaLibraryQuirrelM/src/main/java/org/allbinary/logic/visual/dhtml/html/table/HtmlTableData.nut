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
// package org.allbinary.logic.visual.dhtml.html.table

::HtmlTableData <- class(::JObject) {
    static jclassname = "HtmlTableData";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.table";
    static jinterfaces = " ";
    static jclinitstate = [0, "HtmlTableData"];
    LEFT = null;
    RIGHT = null;
    NONE = null;
    TOP = null;
    BOTTOM = null;
    TOPBOT = null;
    SIDES = null;
    ALL = null;
    BORDERED = null;
    BASIC = null;
    ROWS = null;
    FRAMES = null;

    function initFields_HtmlTableData() {
        this.LEFT = ::CommonStrings.getInstance_0().LEFT;
        this.RIGHT = ::CommonStrings.getInstance_0().RIGHT;
        this.NONE = "none";
        this.TOP = "top";
        this.BOTTOM = "bottom";
        this.TOPBOT = "topbot";
        this.SIDES = "sides";
        this.ALL = "all";
        this.BORDERED = "border";
        this.BASIC = "basic";
        this.ROWS = "rows";
        this.FRAMES = [this.NONE, this.TOP, this.BOTTOM, this.TOPBOT, this.SIDES, this.ALL, this.BORDERED];
    }

    function jinit_HtmlTableData_0() {
        if (::HtmlTableData.jclinitstate[0] != 3) ::jclinit(::HtmlTableData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HtmlTableData();
        return this;
    }
    function staticGet_instance() {
        if (::HtmlTableData.jclinitstate[0] != 3) {
            ::jclinit(::HtmlTableData);
            if (!("HtmlTableData.instance" in ::jstatic)) {
                ::jstatic["HtmlTableData.instance"] <- null;
                ::jstatic["HtmlTableData.instance"] <- ::HtmlTableData().jinit_HtmlTableData_0();
            }
        }
        return ::jstatic["HtmlTableData.instance"];
    }
    function staticSet_instance(value) {
        if (::HtmlTableData.jclinitstate[0] != 3) ::jclinit(::HtmlTableData);
        ::jstatic["HtmlTableData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HtmlTableData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::HtmlTableData.staticGet_instance();
    }
}


