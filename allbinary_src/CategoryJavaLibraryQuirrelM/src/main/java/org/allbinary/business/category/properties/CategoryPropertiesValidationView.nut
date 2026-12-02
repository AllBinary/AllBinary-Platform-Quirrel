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
// package org.allbinary.business.category.properties

::CategoryPropertiesValidationView <- class(::CategoryPropertiesView) {
    static jclassname = "CategoryPropertiesValidationView";
    static jpackage = "org.allbinary.business.category.properties";
    static jinterfaces = " ValidationInterface ";
    logUtil = null;

    function initFields_CategoryPropertiesValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_CategoryPropertiesValidationView_1(categoryPropertiesInterface) {
        ::CategoryPropertiesView.jinit_CategoryPropertiesView_1.call(this, categoryPropertiesInterface);
        this.initFields_CategoryPropertiesValidationView();
        return this;
    }
    

    function isValid_0() {
        return this.categoryPropertiesInterface.isValid_0();
    }
    

    function validationInfo_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.categoryPropertiesInterface.validationInfo_0());
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to generate validation info error", this, "validationInfo()", e);
            }
            return "Error Validating Data";
            } else {
                throw jcaught0;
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


