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
 * III
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.includes.meta

::MetaValidation <- class(::Validation) {
    static jclassname = "MetaValidation";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.includes.meta";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    label = null;
    name = null;
    httpEquiv = null;
    content = null;

    function initFields_MetaValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.name = null;
        this.httpEquiv = null;
        ;
    }
    

    function jinit_MetaValidation_4(htmlMetaAttributeData, label, attributeValue, contentValue) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_MetaValidation();
        this.label = label;
        if (::jcall(htmlMetaAttributeData, "equals_1", ::HtmlMetaAttributeDataFactory.getInstance_0().HTTP_EQUIV)) {
            this.httpEquiv = attributeValue;
        } else if (::jcall(htmlMetaAttributeData, "equals_1", ::HtmlMetaAttributeDataFactory.getInstance_0().NAME)) {
            this.name = attributeValue;
        }
        this.content = contentValue;
        return this;
    }
    

    function jinit_MetaValidation_1(document) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_MetaValidation();
        throw ::Exception().jinit_Exception_1(::CommonStrings.getInstance_0().NOT_IMPLEMENTED);
        return this;
    }
    

    function isValid_0() {
        try {
            local valid = true;
            return valid;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function validationInfo_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
            } else {
                throw jcaught1;
            }
        }
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local htmlMetaAttributeDataFactory = ::HtmlMetaAttributeDataFactory.getInstance_0();
        hashMap.put_2(::jcall(::HtmlMetaData.getInstance_0().LABEL, "toString_0"), this.label);
        hashMap.put_2(::jcall(htmlMetaAttributeDataFactory.NAME, "toString_0"), this.name);
        hashMap.put_2(::jcall(htmlMetaAttributeDataFactory.HTTP_EQUIV, "toString_0"), this.httpEquiv);
        hashMap.put_2(::jcall(htmlMetaAttributeDataFactory.CONTENT, "toString_0"), this.content);
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::jcall(::HtmlMetaData.getInstance_0().NAME, "toString_0"), this.toHashMap_0());
        return node;
    }
}


