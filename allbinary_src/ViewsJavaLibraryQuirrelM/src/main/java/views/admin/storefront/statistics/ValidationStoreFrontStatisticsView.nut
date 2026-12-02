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
// package views.admin.storefront.statistics

//extends StoreFrontComponent
::ValidationStoreFrontStatisticsView <- class(::StoreFrontStatisticsComponent) {
    static jclassname = "ValidationStoreFrontStatisticsView";
    static jpackage = "views.admin.storefront.statistics";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;
    newStoreFrontInterface = null;

    function initFields_ValidationStoreFrontStatisticsView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.newStoreFrontInterface = null;
    }
    

    function jinit_ValidationStoreFrontStatisticsView_1(transformInfoInterface) {
        ::StoreFrontStatisticsComponent.jinit_StoreFrontStatisticsComponent_1.call(this, transformInfoInterface);
        this.initFields_ValidationStoreFrontStatisticsView();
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
            stringBuffer.append_1("Never");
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
    

    function getTransformInfoInterface_0() {
        return ::StoreFrontStatisticsComponent.getTransformInfoInterface_0.call(this);
    }
}


