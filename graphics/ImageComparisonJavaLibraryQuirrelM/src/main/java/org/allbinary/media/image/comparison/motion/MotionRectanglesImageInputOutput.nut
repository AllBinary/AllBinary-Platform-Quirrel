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
// package org.allbinary.media.image.comparison.motion

::MotionRectanglesImageInputOutput <- class(::JObject) {
    static jclassname = "MotionRectanglesImageInputOutput";
    static jpackage = "org.allbinary.media.image.comparison.motion";
    static jinterfaces = " ImageIOInterface ";
    logUtil = null;
    NUMBER_OF_IMAGES = 0;

    function initFields_MotionRectanglesImageInputOutput() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.NUMBER_OF_IMAGES = 1;
    }
    

    function jinit_MotionRectanglesImageInputOutput_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionRectanglesImageInputOutput();
        return this;
    }
    

    function save_1(frame) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local motionRectanglesResultsFrameCacheable = (::AllMotionRectanglesResultsCacheSingleton.getInstance_0()).get_1(frame);
        if ((motionRectanglesResultsFrameCacheable != null)) {
            local motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles_0();
            this.save_2(motionRectangles, frame);
            motionRectanglesResultsFrameCacheable = (::ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance_0()).get_1(frame);
            motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles_0();
            this.save_2(motionRectangles, frame);
            motionRectanglesResultsFrameCacheable = (::ConstrainedMotionRectanglesResultsCacheSingleton.getInstance_0()).get_1(frame);
            motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles_0();
            this.save_2(motionRectangles, frame);
        } else {
            this.logUtil.putF_3(("No Motion Rectangle Results for Frame: " + ::jstr(frame)), this, commonStrings.SAVE);
        }
    }
    

    function save_2(motionRectangles, frame) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local filePathStringBuffer = ::StringMaker().jinit_StringMaker_0();
        filePathStringBuffer.append_1(::ImageOutputData.staticGet_SAVE_PATH());
        filePathStringBuffer.append_1(::LongUtil.fillIn_1(::jcall(frame, "toString_0")));
        filePathStringBuffer.append_1("_");
        filePathStringBuffer.append_1(::jcall(motionRectangles, "getName_0"));
        local filePathStringBuffer1 = ::StringMaker().jinit_StringMaker_0();
        filePathStringBuffer1.append_1(::jcall(filePathStringBuffer, "toString_0"));
        filePathStringBuffer1.append_1("_1");
        filePathStringBuffer1.append_1(::MediaDataFactory.getInstance_0().JPG.getExtension_0());
        local filePathStringBuffer2 = ::StringMaker().jinit_StringMaker_0();
        filePathStringBuffer2.append_1(::jcall(filePathStringBuffer, "toString_0"));
        filePathStringBuffer2.append_1("_2");
        filePathStringBuffer2.append_1(::MediaDataFactory.getInstance_0().JPG.getExtension_0());
        local filePathStringBuffer3 = ::StringMaker().jinit_StringMaker_0();
        filePathStringBuffer3.append_1(::jcall(filePathStringBuffer, "toString_0"));
        filePathStringBuffer3.append_1(::MediaDataFactory.getInstance_0().JPG.getExtension_0());
        this.logUtil.putF_3(("Motion Image File Path 1: " + ::jcall(filePathStringBuffer1, "toString_0")), this, commonStrings.SAVE);
        this.logUtil.putF_3(("Motion Image File Path 2: " + ::jcall(filePathStringBuffer2, "toString_0")), this, commonStrings.SAVE);
        this.logUtil.putF_3(("Motion Image File Path 2: " + ::jcall(filePathStringBuffer3, "toString_0")), this, commonStrings.SAVE);
        local bufferedImageCacheables = ::jnewarray(this.NUMBER_OF_IMAGES, null);
        local imageComparisonInfo = motionRectangles.getImageComparisonResult_0();
        local originalBufferedImage = imageComparisonInfo.getBufferedImages_0()[0];
        local bufferedImageInfo = ::BufferedImageInfoFactory.getInstance_3(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage.getType_0());
        local poolInterface = ::BufferedImagePoolSingleton.getInstance_0();
        for (local index = 0; (index < this.NUMBER_OF_IMAGES); index++) {
            bufferedImageCacheables[index] = poolInterface.remove_1(bufferedImageInfo);
        }
        bufferedImageCacheables[0].getBufferedImage_0().setData_1(imageComparisonInfo.getBufferedImages_0()[1].getData_0());
        if ((this.NUMBER_OF_IMAGES > 1)) {
            bufferedImageCacheables[1].getBufferedImage_0().setData_1(imageComparisonInfo.getBufferedImages_0()[1].getData_0());
        }
        local bufferedImageGraphicsArray = null;
        bufferedImageGraphicsArray = ::jnewarray(this.NUMBER_OF_IMAGES, null);
        for (local index = 0; (index < this.NUMBER_OF_IMAGES); index++) {
            bufferedImageGraphicsArray[index] = bufferedImageCacheables[index].getBufferedImage_0().getGraphics_0();
        }
        local rectangelList = motionRectangles.getVector_0();
        local size = rectangelList.size_0();
        for (local index2 = 0; (index2 < size); index2++) {
            local motionRectangle = rectangelList.get_1(index2);
            local rectangle = motionRectangle.getRectangle_0();
            for (local index = 0; (index < this.NUMBER_OF_IMAGES); index++) {
                bufferedImageGraphicsArray[index].setColor_1(::Color.staticGet_ORANGE());
                bufferedImageGraphicsArray[index].drawRect_4(rectangle.x, rectangle.y, rectangle.width, rectangle.height);
            }
        }
        local imagePersistanceUtil = ::ImagePersistanceUtil.getInstance_0();
        if ((this.NUMBER_OF_IMAGES > 1)) {
            imagePersistanceUtil.saveWithImageIO_2(::jcall(filePathStringBuffer1, "toString_0"), bufferedImageCacheables[1].getBufferedImage_0());
        }
        imagePersistanceUtil.saveWithImageIO_2(::jcall(filePathStringBuffer2, "toString_0"), bufferedImageCacheables[0].getBufferedImage_0());
        if ((this.NUMBER_OF_IMAGES > 2)) {
            imagePersistanceUtil.saveWithImageIO_2(::jcall(filePathStringBuffer3, "toString_0"), bufferedImageCacheables[2].getBufferedImage_0());
        }
    }
}


