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

::SelectValidationView <- class(::BillingAddressView) {
    static jclassname = "SelectValidationView";
    static jpackage = "views.generic.address.billing";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_SelectValidationView() {
    }
    

    function jinit_SelectValidationView_1(transformInfoInterface) {
        ::BillingAddressView.jinit_BillingAddressView_1.call(this, transformInfoInterface);
        this.initFields_SelectValidationView();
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


