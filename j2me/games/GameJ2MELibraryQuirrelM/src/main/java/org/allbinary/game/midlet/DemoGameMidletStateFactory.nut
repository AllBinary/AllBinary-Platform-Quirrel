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

::DemoGameMidletStateFactory <- class(::JObject) {
    static jclassname = "DemoGameMidletStateFactory";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " ";
    static jclinitstate = [0, "DemoGameMidletStateFactory"];
    NONE = null;
    START_DEMO = null;
    START_GAME = null;
    START_INPUT_MAPPING = null;

    function initFields_DemoGameMidletStateFactory() {
        this.NONE = ::DemoGameMidletState().jinit_DemoGameMidletState_0();
        this.START_DEMO = ::DemoGameMidletState().jinit_DemoGameMidletState_0();
        this.START_GAME = ::DemoGameMidletState().jinit_DemoGameMidletState_0();
        this.START_INPUT_MAPPING = ::DemoGameMidletState().jinit_DemoGameMidletState_0();
    }
    function staticGet_STATE() {
        if (::DemoGameMidletStateFactory.jclinitstate[0] != 3) {
            ::jclinit(::DemoGameMidletStateFactory);
            if (!("DemoGameMidletStateFactory.STATE" in ::jstatic)) {
                ::jstatic["DemoGameMidletStateFactory.STATE"] <- null;
                ::jstatic["DemoGameMidletStateFactory.STATE"] <- ::DemoGameMidletStateFactory().jinit_DemoGameMidletStateFactory_0();
            }
        }
        return ::jstatic["DemoGameMidletStateFactory.STATE"];
    }
    function staticSet_STATE(value) {
        if (::DemoGameMidletStateFactory.jclinitstate[0] != 3) ::jclinit(::DemoGameMidletStateFactory);
        ::jstatic["DemoGameMidletStateFactory.STATE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DemoGameMidletStateFactory, ["STATE"]);
    }
    

    function jinit_DemoGameMidletStateFactory_0() {
        if (::DemoGameMidletStateFactory.jclinitstate[0] != 3) ::jclinit(::DemoGameMidletStateFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DemoGameMidletStateFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::DemoGameMidletStateFactory.staticGet_STATE();
    }
}


