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

::NewValidationView <- class(::ShippingAddressView) {
    static jclassname = "NewValidationView";
    static jpackage = "views.generic.address.shipping";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_NewValidationView() {
    }
    

    function jinit_NewValidationView_1(transformInfoInterface) {
        ::ShippingAddressView.jinit_ShippingAddressView_1.call(this, transformInfoInterface);
        this.initFields_NewValidationView();
        return this;
    }
    

    function isValid_0() {
        this.streetAddress = ::StreetAddress().jinit_StreetAddress_0();
        return true;
    }
    

    function validationInfo_0() {
        return "Please contact the administrator.";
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


