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

::OpenGLESGL10Image <- class(::OpenGLESImage) {
    static jclassname = "OpenGLESGL10Image";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    textureVertexFloatBuffer = null;
    realOpenGLESImageDraw = null;
    openGLESImageDraw = null;

    function initFields_OpenGLESGL10Image() {
        this.textureVertexFloatBuffer = ::ByteBuffer.allocateDirect_1(::jint(::jint(4 * 4) * 2)).order_1(::ByteOrder.nativeOrder_0()).asFloatBuffer_0();
        this.realOpenGLESImageDraw = ::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1().jinit_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1_1(this);
        this.openGLESImageDraw = ::OpenGLESImageDraw.getInstance_0();
    }
    

    function jinit_OpenGLESGL10Image_3(image, bitmapFactory, textureFactory) {
        ::OpenGLESImage.jinit_OpenGLESImage_3.call(this, image, bitmapFactory, textureFactory);
        this.initFields_OpenGLESGL10Image();
        this.initVertices_0();
        return this;
    }
    

    function initVertices_0() {
        this.textureVertexFloatBuffer.put_1(::jtofloat(0.0));
        this.textureVertexFloatBuffer.put_1(::jtofloat(1.0));
        this.textureVertexFloatBuffer.put_1(::jtofloat(1.0));
        this.textureVertexFloatBuffer.put_1(::jtofloat(1.0));
        this.textureVertexFloatBuffer.put_1(::jtofloat(0.0));
        this.textureVertexFloatBuffer.put_1(::jtofloat(0.0));
        this.textureVertexFloatBuffer.put_1(::jtofloat(1.0));
        this.textureVertexFloatBuffer.put_1(::jtofloat(0.0));
        this.textureVertexFloatBuffer.rewind_0();
    }
    

    function set_1(gl) {
        local gl10 = gl;
        if (::OpenGLESImage.initTexture_1.call(this, gl10)) {
            this.textureFactory.load_6(gl10, ::GL10.staticGet_GL_TEXTURE_2D(), 0, this, 0, true);
            gl10.glDisable_1(::GL10.staticGet_GL_TEXTURE_2D());
            this.openGLESImageDraw = this.realOpenGLESImageDraw;
            ::OpenGLLogUtil.getInstance_0().logError_2(gl10, this);
        }
    }
    

    function drawRegion_9(gl, viewHeight, x_src, y_src, width, height, x, y, z) {
        this.openGLESImageDraw.drawRegion_9(gl, viewHeight, x_src, y_src, width, height, x, y, z);
    }
    

    function draw_4(gl, x, y, z) {
        this.openGLESImageDraw.draw_4(gl, x, y, z);
    }
}

::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 <- class(::OpenGLESImageDraw) {
    static jclassname = "OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    jouter = null;
    glUtil = null;
    displayInfoSingleton = null;
    textureVertexFloatBuffer = null;
    regionTextureRectangleFloatArray = null;
    regionTextureVertexFloatBuffer = null;
    regionRectangleFloatArray = null;
    regionRectangleVertexFloatBuffer = null;
    openGLESImageProperties = null;

    function initFields_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1_1(jouter) {
            ::OpenGLESImageDraw.jinit_OpenGLESImageDraw_0.call(this);
            this.initFields_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1();
            this.jouter = jouter;
            this.glUtil = ::GLUtil.getInstance_0();
            this.displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
            this.textureVertexFloatBuffer = jouter.textureVertexFloatBuffer;
            this.regionTextureRectangleFloatArray = ::jnewarray(8, 0.0);
            this.regionTextureVertexFloatBuffer = ::ByteBuffer.allocateDirect_1(::jint(::jint(4 * 4) * 2)).order_1(::ByteOrder.nativeOrder_0()).asFloatBuffer_0();
            this.regionRectangleFloatArray = [::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0)];
            this.regionRectangleVertexFloatBuffer = ::ByteBuffer.allocateDirect_1(::jint(::jint(4 * 4) * 3)).order_1(::ByteOrder.nativeOrder_0()).asFloatBuffer_0();
            this.openGLESImageProperties = jouter.openGLESImageProperties;
            return this;
        }
        

        function drawRegion_9(gl, viewHeight, x_src, y_src, width, height, x, y, z) {
            local imageWidth = this.jouter.getWidth_0();
            local imageHeight = this.jouter.getHeight_0();
            this.regionRectangleFloatArray[7] = ::jtofloat(viewHeight);
            this.regionRectangleFloatArray[1] = ::jtofloat(this.regionRectangleFloatArray[7] - height);
            this.regionRectangleFloatArray[3] = width;
            this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
            this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
            this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
            this.regionTextureRectangleFloatArray[0] = ::jtofloat(::jfdiv(x_src, (::jtofloat(imageWidth)).tofloat()));
            this.regionTextureRectangleFloatArray[1] = ::jtofloat(::jfdiv((::jtofloat(y_src + height)), (::jtofloat(imageHeight)).tofloat()));
            this.regionTextureRectangleFloatArray[2] = ::jtofloat(::jfdiv((::jtofloat(x_src + width)), (::jtofloat(imageWidth)).tofloat()));
            this.regionTextureRectangleFloatArray[3] = this.regionTextureRectangleFloatArray[1];
            this.regionTextureRectangleFloatArray[4] = this.regionTextureRectangleFloatArray[0];
            this.regionTextureRectangleFloatArray[5] = ::jtofloat(::jfdiv(y_src, (::jtofloat(imageHeight)).tofloat()));
            this.regionTextureRectangleFloatArray[6] = this.regionTextureRectangleFloatArray[2];
            this.regionTextureRectangleFloatArray[7] = this.regionTextureRectangleFloatArray[5];
            local u_center = ::jtofloat(::jfdiv((::jtofloat(this.regionTextureRectangleFloatArray[0] + this.regionTextureRectangleFloatArray[2])), ::jtofloat(2.0)));
            local v_center = ::jtofloat(::jfdiv((::jtofloat(this.regionTextureRectangleFloatArray[5] + this.regionTextureRectangleFloatArray[1])), ::jtofloat(2.0)));
            this.glUtil.rotateUVs_4(this.regionTextureRectangleFloatArray, ::jtofloat(::jint(-this.openGLESImageProperties.angle)), u_center, v_center);
            gl.glPushMatrix_0();
            local imageProcessor = this.jouter.imageProcessor;
            this.jouter.openGLESImageTranslate.translate_4(gl, this.jouter, ::jtofloat(x), ::jtofloat(::jint(-y)));
            imageProcessor.scale_3(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY);
            imageProcessor.colorMask_5(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf);
            this.jouter.openGLESImageTranslate.translate2_2(gl, this.jouter);
            this.regionRectangleVertexFloatBuffer.put_1(this.regionRectangleFloatArray);
            this.glUtil.position_2(this.regionRectangleVertexFloatBuffer, 0);
            gl.glVertexPointer_4(3, ::GL10.staticGet_GL_FLOAT(), 0, this.regionRectangleVertexFloatBuffer);
            gl.glEnableClientState_1(::GL10.staticGet_GL_VERTEX_ARRAY());
            gl.glEnable_1(::GL10.staticGet_GL_TEXTURE_2D());
            gl.glBindTexture_2(::GL10.staticGet_GL_TEXTURE_2D(), this.openGLESImageProperties.textureID);
            gl.glEnableClientState_1(::GL10.staticGet_GL_TEXTURE_COORD_ARRAY());
            this.regionTextureVertexFloatBuffer.put_1(this.regionTextureRectangleFloatArray);
            this.glUtil.position_2(this.regionTextureVertexFloatBuffer, 0);
            gl.glTexCoordPointer_4(2, ::GL10.staticGet_GL_FLOAT(), 0, this.regionTextureVertexFloatBuffer);
            gl.glDrawArrays_3(::GL10.staticGet_GL_TRIANGLE_STRIP(), 0, 4);
            gl.glDisableClientState_1(::GL10.staticGet_GL_VERTEX_ARRAY());
            gl.glDisableClientState_1(::GL10.staticGet_GL_TEXTURE_COORD_ARRAY());
            gl.glDisable_1(::GL10.staticGet_GL_TEXTURE_2D());
            gl.glPopMatrix_0();
        }
        

        function draw_4(gl, x, y, z) {
            local width = this.jouter.getWidth_0();
            local height = this.jouter.getHeight_0();
            this.regionRectangleFloatArray[7] = ::jtofloat(this.displayInfoSingleton.getLastHeight_0());
            this.regionRectangleFloatArray[1] = ::jtofloat(this.regionRectangleFloatArray[7] - ::jtofloat(height));
            this.regionRectangleFloatArray[3] = ::jtofloat(width);
            this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
            this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
            this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
            this.regionTextureRectangleFloatArray[0] = ::jtofloat(0.0);
            this.regionTextureRectangleFloatArray[1] = ::jtofloat(1.0);
            this.regionTextureRectangleFloatArray[2] = ::jtofloat(1.0);
            this.regionTextureRectangleFloatArray[3] = ::jtofloat(1.0);
            this.regionTextureRectangleFloatArray[4] = ::jtofloat(0.0);
            this.regionTextureRectangleFloatArray[5] = ::jtofloat(0.0);
            this.regionTextureRectangleFloatArray[6] = ::jtofloat(1.0);
            this.regionTextureRectangleFloatArray[7] = ::jtofloat(0.0);
            gl.glPushMatrix_0();
            this.jouter.openGLESImageTranslate.translate_4(gl, this.jouter, ::jtofloat(x), ::jtofloat(::jint(-y)));
            local imageProcessor = this.jouter.imageProcessor;
            imageProcessor.scale_3(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY);
            imageProcessor.colorMask_5(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf);
            this.jouter.openGLESImageTranslate.translate2_2(gl, this.jouter);
            this.regionRectangleVertexFloatBuffer.put_1(this.regionRectangleFloatArray);
            this.glUtil.position_2(this.regionRectangleVertexFloatBuffer, 0);
            gl.glVertexPointer_4(3, ::GL10.staticGet_GL_FLOAT(), 0, this.regionRectangleVertexFloatBuffer);
            gl.glEnableClientState_1(::GL10.staticGet_GL_VERTEX_ARRAY());
            gl.glEnable_1(::GL10.staticGet_GL_TEXTURE_2D());
            gl.glBindTexture_2(::GL10.staticGet_GL_TEXTURE_2D(), this.openGLESImageProperties.textureID);
            gl.glEnableClientState_1(::GL10.staticGet_GL_TEXTURE_COORD_ARRAY());
            this.glUtil.rotateUVs_4(this.regionTextureRectangleFloatArray, ::jtofloat(::jint(-this.openGLESImageProperties.angle)), ::jtofloat(0.5), ::jtofloat(0.5));
            this.glUtil.position_2(this.textureVertexFloatBuffer, 0);
            this.textureVertexFloatBuffer.put_1(this.regionTextureRectangleFloatArray);
            this.glUtil.position_2(this.textureVertexFloatBuffer, 0);
            gl.glTexCoordPointer_4(2, ::GL10.staticGet_GL_FLOAT(), 0, this.textureVertexFloatBuffer);
            gl.glDrawArrays_3(::GL10.staticGet_GL_TRIANGLE_STRIP(), 0, 4);
            gl.glDisableClientState_1(::GL10.staticGet_GL_VERTEX_ARRAY());
            gl.glDisableClientState_1(::GL10.staticGet_GL_TEXTURE_COORD_ARRAY());
            gl.glDisable_1(::GL10.staticGet_GL_TEXTURE_2D());
            gl.glPopMatrix_0();
        }
}


