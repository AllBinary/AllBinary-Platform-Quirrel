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

::LocationPaintable <- class(::JObject) {
    static jclassname = "LocationPaintable";
    static jpackage = "org.allbinary.graphics.paint";
    static jinterfaces = " LocationPaintableInterface ";
    static jclinitstate = [0, "LocationPaintable"];

    function initFields_LocationPaintable() {
    }

    function jinit_LocationPaintable_0() {
        if (::LocationPaintable.jclinitstate[0] != 3) ::jclinit(::LocationPaintable);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LocationPaintable();
        return this;
    }
    function staticGet_instance() {
        if (::LocationPaintable.jclinitstate[0] != 3) {
            ::jclinit(::LocationPaintable);
            if (!("LocationPaintable.instance" in ::jstatic)) {
                ::jstatic["LocationPaintable.instance"] <- null;
                ::jstatic["LocationPaintable.instance"] <- ::LocationPaintable().jinit_LocationPaintable_0();
            }
        }
        return ::jstatic["LocationPaintable.instance"];
    }
    function staticSet_instance(value) {
        if (::LocationPaintable.jclinitstate[0] != 3) ::jclinit(::LocationPaintable);
        ::jstatic["LocationPaintable.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LocationPaintable, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LocationPaintable.staticGet_instance();
    }
    

    function paintXY_3(graphics, x, y) {
    }
}


