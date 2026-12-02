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
// package org.allbinary.logic.visual.dhtml.style.css

::CssElementValidation <- class(::CssElementView) {
    static jclassname = "CssElementValidation";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.css";
    static jinterfaces = " ValidationInterface ";
    logUtil = null;

    function initFields_CssElementValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_CssElementValidation_0() {
        ::CssElementView.jinit_CssElementView_0.call(this);
        this.initFields_CssElementValidation();
        return this;
    }
    

    function jinit_CssElementValidation_1(node) {
        ::CssElementView.jinit_CssElementView_1.call(this, node);
        this.initFields_CssElementValidation();
        return this;
    }
    

    function isValid_0() {
        try {
            local valid = true;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3("CssElementValidation", this, this.commonStrings.IS_VALID);
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("CssElementValidation: " + ::jstr(valid)), this, this.commonStrings.IS_VALID);
            }
            return valid;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to validate data", this, this.commonStrings.IS_VALID, e);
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
            stringBuffer.append_1(this.getValue_0());
            stringBuffer.append_1(" Css Style is not valid.");
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to generate validation info error", this, "validationInfo()", e);
            }
            return "Error Validating Data";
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


