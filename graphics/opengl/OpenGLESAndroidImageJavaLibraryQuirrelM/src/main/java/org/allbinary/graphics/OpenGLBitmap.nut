// Generated Code Do Not Modify
// package org.allbinary.graphics

::OpenGLBitmap <- class(::PlatformBitmapBase) {
    static jclassname = "OpenGLBitmap";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    bitmap = null;

    function initFields_OpenGLBitmap() {
        ;
    }
    

    function jinit_OpenGLBitmap_1(bitmap) {
        ::PlatformBitmapBase.jinit_PlatformBitmapBase_0.call(this);
        this.initFields_OpenGLBitmap();
        this.bitmap = bitmap;
        return this;
    }
    

    function getPixels_7(pixels, offset, stride, x, y, width, height) {
        this.bitmap.getPixels_7(pixels, offset, stride, x, y, width, height);
    }
    

    function setPixels_7(pixels, offset, stride, x, y, width, height) {
        this.bitmap.setPixels_7(pixels, offset, stride, x, y, width, height);
    }
    

    function getWidth_0() {
        return this.bitmap.getWidth_0();
    }
    

    function getHeight_0() {
        return this.bitmap.getHeight_0();
    }
    

    function recycle_0() {
        this.bitmap.recycle_0();
    }
}


