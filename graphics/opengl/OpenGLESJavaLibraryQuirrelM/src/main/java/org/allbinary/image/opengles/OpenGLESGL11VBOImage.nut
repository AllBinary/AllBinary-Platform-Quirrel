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

//This is not actually VBO impl
::OpenGLESGL11VBOImage <- class(::OpenGLESImage) {
    static jclassname = "OpenGLESGL11VBOImage";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    glUtil = null;
    textureVertexFloatBuffer = null;
    regionRectangleFloatArray = null;
    regionRectangleVertexFloatBuffer = null;
    regionTextureRectangleFloatArray = null;
    regionTextureVertexFloatBuffer = null;

    function initFields_OpenGLESGL11VBOImage() {
        this.glUtil = ::GLUtil.getInstance_0();
        this.textureVertexFloatBuffer = ::ByteBuffer.allocateDirect_1(::jint(::jint(4 * 4) * 2)).order_1(::ByteOrder.nativeOrder_0()).asFloatBuffer_0();
        this.regionRectangleFloatArray = [::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0), ::jtofloat(0.0)];
        this.regionRectangleVertexFloatBuffer = ::ByteBuffer.allocateDirect_1(::jint(::jint(4 * 4) * 3)).order_1(::ByteOrder.nativeOrder_0()).asFloatBuffer_0();
        this.regionTextureRectangleFloatArray = ::jnewarray(8, 0.0);
        this.regionTextureVertexFloatBuffer = ::ByteBuffer.allocateDirect_1(::jint(::jint(4 * 4) * 2)).order_1(::ByteOrder.nativeOrder_0()).asFloatBuffer_0();
    }
    

    function jinit_OpenGLESGL11VBOImage_3(image, bitmapFactory, textureFactory) {
        ::OpenGLESImage.jinit_OpenGLESImage_3.call(this, image, bitmapFactory, textureFactory);
        this.initFields_OpenGLESGL11VBOImage();
        this.initVertices_0();
        this.regionRectangleVertexFloatBuffer.put_1(::FloatBuffer.wrap_1(this.regionRectangleFloatArray));
        this.regionTextureVertexFloatBuffer.put_1(::FloatBuffer.wrap_1(this.regionTextureRectangleFloatArray));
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
            ::OpenGLLogUtil.getInstance_0().logError_2(gl10, this);
        }
    }
    

    function drawRegion_9(gl, viewHeight, x_src, y_src, width, height, x, y, z) {
        this.regionRectangleFloatArray[0] = ::jtofloat(x);
        this.regionRectangleFloatArray[7] = ::jtofloat(::jint(viewHeight - y));
        this.regionRectangleFloatArray[1] = ::jtofloat(this.regionRectangleFloatArray[7] - height);
        this.regionRectangleFloatArray[3] = ::jtofloat(::jtofloat(x) + width);
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
        this.regionRectangleFloatArray[6] = ::jtofloat(x);
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
        this.regionTextureRectangleFloatArray[0] = ::jtofloat(::jfdiv(x_src, (::jtofloat(this.getWidth_0())).tofloat()));
        this.regionTextureRectangleFloatArray[1] = ::jtofloat(::jfdiv((::jtofloat(y_src + height)), (::jtofloat(this.getHeight_0())).tofloat()));
        this.regionTextureRectangleFloatArray[2] = ::jtofloat(::jfdiv((::jtofloat(x_src + width)), (::jtofloat(this.getWidth_0())).tofloat()));
        this.regionTextureRectangleFloatArray[3] = this.regionTextureRectangleFloatArray[1];
        this.regionTextureRectangleFloatArray[4] = this.regionTextureRectangleFloatArray[0];
        this.regionTextureRectangleFloatArray[5] = ::jtofloat(::jfdiv(y_src, (::jtofloat(this.getHeight_0())).tofloat()));
        this.regionTextureRectangleFloatArray[6] = this.regionTextureRectangleFloatArray[2];
        this.regionTextureRectangleFloatArray[7] = this.regionTextureRectangleFloatArray[5];
        this.glUtil.position_2(this.regionRectangleVertexFloatBuffer, 0);
        gl.glVertexPointer_4(3, ::GL10.staticGet_GL_FLOAT(), 0, this.regionRectangleVertexFloatBuffer);
        gl.glEnableClientState_1(::GL10.staticGet_GL_VERTEX_ARRAY());
        gl.glEnable_1(::GL10.staticGet_GL_TEXTURE_2D());
        gl.glBindTexture_2(::GL10.staticGet_GL_TEXTURE_2D(), this.openGLESImageProperties.textureID);
        gl.glEnableClientState_1(::GL10.staticGet_GL_TEXTURE_COORD_ARRAY());
        this.glUtil.position_2(this.regionTextureVertexFloatBuffer, 0);
        gl.glTexCoordPointer_4(2, ::GL10.staticGet_GL_FLOAT(), 0, this.regionTextureVertexFloatBuffer);
        gl.glDrawArrays_3(::GL10.staticGet_GL_TRIANGLE_STRIP(), 0, 4);
        gl.glDisableClientState_1(::GL10.staticGet_GL_VERTEX_ARRAY());
        gl.glDisableClientState_1(::GL10.staticGet_GL_TEXTURE_COORD_ARRAY());
        gl.glDisable_1(::GL10.staticGet_GL_TEXTURE_2D());
    }
    

    function draw_4(gl, x, y, z) {
        this.regionRectangleFloatArray[0] = ::jtofloat(x);
        this.regionRectangleFloatArray[7] = ::jtofloat((::jint(::DisplayInfoSingleton.getInstance_0().getLastHeight_0() - y)));
        this.regionRectangleFloatArray[1] = ::jtofloat(this.regionRectangleFloatArray[7] - ::jtofloat(this.getHeight_0()));
        this.regionRectangleFloatArray[3] = ::jtofloat((::jint(x + this.getWidth_0())));
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
        this.regionRectangleFloatArray[6] = ::jtofloat(x);
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
        this.glUtil.position_2(this.regionRectangleVertexFloatBuffer, 0);
        gl.glVertexPointer_4(3, ::GL10.staticGet_GL_FLOAT(), 0, this.regionRectangleVertexFloatBuffer);
        gl.glEnableClientState_1(::GL10.staticGet_GL_VERTEX_ARRAY());
        gl.glEnable_1(::GL10.staticGet_GL_TEXTURE_2D());
        gl.glBindTexture_2(::GL10.staticGet_GL_TEXTURE_2D(), this.openGLESImageProperties.textureID);
        gl.glEnableClientState_1(::GL10.staticGet_GL_TEXTURE_COORD_ARRAY());
        this.glUtil.position_2(this.textureVertexFloatBuffer, 0);
        gl.glTexCoordPointer_4(2, ::GL10.staticGet_GL_FLOAT(), 0, this.textureVertexFloatBuffer);
        gl.glDrawArrays_3(::GL10.staticGet_GL_TRIANGLE_STRIP(), 0, 4);
        gl.glDisableClientState_1(::GL10.staticGet_GL_VERTEX_ARRAY());
        gl.glDisableClientState_1(::GL10.staticGet_GL_TEXTURE_COORD_ARRAY());
        gl.glDisable_1(::GL10.staticGet_GL_TEXTURE_2D());
    }
}


