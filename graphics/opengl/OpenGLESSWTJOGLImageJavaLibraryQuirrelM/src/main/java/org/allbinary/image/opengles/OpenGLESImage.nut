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
// package org.allbinary.image.opengles

//OpenGLESSWTJOGLImageJavaLibrary
::OpenGLESImage <- class(::Image) {
    static jclassname = "OpenGLESImage";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " OpenGLSurfaceChangedInterface ";
    static jclinitstate = [0, "OpenGLESImage"];
    logUtil = null;
    commonStrings = null;
    textureFactory = null;
    openGLBitmap = null;
    imageProcessor = null;
    openGLESImageTranslate = null;
    openGLESImageProperties = null;

    function initFields_OpenGLESImage() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        this.imageProcessor = ::OpenGLESImageProcessor.getInstance_0();
        this.openGLESImageTranslate = ::OpenGLESImageTranslate.getInstance_0();
        this.openGLESImageProperties = ::OpenGLESImageProperties().jinit_OpenGLESImageProperties_0();
    }
    function staticGet_NULL_OPENGL_IMAGE() {
        if (::OpenGLESImage.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLESImage);
            if (!("OpenGLESImage.NULL_OPENGL_IMAGE" in ::jstatic)) {
                ::jstatic["OpenGLESImage.NULL_OPENGL_IMAGE"] <- null;
                ::jstatic["OpenGLESImage.NULL_OPENGL_IMAGE"] <- ::OpenGLESImage().jinit_OpenGLESImage_3(::NullImage.staticGet_NULL_IMAGE(), ::PlatformBitmapBaseFactory.staticGet_NULL_PLATFORM_BITMAP_BASE_FACTORY(), ::PlatformTextureBaseFactory.staticGet_NULL_PLATFORM_TEXTURE_BASE_FACTORY());
            }
        }
        return ::jstatic["OpenGLESImage.NULL_OPENGL_IMAGE"];
    }
    function staticSet_NULL_OPENGL_IMAGE(value) {
        if (::OpenGLESImage.jclinitstate[0] != 3) ::jclinit(::OpenGLESImage);
        ::jstatic["OpenGLESImage.NULL_OPENGL_IMAGE"] <- value;
        return value;
    };
    function staticGet_texture2dList() {
        if (::OpenGLESImage.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLESImage);
            if (!("OpenGLESImage.texture2dList" in ::jstatic)) {
                ::jstatic["OpenGLESImage.texture2dList"] <- null;
                ::jstatic["OpenGLESImage.texture2dList"] <- ::BasicArrayListD().jinit_BasicArrayListD_0();
            }
        }
        return ::jstatic["OpenGLESImage.texture2dList"];
    }
    function staticSet_texture2dList(value) {
        if (::OpenGLESImage.jclinitstate[0] != 3) ::jclinit(::OpenGLESImage);
        ::jstatic["OpenGLESImage.texture2dList"] <- value;
        return value;
    };
    function staticGet_TYPE() {
        if (!("OpenGLESImage.TYPE" in ::jstatic)) ::jstatic["OpenGLESImage.TYPE"] <- 4;
        return ::jstatic["OpenGLESImage.TYPE"];
    }
    function staticSet_TYPE(value) {
        if (::OpenGLESImage.jclinitstate[0] != 3) ::jclinit(::OpenGLESImage);
        ::jstatic["OpenGLESImage.TYPE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLESImage, ["NULL_OPENGL_IMAGE", "texture2dList", "TYPE"]);
    }
    

    function jinit_OpenGLESImage_3(image, bitmapFactory, textureFactory) {
        if (::OpenGLESImage.jclinitstate[0] != 3) ::jclinit(::OpenGLESImage);
        ::Image.jinit_Image_2.call(this, ::jcall(image, "getName_0"), ::PostLoadImageProcessor.staticGet_NULL_POST_LOAD_IMAGE_PROCESSOR());
        this.initFields_OpenGLESImage();
        this.openGLBitmap = bitmapFactory.createBitmap_1(image);
        this.textureFactory = textureFactory;
        ::OpenGLImageCacheFactory.getInstance_0().init_1(this);
        this.platformImage = ::OpenGLESPostLoadPlatformImage.getInstance_0();
        return this;
    }
    

    function getHeight_0() {
        return ::jint(((this.openGLBitmap.getHeight_0() * this.openGLESImageProperties.scaleY2)));
    }
    

    function getWidth_0() {
        return ::jint(((this.openGLBitmap.getWidth_0() * this.openGLESImageProperties.scaleX2)));
    }
    

    function set_1(gl) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function initTexture_1(gl) {
        if (!::jcall(::OpenGLESImage.staticGet_texture2dList(), "contains_1", this)) {
            ::OpenGLESImage.staticGet_texture2dList().add_1(this);
            local textures = ::jnewarray(1, 0);
            gl.glEnable_1(::GL10.staticGet_GL_TEXTURE_2D());
            if ((this.openGLESImageProperties.textureID != ::jint(-1))) {
                textures[0] = this.openGLESImageProperties.textureID;
                gl.glDeleteTextures_3(1, textures, 0);
            }
            gl.glGenTextures_3(1, textures, 0);
            this.openGLESImageProperties.textureID = textures[0];
            gl.glBindTexture_2(::GL10.staticGet_GL_TEXTURE_2D(), this.openGLESImageProperties.textureID);
            gl.glTexParameterf_3(::GL10.staticGet_GL_TEXTURE_2D(), ::GL10.staticGet_GL_TEXTURE_MIN_FILTER(), ::GL10.staticGet_GL_NEAREST());
            gl.glTexParameterf_3(::GL10.staticGet_GL_TEXTURE_2D(), ::GL10.staticGet_GL_TEXTURE_WRAP_S(), ::GL10.staticGet_GL_CLAMP_TO_EDGE());
            gl.glTexParameterf_3(::GL10.staticGet_GL_TEXTURE_2D(), ::GL10.staticGet_GL_TEXTURE_WRAP_T(), ::GL10.staticGet_GL_CLAMP_TO_EDGE());
            return true;
        }
        return false;
    }
    

    function drawRegion_9(gl, viewHeight, x_src, y_src, width, height, x, y, z) {
    }
    

    function draw_4(gl, x, y, z) {
    }
    

    function getType_0() {
        return ::OpenGLESImage.staticGet_TYPE();
    }
    

    function toString_0() {
        local graphicsStrings = ::GraphicsStrings.getInstance_0();
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.getName_0()).append_1(::Image.toString_0.call(this)).append_1(graphicsStrings.OPACITY).appendfloat_1(this.openGLESImageProperties.alphaf), "toString_0");
    }
}


