/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.logic.system.security.crypt.jcehelper

::BaseSecretComposite <- class(::JObject) {
    static jclassname = "BaseSecretComposite";
    static jpackage = "org.allbinary.logic.system.security.crypt.jcehelper";
    static jinterfaces = " ";
    static jclinitstate = [0, "BaseSecretComposite"];

    function initFields_BaseSecretComposite() {
    }

    function jinit_BaseSecretComposite_0() {
        if (::BaseSecretComposite.jclinitstate[0] != 3) ::jclinit(::BaseSecretComposite);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseSecretComposite();
        return this;
    }
    function staticGet_NULL_SECRET_COMPOSITE() {
        if (::BaseSecretComposite.jclinitstate[0] != 3) {
            ::jclinit(::BaseSecretComposite);
            if (!("BaseSecretComposite.NULL_SECRET_COMPOSITE" in ::jstatic)) {
                ::jstatic["BaseSecretComposite.NULL_SECRET_COMPOSITE"] <- null;
                ::jstatic["BaseSecretComposite.NULL_SECRET_COMPOSITE"] <- ::BaseSecretComposite().jinit_BaseSecretComposite_0();
            }
        }
        return ::jstatic["BaseSecretComposite.NULL_SECRET_COMPOSITE"];
    }
    function staticSet_NULL_SECRET_COMPOSITE(value) {
        if (::BaseSecretComposite.jclinitstate[0] != 3) ::jclinit(::BaseSecretComposite);
        ::jstatic["BaseSecretComposite.NULL_SECRET_COMPOSITE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BaseSecretComposite, ["NULL_SECRET_COMPOSITE"]);
    }
    

    function encrypt_1(array_) {
        return ::NullUtil.getInstance_0().NULL_BYTE_ARRAY;
    }
    

    function decrypt_1(array_) {
        return ::NullUtil.getInstance_0().NULL_BYTE_ARRAY;
    }
}


