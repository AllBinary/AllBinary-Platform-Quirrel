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

::PlatformShaderComposite <- class(::ShaderComposite) {
    static jclassname = "PlatformShaderComposite";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";

    function initFields_PlatformShaderComposite() {
    }
    

    function jinit_PlatformShaderComposite_7(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor) {
        ::ShaderComposite.jinit_ShaderComposite_8.call(this, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, ::NullOpenGLProcessorFactory.getInstance_0());
        this.initFields_PlatformShaderComposite();
        return this;
    }
}


