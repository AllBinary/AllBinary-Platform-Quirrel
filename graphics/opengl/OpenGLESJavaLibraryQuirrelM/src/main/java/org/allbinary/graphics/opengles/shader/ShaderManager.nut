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

::ShaderManager <- class(::JObject) {
    static jclassname = "ShaderManager";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";
    static jclinitstate = [0, "ShaderManager"];
    commonStrings = null;
    LOAD_SHADER = null;
    __VERSION__ = null;
    GL_VERTEX_SHADER = 0;
    GL_FRAGMENT_SHADER = 0;

    function initFields_ShaderManager() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.LOAD_SHADER = "loadShader";
        this.__VERSION__ = "__VERSION__";
        ;
        ;
    }
    function staticGet_instance() {
        if (::ShaderManager.jclinitstate[0] != 3) {
            ::jclinit(::ShaderManager);
            if (!("ShaderManager.instance" in ::jstatic)) {
                ::jstatic["ShaderManager.instance"] <- null;
                ::jstatic["ShaderManager.instance"] <- ::ShaderManager().jinit_ShaderManager_2(::jint(-1), ::jint(-1));
            }
        }
        return ::jstatic["ShaderManager.instance"];
    }
    function staticSet_instance(value) {
        if (::ShaderManager.jclinitstate[0] != 3) ::jclinit(::ShaderManager);
        ::jstatic["ShaderManager.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ShaderManager, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ShaderManager.staticGet_instance();
    }
    

    function jinit_ShaderManager_2(GL_VERTEX_SHADER, GL_FRAGMENT_SHADER) {
        if (::ShaderManager.jclinitstate[0] != 3) ::jclinit(::ShaderManager);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShaderManager();
        this.GL_VERTEX_SHADER = GL_VERTEX_SHADER;
        this.GL_FRAGMENT_SHADER = GL_FRAGMENT_SHADER;
        return this;
    }
    

    function load_4(gl, resource, shaderAsStringArray, shaderType) {
        return ::jint(-1);
    }
    

    function loadShader_4(gl, resource, stringList, shaderType) {
        return ::jint(-1);
    }
}


