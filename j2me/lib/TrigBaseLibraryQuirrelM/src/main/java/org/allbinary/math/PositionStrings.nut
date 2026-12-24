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
// package org.allbinary.math

::PositionStrings <- class(::JObject) {
    static jclassname = "PositionStrings";
    static jpackage = "org.allbinary.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "PositionStrings"];
    X = null;
    Y = null;
    X_LABEL = null;
    Y_LABEL = null;
    Z_LABEL = null;
    DX_LABEL = null;
    DY_LABEL = null;
    DZ_LABEL = null;

    function initFields_PositionStrings() {
        this.X = "x";
        this.Y = "y";
        this.X_LABEL = "x: ";
        this.Y_LABEL = "y: ";
        this.Z_LABEL = "z: ";
        this.DX_LABEL = "dx: ";
        this.DY_LABEL = "dy: ";
        this.DZ_LABEL = "dz: ";
    }

    function jinit_PositionStrings_0() {
        if (::PositionStrings.jclinitstate[0] != 3) ::jclinit(::PositionStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PositionStrings();
        return this;
    }
    function staticGet_instance() {
        if (::PositionStrings.jclinitstate[0] != 3) {
            ::jclinit(::PositionStrings);
            if (!("PositionStrings.instance" in ::jstatic)) {
                ::jstatic["PositionStrings.instance"] <- null;
                ::jstatic["PositionStrings.instance"] <- ::PositionStrings().jinit_PositionStrings_0();
            }
        }
        return ::jstatic["PositionStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::PositionStrings.jclinitstate[0] != 3) ::jclinit(::PositionStrings);
        ::jstatic["PositionStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PositionStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PositionStrings.staticGet_instance();
    }
}


