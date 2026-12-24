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

::ProcessPaintableSingletonFactory <- class(::JObject) {
    static jclassname = "ProcessPaintableSingletonFactory";
    static jpackage = "org.allbinary.graphics.paint";
    static jinterfaces = " ";
    static jclinitstate = [0, "ProcessPaintableSingletonFactory"];

    function initFields_ProcessPaintableSingletonFactory() {
    }
    function staticGet_SINGLETON() {
        if (::ProcessPaintableSingletonFactory.jclinitstate[0] != 3) {
            ::jclinit(::ProcessPaintableSingletonFactory);
            if (!("ProcessPaintableSingletonFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["ProcessPaintableSingletonFactory.SINGLETON"] <- null;
                ::jstatic["ProcessPaintableSingletonFactory.SINGLETON"] <- ::ProcessPaintable().jinit_ProcessPaintable_0();
            }
        }
        return ::jstatic["ProcessPaintableSingletonFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::ProcessPaintableSingletonFactory.jclinitstate[0] != 3) ::jclinit(::ProcessPaintableSingletonFactory);
        ::jstatic["ProcessPaintableSingletonFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ProcessPaintableSingletonFactory, ["SINGLETON"]);
    }
    

    function jinit_ProcessPaintableSingletonFactory_0() {
        if (::ProcessPaintableSingletonFactory.jclinitstate[0] != 3) ::jclinit(::ProcessPaintableSingletonFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ProcessPaintableSingletonFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::ProcessPaintableSingletonFactory.staticGet_SINGLETON();
    }
}


