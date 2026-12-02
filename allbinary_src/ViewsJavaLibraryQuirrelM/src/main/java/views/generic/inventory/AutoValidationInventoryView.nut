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
// package views.generic.inventory

::AutoValidationInventoryView <- class(::InventoryView) {
    static jclassname = "AutoValidationInventoryView";
    static jpackage = "views.generic.inventory";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_AutoValidationInventoryView() {
    }
    

    function jinit_AutoValidationInventoryView_1(transformInfoInterface) {
        ::InventoryView.jinit_InventoryView_1.call(this, transformInfoInterface);
        this.initFields_AutoValidationInventoryView();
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
        return null;
    }
    

    function getTransformInfoInterface_0() {
        return ::InventoryView.getTransformInfoInterface_0.call(this);
    }
}


