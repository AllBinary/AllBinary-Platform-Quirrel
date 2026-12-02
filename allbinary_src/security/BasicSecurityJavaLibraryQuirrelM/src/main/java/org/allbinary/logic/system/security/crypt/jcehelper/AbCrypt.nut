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

::AbCrypt <- class(::JObject) {
    static jclassname = "AbCrypt";
    static jpackage = "org.allbinary.logic.system.security.crypt.jcehelper";
    static jinterfaces = " CryptInterface ";
    tsUtil = null;
    secretComposite = null;
    algorithm = null;

    function initFields_AbCrypt() {
        this.tsUtil = ::TsUtil.getInstance_0();
        this.secretComposite = ::BaseSecretComposite.staticGet_NULL_SECRET_COMPOSITE();
        ;
    }
    

    function jinit_AbCrypt_1(algorithm) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbCrypt();
        this.algorithm = algorithm;
        return this;
    }
    

    function init_1(keyAsString) {
        local commonStrings = ::CommonStrings.getInstance_0();
        try {
            try {
                ::Security.addProvider_1(::BouncyCastleProvider().jinit_BouncyCastleProvider_0());
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                ::PreLogUtil.putOE_4(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
                } else {
                    throw jcaught1;
                }
            }
            local key = this.tsUtil.getByteArray_1(keyAsString);
            local keySpec = ::KeySpecFactory.getInstance_0().getInstance_2(this.algorithm, key);
            local keyFactory = ::SecretKeyFactory.getInstance_1(this.algorithm);
            local secretKey = keyFactory.generateSecret_1(keySpec);
            local cipher = ::Cipher.getInstance_1(this.algorithm);
            this.secretComposite = ::SecretComposite().jinit_SecretComposite_3(secretKey, cipher, key);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.putOE_4("init Failed", this, commonStrings.INIT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function encrypt_1(array_) {
        try {
            return this.secretComposite.encrypt_1(array_);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            ::PreLogUtil.putOE_4("Encrypt Failed", this, "encrypt", e);
            return ::NullUtil.getInstance_0().NULL_BYTE_ARRAY;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function decrypt_1(array_) {
        try {
            return this.secretComposite.decrypt_1(array_);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            ::PreLogUtil.putOE_4("decrypt Failed", this, "decrypt", e);
            return ::NullUtil.getInstance_0().NULL_BYTE_ARRAY;
            } else {
                throw jcaught3;
            }
        }
    }
}


