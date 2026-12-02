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
// package org.allbinary.business.category.store.theme

::StoreThemeCategoryPathValidationView <- class(::StoreThemeCategoryPathView) {
    static jclassname = "StoreThemeCategoryPathValidationView";
    static jpackage = "org.allbinary.business.category.store.theme";
    static jinterfaces = " ValidationInterface ";

    function initFields_StoreThemeCategoryPathValidationView() {
    }
    

    function jinit_StoreThemeCategoryPathValidationView_1(categoryInterface) {
        ::StoreThemeCategoryPathView.jinit_StoreThemeCategoryPathView_1.call(this, categoryInterface);
        this.initFields_StoreThemeCategoryPathValidationView();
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
        return "Error";
    }
}


