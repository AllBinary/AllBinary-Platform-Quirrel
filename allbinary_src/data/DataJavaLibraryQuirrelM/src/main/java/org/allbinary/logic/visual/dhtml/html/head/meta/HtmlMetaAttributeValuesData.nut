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

::HtmlMetaAttributeValuesData <- class(::JObject) {
    static jclassname = "HtmlMetaAttributeValuesData";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.head.meta";
    static jinterfaces = " ";
    static jclinitstate = [0, "HtmlMetaAttributeValuesData"];
    ABSTRACT = null;
    DESCRIPTION = null;
    KEYWORDS = null;

    function initFields_HtmlMetaAttributeValuesData() {
        this.ABSTRACT = "abstract";
        this.DESCRIPTION = "description";
        this.KEYWORDS = "keywords";
    }
    function staticGet_instance() {
        if (::HtmlMetaAttributeValuesData.jclinitstate[0] != 3) {
            ::jclinit(::HtmlMetaAttributeValuesData);
            if (!("HtmlMetaAttributeValuesData.instance" in ::jstatic)) {
                ::jstatic["HtmlMetaAttributeValuesData.instance"] <- null;
                ::jstatic["HtmlMetaAttributeValuesData.instance"] <- ::HtmlMetaAttributeValuesData().jinit_HtmlMetaAttributeValuesData_0();
            }
        }
        return ::jstatic["HtmlMetaAttributeValuesData.instance"];
    }
    function staticSet_instance(value) {
        if (::HtmlMetaAttributeValuesData.jclinitstate[0] != 3) ::jclinit(::HtmlMetaAttributeValuesData);
        ::jstatic["HtmlMetaAttributeValuesData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HtmlMetaAttributeValuesData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::HtmlMetaAttributeValuesData.staticGet_instance();
    }
    

    function jinit_HtmlMetaAttributeValuesData_0() {
        if (::HtmlMetaAttributeValuesData.jclinitstate[0] != 3) ::jclinit(::HtmlMetaAttributeValuesData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HtmlMetaAttributeValuesData();
        return this;
    }
}


