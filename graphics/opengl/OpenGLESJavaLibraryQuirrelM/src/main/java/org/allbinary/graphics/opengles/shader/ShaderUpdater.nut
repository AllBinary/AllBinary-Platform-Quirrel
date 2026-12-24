/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.opengles.shader

::ShaderUpdater <- class(::JObject) {
    static jclassname = "ShaderUpdater";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";
    static jclinitstate = [0, "ShaderUpdater"];
    commonStrings = null;
    rendererStrings = null;

    function initFields_ShaderUpdater() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.rendererStrings = ::RendererStrings.getInstance_0();
    }

    function jinit_ShaderUpdater_0() {
        if (::ShaderUpdater.jclinitstate[0] != 3) ::jclinit(::ShaderUpdater);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShaderUpdater();
        return this;
    }
    function staticGet_instance() {
        if (::ShaderUpdater.jclinitstate[0] != 3) {
            ::jclinit(::ShaderUpdater);
            if (!("ShaderUpdater.instance" in ::jstatic)) {
                ::jstatic["ShaderUpdater.instance"] <- null;
                ::jstatic["ShaderUpdater.instance"] <- ::ShaderUpdater().jinit_ShaderUpdater_0();
            }
        }
        return ::jstatic["ShaderUpdater.instance"];
    }
    function staticSet_instance(value) {
        if (::ShaderUpdater.jclinitstate[0] != 3) ::jclinit(::ShaderUpdater);
        ::jstatic["ShaderUpdater.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ShaderUpdater, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ShaderUpdater.staticGet_instance();
    }
    

    function onSurfaceCreated_2(gl, eglConfig) {
    }
}


