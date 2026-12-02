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

::BasicCrypt <- class(::JObject) {
    static jclassname = "BasicCrypt";
    static jpackage = "org.allbinary.logic.system.security.crypt.jcehelper";
    static jinterfaces = " CryptInterface ";
    byteUtil = null;
    key = null;

    function initFields_BasicCrypt() {
        this.byteUtil = ::ByteUtil.getInstance_0();
        ;
    }
    

    function jinit_BasicCrypt_1(keyAsString) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicCrypt();
        local key = ::NullUtil.getInstance_0().NULL_BYTE_ARRAY;
        try {
            key = ::TsUtil.getInstance_0().getByteArray_1(keyAsString);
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
        this.key = key;
        return this;
    }
    

    function encrypt_1(array_) {
        try {
            return this.mutilate_1(array_);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::PreLogUtil.putOE_4("Encrypt Failed", this, "encrypt", e);
            return ::NullUtil.getInstance_0().NULL_BYTE_ARRAY;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function decrypt_1(array_) {
        try {
            return this.mutilate_1(array_);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            ::PreLogUtil.putOE_4("decrypt Failed", this, "decrypt", e);
            return ::NullUtil.getInstance_0().NULL_BYTE_ARRAY;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function mutilate_1(array_) {
        local value = 0;
        for (local index = 0; (index < this.key.len()); index++) {
            value = this.key[index];
            array_ = this.byteUtil.xor_2(array_, value);
        }
        return array_;
    }
}


