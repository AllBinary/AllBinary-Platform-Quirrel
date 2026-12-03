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
 * II
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.includes.meta

::MetasValidation <- class(::Validation) {
    static jclassname = "MetasValidation";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.includes.meta";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    storeFrontInterface = null;
    metaValidationVector = null;

    function initFields_MetasValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
    }
    

    // jquirrel overload: String
    function jinit_MetasValidation_1_jo1(storeName) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_MetasValidation();
        this.storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
        this.metaValidationVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local contentValue = (::jcall(this.storeFrontInterface, "getName_0") + " E-Commerce Site");
        local keywordsMetaValidation = ::MetaValidation().jinit_MetaValidation_4(::HtmlMetaAttributeDataFactory.getInstance_0().NAME, "Keywords", ::HtmlMetaAttributeValuesData.getInstance_0().KEYWORDS, contentValue);
        local abstractMetaValidation = ::MetaValidation().jinit_MetaValidation_4(::HtmlMetaAttributeDataFactory.getInstance_0().NAME, "Abstract", ::HtmlMetaAttributeValuesData.getInstance_0().ABSTRACT, contentValue);
        local descriptionMetaValidation = ::MetaValidation().jinit_MetaValidation_4(::HtmlMetaAttributeDataFactory.getInstance_0().NAME, "Description", ::HtmlMetaAttributeValuesData.getInstance_0().DESCRIPTION, contentValue);
        this.metaValidationVector.add_1(keywordsMetaValidation);
        this.metaValidationVector.add_1(abstractMetaValidation);
        this.metaValidationVector.add_1(descriptionMetaValidation);
        return this;
    }
    

    // jquirrel overload: Document
    function jinit_MetasValidation_1_jo2(document) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_MetasValidation();
        throw ::Exception().jinit_Exception_1(::CommonStrings.getInstance_0().NOT_IMPLEMENTED);
        return this;
    }

    // Quirrel: Java overloads of jinit_MetasValidation_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_MetasValidation_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.jinit_MetasValidation_1_jo1(jarg0);
        return this.jinit_MetasValidation_1_jo2(jarg0);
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
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::HtmlMetasData.getInstance_0().NAME);
        local metaArray = this.metaValidationVector.toArrayType_1(::jnewarray(this.metaValidationVector.size_0(), null));
        local size = metaArray.len();
        for (local i = 0; (i < size); i++) {
            local metaValidation = metaArray[i];
            node.appendChild_1(metaValidation.toXmlNode_1(document));
        }
        return node;
    }
}


