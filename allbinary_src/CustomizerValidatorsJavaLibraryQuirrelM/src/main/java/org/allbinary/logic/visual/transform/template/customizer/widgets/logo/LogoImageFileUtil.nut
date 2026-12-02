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
// package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

::LogoImageFileUtil <- class(::JObject) {
    static jclassname = "LogoImageFileUtil";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.widgets.logo";
    static jinterfaces = " ";
    directory = null;
    fileName = null;
    imageFileAbPath = null;

    function initFields_LogoImageFileUtil() {
        this.directory = ::Directory.getInstance_0();
        ;
        ;
    }
    

    function jinit_LogoImageFileUtil_2(imageAbPath, imageFile) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogoImageFileUtil();
        this.fileName = imageFile;
        this.imageFileAbPath = imageAbPath;
        return this;
    }
    

    function saveFiles_1(fileItem) {
        if ((this.fileName == null)) {
            throw ::Exception().jinit_Exception_1("Image File Name Was Null");
        }
        if (!this.directory.create_1(this.imageFileAbPath)) {
            throw ::Exception().jinit_Exception_1("Unable to save file to non creatable directory");
        }
        local originalImageFile = ::AbFile.createAbFile_1((::jcall(this.imageFileAbPath, "toString_0") + this.fileName));
        originalImageFile.createNewFile_0();
        ::FileUtil.getInstance_0().write_2(::ByteArrayInputStream().jinit_ByteArrayInputStream_1(fileItem.get_0()), originalImageFile);
    }
}


