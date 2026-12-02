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

::ComparisonImageInputOutput <- class(::JObject) {
    static jclassname = "ComparisonImageInputOutput";
    static jpackage = "org.allbinary.media.image.comparison";
    static jinterfaces = " ImageIOInterface ";
    logUtil = null;

    function initFields_ComparisonImageInputOutput() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_ROOT_NAME() {
        if (!("ComparisonImageInputOutput.ROOT_NAME" in ::jstatic)) {
            ::jstatic["ComparisonImageInputOutput.ROOT_NAME"] <- null;
            ::jstatic["ComparisonImageInputOutput.ROOT_NAME"] <- "_Changed_";
        }
        return ::jstatic["ComparisonImageInputOutput.ROOT_NAME"];
    }
    function staticSet_ROOT_NAME(value) {
        ::jstatic["ComparisonImageInputOutput.ROOT_NAME"] <- value;
        return value;
    };
    

    function jinit_ComparisonImageInputOutput_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ComparisonImageInputOutput();
        return this;
    }
    

    function save_1(frame) {
        local commonStrings = ::CommonStrings.getInstance_0();
        if ((frame > 0)) {
            local imageComparisonResultFrameCacheable = (::ImageComparisonResultCacheSingleton.getInstance_0()).get_1(frame);
            if ((imageComparisonResultFrameCacheable != null)) {
                local imageComparisonResult = imageComparisonResultFrameCacheable.getImageComparisonResult_0();
                this.save_2(imageComparisonResult, imageComparisonResultFrameCacheable.getFrame_0());
            } else {
                this.logUtil.putF_3(("Comparison Results Not Available for Output: " + ::jstr(frame)), this, commonStrings.SAVE);
            }
        } else {
            this.logUtil.putF_3(("No Comparison Results: for first frame: " + ::jstr(frame)), this, commonStrings.SAVE);
        }
    }
    

    function save_2(imageComparisonResult, frame) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local filePathStringBuffer = ::StringMaker().jinit_StringMaker_0();
        filePathStringBuffer.append_1(::ImageOutputData.staticGet_SAVE_PATH());
        filePathStringBuffer.append_1(::LongUtil.fillIn_1(::jcall(frame, "toString_0")));
        filePathStringBuffer.append_1(::ComparisonImageInputOutput.staticGet_ROOT_NAME());
        local filePathStringBuffer1 = ::StringMaker().jinit_StringMaker_0();
        filePathStringBuffer1.append_1(::jcall(filePathStringBuffer, "toString_0"));
        filePathStringBuffer1.append_1("_1");
        filePathStringBuffer1.append_1(::MediaDataFactory.getInstance_0().JPG.getExtension_0());
        local filePath1 = ::jcall(filePathStringBuffer1, "toString_0");
        local filePathStringBuffer2 = ::StringMaker().jinit_StringMaker_0();
        filePathStringBuffer2.append_1(::jcall(filePathStringBuffer, "toString_0"));
        filePathStringBuffer2.append_1("_2");
        filePathStringBuffer2.append_1(::MediaDataFactory.getInstance_0().JPG.getExtension_0());
        local filePath2 = ::jcall(filePathStringBuffer2, "toString_0");
        local bufferedImageCacheables = ::ChangedPixelsUtil.generateBufferedImageChacheables_1(imageComparisonResult);
        this.logUtil.putF_3(("Comparison Image File Path 1: " + filePath1), this, commonStrings.SAVE);
        this.logUtil.putF_3(("Comparison Image File Path 2: " + filePath2), this, commonStrings.SAVE);
        local bufferedImageArray = ::jnewarray(2, null);
        bufferedImageArray[0] = bufferedImageCacheables[0].getBufferedImage_0();
        bufferedImageArray[1] = bufferedImageCacheables[1].getBufferedImage_0();
        local imagePersistanceUtil = ::ImagePersistanceUtil.getInstance_0();
        imagePersistanceUtil.saveWithImageIO_2(filePath1, bufferedImageArray[0]);
        imagePersistanceUtil.saveWithImageIO_2(filePath2, bufferedImageArray[1]);
    }
}


