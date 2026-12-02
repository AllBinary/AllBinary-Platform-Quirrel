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

//Many devices don't support this even though it is supposed to
::OpenGLESGL11ExtImage <- class(::OpenGLESImage) {
    static jclassname = "OpenGLESGL11ExtImage";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    logUtil = null;
    a = 0;
    rectangle = null;

    function initFields_OpenGLESGL11ExtImage() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.a = 0;
        ;
    }
    

    function jinit_OpenGLESGL11ExtImage_3(image, bitmapFactory, textureFactory) {
        ::OpenGLESImage.jinit_OpenGLESImage_3.call(this, image, bitmapFactory, textureFactory);
        this.initFields_OpenGLESGL11ExtImage();
        this.onDisplayChangeEvent_1(::DisplayInfoSingleton.getInstance_0().displayChangeEvent);
        this.rectangle = [0, this.getHeight_0(), this.getWidth_0(), ::jint(-this.getHeight_0())];
        return this;
    }
    

    function onDisplayChangeEvent_1(displayChangeEvent) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "onResize");
            this.a = ::jint(::DisplayInfoSingleton.getInstance_0().getLastHeight_0() - this.getHeight_0());
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "onResize", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function set_1(gl) {
        this.onDisplayChangeEvent_1(::DisplayInfoSingleton.getInstance_0().displayChangeEvent);
        local gl11 = gl;
        if (::OpenGLESImage.initTexture_1.call(this, gl11)) {
            this.textureFactory.load_6(gl11, ::GL10.staticGet_GL_TEXTURE_2D(), 0, this, 0, true);
            gl11.glTexParameteriv_4(::GL10.staticGet_GL_TEXTURE_2D(), ::GL11Ext.staticGet_GL_TEXTURE_CROP_RECT_OES(), this.rectangle, 0);
            gl11.glDisable_1(::GL10.staticGet_GL_TEXTURE_2D());
            ::OpenGLLogUtil.getInstance_0().logError_2(gl11, this);
        }
    }
    

    function draw_4(gl, x, y, z) {
        gl.glEnable_1(::GL10.staticGet_GL_TEXTURE_2D());
        gl.glBindTexture_2(::GL10.staticGet_GL_TEXTURE_2D(), this.openGLESImageProperties.textureID);
        local gl11Ext = gl;
        gl11Ext.glDrawTexfOES_5(::jtofloat(x), ::jtofloat((::jint(this.a - y))), ::jtofloat(z), ::jtofloat(this.getWidth_0()), ::jtofloat(this.getHeight_0()));
        gl.glDisable_1(::GL10.staticGet_GL_TEXTURE_2D());
    }
}


