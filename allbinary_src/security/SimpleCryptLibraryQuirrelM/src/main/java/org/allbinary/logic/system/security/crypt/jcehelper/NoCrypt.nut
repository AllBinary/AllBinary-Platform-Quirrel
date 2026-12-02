/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::NoCrypt <- class(::JObject) {
    static jclassname = "NoCrypt";
    static jpackage = "org.allbinary.logic.system.security.crypt.jcehelper";
    static jinterfaces = " CryptInterface ";

    function initFields_NoCrypt() {
    }

    function jinit_NoCrypt_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NoCrypt();
        return this;
    }
    

    function encrypt_1(array_) {
        return array_;
    }
    

    function decrypt_1(array_) {
        return array_;
    }
}


