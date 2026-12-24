// Generated Code Do Not Modify
// package org.allbinary.graphics

::OpenGLBitmapFactory <- class(::PlatformBitmapBaseFactory) {
    static jclassname = "OpenGLBitmapFactory";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLBitmapFactory"];
    ARGB_8888 = null;

    function initFields_OpenGLBitmapFactory() {
        this.ARGB_8888 = ::OpenGLBitmapConfig().jinit_OpenGLBitmapConfig_1(::Bitmap.staticGet_Config().ARGB_8888);
    }

    function jinit_OpenGLBitmapFactory_0() {
        if (::OpenGLBitmapFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLBitmapFactory);
        ::PlatformBitmapBaseFactory.jinit_PlatformBitmapBaseFactory_0.call(this);
        this.initFields_OpenGLBitmapFactory();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLBitmapFactory.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLBitmapFactory);
            if (!("OpenGLBitmapFactory.instance" in ::jstatic)) {
                ::jstatic["OpenGLBitmapFactory.instance"] <- null;
                ::jstatic["OpenGLBitmapFactory.instance"] <- ::OpenGLBitmapFactory().jinit_OpenGLBitmapFactory_0();
            }
        }
        return ::jstatic["OpenGLBitmapFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLBitmapFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLBitmapFactory);
        ::jstatic["OpenGLBitmapFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLBitmapFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLBitmapFactory.staticGet_instance();
    }
    

    function createBitmap_3(width, height, config) {
        return ::OpenGLBitmap().jinit_OpenGLBitmap_1(::Bitmap.createBitmap_3(width, height, config.bitmapConfig));
    }
    

    function decodeStream_1(inputStream) {
        return ::OpenGLBitmap().jinit_OpenGLBitmap_1(::BitmapFactory.decodeStream_1(inputStream));
    }
    

    function createBitmap_1(image) {
        return ::OpenGLBitmap().jinit_OpenGLBitmap_1((image).getBitmap_0());
    }
}


