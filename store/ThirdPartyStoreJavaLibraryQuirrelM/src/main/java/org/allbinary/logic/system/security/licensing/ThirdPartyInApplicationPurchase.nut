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
// package org.allbinary.logic.system.security.licensing

::ThirdPartyInApplicationPurchase <- class(::JObject) {
    static jclassname = "ThirdPartyInApplicationPurchase";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ThirdPartyInApplicationPurchaseInterface ";

    function initFields_ThirdPartyInApplicationPurchase() {
    }

    function jinit_ThirdPartyInApplicationPurchase_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThirdPartyInApplicationPurchase();
        return this;
    }
    

    function isPurchased_1(lockableFeature) {
        return false;
    }
    

    function onCreate_2(anyType, stateObject) {
    }
    

    function onDestroy_0() {
    }
    

    function onStart_0() {
    }
    

    function onActivityResult_3(requestCode, resultCode, dataObject) {
    }
    

    function onSaveInstanceState_1(anyType) {
    }
    

    function onStop_0() {
    }
    

    function requestPurchase_1(lockableFeature) {
    }
    

    function requestReceipts_0() {
    }
    

    function add_1(lockableFeature) {
    }
    

    function getUserName_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function isEnabled_0() {
        return false;
    }
    

    function requestProducts_0() {
    }
}


