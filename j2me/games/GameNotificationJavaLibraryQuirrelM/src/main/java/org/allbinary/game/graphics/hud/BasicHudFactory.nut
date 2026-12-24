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
// package org.allbinary.game.graphics.hud

::BasicHudFactory <- class(::JObject) {
    static jclassname = "BasicHudFactory";
    static jpackage = "org.allbinary.game.graphics.hud";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicHudFactory"];
    DIRECTION_EXCEPTION = null;
    VERTICAL = 0;
    HORIZONTAL = 0;
    BOTTOMLEFT = 0;
    BOTTOMRIGHT = 0;
    TOPLEFT = 0;
    TOPRIGHT = 0;
    BOTTOMCENTER = 0;
    TOPCENTER = 0;
    ABSOLUTE = 0;

    function initFields_BasicHudFactory() {
        this.DIRECTION_EXCEPTION = "Only Horizontal Direction is Allowed Currently";
        this.VERTICAL = 0;
        this.HORIZONTAL = 1;
        this.BOTTOMLEFT = 0;
        this.BOTTOMRIGHT = 1;
        this.TOPLEFT = 2;
        this.TOPRIGHT = 3;
        this.BOTTOMCENTER = 4;
        this.TOPCENTER = 5;
        this.ABSOLUTE = 6;
    }
    function staticGet_instance() {
        if (::BasicHudFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicHudFactory);
            if (!("BasicHudFactory.instance" in ::jstatic)) {
                ::jstatic["BasicHudFactory.instance"] <- null;
                ::jstatic["BasicHudFactory.instance"] <- ::BasicHudFactory().jinit_BasicHudFactory_0();
            }
        }
        return ::jstatic["BasicHudFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicHudFactory.jclinitstate[0] != 3) ::jclinit(::BasicHudFactory);
        ::jstatic["BasicHudFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicHudFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicHudFactory.staticGet_instance();
    }
    

    function jinit_BasicHudFactory_0() {
        if (::BasicHudFactory.jclinitstate[0] != 3) ::jclinit(::BasicHudFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicHudFactory();
        return this;
    }
}


