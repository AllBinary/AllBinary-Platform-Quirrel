// Generated Code Do Not Modify
// package org.allbinary.media.image

// Shares image operations between the SWT and OpenGL implementations. 
::SwtOpenGLESImageBridge <- class(::JObject) {
    static jclassname = "SwtOpenGLESImageBridge";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";

    function initFields_SwtOpenGLESImageBridge() {
    }
    

    function jinit_SwtOpenGLESImageBridge_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SwtOpenGLESImageBridge();
        return this;
    }
    

    function addImage_2(util, image) {
        return util.addImage_1(image);
    }
    

    function isCustomScaling_2(util, image) {
        return util.isCustomScaling_1(image);
    }
    

    function getOpenGLESImage_1(image) {
        return image;
    }
    

    function getBitmapImage_1(image) {
        return image.openGLBitmap.getImage_0();
    }
    

    function asImage_1(image) {
        return image;
    }
}


