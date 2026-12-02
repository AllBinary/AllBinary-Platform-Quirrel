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

::TransformTag <- class(::TransformInfoTag) {
    static jclassname = "TransformTag";
    static jpackage = "tags";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_TransformTag() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_TransformTag_0() {
        ::TransformInfoTag.jinit_TransformInfoTag_1.call(this, ::ViewHelperFactory().jinit_ViewHelperFactory_0());
        this.initFields_TransformTag();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function jinit_TransformTag_1(tagHelperFactoryInterface) {
        ::TransformInfoTag.jinit_TransformInfoTag_1.call(this, tagHelperFactoryInterface);
        this.initFields_TransformTag();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function view_0() {
        try {
            local result = ::jgetclass(this.getHelper_0()).getMethod_2("view", null).invoke_2(this.getHelper_0(), null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                this.logUtil.putF_3(("Creating with: \n" + ::jcall(this.getPropertiesHashMap_0(), "toString_0")), this, this.tagStrings.DO_START_TAG);
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("ViewTag Start For: ");
                stringBuffer.append_1(this.getName_0());
                stringBuffer.append_1("\nViewFile: ");
                stringBuffer.append_1(this.getObjectFile_0());
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.tagStrings.DO_START_TAG);
            }
            this.setHelper_0();
            this.pageContext.getOut_0().print_1(this.view_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                this.logUtil.putF_3("Tag End", this, this.tagStrings.DO_START_TAG);
            }
            return ::jinheritedstatic(::TransformTag, "SKIP_BODY");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::TransformTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::TransformTag, "SKIP_BODY");
            } else {
                throw jcaught1;
            }
        }
    }
}


