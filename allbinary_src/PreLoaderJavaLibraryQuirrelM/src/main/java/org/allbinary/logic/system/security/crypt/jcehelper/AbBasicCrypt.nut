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
// package org.allbinary.logic.system.security.crypt.jcehelper

::AbBasicCrypt <- class(::JObject) {
    static jclassname = "AbBasicCrypt";
    static jpackage = "org.allbinary.logic.system.security.crypt.jcehelper";
    static jinterfaces = " CryptInterface ";
    cipher = null;
    secretKey = null;
    algorithm = null;
    key = null;

    function initFields_AbBasicCrypt() {
        this.cipher = null;
        this.secretKey = null;
        this.algorithm = null;
        this.key = null;
    }
    

    function jinit_AbBasicCrypt_2(algorithm, key) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbBasicCrypt();
        try {
            this.algorithm = algorithm;
            this.key = ::jcall(key, "getBytes_0");
            this.init_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.putOE_4(commonStrings.EXCEPTION, this, "AbCrypt(alg,key)", e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function init_0() {
        try {
            local sunJce = ::SunJCE().jinit_SunJCE_0();
            ::Security.addProvider_1(sunJce);
            local keySpec = ::KeySpecFactory.getInstance_0().getInstance_2(this.algorithm, this.key);
            local keyFactory = ::SecretKeyFactory.getInstance_1(this.algorithm);
            this.secretKey = keyFactory.generateSecret_1(keySpec);
            this.cipher = ::Cipher.getInstance_1(this.algorithm);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.putOE_4("init Failed", this, commonStrings.INIT, e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function encrypt_1(array_) {
        try {
            this.cipher.init_2(::Cipher.staticGet_ENCRYPT_MODE(), this.secretKey);
            local ivArray = this.secretKey.getEncoded_0();
            local encrypted = this.cipher.doFinal_1(array_);
            local result = ::jnewarray(::jint(ivArray.len() + encrypted.len()), 0);
            ::PreLogUtil.put_3(("ivArray Length: " + ::jstr(ivArray.len())), this, "encrypt");
            for (local index = 0; (index < ivArray.len()); index++) {
                result[index] = ivArray[index];
            }
            for (local index = 0; (index < encrypted.len()); index++) {
                result[::jint(index + ivArray.len())] = encrypted[index];
            }
            return result;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            ::PreLogUtil.putOE_4("Encrypt Failed", this, "encrypt", e);
            return null;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function decrypt_1(array_) {
        try {
            this.cipher.init_2(::Cipher.staticGet_DECRYPT_MODE(), this.secretKey);
            local ivArray = ::jnewarray(8, 0);
            for (local index = 0; (index < 8); index++) {
                ivArray[index] = array_[index];
            }
            ::PreLogUtil.put_3(("ivArray Length: " + ::jstr(ivArray.len())), this, "encrypt");
            local result = ::jnewarray(::jint(array_.len() - ivArray.len()), 0);
            for (local index = ivArray.len(); (index < array_.len()); index++) {
                result[::jint(index - ivArray.len())] = array_[index];
            }
            local decrypted = this.cipher.doFinal_1(result);
            return result;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            ::PreLogUtil.putOE_4("decrypt Failed", this, "decrypt", e);
            return null;
            } else {
                throw jcaught3;
            }
        }
    }
}


