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

::BasicTextEmailTag <- class(::CustomTagSupport) {
    static jclassname = "BasicTextEmailTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    subject = null;
    body = null;

    function initFields_BasicTextEmailTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.subject = null;
        this.body = null;
    }
    

    function jinit_BasicTextEmailTag_0() {
        ::CustomTagSupport.jinit_CustomTagSupport_0.call(this);
        this.initFields_BasicTextEmailTag();
        return this;
    }
    

    function setSubject_1(value) {
        this.subject = value;
    }
    

    function setBody_1(value) {
        this.body = value;
    }
    

    function send_0() {
        try {
            local propertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            propertiesHashMap.put_2("Subject", this.subject);
            propertiesHashMap.put_2("Body", this.body);
            local anyType = ::BasicTextEmailHelperFactory().jinit_BasicTextEmailHelperFactory_0().getInstance_2(propertiesHashMap, this.pageContext);
            local method = ::jgetclass(anyType).getMethod_2("send", null);
            method.invoke_2(anyType, null);
            return "Email Sent";
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to Send Email.";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "send()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            this.pageContext.getOut_0().print_1(this.send_0());
            return ::jinheritedstatic(::BasicTextEmailTag, "SKIP_BODY");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::BasicTextEmailTag, "SKIP_BODY");
            } else {
                throw jcaught1;
            }
        }
    }
}


