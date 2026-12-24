/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.graphics.displayable.screen

::FullScreenPaintableFactory <- class(::JObject) {
    static jclassname = "FullScreenPaintableFactory";
    static jpackage = "org.allbinary.graphics.displayable.screen";
    static jinterfaces = " ";
    static jclinitstate = [0, "FullScreenPaintableFactory"];
    paintable = null;

    function initFields_FullScreenPaintableFactory() {
        this.paintable = ::FullScreenPaintable.getInstance_0();
    }

    function jinit_FullScreenPaintableFactory_0() {
        if (::FullScreenPaintableFactory.jclinitstate[0] != 3) ::jclinit(::FullScreenPaintableFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FullScreenPaintableFactory();
        return this;
    }
    function staticGet_instance() {
        if (::FullScreenPaintableFactory.jclinitstate[0] != 3) {
            ::jclinit(::FullScreenPaintableFactory);
            if (!("FullScreenPaintableFactory.instance" in ::jstatic)) {
                ::jstatic["FullScreenPaintableFactory.instance"] <- null;
                ::jstatic["FullScreenPaintableFactory.instance"] <- ::FullScreenPaintableFactory().jinit_FullScreenPaintableFactory_0();
            }
        }
        return ::jstatic["FullScreenPaintableFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::FullScreenPaintableFactory.jclinitstate[0] != 3) ::jclinit(::FullScreenPaintableFactory);
        ::jstatic["FullScreenPaintableFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FullScreenPaintableFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FullScreenPaintableFactory.staticGet_instance();
    }
}


