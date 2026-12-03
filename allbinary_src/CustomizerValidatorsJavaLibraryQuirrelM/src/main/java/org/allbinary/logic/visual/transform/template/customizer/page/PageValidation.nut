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
// package org.allbinary.logic.visual.transform.template.customizer.page

::PageValidation <- class(::Validation) {
    static jclassname = "PageValidation";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.page";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    title = null;

    function initFields_PageValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_PageValidation_0() {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_PageValidation();
        this.title = ::TitleValidation().jinit_TitleValidation_0();
        return this;
    }
    

    // jquirrel overload: Document
    function jinit_PageValidation_1_jo1(document) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_PageValidation();
        local node = ::DomSearchHelper.getNode_2(::TitleData.getInstance_0().NAME, document.getElementsByTagName_1(::PageData.getInstance_0().NAME));
        this.title = ::TitleValidation().jinit_TitleValidation_1(node);
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_PageValidation_1_jo2(hashMap) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_PageValidation();
        this.getFormData_1(hashMap);
        return this;
    }

    // Quirrel: Java overloads of jinit_PageValidation_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_PageValidation_1(jarg0) {
        if (::jquirreloverload([jarg0], "Document")) return this.jinit_PageValidation_1_jo1(jarg0);
        return this.jinit_PageValidation_1_jo2(jarg0);
    }
    

    function getFormData_1(hashMap) {
        this.title = ::TitleValidation().jinit_TitleValidation_1(hashMap);
    }
    

    function isValid_0() {
        try {
            local valid = true;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3("PageValidation", this, this.commonStrings.IS_VALID);
            }
            if (!::jcall(this.title.isValid_0(), "booleanValue_0")) {
                valid = false;
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("PageValidation: " + ::jstr(valid)), this, this.commonStrings.IS_VALID);
            }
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
            if (!::jcall(this.title.isValid_0(), "booleanValue_0")) {
                stringBuffer.append_1(this.title.validationInfo_0());
            }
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
        local node = document.createElement_1(::PageData.getInstance_0().NAME);
        node.appendChild_1(this.title.toXmlNode_1(document));
        return node;
    }
}


