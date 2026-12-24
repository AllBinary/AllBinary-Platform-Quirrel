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

::HtmlMetaAttributeDataFactory <- class(::JObject) {
    static jclassname = "HtmlMetaAttributeDataFactory";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.head.meta";
    static jinterfaces = " ";
    static jclinitstate = [0, "HtmlMetaAttributeDataFactory"];
    NAME = null;
    HTTP_EQUIV = null;
    CONTENT = null;

    function initFields_HtmlMetaAttributeDataFactory() {
        this.NAME = ::HtmlMetaAttributeData().jinit_HtmlMetaAttributeData_2(0, "HTMLMETA_ATTRIBUTE_NAME");
        this.HTTP_EQUIV = ::HtmlMetaAttributeData().jinit_HtmlMetaAttributeData_2(1, "HTMLMETA_ATTRIBUTE_HTTPEQUIV");
        this.CONTENT = ::HtmlMetaAttributeData().jinit_HtmlMetaAttributeData_2(2, "HTMLMETA_ATTRIBUTE_CONTENT");
    }
    function staticGet_instance() {
        if (::HtmlMetaAttributeDataFactory.jclinitstate[0] != 3) {
            ::jclinit(::HtmlMetaAttributeDataFactory);
            if (!("HtmlMetaAttributeDataFactory.instance" in ::jstatic)) {
                ::jstatic["HtmlMetaAttributeDataFactory.instance"] <- null;
                ::jstatic["HtmlMetaAttributeDataFactory.instance"] <- ::HtmlMetaAttributeDataFactory().jinit_HtmlMetaAttributeDataFactory_0();
            }
        }
        return ::jstatic["HtmlMetaAttributeDataFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::HtmlMetaAttributeDataFactory.jclinitstate[0] != 3) ::jclinit(::HtmlMetaAttributeDataFactory);
        ::jstatic["HtmlMetaAttributeDataFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HtmlMetaAttributeDataFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::HtmlMetaAttributeDataFactory.staticGet_instance();
    }
    

    function jinit_HtmlMetaAttributeDataFactory_0() {
        if (::HtmlMetaAttributeDataFactory.jclinitstate[0] != 3) ::jclinit(::HtmlMetaAttributeDataFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HtmlMetaAttributeDataFactory();
        return this;
    }
}


