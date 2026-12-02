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
// package tags

::PropertiesTag <- class(::CommandTag) {
    static jclassname = "PropertiesTag";
    static jpackage = "tags";
    static jinterfaces = " ";
    logUtil = null;
    propertiesHashMap = null;

    function initFields_PropertiesTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_PropertiesTag_0() {
        ::CommandTag.jinit_CommandTag_0.call(this);
        this.initFields_PropertiesTag();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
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
        return ::jinheritedstatic(::PropertiesTag, "EVAL_PAGE");
    }
}


