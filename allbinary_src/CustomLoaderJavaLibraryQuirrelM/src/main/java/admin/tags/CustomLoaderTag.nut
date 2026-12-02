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
// package admin.tags

::CustomLoaderTag <- class(::CustomTagSupport) {
    static jclassname = "CustomLoaderTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    command = null;
    webappPath = null;
    propertiesHashMap = null;

    function initFields_CustomLoaderTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.command = null;
        this.webappPath = null;
        this.propertiesHashMap = null;
    }
    

    function jinit_CustomLoaderTag_0() {
        ::CustomTagSupport.jinit_CustomTagSupport_0.call(this);
        this.initFields_CustomLoaderTag();
        return this;
    }
    

    function setCommand_1(command) {
        this.command = command;
    }
    

    function setWebappPath_1(value) {
        this.webappPath = value;
    }
    

    function setCustomLoaderWebappPath_0() {
        try {
            local anyType = ::CustomLoaderHelperFactory().jinit_CustomLoaderHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local helperClass = ::jgetclass(anyType);
            local methodParams = [::jgetclass(this.webappPath)];
            local methodArgs = [this.webappPath];
            local setMethod = helperClass.getMethod_2("setWebappPath", methodParams);
            setMethod.invoke_2(anyType, methodArgs);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setCustomLoaderWebappPath()", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                this.logUtil.putF_3(this.commonStrings.START, this, this.tagStrings.DO_START_TAG);
            }
            if ((this.command != null)) {
                this.propertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
                if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_SET()) == 0)) {
                    this.setCustomLoaderWebappPath_0();
                }
            }
            return ::jinheritedstatic(::CustomLoaderTag, "SKIP_BODY");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::CustomLoaderTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::CustomLoaderTag, "SKIP_BODY");
            } else {
                throw jcaught1;
            }
        }
    }
}


