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
// package org.allbinary.logic.visual.dhtml.html.input

::HtmlInputData <- class(::JObject) {
    static jclassname = "HtmlInputData";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "HtmlInputData"];
    TEXT = null;
    RADIO = null;
    CHECKBOX = null;
    HIDDEN = null;
    IMAGE = null;
    PASSWORD = null;
    RESET = null;
    SUBMIT = null;
    TYPES = null;

    function initFields_HtmlInputData() {
        this.TEXT = "text";
        this.RADIO = "radio";
        this.CHECKBOX = "checkbox";
        this.HIDDEN = "hidden";
        this.IMAGE = "image";
        this.PASSWORD = "password";
        this.RESET = "reset";
        this.SUBMIT = "submit";
        this.TYPES = [this.TEXT, this.RADIO, this.CHECKBOX, this.HIDDEN, this.IMAGE, this.PASSWORD, this.RADIO, this.RESET, this.SUBMIT];
    }

    function jinit_HtmlInputData_0() {
        if (::HtmlInputData.jclinitstate[0] != 3) ::jclinit(::HtmlInputData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HtmlInputData();
        return this;
    }
    function staticGet_instance() {
        if (::HtmlInputData.jclinitstate[0] != 3) {
            ::jclinit(::HtmlInputData);
            if (!("HtmlInputData.instance" in ::jstatic)) {
                ::jstatic["HtmlInputData.instance"] <- null;
                ::jstatic["HtmlInputData.instance"] <- ::HtmlInputData().jinit_HtmlInputData_0();
            }
        }
        return ::jstatic["HtmlInputData.instance"];
    }
    function staticSet_instance(value) {
        if (::HtmlInputData.jclinitstate[0] != 3) ::jclinit(::HtmlInputData);
        ::jstatic["HtmlInputData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HtmlInputData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::HtmlInputData.staticGet_instance();
    }
}


