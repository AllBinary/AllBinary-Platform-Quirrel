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
// package org.allbinary.media.image

::ImageRotationUtil <- class(::JObject) {
    static jclassname = "ImageRotationUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageRotationUtil"];
    imageSwtRotationUtil = null;
    features = null;

    function initFields_ImageRotationUtil() {
        this.imageSwtRotationUtil = ::ImageSwtRotationUtil.getInstance_0();
        this.features = ::Features.getInstance_0();
    }
    function staticGet_instance() {
        if (::ImageRotationUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageRotationUtil);
            if (!("ImageRotationUtil.instance" in ::jstatic)) {
                ::jstatic["ImageRotationUtil.instance"] <- null;
                ::jstatic["ImageRotationUtil.instance"] <- ::ImageRotationUtil().jinit_ImageRotationUtil_0();
            }
        }
        return ::jstatic["ImageRotationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageRotationUtil.jclinitstate[0] != 3) ::jclinit(::ImageRotationUtil);
        ::jstatic["ImageRotationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageRotationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageRotationUtil.staticGet_instance();
    }
    

    function jinit_ImageRotationUtil_0() {
        if (::ImageRotationUtil.jclinitstate[0] != 3) ::jclinit(::ImageRotationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageRotationUtil();
        return this;
    }
    

    function rotateImage_3(originalImage, image, totalAngle) {
        local originalImage2 = originalImage;
        if (this.features.isFeature_1(::OpenGLFeatureFactory.getInstance_0().OPENGL)) {
            if ((image.getType_0() >= ::OpenGLESImage.staticGet_TYPE())) {
                local openGLESImage = ::SwtOpenGLESImageBridge.getOpenGLESImage_1(image);
                openGLESImage.openGLESImageProperties.angle = totalAngle;
                return;
            } else {
                ::PreLogUtil.put_3(((("OpenGL but image is: " + ::jstr(image)) + " type: ") + ::jstr(image.getType_0())), this, "rotateImage");
            }
        }
        local originalSwtImage = (originalImage2.getImage_0());
        local gc = null;
        local copySwtImage = null;
        if (image.isMutable_0()) {
            local swtImage = image;
            copySwtImage = swtImage.getImage_0();
            gc = swtImage.getGc_0();
            this.imageSwtRotationUtil.rotateImage_4(originalSwtImage, copySwtImage, gc, totalAngle);
        } else {
            ::PreLogUtil.put_3(("No rotation for: " + ::jcall(image, "toString_0")), this, "rotateImage");
        }
    }
    

    function createRotatedImage_2(originalImage, rotationInDegrees) {
        return originalImage;
    }
}


