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

::XmlValidationTransformTag <- class(::TransformTag) {
    static jclassname = "XmlValidationTransformTag";
    static jpackage = "tags";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_XmlValidationTransformTag() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_XmlValidationTransformTag_0() {
        ::TransformTag.jinit_TransformTag_0.call(this);
        this.initFields_XmlValidationTransformTag();
        return this;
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
    

    function doStartTag_0() {
        try {
            this.setHelper_0();
            if (this.isValid_0()) {
                ::TransformTag.doStartTag_0.call(this);
                return this.EVAL_BODY_INCLUDE;
            } else {
                ::TransformTag.doStartTag_0.call(this);
                return this.SKIP_BODY;
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::XmlValidationTransformTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::XmlValidationTransformTag, "SKIP_BODY");
            } else {
                throw jcaught1;
            }
        }
    }
}


