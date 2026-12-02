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
// package bundle.input.automation

::ServiceReferenceMap <- class(::JObject) {
    static jclassname = "ServiceReferenceMap";
    static jpackage = "bundle.input.automation";
    static jinterfaces = " Map ";
    serviceReference = null;

    function initFields_ServiceReferenceMap() {
        ;
    }
    

    function jinit_ServiceReferenceMap_1(serviceReference) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ServiceReferenceMap();
        this.serviceReference = serviceReference;
        return this;
    }
    

    function size_0() {
        return ::jint(-1);
    }
    

    function isEmpty_0() {
        return false;
    }
    

    function containsKey_1(key) {
        return false;
    }
    

    function containsValue_1(value) {
        return false;
    }
    

    function get_1(key) {
        return this.serviceReference.getProperty_1(key);
    }
    

    function put_2(key, value) {
        return null;
    }
    

    function remove_1(key) {
        return null;
    }
    

    function putAll_1(m) {
    }
    

    function clear_0() {
    }
    

    function keySet_0() {
        local keyStringArray = this.serviceReference.getPropertyKeys_0();
        return null;
    }
    

    function values_0() {
        return null;
    }
    

    function entrySet_0() {
        return null;
    }
    

    function toString_1(map) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        return ::jcall(stringBuffer, "toString_0");
    }
}


