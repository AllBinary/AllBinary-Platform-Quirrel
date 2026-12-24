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
// package org.allbinary.graphics.font

::FontDebugFactory <- class(::JObject) {
    static jclassname = "FontDebugFactory";
    static jpackage = "org.allbinary.graphics.font";
    static jinterfaces = " ";
    static jclinitstate = [0, "FontDebugFactory"];

    function initFields_FontDebugFactory() {
    }

    function jinit_FontDebugFactory_0() {
        if (::FontDebugFactory.jclinitstate[0] != 3) ::jclinit(::FontDebugFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FontDebugFactory();
        return this;
    }
    function staticGet_instance() {
        if (::FontDebugFactory.jclinitstate[0] != 3) {
            ::jclinit(::FontDebugFactory);
            if (!("FontDebugFactory.instance" in ::jstatic)) {
                ::jstatic["FontDebugFactory.instance"] <- null;
                ::jstatic["FontDebugFactory.instance"] <- ::FontDebugFactory().jinit_FontDebugFactory_0();
            }
        }
        return ::jstatic["FontDebugFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::FontDebugFactory.jclinitstate[0] != 3) ::jclinit(::FontDebugFactory);
        ::jstatic["FontDebugFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FontDebugFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FontDebugFactory.staticGet_instance();
    }
    

    function setFont_2(font, graphics) {
        graphics.setFont_1(font);
    }
}


