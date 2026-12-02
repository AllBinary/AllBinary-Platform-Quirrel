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
// package org.allbinary.logic.visual.transform.info

::TransformInfoHttpSearch <- class(::TransformInfoHttp) {
    static jclassname = "TransformInfoHttpSearch";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";

    function initFields_TransformInfoHttpSearch() {
    }
    

    function jinit_TransformInfoHttpSearch_1(searchRequest) {
        ::TransformInfoHttp.jinit_TransformInfoHttp_2.call(this, searchRequest.getPropertiesHashMap_0(), searchRequest.getPageContext_0());
        this.initFields_TransformInfoHttpSearch();
        if ((::jcall(searchRequest.getStoreFront_0(), "getName_0") != null)) {
            this.setStoreName_1(::jcall(searchRequest.getStoreFront_0(), "getName_0"));
        } else {
            this.setStoreName_1(::StringUtil.getInstance_0().EMPTY_STRING);
        }
        local dataFileName = searchRequest.getXslFile_0();
        this.setTemplateFile_1(dataFileName);
        return this;
    }
    

    function getPath_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::URLGLOBALS.getMainPath_0());
        stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
        stringBuffer.append_1(this.getStoreName_0());
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getTemplateFilePath_0() {
        return ::AbPath().jinit_AbPath_2(this.getPath_0(), this.getTemplateFile_0());
    }
    

    function getObjectConfigFilePath_0() {
        return ::AbPath().jinit_AbPath_2(this.getPath_0(), this.getObjectConfigFile_0());
    }
    

    function getDataFilePath_0() {
        return ::AbPath().jinit_AbPath_2(this.getPath_0(), this.getDataFile_0());
    }
}


