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

::UpdateValidationView <- class(::ShippingAddressView) {
    static jclassname = "UpdateValidationView";
    static jpackage = "views.generic.address.shipping";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_UpdateValidationView() {
    }
    

    function jinit_UpdateValidationView_1(transformInfoInterface) {
        ::ShippingAddressView.jinit_ShippingAddressView_1.call(this, transformInfoInterface);
        this.initFields_UpdateValidationView();
        return this;
    }
    

    function isValid_0() {
        this.streetAddress = ::StreetAddress().jinit_StreetAddress_1(this.getRequest_0());
        if ((this.streetAddress.isValid_0() == false)) {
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
        return ::ShippingAddressView.getTransformInfoInterface_0.call(this);
    }
}


