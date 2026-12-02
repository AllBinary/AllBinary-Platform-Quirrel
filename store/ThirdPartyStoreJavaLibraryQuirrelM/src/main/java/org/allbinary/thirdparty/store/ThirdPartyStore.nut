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
// package org.allbinary.thirdparty.store

::ThirdPartyStore <- class(::JObject) {
    static jclassname = "ThirdPartyStore";
    static jpackage = "org.allbinary.thirdparty.store";
    static jinterfaces = " ";
    authorized = false;
    name = null;

    function initFields_ThirdPartyStore() {
        this.authorized = false;
        ;
    }
    

    function jinit_ThirdPartyStore_1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThirdPartyStore();
        this.name = name;
        return this;
    }
    

    function authorize_1(clientInformationInterface) {
    }
    

    function isAuthorized_0() {
        return this.authorized;
    }
    

    function setAuthorized_1(authorized) {
        this.authorized = authorized;
    }
    

    function getName_0() {
        return this.name;
    }
}


