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

::StaticPagesTag <- class(::TableTag) {
    static jclassname = "StaticPagesTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    xslFile = null;

    function initFields_StaticPagesTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.xslFile = null;
    }
    

    function jinit_StaticPagesTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_StaticPagesTag();
        this.setTagHelperFactory_1(::StaticPagesHelperFactory().jinit_StaticPagesHelperFactory_0());
        this.setTagRequestHelperFactory_1(::StaticPagesRequestHelperFactory().jinit_StaticPagesRequestHelperFactory_0());
        return this;
    }
    

    function setXsl_1(value) {
        this.xslFile = value;
    }
    

    function generateStaticPages_0() {
        try {
            local anyType = ::StaticPagesRequestHelperFactory().jinit_StaticPagesRequestHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local helperClass = ::jgetclass(anyType);
            local method = helperClass.getMethod_2("generateStaticPages", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to generate staticpages table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "generateStaticPages()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function makePublic_0() {
        try {
            local anyType = ::StaticPagesRequestHelperFactory().jinit_StaticPagesRequestHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local helperClass = ::jgetclass(anyType);
            local method = helperClass.getMethod_2("makePublic", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            throw e;
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to makePublic";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "makePublic()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != null)) {
                    if ((::jcall(this.getCommand_0(), "compareTo_1", ::SearchData.staticGet_GENERATESTATICPAGES()) == 0)) {
                        this.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().TEMPLATEFILENAME, this.xslFile);
                        local output = this.generateStaticPages_0();
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut_0().print_1(output);
                        }
                    } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::SearchData.staticGet_MAKEPUBLIC()) == 0)) {
                        local output = this.makePublic_0();
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut_0().print_1(output);
                        }
                    } else {
                        return ::TableTag.doStartTag_0.call(this);
                    }
                }
            }
            return ::jinheritedstatic(::StaticPagesTag, "SKIP_BODY");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "LicensingException")) {
                local e = jcaught2;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::StaticPagesTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::StaticPagesTag, "SKIP_BODY");
            } else {
                throw jcaught2;
            }
        }
    }
}


