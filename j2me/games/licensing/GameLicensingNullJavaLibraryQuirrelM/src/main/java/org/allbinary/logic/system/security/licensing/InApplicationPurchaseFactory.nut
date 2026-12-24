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

::InApplicationPurchaseFactory <- class(::JObject) {
    static jclassname = "InApplicationPurchaseFactory";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "InApplicationPurchaseFactory"];

    function initFields_InApplicationPurchaseFactory() {
    }
    function staticGet_instance() {
        if (::InApplicationPurchaseFactory.jclinitstate[0] != 3) {
            ::jclinit(::InApplicationPurchaseFactory);
            if (!("InApplicationPurchaseFactory.instance" in ::jstatic)) {
                ::jstatic["InApplicationPurchaseFactory.instance"] <- null;
                ::jstatic["InApplicationPurchaseFactory.instance"] <- ::InApplicationPurchaseFactory().jinit_InApplicationPurchaseFactory_0();
            }
        }
        return ::jstatic["InApplicationPurchaseFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::InApplicationPurchaseFactory.jclinitstate[0] != 3) ::jclinit(::InApplicationPurchaseFactory);
        ::jstatic["InApplicationPurchaseFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InApplicationPurchaseFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::InApplicationPurchaseFactory.staticGet_instance();
    }
    

    function jinit_InApplicationPurchaseFactory_0() {
        if (::InApplicationPurchaseFactory.jclinitstate[0] != 3) ::jclinit(::InApplicationPurchaseFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InApplicationPurchaseFactory();
        return this;
    }
    

    function init_2(anyType, stateObject) {
    }
    

    function onCreate_2(anyType, stateObject) {
    }
    

    function onStart_0() {
    }
    

    function onResult_3(requestCode, resultCode, data) {
    }
    

    function onSaveState_1(anyType) {
    }
    

    function onStop_0() {
    }
    

    function onDestroy_0() {
    }
    

    function purchase_1(lockableFeature) {
    }
    

    function isPurchased_1(lockableFeature) {
        return false;
    }
    

    function add_1(lockableFeature) {
    }
    

    function getUserName_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function isEnabled_0() {
        return false;
    }
}


