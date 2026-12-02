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

::SecretComposite <- class(::BaseSecretComposite) {
    static jclassname = "SecretComposite";
    static jpackage = "org.allbinary.logic.system.security.crypt.jcehelper";
    static jinterfaces = " ";
    byteUtil = null;
    cipher = null;
    secretKey = null;
    key = null;

    function initFields_SecretComposite() {
        this.byteUtil = ::ByteUtil.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_SecretComposite_3(secretKey, cipher, key) {
        ::BaseSecretComposite.jinit_BaseSecretComposite_0.call(this);
        this.initFields_SecretComposite();
        this.secretKey = secretKey;
        this.cipher = cipher;
        this.key = key;
        return this;
    }
    

    function encrypt_1(array_) {
        array_ = this.mutilate_1(array_);
        this.cipher.init_2(::Cipher.staticGet_ENCRYPT_MODE(), this.secretKey);
        return this.cipher.doFinal_1(array_);
    }
    

    function decrypt_1(array_) {
        this.cipher.init_2(::Cipher.staticGet_DECRYPT_MODE(), this.secretKey);
        return this.mutilate_1(this.cipher.doFinal_1(array_));
    }
    

    function mutilate_1(array_) {
        for (local index = 0; (index < this.key.len()); index++) {
            local value = this.key[index];
            if (((::jint(value) < 8) && (::jint(value) > 0))) {
                array_ = this.byteUtil.xorByte_2(array_, ::jint(value));
            }
        }
        return array_;
    }
}


