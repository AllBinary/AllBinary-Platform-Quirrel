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
// package org.allbinary.logic.system.security.crypt

::WeakCrypt <- class(::JObject) {
    static jclassname = "WeakCrypt";
    static jpackage = "org.allbinary.logic.system.security.crypt";
    static jinterfaces = " ";
    static jclinitstate = [0, "WeakCrypt"];
    tsUtil = null;
    abCrypt = null;

    function initFields_WeakCrypt() {
        this.tsUtil = ::TsUtil.getInstance_0();
        this.abCrypt = ::AbCrypt().jinit_AbCrypt_1(::KeySpecFactory.getInstance_0().DES);
    }
    function staticGet_keys() {
        if (::WeakCrypt.jclinitstate[0] != 3) {
            ::jclinit(::WeakCrypt);
            if (!("WeakCrypt.keys" in ::jstatic)) {
                ::jstatic["WeakCrypt.keys"] <- null;
                ::jstatic["WeakCrypt.keys"] <- ["qwres6qewrupoi1132790jfahleavi89398", "143uk32lngf8675gt1tv9214uvt924ut9u9", "12kvjlvlkv11445v12951v512v9m51295v1", "gampipoiupg4g43y5u238tu2485u20u0932", "a93u5uu02s2d2g3259u4395u409u093u9vu", "nlkxzj90je3mln9l8l89qjf0j3v50j23r9j", "2lk5fn5j23nr8f0233vq35n23jn58vhy843", "9q24334m598t092tkn2iv0982456n425j9g", "5m9uvmt9436243m5v34g09d43i52ki35g99", "n123lr1iubiu2br32lv32rbu23b32ub2rlb", "va0u0iovji2ojpvj2oij22poiu4ov2uv28v", "bkk80gn2v9uc902340ut209pcup0u09utc9", "mn32m32neee23c42fn32nf3mf2n3fn2m3fm", "zcxpozo3423voizupovsijevnv3n33o33n3", "v0345324thv93h03893893vh893v8h3vhzz", "v8na898v8wyef9ty39yv98yaw39yeeyf8ye", "45zd36d34jg09434hfshp8uj9sy8s7cyr78", "b098yy0908vdvh983b2lb327980a76s5e5e", "v90y9v9p8y3r98pagsdgsagyr6y3985yhfh", "vblkzhhzp8yvzi8u4t9856456zy3rv8a388", "da7696023rgf28dssfa98asd879hg32hewe", "afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf", "4gijvqo8vq984hv984hj5j3511h832hf833"];
            }
        }
        return ::jstatic["WeakCrypt.keys"];
    }
    function staticSet_keys(value) {
        if (::WeakCrypt.jclinitstate[0] != 3) ::jclinit(::WeakCrypt);
        ::jstatic["WeakCrypt.keys"] <- value;
        return value;
    };
    function staticGet_KEYMAX() {
        if (::WeakCrypt.jclinitstate[0] != 3) {
            ::jclinit(::WeakCrypt);
            if (!("WeakCrypt.KEYMAX" in ::jstatic)) {
                ::jstatic["WeakCrypt.KEYMAX"] <- 0;
                ::jstatic["WeakCrypt.KEYMAX"] <- ::WeakCrypt.staticGet_keys().len();
            }
        }
        return ::jstatic["WeakCrypt.KEYMAX"];
    }
    function staticSet_KEYMAX(value) {
        if (::WeakCrypt.jclinitstate[0] != 3) ::jclinit(::WeakCrypt);
        ::jstatic["WeakCrypt.KEYMAX"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WeakCrypt, ["keys", "KEYMAX"]);
    }
    

    function jinit_WeakCrypt_1(key) {
        if (::WeakCrypt.jclinitstate[0] != 3) ::jclinit(::WeakCrypt);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WeakCrypt();
        try {
            this.abCrypt.init_1(::WeakCrypt.staticGet_keys()[key]);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.putOE_4(commonStrings.EXCEPTION, this, "SuperCrypt(key)", e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function encrypt_1(value) {
        try {
            local crypted = this.abCrypt.encrypt_1(this.tsUtil.getByteArray_1(value));
            return ::DatabaseEncoder.encode_1(crypted);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::PreLogUtil.putOE_4("Encrypt Failed", this, "encrypt", e);
            return ::StringUtil.getInstance_0().EMPTY_STRING;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function decrypt_1(value) {
        try {
            local decrypted = this.abCrypt.decrypt_1(::DatabaseEncoder.decode_1(value));
            return ::jnewstring(decrypted);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            ::PreLogUtil.putOE_4("decrypt Failed", this, "decrypt", e);
            return ::StringUtil.getInstance_0().EMPTY_STRING;
            } else {
                throw jcaught2;
            }
        }
    }
}


