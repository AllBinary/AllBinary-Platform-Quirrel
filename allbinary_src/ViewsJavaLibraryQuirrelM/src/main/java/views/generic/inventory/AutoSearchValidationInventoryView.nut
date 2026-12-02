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

::AutoSearchValidationInventoryView <- class(::InventorySearch) {
    static jclassname = "AutoSearchValidationInventoryView";
    static jpackage = "views.generic.inventory";
    static jinterfaces = " ";

    function initFields_AutoSearchValidationInventoryView() {
    }
    

    function jinit_AutoSearchValidationInventoryView_1(searchRequest) {
        ::InventorySearch.jinit_InventorySearch_1.call(this, searchRequest);
        this.initFields_AutoSearchValidationInventoryView();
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
}


