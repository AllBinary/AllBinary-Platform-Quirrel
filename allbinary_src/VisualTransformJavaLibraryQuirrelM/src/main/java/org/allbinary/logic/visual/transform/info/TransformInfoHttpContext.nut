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

::TransformInfoHttpContext <- class(::TransformInfoHttp) {
    static jclassname = "TransformInfoHttpContext";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_TransformInfoHttpContext() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_TransformInfoHttpContext_3(databaseHashMap, propertiesHashMap, pageContext) {
        ::TransformInfoHttp.jinit_TransformInfoHttp_3.call(this, databaseHashMap, propertiesHashMap, pageContext);
        this.initFields_TransformInfoHttpContext();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Database HashMap: ");
            stringBuffer.append_1(::jcall(databaseHashMap, "toString_0"));
            stringBuffer.append_1("\nProperties HashMap: ");
            stringBuffer.append_1(::jcall(propertiesHashMap, "toString_0"));
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setStoreName_1(::StringUtil.getInstance_0().EMPTY_STRING);
        return this;
    }
    

    function jinit_TransformInfoHttpContext_2(propertiesHashMap, pageContext) {
        ::TransformInfoHttp.jinit_TransformInfoHttp_2.call(this, propertiesHashMap, pageContext);
        this.initFields_TransformInfoHttpContext();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Properties HashMap: " + ::jcall(propertiesHashMap, "toString_0")), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setStoreName_1(::StringUtil.getInstance_0().EMPTY_STRING);
        return this;
    }
    

    function getPath_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::URLGLOBALS.getMainPath_0());
        stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
        stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().INSTALLPATH);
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


