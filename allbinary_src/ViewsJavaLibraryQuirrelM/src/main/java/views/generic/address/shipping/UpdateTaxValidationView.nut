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

::UpdateTaxValidationView <- class(::ShippingAddressView) {
    static jclassname = "UpdateTaxValidationView";
    static jpackage = "views.generic.address.shipping";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_UpdateTaxValidationView() {
    }
    

    function jinit_UpdateTaxValidationView_1(transformInfoInterface) {
        ::ShippingAddressView.jinit_ShippingAddressView_1.call(this, transformInfoInterface);
        this.initFields_UpdateTaxValidationView();
        return this;
    }
    

    function isValid_0() {
        this.streetAddress = ::StreetAddress().jinit_StreetAddress_1(this.getRequest_0());
        local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getTransformInfoInterface_0().getStoreName_0());
        if ((::TaxFactory.getInstance_0().getInstance_2(this.abeClientInformation, storeFrontInterface).isValid_2(this.streetAddress, storeFrontInterface) == false)) {
            return false;
        }
        local billingAddressesEntity = ::ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0());
        local streetAddressList = billingAddressesEntity.get_0();
        if ((streetAddressList == null)) {
            return false;
        }
        local count = 0;
        local size = streetAddressList.size_0();
        for (local index = 0; (index < size); index++) {
            local aStreetAddress = streetAddressList.get_1(index);
            if ((::jcall(::jcall(aStreetAddress, "getName_0"), "compareTo_1", ::ShippingAddressData.staticGet_TAX()) == 0)) {
                count += (count != 2147483647 ? 1 : -4294967295);
            }
        }
        if ((count != 1)) {
            return false;
        }
        return true;
    }
    

    function validationInfo_0() {
        return "Unable to update tax location.";
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function getTransformInfoInterface_0() {
        return ::ShippingAddressView.getTransformInfoInterface_0.call(this);
    }
}


