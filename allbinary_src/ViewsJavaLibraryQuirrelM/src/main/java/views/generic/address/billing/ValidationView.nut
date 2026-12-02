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

::ValidationView <- class(::BillingAddressesView) {
    static jclassname = "ValidationView";
    static jpackage = "views.generic.address.billing";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_ValidationView() {
    }
    

    function jinit_ValidationView_1(transformInfoInterface) {
        ::BillingAddressesView.jinit_BillingAddressesView_1.call(this, transformInfoInterface);
        this.initFields_ValidationView();
        return this;
    }
    

    function isValid_0() {
        local billingAddressesEntity = ::BillingAddressesEntity().jinit_BillingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0());
        this.streetAddresses = billingAddressesEntity.get_0();
        if ((this.streetAddresses == null)) {
            return false;
        }
        if ((this.streetAddresses.size_0() < 1)) {
            return false;
        }
        return true;
    }
    

    function validationInfo_0() {
        return "No Billing Addresses to display.<br />";
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function getTransformInfoInterface_0() {
        return ::BillingAddressesView.getTransformInfoInterface_0.call(this);
    }
}


