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

::ImageJ2SERotationUtil <- class(::JObject) {
    static jclassname = "ImageJ2SERotationUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageJ2SERotationUtil"];
    imageUtil = null;
    imageJ2SEUtil = null;
    TWO_PIE = 0.0;

    function initFields_ImageJ2SERotationUtil() {
        this.imageUtil = ::ImageUtil.getInstance_0();
        this.imageJ2SEUtil = ::ImageJ2SEUtil.getInstance_0();
        this.TWO_PIE = (2.0 * ::Math.staticGet_PI());
    }
    function staticGet_instance() {
        if (::ImageJ2SERotationUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageJ2SERotationUtil);
            if (!("ImageJ2SERotationUtil.instance" in ::jstatic)) {
                ::jstatic["ImageJ2SERotationUtil.instance"] <- null;
                ::jstatic["ImageJ2SERotationUtil.instance"] <- ::ImageJ2SERotationUtil().jinit_ImageJ2SERotationUtil_0();
            }
        }
        return ::jstatic["ImageJ2SERotationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageJ2SERotationUtil.jclinitstate[0] != 3) ::jclinit(::ImageJ2SERotationUtil);
        ::jstatic["ImageJ2SERotationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageJ2SERotationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageJ2SERotationUtil.staticGet_instance();
    }
    

    function jinit_ImageJ2SERotationUtil_0() {
        if (::ImageJ2SERotationUtil.jclinitstate[0] != 3) ::jclinit(::ImageJ2SERotationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageJ2SERotationUtil();
        return this;
    }
    

    function getRotatedImage_2(bufferedImage, totalAngle) {
        return this.getRotatedImageRadians_2(bufferedImage, ((this.TWO_PIE * (totalAngle).tofloat()) / (360.0).tofloat()));
    }
    

    function getRotatedImageRadians_2(bufferedImage, radians) {
        local newBufferedImage = this.imageUtil.create_2(bufferedImage.getWidth_1(null), bufferedImage.getHeight_1(null));
        return this.drawRotatedImageRadians_4(bufferedImage, newBufferedImage, newBufferedImage.createGraphics_0(), radians);
    }
    

    function drawRotatedImageRadians_4(bufferedImage, newBufferedImage, g, radians) {
        g.rotate_3(radians, (newBufferedImage.getWidth_1(null) / 2), (newBufferedImage.getHeight_1(null) / 2));
        g.drawImage_6(bufferedImage, 0, 0, bufferedImage.getWidth_1(null), bufferedImage.getHeight_1(null), null);
        g.dispose_0();
        return newBufferedImage;
    }
    

    function rotateImage_3(bufferedImage, newBufferedImage, totalAngle) {
        local g = newBufferedImage.createGraphics_0();
        g.setBackground_1(this.imageJ2SEUtil.TRANSPARENT_COLOR);
        g.clearRect_4(0, 0, newBufferedImage.getWidth_0(), newBufferedImage.getHeight_0());
        return this.drawRotatedImageRadians_4(bufferedImage, newBufferedImage, g, ((this.TWO_PIE * (totalAngle).tofloat()) / (360.0).tofloat()));
    }
    

    function createRotatedImage_3(bufferedImage, newBufferedImage, totalAngle) {
        local g = newBufferedImage.createGraphics_0();
        return this.drawRotatedImageRadians_4(bufferedImage, newBufferedImage, g, ((this.TWO_PIE * (totalAngle).tofloat()) / (360.0).tofloat()));
    }
    

    function getRotatedImages_3(bufferedImage, numberOfFrames, totalAngle) {
        local bufferedImageArray = ::jnewarray(numberOfFrames, null);
        local arc = (((this.TWO_PIE) * (totalAngle).tofloat()) / (360.0).tofloat());
        local size = bufferedImageArray.len();
        for (local index = 0; (index < size); index++) {
            local radians = ((::jfdiv(arc, ((size).tofloat()).tofloat())) * (index).tofloat());
            bufferedImageArray[index] = this.getRotatedImageRadians_2(bufferedImage, radians);
        }
        return bufferedImageArray;
    }
    

    function createSpriteImage_1(bufferedImageArray) {
        local columns = 9;
        local rows = 0;
        local size = bufferedImageArray.len();
        if ((size < columns)) {
            columns = size;
        }
        rows = (::jint(size / columns));
        if (((size % columns) != 0)) {
            rows += (rows != 2147483647 ? 1 : -4294967295);
        }
        local firstBufferedImage = bufferedImageArray[0];
        local bufferedImage = this.imageUtil.create_2((firstBufferedImage.getWidth_1(null) * columns), (firstBufferedImage.getHeight_1(null) * rows));
        local g = bufferedImage.createGraphics_0();
        local columnIndex = 0;
        local rowIndex = 0;
        local nextBufferedImage = null;
        for (local index = 0; (index < size); index++) {
            if ((((index / 9) != 0) && ((index % 9) == 0))) {
                rowIndex += (rowIndex != 2147483647 ? 1 : -4294967295);
                columnIndex = 0;
            }
            nextBufferedImage = bufferedImageArray[index];
            g.drawImage_6(nextBufferedImage, (nextBufferedImage.getWidth_1(null) * columnIndex), (nextBufferedImage.getHeight_1(null) * rowIndex), nextBufferedImage.getWidth_1(null), nextBufferedImage.getHeight_1(null), null);
            columnIndex += (columnIndex != 2147483647 ? 1 : -4294967295);
        }
        g.dispose_0();
        return bufferedImage;
    }
}


