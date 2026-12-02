// Generated Code Do Not Modify
// package org.allbinary.graphics

::OpenGLBitmap <- class(::PlatformBitmapBase) {
    static jclassname = "OpenGLBitmap";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    image = null;

    function initFields_OpenGLBitmap() {
        ;
    }
    

    function jinit_OpenGLBitmap_1(bitmap) {
        ::PlatformBitmapBase.jinit_PlatformBitmapBase_0.call(this);
        this.initFields_OpenGLBitmap();
        this.image = bitmap;
        return this;
    }
    

    function getImage_0() {
        return this.image;
    }
    

    function getDepth_0() {
        if (this.image.isMutable_0()) {
            local mutableImage = this.image;
            return mutableImage.getDepth_0();
        } else {
            local immutableImage = this.image;
            return immutableImage.getDepth_0();
        }
    }
    

    function getPixels_7(pixels, offset, stride, x, y, width, height) {
        if (this.image.isMutable_0()) {
            local mutableImage = this.image;
            mutableImage.getRGB_7(pixels, offset, stride, x, y, width, height);
        } else {
            local immutableImage = this.image;
            immutableImage.getRGB_7(pixels, offset, stride, x, y, width, height);
        }
    }
    

    function setPixels_7(pixels, offset, stride, x, y, width, height) {
        this.image.setRGB2_7(pixels, offset, height, x, y, width, height);
    }
    

    function getWidth_0() {
        return this.image.getWidth_0();
    }
    

    function getHeight_0() {
        return this.image.getHeight_0();
    }
    

    function recycle_0() {
        ::DisposalUtil.getInstance_0().disposeImage_1(this.image);
    }
}


