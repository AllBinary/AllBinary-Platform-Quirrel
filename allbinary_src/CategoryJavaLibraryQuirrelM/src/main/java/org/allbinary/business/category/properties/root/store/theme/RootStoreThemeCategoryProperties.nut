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
// package org.allbinary.business.category.properties.root.store.theme

::RootStoreThemeCategoryProperties <- class(::RootStoreCategoryProperties) {
    static jclassname = "RootStoreThemeCategoryProperties";
    static jpackage = "org.allbinary.business.category.properties.root.store.theme";
    static jinterfaces = " ";

    function initFields_RootStoreThemeCategoryProperties() {
    }
    

    function jinit_RootStoreThemeCategoryProperties_1(transformInfoInterface) {
        ::RootStoreCategoryProperties.jinit_RootStoreCategoryProperties_1.call(this, transformInfoInterface);
        this.initFields_RootStoreThemeCategoryProperties();
        return this;
    }
    

    // jquirrel overload: TransformInfoInterface AbPath
    function jinit_RootStoreThemeCategoryProperties_2(transformInfoInterface, abPath) {
        ::RootStoreCategoryProperties.jinit_RootStoreCategoryProperties_2.call(this, transformInfoInterface, abPath);
        this.initFields_RootStoreThemeCategoryProperties();
        return this;
    }
    

    // jquirrel overload: TransformInfoInterface Node
    // Quirrel: jinit_RootStoreThemeCategoryProperties_2 (transformInfoInterface, node) left out: Java overloads with the same arity and the same body as the jinit_RootStoreThemeCategoryProperties_2 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: TransformInfoInterface HashMap
    // Quirrel: jinit_RootStoreThemeCategoryProperties_2 (transformInfoInterface, categoryPropertiesHashMap) left out: Java overloads with the same arity and the same body as the jinit_RootStoreThemeCategoryProperties_2 above (Quirrel rejects a duplicate class member)
    

    function initPath_0() {
        local transformInfoHttpStoreInterface = this.transformInfoInterface;
        local storeFrontInterface = ::StoreFrontFactory.getInstance_1(transformInfoHttpStoreInterface.getStoreName_0());
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
        stringBuffer.append_1(::jcall(storeFrontInterface, "getName_0"));
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().THEMEPATH);
        local abPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
        local httpServletRequest = transformInfoHttpStoreInterface.getPageContext_0().getRequest_0();
        this.webAppAbPath = ::AbPath().jinit_AbPath_2((::jstr(httpServletRequest.getContextPath_0()) + ::jcall(abPath, "toString_0")), ::StringUtil.getInstance_0().EMPTY_STRING);
        this.setRootFilePath_1(::AbPath().jinit_AbPath_2((::URLGLOBALS.getMainPath_0() + ::jcall(abPath, "toString_0")), ::StringUtil.getInstance_0().EMPTY_STRING));
    }
}


