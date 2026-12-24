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

::ThirdPartyMessageFactory <- class(::JObject) {
    static jclassname = "ThirdPartyMessageFactory";
    static jpackage = "org.allbinary.thirdparty.store";
    static jinterfaces = " ";
    static jclinitstate = [0, "ThirdPartyMessageFactory"];
    AUTHORIZED = null;
    NOT_AUTHORIZED = null;
    LINKAGE_ERROR = null;

    function initFields_ThirdPartyMessageFactory() {
        this.AUTHORIZED = "Authorized";
        this.NOT_AUTHORIZED = "Not Authorized";
        this.LINKAGE_ERROR = "Linkage Error";
    }

    function jinit_ThirdPartyMessageFactory_0() {
        if (::ThirdPartyMessageFactory.jclinitstate[0] != 3) ::jclinit(::ThirdPartyMessageFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThirdPartyMessageFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ThirdPartyMessageFactory.jclinitstate[0] != 3) {
            ::jclinit(::ThirdPartyMessageFactory);
            if (!("ThirdPartyMessageFactory.instance" in ::jstatic)) {
                ::jstatic["ThirdPartyMessageFactory.instance"] <- null;
                ::jstatic["ThirdPartyMessageFactory.instance"] <- ::ThirdPartyMessageFactory().jinit_ThirdPartyMessageFactory_0();
            }
        }
        return ::jstatic["ThirdPartyMessageFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ThirdPartyMessageFactory.jclinitstate[0] != 3) ::jclinit(::ThirdPartyMessageFactory);
        ::jstatic["ThirdPartyMessageFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ThirdPartyMessageFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ThirdPartyMessageFactory.staticGet_instance();
    }
}


