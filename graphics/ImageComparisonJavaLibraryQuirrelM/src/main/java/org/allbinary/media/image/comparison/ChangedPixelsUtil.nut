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
// package org.allbinary.media.image.comparison

::ChangedPixelsUtil <- class(::JObject) {
    static jclassname = "ChangedPixelsUtil";
    static jpackage = "org.allbinary.media.image.comparison";
    static jinterfaces = " ";
    static jclinitstate = [0, "ChangedPixelsUtil"];

    function initFields_ChangedPixelsUtil() {
    }
    function staticGet_START_X() {
        if (!("ChangedPixelsUtil.START_X" in ::jstatic)) ::jstatic["ChangedPixelsUtil.START_X"] <- 0;
        return ::jstatic["ChangedPixelsUtil.START_X"];
    }
    function staticSet_START_X(value) {
        if (::ChangedPixelsUtil.jclinitstate[0] != 3) ::jclinit(::ChangedPixelsUtil);
        ::jstatic["ChangedPixelsUtil.START_X"] <- value;
        return value;
    };
    function staticGet_START_Y() {
        if (!("ChangedPixelsUtil.START_Y" in ::jstatic)) ::jstatic["ChangedPixelsUtil.START_Y"] <- 0;
        return ::jstatic["ChangedPixelsUtil.START_Y"];
    }
    function staticSet_START_Y(value) {
        if (::ChangedPixelsUtil.jclinitstate[0] != 3) ::jclinit(::ChangedPixelsUtil);
        ::jstatic["ChangedPixelsUtil.START_Y"] <- value;
        return value;
    };
    function staticGet_OFFSET() {
        if (!("ChangedPixelsUtil.OFFSET" in ::jstatic)) ::jstatic["ChangedPixelsUtil.OFFSET"] <- 0;
        return ::jstatic["ChangedPixelsUtil.OFFSET"];
    }
    function staticSet_OFFSET(value) {
        if (::ChangedPixelsUtil.jclinitstate[0] != 3) ::jclinit(::ChangedPixelsUtil);
        ::jstatic["ChangedPixelsUtil.OFFSET"] <- value;
        return value;
    };
    function staticGet_SCAN_SIZE() {
        if (!("ChangedPixelsUtil.SCAN_SIZE" in ::jstatic)) ::jstatic["ChangedPixelsUtil.SCAN_SIZE"] <- 0;
        return ::jstatic["ChangedPixelsUtil.SCAN_SIZE"];
    }
    function staticSet_SCAN_SIZE(value) {
        if (::ChangedPixelsUtil.jclinitstate[0] != 3) ::jclinit(::ChangedPixelsUtil);
        ::jstatic["ChangedPixelsUtil.SCAN_SIZE"] <- value;
        return value;
    };
    function staticGet_CLEAR_INT_ARRAY() {
        if (::ChangedPixelsUtil.jclinitstate[0] != 3) {
            ::jclinit(::ChangedPixelsUtil);
            if (!("ChangedPixelsUtil.CLEAR_INT_ARRAY" in ::jstatic)) {
                ::jstatic["ChangedPixelsUtil.CLEAR_INT_ARRAY"] <- null;
                ::jstatic["ChangedPixelsUtil.CLEAR_INT_ARRAY"] <- ::jnewarray(::jint(1800 * 1600), 0);
            }
        }
        return ::jstatic["ChangedPixelsUtil.CLEAR_INT_ARRAY"];
    }
    function staticSet_CLEAR_INT_ARRAY(value) {
        if (::ChangedPixelsUtil.jclinitstate[0] != 3) ::jclinit(::ChangedPixelsUtil);
        ::jstatic["ChangedPixelsUtil.CLEAR_INT_ARRAY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ChangedPixelsUtil, ["START_X", "START_Y", "OFFSET", "SCAN_SIZE", "CLEAR_INT_ARRAY"]);
    }
    

    function jinit_ChangedPixelsUtil_0() {
        if (::ChangedPixelsUtil.jclinitstate[0] != 3) ::jclinit(::ChangedPixelsUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ChangedPixelsUtil();
        return this;
    }
    

    function generateBufferedImageChacheables_1(imageComparisonInfo) {
        if (::ChangedPixelsUtil.jclinitstate[0] != 3) ::jclinit(::ChangedPixelsUtil);
        local bufferedImageCacheables = null;
        local originalBufferedImage = imageComparisonInfo.getBufferedImages_0()[0];
        bufferedImageCacheables = ::jnewarray(2, null);
        local bufferedImageInfo = ::BufferedImageInfoFactory.getInstance_3(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage.getType_0());
        local poolInterface = ::BufferedImagePoolSingleton.getInstance_0();
        for (local index = 0; (index < bufferedImageCacheables.len()); index++) {
            local bufferedImageCacheable = poolInterface.remove_1(bufferedImageInfo);
            bufferedImageCacheables[index] = bufferedImageCacheable;
            bufferedImageCacheables[index].getBufferedImage_0().setRGB_7(::ChangedPixelsUtil.staticGet_START_X(), ::ChangedPixelsUtil.staticGet_START_Y(), bufferedImageInfo.getWidth_0(), bufferedImageInfo.getHeight_0(), ::ChangedPixelsUtil.staticGet_CLEAR_INT_ARRAY(), ::ChangedPixelsUtil.staticGet_OFFSET(), ::ChangedPixelsUtil.staticGet_SCAN_SIZE());
        }
        local vector = imageComparisonInfo.getNonMatchingPixelVector_0();
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local pixelDelta = vector.get_1(index);
            if ((pixelDelta.getColorDelta_0() == null)) {
                ::System.staticGet_out().print_1("ColorDelta");
                ::System.exit_1(0);
            }
            bufferedImageCacheables[0].getBufferedImage_0().setRGB_3(pixelDelta.getPoint_0().getX_0(), pixelDelta.getPoint_0().getY_0(), pixelDelta.getColorDelta_0().getRgb1_0());
            bufferedImageCacheables[1].getBufferedImage_0().setRGB_3(pixelDelta.getPoint_0().getX_0(), pixelDelta.getPoint_0().getY_0(), pixelDelta.getColorDelta_0().getRgb2_0());
        }
        return bufferedImageCacheables;
    }
}


