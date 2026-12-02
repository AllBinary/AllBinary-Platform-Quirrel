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

::ShaderComposite <- class(::JObject) {
    static jclassname = "ShaderComposite";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";
    disableProgramShaderOpenGLProcessor = null;
    requiresOpenGLVersion = null;
    shaderArray = null;
    shaderInitializer = null;
    compositeShaderUpdater = null;
    modelViewProjection = null;
    colorOpenGLProcessor = null;
    vertexOpenGLProcessor = null;
    useProgramShaderOpenGLProcessor = null;
    shaderMatrixOpenGLProcessor = null;
    colorEnableVertexAttribArrayOpenGLProcessor = null;
    normalEnableVertexAttribArrayOpenGLProcessor = null;
    vertexEnableVertexAttribArrayOpenGLProcessor = null;
    textureEnableVertexAttribArrayOpenGLProcessor = null;
    colorDisableVertexAttribArrayOpenGLProcessor = null;
    normalDisableVertexAttribArrayOpenGLProcessor = null;
    vertexDisableVertexAttribArrayOpenGLProcessor = null;
    textureDisableVertexAttribArrayOpenGLProcessor = null;
    uniformLightPositionOpenGLProcessor = null;
    uniformLightColorOpenGLProcessor = null;
    uniformCameraPositionOpenGLProcessor = null;
    uniformTextureUnitOpenGLProcessor = null;
    programHandle = 0;

    function initFields_ShaderComposite() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.useProgramShaderOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        this.shaderMatrixOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        this.colorEnableVertexAttribArrayOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        this.normalEnableVertexAttribArrayOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        this.vertexEnableVertexAttribArrayOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        this.textureEnableVertexAttribArrayOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        this.colorDisableVertexAttribArrayOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        this.normalDisableVertexAttribArrayOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        this.vertexDisableVertexAttribArrayOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        this.textureDisableVertexAttribArrayOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        this.uniformLightPositionOpenGLProcessor = ::NullOpenGLTextureProcessor.getInstance_0();
        this.uniformLightColorOpenGLProcessor = ::NullOpenGLTextureProcessor.getInstance_0();
        this.uniformCameraPositionOpenGLProcessor = ::NullOpenGLTextureProcessor.getInstance_0();
        this.uniformTextureUnitOpenGLProcessor = ::NullOpenGLTextureProcessor.getInstance_0();
        this.programHandle = 0;
    }
    

    function jinit_ShaderComposite_8(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShaderComposite();
        this.requiresOpenGLVersion = requiresOpenGLVersion;
        this.shaderArray = shaderArray;
        this.shaderInitializer = shaderInitializer;
        this.compositeShaderUpdater = compositeShaderUpdater;
        this.modelViewProjection = modelViewProjection;
        this.colorOpenGLProcessor = colorOpenGLProcessor;
        this.vertexOpenGLProcessor = vertexOpenGLProcessor;
        this.disableProgramShaderOpenGLProcessor = disableProgramShaderOpenGLProcessor;
        return this;
    }
    

    function init_1(gl) {
        this.programHandle = this.shaderInitializer.init_3(gl, this.shaderArray, ::StringUtil.getInstance_0().getArrayInstance_0());
    }
}


