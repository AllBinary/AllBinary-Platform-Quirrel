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
// package org.allbinary.logic.communication.http.file.upload.media

::UploadMediaSingleton <- class(::JObject) {
    static jclassname = "UploadMediaSingleton";
    static jpackage = "org.allbinary.logic.communication.http.file.upload.media";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    readerFileTypesHashMap = null;
    writerFileTypesHashMap = null;

    function initFields_UploadMediaSingleton() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }
    function staticGet_uploadMedia() {
        if (!("UploadMediaSingleton.uploadMedia" in ::jstatic)) {
            ::jstatic["UploadMediaSingleton.uploadMedia"] <- null;
            ::jstatic["UploadMediaSingleton.uploadMedia"] <- null;
        }
        return ::jstatic["UploadMediaSingleton.uploadMedia"];
    }
    function staticSet_uploadMedia(value) {
        ::jstatic["UploadMediaSingleton.uploadMedia"] <- value;
        return value;
    };
    

    function jinit_UploadMediaSingleton_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UploadMediaSingleton();
        this.readerFileTypesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        this.writerFileTypesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local hashMap = ::MediaData.toHashMap_0();
        local set = hashMap.keySet_0();
        local mediaDataNameArray = set.toArray_0();
        local size = mediaDataNameArray.len();
        for (local index = 0; (index < size); index++) {
            local mediaDataName = mediaDataNameArray[index];
            local mediaData = hashMap.get_1(mediaDataName);
            this.readerFileTypesHashMap.put_2(::jcall(mediaData, "getName_0"), mediaData.getType_0());
        }
        local mediaIOUtil = ::MediaIOUtil.getInstance_0();
        local RESIZABLE_MEDIA = ::MediaTypeData.getInstance_0().RESIZABLE_MEDIA;
        local readerFileTypes = mediaIOUtil.getReaderFormatNames_0();
        for (local index = 0; (index < readerFileTypes.len()); index++) {
            this.readerFileTypesHashMap.put_2(readerFileTypes[index], RESIZABLE_MEDIA);
        }
        local writerFileTypes = mediaIOUtil.getWriterFormatNames_0();
        for (local index = 0; (index < writerFileTypes.len()); index++) {
            this.writerFileTypesHashMap.put_2(writerFileTypes[index], RESIZABLE_MEDIA);
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Supported Media Readers: ");
            stringBuffer.append_1(::jcall(this.readerFileTypesHashMap, "toString_0"));
            stringBuffer.append_1(" Writers: ");
            stringBuffer.append_1(::jcall(this.writerFileTypesHashMap, "toString_0"));
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function getInstance_0() {
        if ((::UploadMediaSingleton.staticGet_uploadMedia() == null)) {
            ::UploadMediaSingleton.staticSet_uploadMedia(::UploadMediaSingleton().jinit_UploadMediaSingleton_0());
        }
        return ::UploadMediaSingleton.staticGet_uploadMedia();
    }
    

    function isReaderSupported_1(mediaFileType) {
        return this.readerFileTypesHashMap.containsKey_1(mediaFileType);
    }
    

    function isWriterSupported_1(mediaFileType) {
        return this.readerFileTypesHashMap.containsKey_1(mediaFileType);
    }
    

    function isSupported_1(mediaFileType) {
        return (this.isReaderSupported_1(mediaFileType) && this.isWriterSupported_1(mediaFileType));
    }
    

    function isMedia_2(mediaFileType, aMediaType) {
        return (this.isReaderMedia_2(mediaFileType, aMediaType) && this.isWriterMedia_2(mediaFileType, aMediaType));
    }
    

    function isReaderMedia_2(mediaFileType, aMediaType) {
        return this.isMedia_3(mediaFileType, aMediaType, this.readerFileTypesHashMap);
    }
    

    function isWriterMedia_2(mediaFileType, aMediaType) {
        return this.isMedia_3(mediaFileType, aMediaType, this.writerFileTypesHashMap);
    }
    

    function isMedia_3(mediaFileType, aMediaType, hashMap) {
        if (hashMap.containsKey_1(mediaFileType)) {
            local mediaType = hashMap.get_1(mediaFileType);
            if ((::jcall(mediaType, "compareTo_1", aMediaType) == 0)) {
                return true;
            } else {
                return false;
            }
        } else {
            return false;
        }
    }
}


