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
// package org.allbinary.game.gd.resource

::GDResources <- class(::JObject) {
    static jclassname = "GDResources";
    static jpackage = "org.allbinary.game.gd.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDResources"];
    resourceStringArray = null;
    currentLayoutRequiredTotal = 0;

    function initFields_GDResources() {
        this.resourceStringArray = [];
        ;
    }

    function jinit_GDResources_0() {
        if (::GDResources.jclinitstate[0] != 3) ::jclinit(::GDResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDResources();
        return this;
    }
    function staticGet_instance() {
        if (::GDResources.jclinitstate[0] != 3) {
            ::jclinit(::GDResources);
            if (!("GDResources.instance" in ::jstatic)) {
                ::jstatic["GDResources.instance"] <- null;
                ::jstatic["GDResources.instance"] <- ::GDResources().jinit_GDResources_0();
            }
        }
        return ::jstatic["GDResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GDResources.jclinitstate[0] != 3) ::jclinit(::GDResources);
        ::jstatic["GDResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDResources.staticGet_instance();
    }
}


