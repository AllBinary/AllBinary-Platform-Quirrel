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
// package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

::HeadingValidation <- class(::Validation) {
    static jclassname = "HeadingValidation";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.hedges.heading";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    title = null;
    logo = null;

    function initFields_HeadingValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
    }
    

    function jinit_HeadingValidation_0() {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_HeadingValidation();
        this.title = ::TitleValidation().jinit_TitleValidation_0();
        this.logo = ::LogoValidation().jinit_LogoValidation_0();
        return this;
    }
    

    // jquirrel overload: Document
    function jinit_HeadingValidation_1_jo1(document) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_HeadingValidation();
        local headingNodeList = document.getElementsByTagName_1(::HeadingData.staticGet_NAME());
        local titleNode = ::DomSearchHelper.getNode_2(::TitleData.getInstance_0().NAME, headingNodeList.item_1(0).getChildNodes_0());
        local logoNode = ::DomSearchHelper.getNode_2(::LogoData.getInstance_0().NAME, headingNodeList.item_1(0).getChildNodes_0());
        this.title = ::TitleValidation().jinit_TitleValidation_1(titleNode);
        this.logo = ::LogoValidation().jinit_LogoValidation_1(logoNode);
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_HeadingValidation_1_jo2(hashMap) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_HeadingValidation();
        this.getFormData_1(hashMap);
        return this;
    }

    // Quirrel: Java overloads of jinit_HeadingValidation_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_HeadingValidation_1(jarg0) {
        if (::jquirreloverload([jarg0], "Document")) return this.jinit_HeadingValidation_1_jo1(jarg0);
        return this.jinit_HeadingValidation_1_jo2(jarg0);
    }
    

    function getFormData_1(hashMap) {
        this.title = ::TitleValidation().jinit_TitleValidation_1(hashMap);
        this.logo = ::LogoValidation().jinit_LogoValidation_1(hashMap);
    }
    

    function isValid_0() {
        try {
            local valid = true;
            local titleValid = true;
            local logoValid = true;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            if (!::jcall(this.title.isValid_0(), "booleanValue_0")) {
                titleValid = false;
            }
            if (!::jcall(this.logo.isValid_0(), "booleanValue_0")) {
                logoValid = false;
            } else {
                this.logo.processLogoFile_0();
            }
            if ((!::jcall(titleValid, "booleanValue_0") && !::jcall(logoValid, "booleanValue_0"))) {
                valid = false;
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("HeadingValidation: " + ::jstr(valid)), this, this.commonStrings.IS_VALID);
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
            local valid = true;
            local titleValid = true;
            local logoValid = true;
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            if (!::jcall(this.title.isValid_0(), "booleanValue_0")) {
                titleValid = false;
            }
            if (!::jcall(this.logo.isValid_0(), "booleanValue_0")) {
                logoValid = false;
            }
            if ((!::jcall(titleValid, "booleanValue_0") && !::jcall(logoValid, "booleanValue_0"))) {
                valid = false;
            }
            if (!::jcall(valid, "booleanValue_0")) {
                stringBuffer.append_1("Include a title and/or logo for the header.");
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
        local node = document.createElement_1(::HeadingData.staticGet_NAME());
        node.appendChild_1(this.logo.toXmlNode_1(document));
        node.appendChild_1(this.title.toXmlNode_1(document));
        return node;
    }
}


