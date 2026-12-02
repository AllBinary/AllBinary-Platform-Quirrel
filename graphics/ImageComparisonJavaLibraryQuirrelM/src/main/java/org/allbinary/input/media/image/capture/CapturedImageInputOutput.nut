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
// package org.allbinary.input.media.image.capture

::CapturedImageInputOutput <- class(::JObject) {
    static jclassname = "CapturedImageInputOutput";
    static jpackage = "org.allbinary.input.media.image.capture";
    static jinterfaces = " ImageIOInterface ";
    logUtil = null;

    function initFields_CapturedImageInputOutput() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_CapturedImageInputOutput_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CapturedImageInputOutput();
        return this;
    }
    

    function save_1(frame) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local capturedBufferedImageCacheable = ((::CapturedBufferedImagesCacheSingleton.getInstance_0()).get_1(frame));
        this.logUtil.putF_3((("Saving: " + ::jcall(capturedBufferedImageCacheable, "toString_0"))), this, commonStrings.SAVE);
        this.save_2(capturedBufferedImageCacheable.getBufferedImage_0(), frame);
    }
    

    function save_2(bufferedImage, frame) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local imageUtil = ::ImageUtil.getInstance_0();
        local filePathStringBuffer = ::StringMaker().jinit_StringMaker_0();
        filePathStringBuffer.append_1(::ImageOutputData.staticGet_SAVE_PATH());
        filePathStringBuffer.append_1(::LongUtil.fillIn_1(::jcall(frame, "toString_0")));
        filePathStringBuffer.append_1(::MediaDataFactory.getInstance_0().JPG.getExtension_0());
        local filePath = ::jcall(filePathStringBuffer, "toString_0");
        this.logUtil.putF_3(((("Image File Path: " + filePath) + ::jcall(imageUtil, "toString_1", bufferedImage))), this, commonStrings.SAVE);
        local imagePersistanceUtil = ::ImagePersistanceUtil.getInstance_0();
        imagePersistanceUtil.saveWithImageIO_2(filePath, bufferedImage);
    }
}


