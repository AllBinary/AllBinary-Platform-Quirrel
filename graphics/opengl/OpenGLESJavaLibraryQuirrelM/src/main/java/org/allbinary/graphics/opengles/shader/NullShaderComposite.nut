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

::NullShaderComposite <- class(::ShaderComposite) {
    static jclassname = "NullShaderComposite";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullShaderComposite"];

    function initFields_NullShaderComposite() {
    }
    function staticGet_instance() {
        if (::NullShaderComposite.jclinitstate[0] != 3) {
            ::jclinit(::NullShaderComposite);
            if (!("NullShaderComposite.instance" in ::jstatic)) {
                ::jstatic["NullShaderComposite.instance"] <- null;
                ::jstatic["NullShaderComposite.instance"] <- ::NullShaderComposite_NullShaderComposite_Anon_instance_1().jinit_NullShaderComposite_NullShaderComposite_Anon_instance_1_8(::OpenGLCapabilities.getInstance_0().VERSION_2_0, [::Shader().jinit_Shader_0(), ::Shader().jinit_Shader_0()], ::CompositeShaderUpdater.getInstance_0(), ::ShaderInitializer.getInstance_0(), ::ModelViewProjection.getInstance_0(), ::NullOpenGLProcessorFactory.getInstance_0(), ::NullOpenGLProcessorFactory.getInstance_0(), ::NullOpenGLProcessorFactory.getInstance_0());
            }
        }
        return ::jstatic["NullShaderComposite.instance"];
    }
    function staticSet_instance(value) {
        if (::NullShaderComposite.jclinitstate[0] != 3) ::jclinit(::NullShaderComposite);
        ::jstatic["NullShaderComposite.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullShaderComposite, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NullShaderComposite.staticGet_instance();
    }
    

    function jinit_NullShaderComposite_8(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor) {
        if (::NullShaderComposite.jclinitstate[0] != 3) ::jclinit(::NullShaderComposite);
        ::ShaderComposite.jinit_ShaderComposite_8.call(this, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor);
        this.initFields_NullShaderComposite();
        this.useProgramShaderOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        return this;
    }
}

::NullShaderComposite_NullShaderComposite_Anon_instance_1 <- class(::NullShaderComposite) {
    static jclassname = "NullShaderComposite_NullShaderComposite_Anon_instance_1";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";

    function initFields_NullShaderComposite_NullShaderComposite_Anon_instance_1() {
    }
        

        function jinit_NullShaderComposite_NullShaderComposite_Anon_instance_1_8(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7) {
            ::NullShaderComposite.jinit_NullShaderComposite_8.call(this, jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7);
            this.initFields_NullShaderComposite_NullShaderComposite_Anon_instance_1();
            return this;
        }
        

        function init_1(gl) {
        }
}


