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

::SetValidationView <- class(::BillingAddressView) {
    static jclassname = "SetValidationView";
    static jpackage = "views.generic.address.billing";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_SetValidationView() {
    }
    

    function jinit_SetValidationView_1(transformInfoInterface) {
        ::BillingAddressView.jinit_BillingAddressView_1.call(this, transformInfoInterface);
        this.initFields_SetValidationView();
        return this;
    }
    

    function isValid_0() {
        return true;
    }
    

    function validationInfo_0() {
        return ::MESSAGES.staticGet_CONTACTADMIN();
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


