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
// package views.generic.basket.mini

::ValidationView <- class(::MiniBasketView) {
    static jclassname = "ValidationView";
    static jpackage = "views.generic.basket.mini";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_ValidationView() {
    }
    

    function jinit_ValidationView_1(transformInfoInterface) {
        ::MiniBasketView.jinit_MiniBasketView_1.call(this, transformInfoInterface);
        this.initFields_ValidationView();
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
        return ::MESSAGES.staticGet_CONTACTADMIN();
    }
    

    function getTransformInfoInterface_0() {
        return ::MiniBasketView.getTransformInfoInterface_0.call(this);
    }
}


