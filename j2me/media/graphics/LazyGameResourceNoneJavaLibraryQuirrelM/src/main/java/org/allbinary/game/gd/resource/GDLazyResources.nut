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

::GDLazyResources <- class(::JObject) {
    static jclassname = "GDLazyResources";
    static jpackage = "org.allbinary.game.gd.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDLazyResources"];
    imageResourceWidthArray = null;
    imageResourceHeightArray = null;
    requiredResourcesBeforeLoadingArray = null;

    function initFields_GDLazyResources() {
        this.imageResourceWidthArray = [];
        this.imageResourceHeightArray = [];
        this.requiredResourcesBeforeLoadingArray = [];
    }

    function jinit_GDLazyResources_0() {
        if (::GDLazyResources.jclinitstate[0] != 3) ::jclinit(::GDLazyResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDLazyResources();
        return this;
    }
    function staticGet_instance() {
        if (::GDLazyResources.jclinitstate[0] != 3) {
            ::jclinit(::GDLazyResources);
            if (!("GDLazyResources.instance" in ::jstatic)) {
                ::jstatic["GDLazyResources.instance"] <- null;
                ::jstatic["GDLazyResources.instance"] <- ::GDLazyResources().jinit_GDLazyResources_0();
            }
        }
        return ::jstatic["GDLazyResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GDLazyResources.jclinitstate[0] != 3) ::jclinit(::GDLazyResources);
        ::jstatic["GDLazyResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDLazyResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDLazyResources.staticGet_instance();
    }
}


