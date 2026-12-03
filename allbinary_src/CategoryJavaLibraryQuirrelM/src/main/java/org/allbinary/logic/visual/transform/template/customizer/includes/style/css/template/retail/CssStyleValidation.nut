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
// package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

::CssStyleValidation <- class(::Validation) {
    static jclassname = "CssStyleValidation";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    cssStyleElementVector = null;

    function initFields_CssStyleValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_CssStyleValidation_0() {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_CssStyleValidation();
        this.cssStyleElementVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    // jquirrel overload: Document
    function jinit_CssStyleValidation_1_jo1(document) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_CssStyleValidation();
        this.cssStyleElementVector = ::StylesValidationFactory.getInstance_0().getInstance_1(document);
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_CssStyleValidation_1_jo2(hashMap) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_CssStyleValidation();
        this.cssStyleElementVector = ::StylesValidationFactory.getInstance_1(hashMap);
        return this;
    }

    // Quirrel: Java overloads of jinit_CssStyleValidation_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_CssStyleValidation_1(jarg0) {
        if (::jquirreloverload([jarg0], "Document")) return this.jinit_CssStyleValidation_1_jo1(jarg0);
        return this.jinit_CssStyleValidation_1_jo2(jarg0);
    }
    

    function isValid_0() {
        try {
            local isValid = true;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            local size = this.cssStyleElementVector.size_0();
            for (local i = 0; (i < size); i++) {
                local styleValidationInterface = this.cssStyleElementVector.get_1(i);
                if (!::jcall(styleValidationInterface.isValid_0(), "booleanValue_0")) {
                    isValid = false;
                }
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("End: " + ::jstr(isValid)), this, this.commonStrings.IS_VALID);
            }
            return isValid;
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
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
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
        local node = document.createElement_1(::StylesData.getInstance_0().NAME);
        local styleNode = document.createElement_1(::StyleData.getInstance_0().NAME);
        node.appendChild_1(styleNode);
        local size = this.cssStyleElementVector.size_0();
        for (local i = 0; (i < size); i++) {
            local styleDomNodeInterface = this.cssStyleElementVector.get_1(i);
            styleNode.appendChild_1(styleDomNodeInterface.toXmlNode_1(document));
        }
        return node;
    }
}


