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

::MirrorImageUtil <- class(::JObject) {
    static jclassname = "MirrorImageUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "MirrorImageUtil"];
    logUtil = null;
    imageUtil = null;

    function initFields_MirrorImageUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.imageUtil = ::ImageUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::MirrorImageUtil.jclinitstate[0] != 3) {
            ::jclinit(::MirrorImageUtil);
            if (!("MirrorImageUtil.instance" in ::jstatic)) {
                ::jstatic["MirrorImageUtil.instance"] <- null;
                ::jstatic["MirrorImageUtil.instance"] <- ::MirrorImageUtil().jinit_MirrorImageUtil_0();
            }
        }
        return ::jstatic["MirrorImageUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::MirrorImageUtil.jclinitstate[0] != 3) ::jclinit(::MirrorImageUtil);
        ::jstatic["MirrorImageUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MirrorImageUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MirrorImageUtil.staticGet_instance();
    }
    

    function jinit_MirrorImageUtil_0() {
        if (::MirrorImageUtil.jclinitstate[0] != 3) ::jclinit(::MirrorImageUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MirrorImageUtil();
        return this;
    }
    

    function getImage_3(bufferedImage, verticle, horizontal) {
        this.logUtil.putF_3("Starting", this, "getImage");
        local newBufferedImage = this.imageUtil.create_2(bufferedImage.getWidth_1(null), bufferedImage.getHeight_1(null));
        local g = newBufferedImage.createGraphics_0();
        if (verticle) {
            local tx = ::AffineTransform.getScaleInstance_2(1, ::jint(-1));
            tx.translate_2(0, -bufferedImage.getHeight_1(null));
            local op = ::AffineTransformOp().jinit_AffineTransformOp_2(tx, ::AffineTransformOp.staticGet_TYPE_NEAREST_NEIGHBOR());
            bufferedImage = op.filter_2(bufferedImage, null);
        }
        if (horizontal) {
            local tx = ::AffineTransform.getScaleInstance_2(::jint(-1), 1);
            tx.translate_2(-bufferedImage.getWidth_1(null), 0);
            local op = ::AffineTransformOp().jinit_AffineTransformOp_2(tx, ::AffineTransformOp.staticGet_TYPE_NEAREST_NEIGHBOR());
            bufferedImage = op.filter_2(bufferedImage, null);
        }
        g.drawImage_6(bufferedImage, 0, 0, bufferedImage.getWidth_1(null), bufferedImage.getHeight_1(null), null);
        g.dispose_0();
        return newBufferedImage;
    }
    

    function getImages_3(bufferedImage, verticle, horizontal) {
        local width = bufferedImage.getWidth_0();
        local height = bufferedImage.getHeight_0();
        local cellHeight = height;
        local cellWidth = height;
        local numberOfFramesPerOrientation = ::jint(width / cellWidth);
        local numberOfFrames = numberOfFramesPerOrientation;
        if (verticle) {
            numberOfFrames = ::jint(numberOfFrames * 2);
        }
        if (horizontal) {
            numberOfFrames = ::jint(numberOfFrames * 2);
        }
        this.logUtil.putF_3(((("numberOfFramesPerOrientation: " + ::jstr(numberOfFramesPerOrientation)) + " numberOfFrames: ") + ::jstr(numberOfFrames)), this, "getImages");
        local bufferedImageArray = ::jnewarray(numberOfFrames, null);
        local y = 0;
        for (local index = 0; (index < numberOfFramesPerOrientation); index++) {
            local x = ::jint(index * cellWidth);
            bufferedImageArray[index] = bufferedImage.getSubimage_4(x, y, cellWidth, cellHeight);
        }
        for (local index = 0; (index < numberOfFramesPerOrientation); index++) {
            bufferedImageArray[::jint(index + numberOfFramesPerOrientation)] = this.getImage_3(bufferedImageArray[index], verticle, horizontal);
        }
        return bufferedImageArray;
    }
}


