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
// package workflows.template.data

::Properties <- class(::JObject) {
    static jclassname = "Properties";
    static jpackage = "workflows.template.data";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    propertiesHashMap = null;

    function initFields_Properties() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_Properties_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Properties();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3("Start/Tag", this, this.commonStrings.CONSTRUCTOR);
        }
        this.propertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        return this;
    }
    

    function getPropertiesHashMap_0() {
        return this.propertiesHashMap;
    }
    

    function doEndTag_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3("Tag Ended", this, "doEndTag");
        }
        this.propertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        return ::TagSupport.staticGet_EVAL_PAGE();
    }
}


