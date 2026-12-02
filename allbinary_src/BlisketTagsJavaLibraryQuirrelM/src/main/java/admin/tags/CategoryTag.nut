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

::CategoryTag <- class(::TableTag) {
    static jclassname = "CategoryTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    xsl = null;

    function initFields_CategoryTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.xsl = null;
    }
    

    function jinit_CategoryTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_CategoryTag();
        this.setTagHelperFactory_1(::CategoryHelperFactory().jinit_CategoryHelperFactory_0());
        this.setTagRequestHelperFactory_1(::CategoryRequestHelperFactory().jinit_CategoryRequestHelperFactory_0());
        return this;
    }
    

    function setXsl_1(value) {
        this.xsl = value;
    }
    

    function viewCategory_0() {
        try {
            local anyType = ::CategoryRequestHelperFactory().jinit_CategoryRequestHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local helperClass = ::jgetclass(anyType);
            local method = helperClass.getMethod_2("viewCategory", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to view a Category";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "viewCategory()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function viewCategories_0() {
        try {
            local anyType = ::CategoryRequestHelperFactory().jinit_CategoryRequestHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local helperClass = ::jgetclass(anyType);
            local method = helperClass.getMethod_2("viewCategories", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            throw e;
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to view a Categories";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "viewCategories()", e);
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
                    this.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().TEMPLATEFILENAME, this.xsl);
                    if ((::jcall(this.getCommand_0(), "compareTo_1", ::CategoryData.getInstance_0().VIEW) == 0)) {
                        local output = this.viewCategory_0();
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut_0().print_1(output);
                        }
                    } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::CategoryData.getInstance_0().VIEW) == 0)) {
                        local output = this.viewCategories_0();
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut_0().print_1(output);
                        }
                    } else {
                        return ::TableTag.doStartTag_0.call(this);
                    }
                }
            }
            return ::jinheritedstatic(::CategoryTag, "SKIP_BODY");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "LicensingException")) {
                local e = jcaught2;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::CategoryTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::CategoryTag, "SKIP_BODY");
            } else {
                throw jcaught2;
            }
        }
    }
}


