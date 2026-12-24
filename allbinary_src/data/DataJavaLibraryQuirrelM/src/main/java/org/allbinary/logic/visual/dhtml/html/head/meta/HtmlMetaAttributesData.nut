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

::HtmlMetaAttributesData <- class(::JObject) {
    static jclassname = "HtmlMetaAttributesData";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.head.meta";
    static jinterfaces = " ";
    static jclinitstate = [0, "HtmlMetaAttributesData"];
    NAME_VALUE = null;
    HTTP_EQUIV_VALUE = null;

    function initFields_HtmlMetaAttributesData() {
        this.NAME_VALUE = "name";
        this.HTTP_EQUIV_VALUE = "http-equiv";
    }
    function staticGet_instance() {
        if (::HtmlMetaAttributesData.jclinitstate[0] != 3) {
            ::jclinit(::HtmlMetaAttributesData);
            if (!("HtmlMetaAttributesData.instance" in ::jstatic)) {
                ::jstatic["HtmlMetaAttributesData.instance"] <- null;
                ::jstatic["HtmlMetaAttributesData.instance"] <- ::HtmlMetaAttributesData().jinit_HtmlMetaAttributesData_0();
            }
        }
        return ::jstatic["HtmlMetaAttributesData.instance"];
    }
    function staticSet_instance(value) {
        if (::HtmlMetaAttributesData.jclinitstate[0] != 3) ::jclinit(::HtmlMetaAttributesData);
        ::jstatic["HtmlMetaAttributesData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HtmlMetaAttributesData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::HtmlMetaAttributesData.staticGet_instance();
    }
    

    function jinit_HtmlMetaAttributesData_0() {
        if (::HtmlMetaAttributesData.jclinitstate[0] != 3) ::jclinit(::HtmlMetaAttributesData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HtmlMetaAttributesData();
        return this;
    }
}


