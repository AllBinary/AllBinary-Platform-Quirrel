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

::ImageComparator <- class(::JObject) {
    static jclassname = "ImageComparator";
    static jpackage = "org.allbinary.media.image.comparison";
    static jinterfaces = " ";
    imageComparatorConstraintsInterface = null;

    function initFields_ImageComparator() {
        ;
    }
    

    function jinit_ImageComparator_1(imageComparatorConstraintsInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageComparator();
        this.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface;
        return this;
    }
    

    function process_2(imageComparisonInfo, point) {
        local isCollsionWithAvoidRectangles = this.imageComparatorConstraintsInterface.isCollisionWithAvoidRectangles_1(point);
        if (!isCollsionWithAvoidRectangles) {
            local rgb1 = imageComparisonInfo.getBufferedImages_0()[0].getRGB_2(point.getX_0(), point.getY_0());
            local rgb2 = imageComparisonInfo.getBufferedImages_0()[1].getRGB_2(point.getX_0(), point.getY_0());
            local automaticCacheInterface = ::ColorCacheFactory.getInstance_0();
            local colorInteger = ::Integer.valueOf_1(rgb1);
            local colorCacheable = automaticCacheInterface.get_1(colorInteger);
            local color = colorCacheable.getColor_0();
            local colorInteger2 = ::Integer.valueOf_1(rgb2);
            local colorCacheable2 = automaticCacheInterface.get_1(colorInteger);
            local color2 = colorCacheable.getColor_0();
            if ((this.imageComparatorConstraintsInterface.isColorAllowed_3(0, point, color) || this.imageComparatorConstraintsInterface.isColorAllowed_3(1, point, color2))) {
                if ((::Math.abs_1(::jint(rgb1 - rgb2)) <= imageComparisonInfo.getTolerance_0())) {
                    imageComparisonInfo.pixelsThatMatch += (imageComparisonInfo.pixelsThatMatch != 2147483647 ? 1 : -4294967295);
                } else {
                    imageComparisonInfo.add_1(::PixelDeltaFactory.getInstance_4(point.getX_0(), point.getY_0(), rgb1, rgb2));
                }
            }
        } else {
            imageComparisonInfo.pixelsIgnored += (imageComparisonInfo.pixelsIgnored != 2147483647 ? 1 : -4294967295);
        }
    }
    

    function compare_5(bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance) {
        return this.compare_6(bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function compare_6(bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, name) {
        if (((bufferedImage1 == null) || (bufferedImage2 == null))) {
            throw ::Exception().jinit_Exception_1("Input images must not be null.");
        }
        local imageComparisonInfo = ::ImageComparisonResult().jinit_ImageComparisonResult_6(name, bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance);
        for (local indexY = 0; (indexY < imageComparisonInfo.imageHeight); indexY++) {
            for (local indexX = 0; (indexX < imageComparisonInfo.imageWidth); indexX++) {
                this.process_2(imageComparisonInfo, ::PointFactory.getInstance_0().createXY_2(indexX, indexY));
                if ((imageComparisonInfo.getNonMatchingPixelVector_0().size_0() > this.imageComparatorConstraintsInterface.getMaxNonMatchingPixelDeltas_0())) {
                    break;
                }
            }
        }
        return imageComparisonInfo;
    }
}


