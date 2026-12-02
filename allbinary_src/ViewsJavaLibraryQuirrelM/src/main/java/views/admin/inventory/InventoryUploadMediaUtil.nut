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
// package views.admin.inventory

::InventoryUploadMediaUtil <- class(::JObject) {
    static jclassname = "InventoryUploadMediaUtil";
    static jpackage = "views.admin.inventory";
    static jinterfaces = " ";
    logUtil = null;
    mediaUtil = null;
    LARGEWIDTH = 0;
    LARGEHEIGHT = 0;
    MEDIUMWIDTH = 0;
    MEDIUMHEIGHT = 0;
    SMALLWIDTH = 0;
    SMALLHEIGHT = 0;
    SMALL = null;
    MEDIUM = null;
    LARGE = null;
    storeFrontInterface = null;
    itemInterface = null;

    function initFields_InventoryUploadMediaUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.mediaUtil = ::MediaUtil.getInstance_0();
        this.LARGEWIDTH = 1024;
        this.LARGEHEIGHT = 1024;
        this.MEDIUMWIDTH = 256;
        this.MEDIUMHEIGHT = 256;
        this.SMALLWIDTH = 128;
        this.SMALLHEIGHT = 128;
        this.SMALL = "Small";
        this.MEDIUM = "Medium";
        this.LARGE = "Large";
        ;
        ;
    }
    

    function jinit_InventoryUploadMediaUtil_2(storeFrontInterface, itemInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InventoryUploadMediaUtil();
        this.storeFrontInterface = storeFrontInterface;
        this.itemInterface = itemInterface;
        return this;
    }
    

    function saveFiles_3(byteArray, fileName, mediaData) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            this.logUtil.putF_3(("Start FileName: " + fileName), this, "saveFiles()");
        }
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", fileName)) {
            throw ::Exception().jinit_Exception_1("Image File Name Was Null");
        }
        local fileUtil = ::FileUtil.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
        stringBuffer.append_1(this.storeFrontInterface.getCurrentHostNamePath_0());
        stringBuffer.append_1(this.itemInterface.getCategory_0());
        local fullPath = ::jcall(stringBuffer, "toString_0");
        local imageDirectoryFile = ::AbFile.createAbFile_1(fullPath);
        if (!imageDirectoryFile.isDirectory_0()) {
            throw ::Exception().jinit_Exception_1("Unable to save file to non existant directory");
        }
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(fullPath);
        stringBuffer.append_1(fileName);
        stringBuffer.append_1(::AbPathData.getInstance_0().EXTENSION_SEP);
        stringBuffer.append_1(::jcall(mediaData, "getName_0"));
        local originalImageFile = ::AbFile.createAbFile_1(::jcall(stringBuffer, "toString_0"));
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            this.logUtil.putF_3(("Saving Original Image: " + ::jstr(originalImageFile)), this, "saveFiles()");
        }
        originalImageFile.createNewFile_0();
        fileUtil.write_2(::ByteArrayInputStream().jinit_ByteArrayInputStream_1(byteArray), originalImageFile);
        local uploadMedia = ::UploadMediaSingleton.getInstance_0();
        local isMediaSupported = (uploadMedia.isWriterSupported_1(::jcall(mediaData, "getName_0")) || uploadMedia.isReaderSupported_1(::jcall(mediaData, "getName_0")));
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1("Is Image Type: ");
            stringBuffer.append_1(::jcall(mediaData, "getName_0"));
            stringBuffer.append_1(" supported: ");
            stringBuffer.appendboolean_1(isMediaSupported);
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "saveFiles()");
        }
        local defaultMediaData = ::MediaData.getDefault_0();
        this.setFileNames_1(fileName);
        if (isMediaSupported) {
            local isMediaResizable = uploadMedia.isWriterMedia_2(::jcall(mediaData, "getName_0"), ::MediaTypeData.getInstance_0().RESIZABLE_MEDIA);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1("Is ");
                stringBuffer.append_1(::jcall(mediaData, "toString_0"));
                stringBuffer.append_1(" Image Resize Supported:");
                stringBuffer.appendboolean_1(uploadMedia.isSupported_1(::jcall(mediaData, "getName_0")));
                stringBuffer.append_1(" WriterMedia: ");
                stringBuffer.appendboolean_1(isMediaResizable);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "saveFiles()");
            }
            if (isMediaResizable) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
                    this.logUtil.putF_3(("Saving Small Image: " + this.itemInterface.getSmallImage_0()), this, "saveFiles()");
                }
                this.mediaUtil.saveImageFile_6(originalImageFile, this.itemInterface.getSmallImage_0(), fullPath, mediaData, this.SMALLWIDTH, this.SMALLHEIGHT);
                this.mediaUtil.saveImageFile_6(originalImageFile, this.itemInterface.getMediumImage_0(), fullPath, mediaData, this.MEDIUMWIDTH, this.MEDIUMHEIGHT);
                this.mediaUtil.saveImageFile_6(originalImageFile, this.itemInterface.getLargeImage_0(), fullPath, mediaData, this.LARGEWIDTH, this.LARGEHEIGHT);
            } else {
                local isConvertable = mediaData.isConvertableTo_1(defaultMediaData);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
                    stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                    stringBuffer.append_1("Converting: ");
                    stringBuffer.append_1(::jcall(defaultMediaData, "getName_0"));
                    stringBuffer.append_1(" into ");
                    stringBuffer.append_1(::jcall(mediaData, "getName_0"));
                    stringBuffer.append_1(" if Convertable is it: ");
                    stringBuffer.appendboolean_1(isConvertable);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "saveFiles()");
                }
                if (isConvertable) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
                        this.logUtil.putF_3(("Saving Small Image: " + this.itemInterface.getSmallImage_0()), this, "saveFiles()");
                    }
                    this.mediaUtil.saveImageFile_6(originalImageFile, this.itemInterface.getSmallImage_0(), fullPath, defaultMediaData, this.SMALLWIDTH, this.SMALLHEIGHT);
                    this.mediaUtil.saveImageFile_6(originalImageFile, this.itemInterface.getMediumImage_0(), fullPath, defaultMediaData, this.MEDIUMWIDTH, this.MEDIUMHEIGHT);
                    this.mediaUtil.saveImageFile_6(originalImageFile, this.itemInterface.getLargeImage_0(), fullPath, defaultMediaData, this.LARGEWIDTH, this.LARGEHEIGHT);
                } else {
                    local smallImageFile = ::AbFile.createAbFile_1(this.itemInterface.getSmallImage_0());
                    smallImageFile.createNewFile_0();
                    fileUtil.write_2(::ByteArrayInputStream().jinit_ByteArrayInputStream_1(byteArray), smallImageFile);
                    local mediumImageFile = ::AbFile.createAbFile_1(this.itemInterface.getMediumImage_0());
                    smallImageFile.createNewFile_0();
                    fileUtil.write_2(::ByteArrayInputStream().jinit_ByteArrayInputStream_1(byteArray), mediumImageFile);
                    local largeImageFile = ::AbFile.createAbFile_1(this.itemInterface.getSmallImage_0());
                    largeImageFile.createNewFile_0();
                    fileUtil.write_2(::ByteArrayInputStream().jinit_ByteArrayInputStream_1(byteArray), largeImageFile);
                }
            }
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.END, this, "saveFiles()");
        }
        return this.itemInterface;
    }
    

    function setFileNames_1(fileName) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.itemInterface.getId_0());
        stringBuffer.append_1(::AbPathData.getInstance_0().EXTENSION_SEP);
        stringBuffer.append_1(::jcall(::MediaData.getDefault_0(), "getName_0"));
        local END = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(fileName);
        stringBuffer.append_1(this.SMALL);
        stringBuffer.append_1(END);
        local newImageFileName = ::jcall(stringBuffer, "toString_0");
        this.itemInterface.setSmallImage_1(newImageFileName);
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(fileName);
        stringBuffer.append_1(this.MEDIUM);
        stringBuffer.append_1(END);
        newImageFileName = ::jcall(stringBuffer, "toString_0");
        this.itemInterface.setMediumImage_1(newImageFileName);
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(fileName);
        stringBuffer.append_1(this.LARGE);
        stringBuffer.append_1(END);
        newImageFileName = ::jcall(stringBuffer, "toString_0");
        this.itemInterface.setLargeImage_1(newImageFileName);
    }
}


