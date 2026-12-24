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
// package org.allbinary.business.user.commerce.money.payment.types

::AuthorizationTypeFactory <- class(::JObject) {
    static jclassname = "AuthorizationTypeFactory";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.types";
    static jinterfaces = " ";
    static jclinitstate = [0, "AuthorizationTypeFactory"];
    NONE = null;
    VOICE = null;
    RETINAL = null;
    IMAGE = null;
    DNA = null;
    PRINT = null;
    CHIP = null;

    function initFields_AuthorizationTypeFactory() {
        this.NONE = ::AuthorizationType().jinit_AuthorizationType_1("None");
        this.VOICE = ::AuthorizationType().jinit_AuthorizationType_1("Voice");
        this.RETINAL = ::AuthorizationType().jinit_AuthorizationType_1("Retinal");
        this.IMAGE = ::AuthorizationType().jinit_AuthorizationType_1("Image");
        this.DNA = ::AuthorizationType().jinit_AuthorizationType_1("DNA");
        this.PRINT = ::AuthorizationType().jinit_AuthorizationType_1("Print");
        this.CHIP = ::AuthorizationType().jinit_AuthorizationType_1("Chip");
    }

    function jinit_AuthorizationTypeFactory_0() {
        if (::AuthorizationTypeFactory.jclinitstate[0] != 3) ::jclinit(::AuthorizationTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AuthorizationTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::AuthorizationTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::AuthorizationTypeFactory);
            if (!("AuthorizationTypeFactory.instance" in ::jstatic)) {
                ::jstatic["AuthorizationTypeFactory.instance"] <- null;
                ::jstatic["AuthorizationTypeFactory.instance"] <- ::AuthorizationTypeFactory().jinit_AuthorizationTypeFactory_0();
            }
        }
        return ::jstatic["AuthorizationTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AuthorizationTypeFactory.jclinitstate[0] != 3) ::jclinit(::AuthorizationTypeFactory);
        ::jstatic["AuthorizationTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AuthorizationTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AuthorizationTypeFactory.staticGet_instance();
    }
}


