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

::KeySpecFactory <- class(::JObject) {
    static jclassname = "KeySpecFactory";
    static jpackage = "org.allbinary.logic.system.security.crypt.jcehelper";
    static jinterfaces = " ";
    static jclinitstate = [0, "KeySpecFactory"];
    DES = null;
    DESEDE = null;
    BLOWFISH = null;

    function initFields_KeySpecFactory() {
        this.DES = "DES";
        this.DESEDE = "DESede";
        this.BLOWFISH = "Blowfish";
    }
    function staticGet_instance() {
        if (::KeySpecFactory.jclinitstate[0] != 3) {
            ::jclinit(::KeySpecFactory);
            if (!("KeySpecFactory.instance" in ::jstatic)) {
                ::jstatic["KeySpecFactory.instance"] <- null;
                ::jstatic["KeySpecFactory.instance"] <- ::KeySpecFactory().jinit_KeySpecFactory_0();
            }
        }
        return ::jstatic["KeySpecFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::KeySpecFactory.jclinitstate[0] != 3) ::jclinit(::KeySpecFactory);
        ::jstatic["KeySpecFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::KeySpecFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::KeySpecFactory.staticGet_instance();
    }
    

    function jinit_KeySpecFactory_0() {
        if (::KeySpecFactory.jclinitstate[0] != 3) ::jclinit(::KeySpecFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_KeySpecFactory();
        return this;
    }
    

    function getInstance_2(algorithm, keyData) {
        try {
            local tsUtil = ::TsUtil.getInstance_0();
            if ((::jcall(tsUtil, "compareTo_2", algorithm, this.DES) == 0)) {
                return ::DESKeySpec().jinit_DESKeySpec_1(keyData);
            } else if ((::jcall(tsUtil, "compareTo_2", algorithm, this.DESEDE) == 0)) {
                return ::DESedeKeySpec().jinit_DESedeKeySpec_1(keyData);
            } else {
                throw ::RuntimeException().jinit_RuntimeException_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.putOE_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            throw ::RuntimeException().jinit_RuntimeException_0();
            } else {
                throw jcaught0;
            }
        }
    }
}


