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

::AppRendererShaderUpdaterFactory <- class(::ShaderUpdater) {
    static jclassname = "AppRendererShaderUpdaterFactory";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";
    static jclinitstate = [0, "AppRendererShaderUpdaterFactory"];
    NULL_SHADER_COMPOSITE_ARRAY = null;
    shaderCompositeArray = null;
    shaderOpenGLProcessorArray = null;

    function initFields_AppRendererShaderUpdaterFactory() {
        this.NULL_SHADER_COMPOSITE_ARRAY = ::jnewarray(0, null);
        this.shaderCompositeArray = this.NULL_SHADER_COMPOSITE_ARRAY;
        this.shaderOpenGLProcessorArray = ::jnewarray(0, null);
    }

    function jinit_AppRendererShaderUpdaterFactory_0() {
        if (::AppRendererShaderUpdaterFactory.jclinitstate[0] != 3) ::jclinit(::AppRendererShaderUpdaterFactory);
        ::ShaderUpdater.jinit_ShaderUpdater_0.call(this);
        this.initFields_AppRendererShaderUpdaterFactory();
        return this;
    }
    function staticGet_instanceC() {
        if (::AppRendererShaderUpdaterFactory.jclinitstate[0] != 3) {
            ::jclinit(::AppRendererShaderUpdaterFactory);
            if (!("AppRendererShaderUpdaterFactory.instanceC" in ::jstatic)) {
                ::jstatic["AppRendererShaderUpdaterFactory.instanceC"] <- null;
                ::jstatic["AppRendererShaderUpdaterFactory.instanceC"] <- ::AppRendererShaderUpdaterFactory().jinit_AppRendererShaderUpdaterFactory_0();
            }
        }
        return ::jstatic["AppRendererShaderUpdaterFactory.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::AppRendererShaderUpdaterFactory.jclinitstate[0] != 3) ::jclinit(::AppRendererShaderUpdaterFactory);
        ::jstatic["AppRendererShaderUpdaterFactory.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AppRendererShaderUpdaterFactory, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::AppRendererShaderUpdaterFactory.staticGet_instanceC();
    }
    

    function getTestShaders_0() {
        return this.shaderOpenGLProcessorArray;
    }
    

    function setShaderComposite_1(object3d) {
    }
}


