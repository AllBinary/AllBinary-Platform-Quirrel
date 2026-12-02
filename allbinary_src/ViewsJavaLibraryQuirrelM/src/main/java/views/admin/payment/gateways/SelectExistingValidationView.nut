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
// package views.admin.payment.gateways

::SelectExistingValidationView <- class(::HttpStoreComponentView) {
    static jclassname = "SelectExistingValidationView";
    static jpackage = "views.admin.payment.gateways";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_SelectExistingValidationView() {
    }
    

    function jinit_SelectExistingValidationView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_SelectExistingValidationView();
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
        return ::SelectExistingView().jinit_SelectExistingView_1(this.getTransformInfoInterface_0()).view_0();
    }
    

    function getTransformInfoInterface_0() {
        return ::HttpStoreComponentView.getTransformInfoInterface_0.call(this);
    }
}


