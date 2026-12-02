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
// package org.allbinary.logic.visual.transform.info.objectConfig.generator

::StoreFileGenerator <- class(::TransformInfoObjectConfigGenerator) {
    static jclassname = "StoreFileGenerator";
    static jpackage = "org.allbinary.logic.visual.transform.info.objectConfig.generator";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    output = null;
    fileAbPath = null;
    file = null;

    function initFields_StoreFileGenerator() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_StoreFileGenerator_1(transformInfoInterface) {
        ::TransformInfoObjectConfigGenerator.jinit_TransformInfoObjectConfigGenerator_0.call(this);
        this.initFields_StoreFileGenerator();
        local httpTransformInfoInterface = transformInfoInterface;
        local weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0());
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
        stringBuffer.append_1(weblisketSession.getStoreName_0());
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        local abPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
        local fileName = httpTransformInfoInterface.getPropertiesHashMap_0().get_1(::InputOutputTypeData.getInstance_0().FILE);
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (::jcall(stringValidationUtil, "isEmpty_1", fileName)) {
            local transformInfoHttpStoreInterface = transformInfoInterface;
            fileName = ::jcall(::jcall(transformInfoInterface, "getName_0"), "substring_1", ::jint(::jcall(transformInfoHttpStoreInterface.getStoreName_0(), "length_0") + 1));
            local outputMappingHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            outputMappingHashMap.put_2(::TransformInfosData.getInstance_0().PREVIEW, "Preview");
            outputMappingHashMap.put_2(::TransformInfosData.getInstance_0().SMALL_PREVIEW, "SmallPreview");
            outputMappingHashMap.put_2(::CommonSeps.getInstance_0().SPACE, ::StringUtil.getInstance_0().EMPTY_STRING);
            local replace = ::Replace().jinit_Replace_1(outputMappingHashMap);
            fileName = replace.all_1(fileName);
        }
        if (::jcall(stringValidationUtil, "isEmpty_1", fileName)) {
            throw ::Exception().jinit_Exception_1("TransformInfoObjectConfigGenerator FileName Not Specified");
        }
        local tempOutput = httpTransformInfoInterface.getPropertiesHashMap_0().get_1(::InputOutputTypeData.getInstance_0().NAME);
        if (::jcall(stringValidationUtil, "isEmpty_1", tempOutput)) {
            tempOutput = ::InputOutputTypeData.getInstance_0().DEFAULT;
        }
        this.output = tempOutput;
        if (::jcall(stringValidationUtil, "isEmpty_1", this.output)) {
            throw ::Exception().jinit_Exception_1("TransformInfoObjectConfigGenerator Output=extension Not Specified");
        }
        stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(fileName);
        stringBuffer.append_1(::AbPathData.getInstance_0().EXTENSION_SEP);
        stringBuffer.append_1(this.output);
        abPath = ::AbPath().jinit_AbPath_2(::jcall(abPath, "toString_0"), ::jcall(stringBuffer, "toString_0"));
        this.fileAbPath = abPath;
        this.file = ::AbFile.createAbFileFromAbPath_1(this.fileAbPath);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("File: " + ::jcall(this.fileAbPath, "toString_0")), this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function process_1(input) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3("Processing", this, this.commonStrings.PROCESS);
        }
        if (!this.file.exists_0()) {
            this.file.createNewFile_0();
        }
        if (this.file.exists_0()) {
            local inputStream = ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(::jcall(input, "getBytes_0"));
            ::FileUtil.getInstance_0().write_2(inputStream, this.file);
        } else {
            throw ::Exception().jinit_Exception_1(("Could Not Create: " + ::jcall(this.fileAbPath, "toString_0")));
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3("Processed", this, this.commonStrings.PROCESS);
        }
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
}


