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

::PaymentProcessTag <- class(::StoreValidationTransformTag) {
    static jclassname = "PaymentProcessTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_PaymentProcessTag() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_PaymentProcessTag_0() {
        ::StoreValidationTransformTag.jinit_StoreValidationTransformTag_0.call(this);
        this.initFields_PaymentProcessTag();
        return this;
    }
    

    function process_0() {
        try {
            local anyType = ::PaymentProcessHelperFactory().jinit_PaymentProcessHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local helperClass = ::jgetclass(anyType);
            local method = helperClass.getMethod_2(this.commonStrings.PROCESS, null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LICENSINGERROR)) {
                this.logUtil.put_4("LicensingException", this, this.commonStrings.PROCESS, e);
            }
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if ((((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_AUTHORIZEORDEREVALBODYONERROR()) == 0) || (::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_AUTHORIZEORDERANDEVALBODY()) == 0)) || (::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_AUTHORIZEFORMEVALBODYONERROR()) == 0))) {
                this.pageContext.getOut_0().print_1((::jstr(this.process_0()) + "<br />"));
                if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_AUTHORIZEORDEREVALBODYONERROR()) == 0)) {
                    return this.SKIP_BODY;
                } else {
                    return this.EVAL_BODY_INCLUDE;
                }
            } else {
                throw ::Exception().jinit_Exception_1("No Such Payment Processing Command");
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::PaymentProcessTag, "SKIP_BODY");
            } else {
                throw jcaught1;
            }
        }
    }
}


