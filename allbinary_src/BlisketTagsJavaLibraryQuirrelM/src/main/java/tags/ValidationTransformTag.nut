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

::ValidationTransformTag <- class(::TransformTag) {
    static jclassname = "ValidationTransformTag";
    static jpackage = "tags";
    static jinterfaces = " ";
    logUtil = null;
    xslFile = null;
    logic = false;

    function initFields_ValidationTransformTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.xslFile = null;
        ;
    }
    

    function jinit_ValidationTransformTag_0() {
        ::TransformTag.jinit_TransformTag_1.call(this, ::ValidatedViewHelperFactory().jinit_ValidatedViewHelperFactory_0());
        this.initFields_ValidationTransformTag();
        this.logic = true;
        return this;
    }
    

    function setXsl_1(value) {
        this.xslFile = value;
        this.setTemplateFile_1(this.xslFile);
    }
    

    function setLogic_1(logic) {
        this.logic = logic;
    }
    

    function isValid_0() {
        try {
            local helperClass = ::jgetclass(this.getHelper_0());
            local method = helperClass.getMethod_2(this.commonStrings.IS_VALID, null);
            local result = method.invoke_2(this.getHelper_0(), null);
            return ::jcall(result, "booleanValue_0");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.IS_VALID, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function validationInfo_0() {
        try {
            local addressHelperClass = ::jgetclass(this.getHelper_0());
            local method = addressHelperClass.getMethod_2("validationInfo", null);
            local result = method.invoke_2(this.getHelper_0(), null);
            return result;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "validationInfo()", e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                local request = this.pageContext.getRequest_0();
                stringBuffer.append_1("ValidationViewTag Start For: ");
                stringBuffer.append_1(this.getName_0());
                stringBuffer.append_1("\nView FIle: ");
                stringBuffer.append_1(this.getObjectFile_0());
                stringBuffer.append_1("\nRequest URI: ");
                stringBuffer.append_1(request.getRequestURI_0());
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.tagStrings.DO_START_TAG);
            }
            this.setHelper_0();
            if (this.isValid_0()) {
                ::TransformTag.doStartTag_0.call(this);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("View File: ");
                    stringBuffer.append_1(this.getObjectFile_0());
                    stringBuffer.append_1("\nLogic includes body if true=");
                    stringBuffer.appendboolean_1(this.logic);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.tagStrings.DO_START_TAG);
                }
                if (this.logic) {
                    return ::jinheritedstatic(::ValidationTransformTag, "EVAL_BODY_INCLUDE");
                } else {
                    return ::jinheritedstatic(::ValidationTransformTag, "SKIP_BODY");
                }
            } else {
                this.pageContext.getOut_0().print_1(this.validationInfo_0());
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("View File: ");
                    stringBuffer.append_1(this.getObjectFile_0());
                    stringBuffer.append_1("\nisValid()=false");
                    stringBuffer.append_1("\nLogic skips body if true=");
                    stringBuffer.appendboolean_1(this.logic);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.tagStrings.DO_START_TAG);
                }
                if (this.logic) {
                    return ::jinheritedstatic(::ValidationTransformTag, "SKIP_BODY");
                } else {
                    return ::jinheritedstatic(::ValidationTransformTag, "EVAL_BODY_INCLUDE");
                }
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "LicensingException")) {
                local e = jcaught2;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::ValidationTransformTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::ValidationTransformTag, "SKIP_BODY");
            } else {
                throw jcaught2;
            }
        }
    }
    

    function doEndTag_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3("Tag Ended", this, "doEndTag");
        }
        this.logic = true;
        return ::TransformTag.doEndTag_0.call(this);
    }
}


