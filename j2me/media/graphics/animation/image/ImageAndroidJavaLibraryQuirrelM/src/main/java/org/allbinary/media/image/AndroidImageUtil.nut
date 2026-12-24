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

::AndroidImageUtil <- class(::JObject) {
    static jclassname = "AndroidImageUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "AndroidImageUtil"];

    function initFields_AndroidImageUtil() {
    }

    function jinit_AndroidImageUtil_0() {
        if (::AndroidImageUtil.jclinitstate[0] != 3) ::jclinit(::AndroidImageUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidImageUtil();
        return this;
    }
    function staticGet_instance() {
        if (::AndroidImageUtil.jclinitstate[0] != 3) {
            ::jclinit(::AndroidImageUtil);
            if (!("AndroidImageUtil.instance" in ::jstatic)) {
                ::jstatic["AndroidImageUtil.instance"] <- null;
                ::jstatic["AndroidImageUtil.instance"] <- ::AndroidImageUtil().jinit_AndroidImageUtil_0();
            }
        }
        return ::jstatic["AndroidImageUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::AndroidImageUtil.jclinitstate[0] != 3) ::jclinit(::AndroidImageUtil);
        ::jstatic["AndroidImageUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AndroidImageUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AndroidImageUtil.staticGet_instance();
    }
    

    function paintBitmap_3(bitmap, originalBitmap, paint) {
        bitmap.eraseColor_1(::Color.staticGet_TRANSPARENT());
        local canvas = ::Canvas().jinit_Canvas_0();
        canvas.setBitmap_1(bitmap);
        canvas.drawBitmap_4(originalBitmap, ::jtofloat(0.0), ::jtofloat(0.0), paint);
    }
    

    function paint_3(image, originalImage, paint) {
        local androidImage = image;
        androidImage.getBitmap_0().eraseColor_1(::Color.staticGet_TRANSPARENT());
        local canvas = androidImage.getCanvas_0();
        local originalAndroidImage = originalImage;
        canvas.drawBitmap_4(originalAndroidImage.getBitmap_0(), ::jtofloat(0.0), ::jtofloat(0.0), paint);
    }
    

    function rotate_4(image, originalImage, matrix, paint) {
        local androidImage = image;
        androidImage.getBitmap_0().eraseColor_1(::Color.staticGet_TRANSPARENT());
        local canvas = androidImage.getCanvas_0();
        ::jcall(canvas, "concat_1", matrix);
        local originalAndroidImage = originalImage;
        canvas.drawBitmap_4(originalAndroidImage.getBitmap_0(), ::jtofloat(0.0), ::jtofloat(0.0), paint);
    }
}


