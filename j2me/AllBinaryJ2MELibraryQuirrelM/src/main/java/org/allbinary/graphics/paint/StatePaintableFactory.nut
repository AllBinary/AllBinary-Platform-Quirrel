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

::StatePaintableFactory <- class(::JObject) {
    static jclassname = "StatePaintableFactory";
    static jpackage = "org.allbinary.graphics.paint";
    static jinterfaces = " ";
    static jclinitstate = [0, "StatePaintableFactory"];

    function initFields_StatePaintableFactory() {
    }

    function jinit_StatePaintableFactory_0() {
        if (::StatePaintableFactory.jclinitstate[0] != 3) ::jclinit(::StatePaintableFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StatePaintableFactory();
        return this;
    }
    function staticGet_instance() {
        if (::StatePaintableFactory.jclinitstate[0] != 3) {
            ::jclinit(::StatePaintableFactory);
            if (!("StatePaintableFactory.instance" in ::jstatic)) {
                ::jstatic["StatePaintableFactory.instance"] <- null;
                ::jstatic["StatePaintableFactory.instance"] <- ::StatePaintable().jinit_StatePaintable_0();
            }
        }
        return ::jstatic["StatePaintableFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::StatePaintableFactory.jclinitstate[0] != 3) ::jclinit(::StatePaintableFactory);
        ::jstatic["StatePaintableFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StatePaintableFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StatePaintableFactory.staticGet_instance();
    }
}


