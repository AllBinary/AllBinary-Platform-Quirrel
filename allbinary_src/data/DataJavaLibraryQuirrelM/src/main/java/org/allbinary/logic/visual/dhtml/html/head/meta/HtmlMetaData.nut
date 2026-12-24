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

::HtmlMetaData <- class(::JObject) {
    static jclassname = "HtmlMetaData";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.head.meta";
    static jinterfaces = " ";
    static jclinitstate = [0, "HtmlMetaData"];
    NAME = null;
    LABEL = null;
    VALUE = null;

    function initFields_HtmlMetaData() {
        this.NAME = "HTMLMETA_NAME";
        this.LABEL = "HTMLMETA_LABEL";
        this.VALUE = "meta";
    }
    function staticGet_instance() {
        if (::HtmlMetaData.jclinitstate[0] != 3) {
            ::jclinit(::HtmlMetaData);
            if (!("HtmlMetaData.instance" in ::jstatic)) {
                ::jstatic["HtmlMetaData.instance"] <- null;
                ::jstatic["HtmlMetaData.instance"] <- ::HtmlMetaData().jinit_HtmlMetaData_0();
            }
        }
        return ::jstatic["HtmlMetaData.instance"];
    }
    function staticSet_instance(value) {
        if (::HtmlMetaData.jclinitstate[0] != 3) ::jclinit(::HtmlMetaData);
        ::jstatic["HtmlMetaData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HtmlMetaData, ["instance"]);
    }
    

    function jinit_HtmlMetaData_0() {
        if (::HtmlMetaData.jclinitstate[0] != 3) ::jclinit(::HtmlMetaData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HtmlMetaData();
        return this;
    }
    

    function getInstance_0() {
        return ::HtmlMetaData.staticGet_instance();
    }
}


