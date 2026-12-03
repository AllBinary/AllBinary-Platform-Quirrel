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
// package org.allbinary.logic.visual.transform.template.customizer.bodies

::GenericBodyValidation <- class(::Validation) {
    static jclassname = "GenericBodyValidation";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.bodies";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    body = null;

    function initFields_GenericBodyValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_GenericBodyValidation_0() {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_GenericBodyValidation();
        this.body = ::StringUtil.getInstance_0().EMPTY_STRING;
        return this;
    }
    

    // jquirrel overload: Document
    function jinit_GenericBodyValidation_1_jo1(document) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_GenericBodyValidation();
        local nodeList = document.getElementsByTagName_1(::BodyData.getInstance_0().NAME);
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local aBodyNode = nodeList.item_1(index);
            local aBodyValueNode = ::DomSearchHelper.getNode_2(::DomData.staticGet_VALUE(), aBodyNode.getChildNodes_0());
            this.body = ::DomNodeHelper.getTextNodeValue_1(aBodyValueNode);
        }
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_GenericBodyValidation_1_jo2(hashMap) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_GenericBodyValidation();
        this.getFormData_1(hashMap);
        return this;
    }

    // Quirrel: Java overloads of jinit_GenericBodyValidation_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_GenericBodyValidation_1(jarg0) {
        if (::jquirreloverload([jarg0], "Document")) return this.jinit_GenericBodyValidation_1_jo1(jarg0);
        return this.jinit_GenericBodyValidation_1_jo2(jarg0);
    }
    

    function getFormData_1(hashMap) {
        this.body = hashMap.get_1(::BodyData.getInstance_0().NAME);
    }
    

    function isValid_0() {
        try {
            local isValid = true;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            if (!::StringValidationUtil.getInstance_0().isValidNotRequired_3(this.body, ::BodyData.getInstance_0().MIN, ::AbSqlData.staticGet_MAXBLOB())) {
                isValid = false;
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("BodyValidation: " + ::jstr(isValid)), this, this.commonStrings.IS_VALID);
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
            {
                stringBuffer.append_1("Error: Data submitted is < ");
                stringBuffer.appendint_1(::BodyData.getInstance_0().MIN);
                stringBuffer.append_1(" or > ");
                stringBuffer.appendint_1(::AbSqlData.staticGet_MAXBLOB());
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
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::BodyData.getInstance_0().NAME, this.body);
        return node;
    }
}


