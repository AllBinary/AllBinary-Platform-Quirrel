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
// package org.allbinary.graphics.paint

::NullLocationPaintable <- class(::LocationPaintable) {
    static jclassname = "NullLocationPaintable";
    static jpackage = "org.allbinary.graphics.paint";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullLocationPaintable"];

    function initFields_NullLocationPaintable() {
    }

    function jinit_NullLocationPaintable_0() {
        if (::NullLocationPaintable.jclinitstate[0] != 3) ::jclinit(::NullLocationPaintable);
        ::LocationPaintable.jinit_LocationPaintable_0.call(this);
        this.initFields_NullLocationPaintable();
        return this;
    }
    function staticGet_instanceC() {
        if (::NullLocationPaintable.jclinitstate[0] != 3) {
            ::jclinit(::NullLocationPaintable);
            if (!("NullLocationPaintable.instanceC" in ::jstatic)) {
                ::jstatic["NullLocationPaintable.instanceC"] <- null;
                ::jstatic["NullLocationPaintable.instanceC"] <- ::NullLocationPaintable().jinit_NullLocationPaintable_0();
            }
        }
        return ::jstatic["NullLocationPaintable.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::NullLocationPaintable.jclinitstate[0] != 3) ::jclinit(::NullLocationPaintable);
        ::jstatic["NullLocationPaintable.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullLocationPaintable, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::NullLocationPaintable.staticGet_instanceC();
    }
}


