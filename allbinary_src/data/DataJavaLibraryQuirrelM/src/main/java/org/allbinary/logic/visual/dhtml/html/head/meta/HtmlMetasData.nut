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
// package org.allbinary.logic.visual.dhtml.html.head.meta

::HtmlMetasData <- class(::JObject) {
    static jclassname = "HtmlMetasData";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.head.meta";
    static jinterfaces = " ";
    static jclinitstate = [0, "HtmlMetasData"];
    NAME = null;

    function initFields_HtmlMetasData() {
        this.NAME = "HTMLMETAS_NAME";
    }
    function staticGet_instance() {
        if (::HtmlMetasData.jclinitstate[0] != 3) {
            ::jclinit(::HtmlMetasData);
            if (!("HtmlMetasData.instance" in ::jstatic)) {
                ::jstatic["HtmlMetasData.instance"] <- null;
                ::jstatic["HtmlMetasData.instance"] <- ::HtmlMetasData().jinit_HtmlMetasData_0();
            }
        }
        return ::jstatic["HtmlMetasData.instance"];
    }
    function staticSet_instance(value) {
        if (::HtmlMetasData.jclinitstate[0] != 3) ::jclinit(::HtmlMetasData);
        ::jstatic["HtmlMetasData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HtmlMetasData, ["instance"]);
    }
    

    function jinit_HtmlMetasData_0() {
        if (::HtmlMetasData.jclinitstate[0] != 3) ::jclinit(::HtmlMetasData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HtmlMetasData();
        return this;
    }
    

    function getInstance_0() {
        return ::HtmlMetasData.staticGet_instance();
    }
}


