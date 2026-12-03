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
// package org.allbinary.logic.visual.transform.template.customizer.widgets.title

::TitleNotRequiredValidation <- class(::TitleView) {
    static jclassname = "TitleNotRequiredValidation";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.widgets.title";
    static jinterfaces = " ValidationInterface ";
    logUtil = null;

    function initFields_TitleNotRequiredValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_TitleNotRequiredValidation_0() {
        ::TitleView.jinit_TitleView_0.call(this);
        this.initFields_TitleNotRequiredValidation();
        return this;
    }
    

    // jquirrel overload: Node
    function jinit_TitleNotRequiredValidation_1(node) {
        ::TitleView.jinit_TitleView_1.call(this, node);
        this.initFields_TitleNotRequiredValidation();
        return this;
    }
    

    // jquirrel overload: HashMap
    // Quirrel: jinit_TitleNotRequiredValidation_1 (hashMap) left out: Java overloads with the same arity and the same body as the jinit_TitleNotRequiredValidation_1 above (Quirrel rejects a duplicate class member)
    

    function isValid_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            local valid = true;
            if (!::StringValidationUtil.getInstance_0().isValidNotRequired_3(this.getTitle_0(), 0, ::TitleData.getInstance_0().MAXLEN)) {
                valid = false;
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Title: ");
                stringBuffer.append_1(this.getTitle_0());
                stringBuffer.append_1("End: ");
                stringBuffer.appendboolean_1(valid);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
            }
            return valid;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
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
            stringBuffer.append_1("Title is not valid.");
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
}


