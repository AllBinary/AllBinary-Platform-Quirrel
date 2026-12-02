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
// package org.allbinary.image

::PaintableToImageUtil <- class(::JObject) {
    static jclassname = "PaintableToImageUtil";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";

    function initFields_PaintableToImageUtil() {
    }

    function jinit_PaintableToImageUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaintableToImageUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("PaintableToImageUtil.instance" in ::jstatic)) {
            ::jstatic["PaintableToImageUtil.instance"] <- null;
            ::jstatic["PaintableToImageUtil.instance"] <- ::PaintableToImageUtil().jinit_PaintableToImageUtil_0();
        }
        return ::jstatic["PaintableToImageUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["PaintableToImageUtil.instance"] <- value;
        return value;
    };
    

    function getImage_3(paintableInterface, width, height) {
        local image = ::GameFeatureImageCacheFactory.getInstance_0().get_3(::jcall(::jgetclass(::PaintableToImageUtil.staticGet_instance()), "getName_0"), width, height);
        local graphics = image.getGraphics_0();
        paintableInterface.paint_1(graphics);
        return image;
    }
}


