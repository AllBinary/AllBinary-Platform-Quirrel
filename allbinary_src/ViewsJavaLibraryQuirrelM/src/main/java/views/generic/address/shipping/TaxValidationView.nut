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

::TaxValidationView <- class(::ShippingAddressView) {
    static jclassname = "TaxValidationView";
    static jpackage = "views.generic.address.shipping";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_TaxValidationView() {
    }
    

    function jinit_TaxValidationView_1(transformInfoInterface) {
        ::ShippingAddressView.jinit_ShippingAddressView_1.call(this, transformInfoInterface);
        this.initFields_TaxValidationView();
        return this;
    }
    

    function isValid_0() {
        local billingAddressesEntity = ::ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0());
        local streetAddressList = billingAddressesEntity.get_0();
        if ((streetAddressList == null)) {
            return false;
        }
        local size = streetAddressList.size_0();
        for (local index = 0; (index < size); index++) {
            local aStreetAddress = streetAddressList.get_1(index);
            if ((::jcall(::jcall(aStreetAddress, "getName_0"), "compareTo_1", ::ShippingAddressData.staticGet_TAX()) == 0)) {
                this.streetAddress = aStreetAddress;
                return true;
            }
        }
        return false;
    }
    

    function validationInfo_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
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


