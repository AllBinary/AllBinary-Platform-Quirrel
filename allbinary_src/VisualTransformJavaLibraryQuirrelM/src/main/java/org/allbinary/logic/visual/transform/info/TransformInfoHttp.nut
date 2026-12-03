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

::TransformInfoHttp <- class(::TransformInfo) {
    static jclassname = "TransformInfoHttp";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " TransformInfoHttpInterface ";
    logUtil = null;
    abContext = null;

    function initFields_TransformInfoHttp() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    // jquirrel overload: HashMap PageContext boolean
    function jinit_TransformInfoHttp_3_jo1(propertiesHashMap, pageContext, crud) {
        ::TransformInfo.jinit_TransformInfo_0.call(this);
        this.initFields_TransformInfoHttp();
        this.abContext = ::AbContext().jinit_AbContext_2(propertiesHashMap, pageContext);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Properties HashMap: " + ::jcall(propertiesHashMap, "toString_0")), this, "Constructor(HashMap, PageContext, boolean)");
        }
        this.override_1(propertiesHashMap);
        return this;
    }
    

    // jquirrel overload: HttpServletRequest HashMap PageContext
    function jinit_TransformInfoHttp_3_jo2(request, propertiesHashMap, pageContext) {
        ::TransformInfo.jinit_TransformInfo_0.call(this);
        this.initFields_TransformInfoHttp();
        this.abContext = ::AbContext().jinit_AbContext_2(propertiesHashMap, pageContext);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Properties HashMap: " + ::jcall(propertiesHashMap, "toString_0")), this, "Constructor(HttpServletRequest, HashMap, PageContext)");
        }
        this.set_1(::RequestParams().jinit_RequestParams_1(request).toHashMap_0());
        this.override_1(propertiesHashMap);
        return this;
    }
    

    // jquirrel overload: HashMap HashMap PageContext
    function jinit_TransformInfoHttp_3_jo3(databaseHashMap, propertiesHashMap, pageContext) {
        ::TransformInfo.jinit_TransformInfo_0.call(this);
        this.initFields_TransformInfoHttp();
        this.abContext = ::AbContext().jinit_AbContext_2(propertiesHashMap, pageContext);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Properties HashMap: " + ::jcall(propertiesHashMap, "toString_0")), this, "Constructor(HashMap, HashMap, PageContext)");
        }
        this.set_1(databaseHashMap);
        return this;
    }

    // Quirrel: Java overloads of jinit_TransformInfoHttp_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_TransformInfoHttp_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "HashMap PageContext boolean")) return this.jinit_TransformInfoHttp_3_jo1(jarg0, jarg1, jarg2);
        if (::jquirreloverload([jarg0, jarg1, jarg2], "HttpServletRequest HashMap PageContext")) return this.jinit_TransformInfoHttp_3_jo2(jarg0, jarg1, jarg2);
        return this.jinit_TransformInfoHttp_3_jo3(jarg0, jarg1, jarg2);
    }
    

    function jinit_TransformInfoHttp_2(propertiesHashMap, pageContext) {
        ::TransformInfo.jinit_TransformInfo_0.call(this);
        this.initFields_TransformInfoHttp();
        this.abContext = ::AbContext().jinit_AbContext_2(propertiesHashMap, pageContext);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Properties HashMap: " + ::jcall(propertiesHashMap, "toString_0")), this, "Constructor(HashMap, PageContext)");
        }
        this.set_1(propertiesHashMap);
        return this;
    }
    

    function jinit_TransformInfoHttp_1(parentViewOfThisTransformInfoInterface) {
        ::TransformInfo.jinit_TransformInfo_0.call(this);
        this.initFields_TransformInfoHttp();
        this.abContext = ::AbContext().jinit_AbContext_2(parentViewOfThisTransformInfoInterface.getPropertiesHashMap_0(), parentViewOfThisTransformInfoInterface.getPageContext_0());
        return this;
    }
    

    function set_1(hashMap) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Properties HashMap: " + ::jcall(hashMap, "toString_0")), this, "set()");
        }
        local transformInfoData = ::TransformInfoData.getInstance_0();
        this.setName_1(hashMap.get_1(transformInfoData.NAME));
        this.setStoreName_1(hashMap.get_1(::StoreFrontData.getInstance_0().NAME));
        this.setObjectFile_1(hashMap.get_1(transformInfoData.OBJECTFILENAME));
        this.setObject_1(hashMap.get_1(transformInfoData.OBJECT));
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        local objectConfigString = hashMap.get_1(transformInfoData.OBJECTCONFIG);
        if (stringValidationUtil.isValidRequired_3(objectConfigString, 10, ::AbSqlData.staticGet_MAXBLOB())) {
            this.setObjectConfig_1(objectConfigString);
        } else {
            this.setObjectConfig_1(::jcall(::TransformInfoObjectConfig().jinit_TransformInfoObjectConfig_1(this), "toString_0"));
        }
        if (!::jcall(stringValidationUtil, "isEmpty_1", hashMap.get_1(transformInfoData.OBJECTCONFIGFILENAME))) {
            this.setObjectConfigFile_1(hashMap.get_1(transformInfoData.OBJECTCONFIGFILENAME));
        }
        this.setTemplateFile_1(hashMap.get_1(transformInfoData.TEMPLATEFILENAME));
        this.setTemplate_1(hashMap.get_1(transformInfoData.TEMPLATE));
        this.setDataFile_1(hashMap.get_1(transformInfoData.DATAFILENAME));
        this.setData_1(hashMap.get_1(transformInfoData.DATA));
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
            this.logUtil.putF_3(this.log_0(), this, "set()");
        }
    }
    

    function getWeblisketSession_0() {
        return this.abContext.getWeblisketSession_0();
    }
    

    function getPageContext_0() {
        return this.abContext.getPageContext_0();
    }
    

    function getPropertiesHashMap_0() {
        return this.abContext.getPropertiesHashMap_0();
    }
    

    function getTemplateFilePath_0() {
        return ::AbPath().jinit_AbPath_2((::URLGLOBALS.getMainPath_0() + ::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH), this.getTemplateFile_0());
    }
    

    function getObjectConfigFilePath_0() {
        return ::AbPath().jinit_AbPath_2((::URLGLOBALS.getMainPath_0() + ::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH), this.getObjectConfigFile_0());
    }
    

    function getDataFilePath_0() {
        return ::AbPath().jinit_AbPath_2((::URLGLOBALS.getMainPath_0() + ::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH), this.getDataFile_0());
    }
}


