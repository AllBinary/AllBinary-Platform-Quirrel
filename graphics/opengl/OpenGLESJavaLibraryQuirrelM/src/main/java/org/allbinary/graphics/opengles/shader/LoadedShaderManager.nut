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

::LoadedShaderManager <- class(::JObject) {
    static jclassname = "LoadedShaderManager";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";
    static jclinitstate = [0, "LoadedShaderManager"];

    function initFields_LoadedShaderManager() {
    }

    function jinit_LoadedShaderManager_0() {
        if (::LoadedShaderManager.jclinitstate[0] != 3) ::jclinit(::LoadedShaderManager);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LoadedShaderManager();
        return this;
    }
    function staticGet_instance() {
        if (::LoadedShaderManager.jclinitstate[0] != 3) {
            ::jclinit(::LoadedShaderManager);
            if (!("LoadedShaderManager.instance" in ::jstatic)) {
                ::jstatic["LoadedShaderManager.instance"] <- null;
                ::jstatic["LoadedShaderManager.instance"] <- ::ShaderManager().jinit_ShaderManager_2(::jint(-1), ::jint(-1));
            }
        }
        return ::jstatic["LoadedShaderManager.instance"];
    }
    function staticSet_instance(value) {
        if (::LoadedShaderManager.jclinitstate[0] != 3) ::jclinit(::LoadedShaderManager);
        ::jstatic["LoadedShaderManager.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LoadedShaderManager, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LoadedShaderManager.staticGet_instance();
    }
}


