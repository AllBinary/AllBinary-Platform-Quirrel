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

::ShippingTag <- class(::CustomTagSupport) {
    static jclassname = "ShippingTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    command = null;
    storeName = null;
    propertiesHashMap = null;

    function initFields_ShippingTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.command = null;
        this.storeName = null;
        this.propertiesHashMap = null;
    }
    

    function jinit_ShippingTag_0() {
        ::CustomTagSupport.jinit_CustomTagSupport_0.call(this);
        this.initFields_ShippingTag();
        return this;
    }
    

    function setCommand_1(command) {
        this.command = command;
    }
    

    function setStoreName_1(value) {
        this.storeName = value;
    }
    

    function setShippingType_0() {
        try {
            local anyType = ::ShippingHelperFactory().jinit_ShippingHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("setShippingType", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to view Shipping Type";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setShippingType()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if ((this.command != null)) {
                this.propertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
                this.propertiesHashMap.put_2(::StoreFrontData.getInstance_0().NAME, this.storeName);
                if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_SETSHIPPINGTYPE()) == 0)) {
                    this.setShippingType_0();
                }
            }
            return ::jinheritedstatic(::ShippingTag, "SKIP_BODY");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::ShippingTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::ShippingTag, "SKIP_BODY");
            } else {
                throw jcaught1;
            }
        }
    }
}


