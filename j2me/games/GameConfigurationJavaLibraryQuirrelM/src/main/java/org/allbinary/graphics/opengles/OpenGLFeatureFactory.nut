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
// package org.allbinary.graphics.opengles

::OpenGLFeatureFactory <- class(::JObject) {
    static jclassname = "OpenGLFeatureFactory";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLFeatureFactory"];
    OPENGL_OPTIONS = null;
    OPENGL = null;
    OPENGL_SURFACE_VIEW = null;
    OPENGL_2D = null;
    OPENGL_3D = null;
    OPENGL_2D_AND_3D = null;
    OPENGL_AUTO_SELECT = null;
    OPENGL_MINIMUM = null;
    OPENGL_AS_GAME_THREAD = null;
    OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS = null;
    IMAGE_COLOR_DEPTH_4444 = null;
    IMAGE_COLOR_DEPTH_8888 = null;
    IMAGE_COLOR_DEPTH_565 = null;
    OPENGL_COLOR_DEPTH_4444 = null;
    OPENGL_COLOR_DEPTH_8888 = null;
    OPENGL_COLOR_DEPTH_565 = null;
    OPENGL_DRAW_TEXTURE = null;
    OPENGL_VERTEX_BUFFER_OBJECT = null;
    OPENGL_SIMPLE_OBJECT3D_PROCESSOR = null;
    OPENGL_COMPLEX_OBJECT3D_PROCESSOR = null;
    OPENGL_SIMPLE_TEXTURE_PROCESSOR = null;
    OPENGL_COMPLEX_TEXTURE_PROCESSOR = null;

    function initFields_OpenGLFeatureFactory() {
        this.OPENGL_OPTIONS = ::OpenGLFeature().jinit_OpenGLFeature_1("OpenGL Options");
        this.OPENGL = ::OpenGLFeature().jinit_OpenGLFeature_1("OpenGL");
        this.OPENGL_SURFACE_VIEW = ::OpenGLFeature().jinit_OpenGLFeature_1("GLSurfaceView");
        this.OPENGL_2D = ::OpenGLFeature().jinit_OpenGLFeature_1("OpenGL 2D");
        this.OPENGL_3D = ::OpenGLFeature().jinit_OpenGLFeature_1("OpenGL 3D");
        this.OPENGL_2D_AND_3D = ::OpenGLFeature().jinit_OpenGLFeature_1("OpenGL 2D/3D");
        this.OPENGL_AUTO_SELECT = ::OpenGLFeature().jinit_OpenGLFeature_1("Auto Select");
        this.OPENGL_MINIMUM = ::OpenGLFeature().jinit_OpenGLFeature_1("Minimum");
        this.OPENGL_AS_GAME_THREAD = ::OpenGLFeature().jinit_OpenGLFeature_1("As game thread");
        this.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS = ::OpenGLFeature().jinit_OpenGLFeature_1("As different threads");
        this.IMAGE_COLOR_DEPTH_4444 = ::OpenGLFeature().jinit_OpenGLFeature_1("4444");
        this.IMAGE_COLOR_DEPTH_8888 = ::OpenGLFeature().jinit_OpenGLFeature_1("8888");
        this.IMAGE_COLOR_DEPTH_565 = ::OpenGLFeature().jinit_OpenGLFeature_1("565");
        this.OPENGL_COLOR_DEPTH_4444 = ::OpenGLFeature().jinit_OpenGLFeature_1("4444");
        this.OPENGL_COLOR_DEPTH_8888 = ::OpenGLFeature().jinit_OpenGLFeature_1("8888");
        this.OPENGL_COLOR_DEPTH_565 = ::OpenGLFeature().jinit_OpenGLFeature_1("565");
        this.OPENGL_DRAW_TEXTURE = ::OpenGLFeature().jinit_OpenGLFeature_1("GL_OES_draw_texture");
        this.OPENGL_VERTEX_BUFFER_OBJECT = ::OpenGLFeature().jinit_OpenGLFeature_1("vertex_buffer_object");
        this.OPENGL_SIMPLE_OBJECT3D_PROCESSOR = ::OpenGLFeature().jinit_OpenGLFeature_1("Simple Object3d Processor");
        this.OPENGL_COMPLEX_OBJECT3D_PROCESSOR = ::OpenGLFeature().jinit_OpenGLFeature_1("Complex Object3d Processor");
        this.OPENGL_SIMPLE_TEXTURE_PROCESSOR = ::OpenGLFeature().jinit_OpenGLFeature_1("Simple Texture Processor");
        this.OPENGL_COMPLEX_TEXTURE_PROCESSOR = ::OpenGLFeature().jinit_OpenGLFeature_1("Complex Texture Processor");
    }
    function staticGet_instance() {
        if (::OpenGLFeatureFactory.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLFeatureFactory);
            if (!("OpenGLFeatureFactory.instance" in ::jstatic)) {
                ::jstatic["OpenGLFeatureFactory.instance"] <- null;
                ::jstatic["OpenGLFeatureFactory.instance"] <- ::OpenGLFeatureFactory().jinit_OpenGLFeatureFactory_0();
            }
        }
        return ::jstatic["OpenGLFeatureFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLFeatureFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLFeatureFactory);
        ::jstatic["OpenGLFeatureFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLFeatureFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLFeatureFactory.staticGet_instance();
    }
    

    function jinit_OpenGLFeatureFactory_0() {
        if (::OpenGLFeatureFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLFeatureFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLFeatureFactory();
        return this;
    }
}


