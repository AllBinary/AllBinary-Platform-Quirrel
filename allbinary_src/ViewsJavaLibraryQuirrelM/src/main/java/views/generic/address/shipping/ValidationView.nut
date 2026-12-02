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
// package views.generic.address.shipping

::ValidationView <- class(::ShippingAddressesView) {
    static jclassname = "ValidationView";
    static jpackage = "views.generic.address.shipping";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_ValidationView() {
    }
    

    function jinit_ValidationView_1(transformInfoInterface) {
        ::ShippingAddressesView.jinit_ShippingAddressesView_1.call(this, transformInfoInterface);
        this.initFields_ValidationView();
        return this;
    }
    

    function isValid_0() {
        local billingAddressesEntity = ::ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0());
        this.streetAddressList = billingAddressesEntity.get_0();
        if ((this.streetAddressList == null)) {
            return false;
        }
        local size = this.streetAddressList.size_0();
        for (local index = 0; (index < size); index++) {
            local streetAddress = this.streetAddressList.get_1(index);
            if ((streetAddress.isValid_0() == false)) {
                this.streetAddressList.remove_1(streetAddress);
            }
        }
        if ((this.streetAddressList.size_0() < 1)) {
            return false;
        }
        return true;
    }
    

    function validationInfo_0() {
        return "No Shipping Addresses to display.<br />";
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function getTransformInfoInterface_0() {
        return ::ShippingAddressesView.getTransformInfoInterface_0.call(this);
    }
}


