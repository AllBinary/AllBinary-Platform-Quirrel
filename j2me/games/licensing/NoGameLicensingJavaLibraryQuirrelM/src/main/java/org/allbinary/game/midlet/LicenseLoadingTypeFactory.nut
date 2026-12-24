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
// package org.allbinary.game.midlet

::LicenseLoadingTypeFactory <- class(::JObject) {
    static jclassname = "LicenseLoadingTypeFactory";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " ";
    static jclinitstate = [0, "LicenseLoadingTypeFactory"];
    INITIAL_LOADING = null;
    GAME_START = null;
    LOGIN = null;
    OTHER = null;

    function initFields_LicenseLoadingTypeFactory() {
        this.INITIAL_LOADING = ::LicenseLoadingType().jinit_LicenseLoadingType_1("Initial Loading");
        this.GAME_START = ::LicenseLoadingType().jinit_LicenseLoadingType_1("Game Start");
        this.LOGIN = ::LicenseLoadingType().jinit_LicenseLoadingType_1("Login");
        this.OTHER = ::LicenseLoadingType().jinit_LicenseLoadingType_1("Other/Usually The First Non Demo Level");
    }

    function jinit_LicenseLoadingTypeFactory_0() {
        if (::LicenseLoadingTypeFactory.jclinitstate[0] != 3) ::jclinit(::LicenseLoadingTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseLoadingTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::LicenseLoadingTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::LicenseLoadingTypeFactory);
            if (!("LicenseLoadingTypeFactory.instance" in ::jstatic)) {
                ::jstatic["LicenseLoadingTypeFactory.instance"] <- null;
                ::jstatic["LicenseLoadingTypeFactory.instance"] <- ::LicenseLoadingTypeFactory().jinit_LicenseLoadingTypeFactory_0();
            }
        }
        return ::jstatic["LicenseLoadingTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::LicenseLoadingTypeFactory.jclinitstate[0] != 3) ::jclinit(::LicenseLoadingTypeFactory);
        ::jstatic["LicenseLoadingTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LicenseLoadingTypeFactory, ["instance"]);
    }
    

    function getIntance_0() {
        return ::LicenseLoadingTypeFactory.staticGet_instance();
    }
}


