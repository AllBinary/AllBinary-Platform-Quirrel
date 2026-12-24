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
// package org.allbinary.game.paint

::ColorFillPaintableFactory <- class(::JObject) {
    static jclassname = "ColorFillPaintableFactory";
    static jpackage = "org.allbinary.game.paint";
    static jinterfaces = " ";
    static jclinitstate = [0, "ColorFillPaintableFactory"];

    function initFields_ColorFillPaintableFactory() {
    }

    function jinit_ColorFillPaintableFactory_0() {
        if (::ColorFillPaintableFactory.jclinitstate[0] != 3) ::jclinit(::ColorFillPaintableFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorFillPaintableFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ColorFillPaintableFactory.jclinitstate[0] != 3) {
            ::jclinit(::ColorFillPaintableFactory);
            if (!("ColorFillPaintableFactory.instance" in ::jstatic)) {
                ::jstatic["ColorFillPaintableFactory.instance"] <- null;
                ::jstatic["ColorFillPaintableFactory.instance"] <- ::ColorFillPaintableFactory().jinit_ColorFillPaintableFactory_0();
            }
        }
        return ::jstatic["ColorFillPaintableFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ColorFillPaintableFactory.jclinitstate[0] != 3) ::jclinit(::ColorFillPaintableFactory);
        ::jstatic["ColorFillPaintableFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ColorFillPaintableFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ColorFillPaintableFactory.staticGet_instance();
    }
    

    function getInstance_2(basicColor, forThreedCanvas) {
        local operatingSystem = ::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
        if (operatingSystem.isOverScan_0()) {
            return ::OverScanColorFillPaintable().jinit_OverScanColorFillPaintable_1(basicColor);
        } else {
            return ::ColorFillPaintable().jinit_ColorFillPaintable_1(basicColor);
        }
    }
}


