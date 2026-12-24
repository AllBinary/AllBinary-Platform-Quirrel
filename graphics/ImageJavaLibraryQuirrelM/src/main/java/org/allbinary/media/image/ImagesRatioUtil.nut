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

::ImagesRatioUtil <- class(::JObject) {
    static jclassname = "ImagesRatioUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImagesRatioUtil"];
    logUtil = null;
    imageUtil = null;

    function initFields_ImagesRatioUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.imageUtil = ::ImageUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::ImagesRatioUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImagesRatioUtil);
            if (!("ImagesRatioUtil.instance" in ::jstatic)) {
                ::jstatic["ImagesRatioUtil.instance"] <- null;
                ::jstatic["ImagesRatioUtil.instance"] <- ::ImagesRatioUtil().jinit_ImagesRatioUtil_0();
            }
        }
        return ::jstatic["ImagesRatioUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImagesRatioUtil.jclinitstate[0] != 3) ::jclinit(::ImagesRatioUtil);
        ::jstatic["ImagesRatioUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImagesRatioUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImagesRatioUtil.staticGet_instance();
    }
    

    function jinit_ImagesRatioUtil_0() {
        if (::ImagesRatioUtil.jclinitstate[0] != 3) ::jclinit(::ImagesRatioUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImagesRatioUtil();
        return this;
    }
    

    function isEqual_2(bufferedImageArray, totalImages) {
        local end = totalImages;
        if ((bufferedImageArray.len() < totalImages)) {
            end = bufferedImageArray.len();
        }
        local ratio = (::jfdiv((bufferedImageArray[0].getWidth_0()).tofloat(), ((bufferedImageArray[0].getHeight_0()).tofloat()).tofloat()));
        for (local index = 1; (index < end); index++) {
            if ((ratio != (::jfdiv((bufferedImageArray[index].getWidth_0()).tofloat(), ((bufferedImageArray[index].getHeight_0()).tofloat()).tofloat())))) {
                return false;
            }
        }
        return true;
    }
    

    function getAverage_2(bufferedImageArray, totalImages) {
        local ratio = 0.0;
        local end = totalImages;
        if ((bufferedImageArray.len() < totalImages)) {
            end = bufferedImageArray.len();
        }
        for (local index = 0; (index < end); index++) {
            ratio = (ratio + (::jfdiv((bufferedImageArray[index].getWidth_0()).tofloat(), ((bufferedImageArray[index].getHeight_0()).tofloat()).tofloat())));
        }
        return (::jfdiv(ratio, ((end).tofloat()).tofloat()));
    }
    

    function fudge_2(bufferedImage, ratio) {
        local imageRatio = (::jfdiv((bufferedImage.getWidth_0()).tofloat(), ((bufferedImage.getHeight_0()).tofloat()).tofloat()));
        local point = ::Point().jinit_Point_0();
        local newHeight = bufferedImage.getHeight_0();
        local newWidth = bufferedImage.getWidth_0();
        if ((ratio > imageRatio)) {
            newWidth = ::jd2i((((bufferedImage.getHeight_0()).tofloat() * ratio)));
            point.x = ((::jint(newWidth - bufferedImage.getWidth_0())) / 2);
        } else {
            newHeight = ::jd2i(((ratio != 0 ? (bufferedImage.getWidth_0()).tofloat() / ratio : ::jfdiv((bufferedImage.getWidth_0()).tofloat(), ratio))));
            point.y = ((::jint(newHeight - bufferedImage.getHeight_0())) / 2);
        }
        local commonLabels = ::CommonLabels.getInstance_0();
        this.logUtil.putF_3((((((((((commonLabels.WIDTH_LABEL + ::jstr(bufferedImage.getWidth_0())) + " newWidth: ") + ::jstr(newWidth)) + commonLabels.HEIGHT_LABEL) + ::jstr(bufferedImage.getHeight_0())) + " newHeight: ") + ::jstr(newHeight)) + " needed ratio: ") + ::jfloatstr((::jfdiv((newWidth).tofloat(), ((newHeight).tofloat()).tofloat())))), this, "fudge");
        local newBufferedImage = this.imageUtil.create_2(newWidth, newHeight);
        local g = newBufferedImage.createGraphics_0();
        if ((point.x > 0)) {
            local firstColumnBufferedImage = bufferedImage.getSubimage_4(0, 0, 1, bufferedImage.getHeight_0());
            local lastColumnBufferedImage = bufferedImage.getSubimage_4(::jint(bufferedImage.getWidth_0() - 1), 0, 1, bufferedImage.getHeight_0());
            this.logUtil.putF_3("Draw some columns to fill in gap", this, "fudge");
            for (local index = 0; (index < point.x); index++) {
                g.drawImage_4(firstColumnBufferedImage, index, 0, null);
                g.drawImage_4(lastColumnBufferedImage, ::jint(newWidth - index), 0, null);
            }
        }
        if ((point.y > 0)) {
            local firstRowBufferedImage = bufferedImage.getSubimage_4(0, 0, bufferedImage.getWidth_0(), 1);
            local lastRowBufferedImage = bufferedImage.getSubimage_4(0, ::jint(bufferedImage.getHeight_0() - 1), bufferedImage.getWidth_0(), 1);
            this.logUtil.putF_3("Draw some rows to fill in gap", this, "fudge");
            for (local index = 0; (index < point.y); index++) {
                g.drawImage_4(firstRowBufferedImage, 0, index, null);
                g.drawImage_4(lastRowBufferedImage, 0, ::jint(newHeight - index), null);
            }
        }
        g.drawImage_6(bufferedImage, point.x, point.y, bufferedImage.getWidth_0(), bufferedImage.getHeight_0(), null);
        return newBufferedImage;
    }
    

    function fudge_3(bufferedImageArray, totalImages, ratio) {
        local end = totalImages;
        if ((bufferedImageArray.len() < totalImages)) {
            end = bufferedImageArray.len();
        }
        local fudgedBufferedImageArray = ::jnewarray(end, null);
        for (local index = 0; (index < end); index++) {
            fudgedBufferedImageArray[index] = this.fudge_2(bufferedImageArray[index], ratio);
        }
        return fudgedBufferedImageArray;
    }
}


