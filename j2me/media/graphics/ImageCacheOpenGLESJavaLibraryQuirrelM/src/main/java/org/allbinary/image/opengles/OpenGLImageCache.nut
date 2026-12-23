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

//ImageCacheOpenGLESJavaLibrary
::OpenGLImageCache <- class(::ImageCache) {
    static jclassname = "OpenGLImageCache";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    imageCache = null;
    preResourceImageUtil = null;
    gl = null;
    lock = null;
    list = null;
    renderer = null;

    function initFields_OpenGLImageCache() {
        this.imageCache = ::ImageCacheFactory.getInstance_0();
        this.preResourceImageUtil = ::PreResourceImageUtil.getInstance_0();
        this.gl = ::NullGL10.staticGet_NULL_GL10();
        this.lock = ::SynchObject().jinit_SynchObject_0();
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.renderer = ::AllBinaryRendererBase3().jinit_AllBinaryRendererBase3_0();
    }
    

    function jinit_OpenGLImageCache_0() {
        ::ImageCache.jinit_ImageCache_0.call(this);
        this.initFields_OpenGLImageCache();
        return this;
    }
    

    function addListener_1(renderer) {
        this.renderer = renderer;
    }
    

    function update_1(gl) {
        this.gl = gl;
        {
            for (local index = ::jint(this.list.size_0() - 1); (index >= 0); index--) {
                local openGLESImage = (this.list.objectArray[index]);
                if ((openGLESImage != ::OpenGLESImage.staticGet_NULL_OPENGL_IMAGE())) {
                    openGLESImage.set_1(gl);
                }
            }
        }
    }
    

    function createImage_3(caller, width, height) {
        local textureSize = width;
        if ((height > width)) {
            textureSize = height;
        }
        while ((((textureSize % 4)) != 0)) {
            textureSize += (textureSize != 2147483647 ? 1 : -4294967295);
        }
        width = textureSize;
        height = textureSize;
        local image2 = this.imageCache.get_3(caller, width, height);
        local image = this.preResourceImageUtil.encapsulate_1(image2);
        {
            if ((image != ::NullImage.staticGet_NULL_IMAGE())) {
                this.list.add_1(image);
            }
        }
        return image;
    }
    

    function createImageFromInputStream_2(key, inputStream) {
        local cachedImage = this.imageCache.getWithKey_1(key);
        local image = this.preResourceImageUtil.encapsulate_1(cachedImage);
        {
            if ((image != ::NullImage.staticGet_NULL_IMAGE())) {
                this.list.add_1(image);
            }
        }
        return image;
    }
    

    function getGlP_0() {
        return this.gl;
    }
    

    function init_1(image) {
        try {
            {
                if (::jcall(this.list, "contains_1", image)) {
                    throw ::RuntimeException().jinit_RuntimeException_0();
                }
                this.list.add_1(image);
            }
            this.renderer.add_1(image);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


