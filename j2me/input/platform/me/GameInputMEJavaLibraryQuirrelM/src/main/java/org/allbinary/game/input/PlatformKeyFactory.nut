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
// package org.allbinary.game.input

::PlatformKeyFactory <- class(::JObject) {
    static jclassname = "PlatformKeyFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "PlatformKeyFactory"];

    function initFields_PlatformKeyFactory() {
    }

    function jinit_PlatformKeyFactory_0() {
        if (::PlatformKeyFactory.jclinitstate[0] != 3) ::jclinit(::PlatformKeyFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlatformKeyFactory();
        return this;
    }
    function staticGet_instance() {
        if (::PlatformKeyFactory.jclinitstate[0] != 3) {
            ::jclinit(::PlatformKeyFactory);
            if (!("PlatformKeyFactory.instance" in ::jstatic)) {
                ::jstatic["PlatformKeyFactory.instance"] <- null;
                ::jstatic["PlatformKeyFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["PlatformKeyFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PlatformKeyFactory.jclinitstate[0] != 3) ::jclinit(::PlatformKeyFactory);
        ::jstatic["PlatformKeyFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PlatformKeyFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::PlatformKeyFactory.jclinitstate[0] != 3) ::jclinit(::PlatformKeyFactory);
        if ((::PlatformKeyFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::PlatformKeyFactory.staticSet_instance(::PlatformKeyFactory().jinit_PlatformKeyFactory_0());
        }
        return ::PlatformKeyFactory.staticGet_instance();
    }
    

    function getString_1(keyCode) {
        return ::J2MEGameKey.getString_1(keyCode);
    }
    

    function isSubmission_1(input) {
        return ::J2MEKeyFactory.getInstance_0().isSubmission_1(input);
    }
    

    function isDelete_1(input) {
        return ::J2MEKeyFactory.getInstance_0().isDelete_1(input);
    }
    

    function isBackSpace_1(input) {
        return ::J2MEKeyFactory.getInstance_0().isBackSpace_1(input);
    }
    

    function isLeft_1(input) {
        return ::J2MEKeyFactory.getInstance_0().isLeft_1(input);
    }
    

    function isRight_1(input) {
        return ::J2MEKeyFactory.getInstance_0().isRight_1(input);
    }
    

    function isUp_1(input) {
        return ::J2MEKeyFactory.getInstance_0().isUp_1(input);
    }
    

    function isDown_1(input) {
        return ::J2MEKeyFactory.getInstance_0().isDown_1(input);
    }
    

    function isEnter_1(input) {
        return ::J2MEKeyFactory.getInstance_0().isEnter_1(input);
    }
}


