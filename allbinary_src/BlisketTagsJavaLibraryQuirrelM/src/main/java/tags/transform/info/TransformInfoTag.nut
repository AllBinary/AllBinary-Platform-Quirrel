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
// package tags.transform.info

::TransformInfoTag <- class(::ModifyTag) {
    static jclassname = "TransformInfoTag";
    static jpackage = "tags.transform.info";
    static jinterfaces = " ";
    logUtil = null;
    name = null;
    storeName = null;
    objectFile = null;
    anyType = null;
    objectConfigFile = null;
    objectConfig = null;
    templateFile = null;
    template = null;
    dataFile = null;
    data = null;
    type_ = null;

    function initFields_TransformInfoTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.name = null;
        this.storeName = null;
        this.objectFile = null;
        this.anyType = null;
        this.objectConfigFile = null;
        this.objectConfig = null;
        this.templateFile = null;
        this.template = null;
        this.dataFile = null;
        this.data = null;
        this.type_ = null;
    }
    

    function jinit_TransformInfoTag_0() {
        ::ModifyTag.jinit_ModifyTag_1.call(this, ::TransformInfoRequestHelperFactory().jinit_TransformInfoRequestHelperFactory_0());
        this.initFields_TransformInfoTag();
        return this;
    }
    

    function jinit_TransformInfoTag_1(tagHelperFactoryInterface) {
        ::ModifyTag.jinit_ModifyTag_1.call(this, tagHelperFactoryInterface);
        this.initFields_TransformInfoTag();
        return this;
    }
    

    function setName_1(value) {
        this.name = value;
        this.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().NAME, this.name);
    }
    

    function setStoreName_1(value) {
        this.storeName = value;
        this.getPropertiesHashMap_0().put_2(::StoreFrontData.getInstance_0().NAME, this.storeName);
    }
    

    function setObjectFile_1(value) {
        this.objectFile = value;
        this.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().OBJECTFILENAME, this.objectFile);
    }
    

    function setObject_1(value) {
        this.anyType = value;
        this.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().OBJECT, this.anyType);
    }
    

    function setTemplateFile_1(value) {
        this.templateFile = value;
        this.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().TEMPLATEFILENAME, this.templateFile);
    }
    

    function setTemplate_1(value) {
        this.template = value;
        this.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().TEMPLATE, this.template);
    }
    

    function setDataFile_1(value) {
        this.dataFile = value;
        this.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().DATAFILENAME, this.dataFile);
    }
    

    function setData_1(value) {
        this.data = value;
        this.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().DATA, this.data);
    }
    

    function setObjectConfigFile_1(value) {
        this.objectConfigFile = value;
        this.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().OBJECTCONFIGFILENAME, this.objectConfigFile);
    }
    

    function setObjectConfig_1(value) {
        this.objectConfig = value;
        this.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().OBJECTCONFIG, this.objectConfig);
    }
    

    function setType_1(value) {
        this.type_ = value;
        this.getPropertiesHashMap_0().put_2(::OutputTypeData.getInstance_0().NAME, this.type_);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3(("TransformInfoTag type set: " + this.type_), this, "setType");
        }
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getObjectFile_0() {
        return this.objectFile;
    }
    

    function doStartTag_0() {
        try {
            return ::ModifyTag.doStartTag_0.call(this);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::TransformInfoTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}


