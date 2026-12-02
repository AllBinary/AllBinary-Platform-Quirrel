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
    NULL_SHADER_COMPOSITE_ARRAY = null;
    shaderCompositeArray = null;
    shaderOpenGLProcessorArray = null;

    function initFields_AppRendererShaderUpdaterFactory() {
        this.NULL_SHADER_COMPOSITE_ARRAY = ::jnewarray(0, null);
        this.shaderCompositeArray = this.NULL_SHADER_COMPOSITE_ARRAY;
        this.shaderOpenGLProcessorArray = ::jnewarray(0, null);
    }

    function jinit_AppRendererShaderUpdaterFactory_0() {
        ::ShaderUpdater.jinit_ShaderUpdater_0.call(this);
        this.initFields_AppRendererShaderUpdaterFactory();
        return this;
    }
    function staticGet_instanceC() {
        if (!("AppRendererShaderUpdaterFactory.instanceC" in ::jstatic)) {
            ::jstatic["AppRendererShaderUpdaterFactory.instanceC"] <- null;
            ::jstatic["AppRendererShaderUpdaterFactory.instanceC"] <- ::AppRendererShaderUpdaterFactory().jinit_AppRendererShaderUpdaterFactory_0();
        }
        return ::jstatic["AppRendererShaderUpdaterFactory.instanceC"];
    }
    function staticSet_instanceC(value) {
        ::jstatic["AppRendererShaderUpdaterFactory.instanceC"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::AppRendererShaderUpdaterFactory.staticGet_instanceC();
    }
    

    function getTestShaders_0() {
        return this.shaderOpenGLProcessorArray;
    }
    

    function setShaderComposite_1(object3d) {
    }
}


