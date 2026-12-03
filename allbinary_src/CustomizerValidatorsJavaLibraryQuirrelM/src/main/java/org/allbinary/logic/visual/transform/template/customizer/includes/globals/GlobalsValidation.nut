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
// package org.allbinary.logic.visual.transform.template.customizer.includes.globals

::GlobalsValidation <- class(::Validation) {
    static jclassname = "GlobalsValidation";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.includes.globals";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    storeFrontInterface = null;

    function initFields_GlobalsValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    // jquirrel overload: String
    function jinit_GlobalsValidation_1_jo1(storeName) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_GlobalsValidation();
        this.storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
        return this;
    }
    

    // jquirrel overload: Document
    function jinit_GlobalsValidation_1_jo2(document) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_GlobalsValidation();
        throw ::Exception().jinit_Exception_1(::CommonStrings.getInstance_0().NOT_IMPLEMENTED);
        return this;
    }

    // Quirrel: Java overloads of jinit_GlobalsValidation_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_GlobalsValidation_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.jinit_GlobalsValidation_1_jo1(jarg0);
        return this.jinit_GlobalsValidation_1_jo2(jarg0);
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
        local node = document.createElement_1(::GlobalsData.staticGet_NAME());
        node.appendChild_1(::StoreFrontView().jinit_StoreFrontView_1(this.storeFrontInterface).toXmlNode_1(document));
        return node;
    }
}


