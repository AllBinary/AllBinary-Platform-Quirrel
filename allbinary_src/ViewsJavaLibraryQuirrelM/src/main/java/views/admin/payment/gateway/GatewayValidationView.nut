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
// package views.admin.payment.gateway

::GatewayValidationView <- class(::HttpStoreComponentView) {
    static jclassname = "GatewayValidationView";
    static jpackage = "views.admin.payment.gateway";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_GatewayValidationView() {
    }
    

    function jinit_GatewayValidationView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_GatewayValidationView();
        return this;
    }
    

    function isValid_0() {
        return true;
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function validationInfo_0() {
        throw ::Exception().jinit_Exception_1("validationInfo");
    }
    

    function toXmlDoc_0() {
        return null;
    }
    

    function toXmlNode_1(document) {
        return null;
    }
    

    function view_0() {
        return ::GatewayView().jinit_GatewayView_1(this.getTransformInfoInterface_0()).view_0();
    }
    

    function getTransformInfoInterface_0() {
        return ::HttpStoreComponentView.getTransformInfoInterface_0.call(this);
    }
}


