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
// package org.allbinary.graphics

::RendererStateFactory <- class(::JObject) {
    static jclassname = "RendererStateFactory";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "RendererStateFactory"];
    loaded = false;
    surfaceChanged = false;

    function initFields_RendererStateFactory() {
        this.loaded = false;
        this.surfaceChanged = false;
    }

    function jinit_RendererStateFactory_0() {
        if (::RendererStateFactory.jclinitstate[0] != 3) ::jclinit(::RendererStateFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RendererStateFactory();
        return this;
    }
    function staticGet_instance() {
        if (::RendererStateFactory.jclinitstate[0] != 3) {
            ::jclinit(::RendererStateFactory);
            if (!("RendererStateFactory.instance" in ::jstatic)) {
                ::jstatic["RendererStateFactory.instance"] <- null;
                ::jstatic["RendererStateFactory.instance"] <- ::RendererStateFactory().jinit_RendererStateFactory_0();
            }
        }
        return ::jstatic["RendererStateFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::RendererStateFactory.jclinitstate[0] != 3) ::jclinit(::RendererStateFactory);
        ::jstatic["RendererStateFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RendererStateFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::RendererStateFactory.staticGet_instance();
    }
    

    function setLoaded_1(loaded) {
        this.loaded = loaded;
    }
    

    function isLoaded_0() {
        return this.loaded;
    }
    

    function setSurfaceChanged_1(initialized) {
        this.surfaceChanged = initialized;
    }
    

    function isSurfaceChanged_0() {
        return this.surfaceChanged;
    }
}


