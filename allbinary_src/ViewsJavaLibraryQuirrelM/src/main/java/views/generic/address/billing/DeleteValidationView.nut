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
// package views.generic.address.billing

::DeleteValidationView <- class(::BillingAddressView) {
    static jclassname = "DeleteValidationView";
    static jpackage = "views.generic.address.billing";
    static jinterfaces = " ValidationComponentInterface ";
    value = null;

    function initFields_DeleteValidationView() {
        ;
    }
    

    function jinit_DeleteValidationView_1(transformInfoInterface) {
        ::BillingAddressView.jinit_BillingAddressView_1.call(this, transformInfoInterface);
        this.initFields_DeleteValidationView();
        local httpTransformInfoInterface = this.getTransformInfoInterface_0();
        this.value = httpTransformInfoInterface.getPageContext_0().getRequest_0().getParameter_1(::StreetAddressData.staticGet_ID());
        return this;
    }
    

    function isValid_0() {
        if ((this.getWeblisketSession_0().getUserName_0() != null)) {
            return false;
        }
        local billingAddressesEntity = ::BillingAddressesEntity().jinit_BillingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0());
        this.streetAddress = billingAddressesEntity.get_1(this.value);
        if ((this.streetAddress == null)) {
            return false;
        }
        return this.streetAddress.isValid_0();
    }
    

    function validationInfo_0() {
        return this.streetAddress.validationInfo_0();
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function getTransformInfoInterface_0() {
        return ::BillingAddressView.getTransformInfoInterface_0.call(this);
    }
}


