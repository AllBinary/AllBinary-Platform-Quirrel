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
    matrix = null;
    anchor = 0;

    function initFields_ImageRotationUtil() {
        this.matrix = ::Matrix().jinit_Matrix_0();
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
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
    

    function createRotatedImage_2(originalImage, rotationInDegrees) {
        local image = ::ImageCreationUtil.getInstance_0().createImageWH_2(originalImage.getWidth_0(), originalImage.getHeight_0());
        if (image.isMutable_0()) {
            local bitmap = (image).getBitmap_0();
            local width = bitmap.getWidth_0();
            local height = bitmap.getHeight_0();
            this.matrix.setRotate_3(::jtofloat(rotationInDegrees), ::jtofloat(((width >> (1 & 31)))), ::jtofloat(((height >> (1 & 31)))));
            local canvas = (image).getCanvas_0();
            ::jcall(canvas, "concat_1", this.matrix);
            image.getGraphics_0().drawImage_4(originalImage, 0, 0, this.anchor);
            return image;
        } else {
            throw ::Exception().jinit_Exception_1("Not Mutable");
        }
    }
}


