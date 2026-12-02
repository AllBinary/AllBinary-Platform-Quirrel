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
// package tags.generic.inventory

::InventoryTag <- class(::StoreValidationTransformTag) {
    static jclassname = "InventoryTag";
    static jpackage = "tags.generic.inventory";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_InventoryTag() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_InventoryTag_0() {
        ::StoreValidationTransformTag.jinit_StoreValidationTransformTag_0.call(this);
        this.initFields_InventoryTag();
        return this;
    }
    

    function search_0() {
        try {
            local anyType = ::InventoryHelperFactory().jinit_InventoryHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("search", null);
            local result = method.invoke_2(anyType, null);
            this.pageContext.getOut_0().print_1(result);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to search Inventory by keyword";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "search()", e);
            }
            try {
                this.pageContext.getOut_0().print_1((error_ + "<br>"));
                this.pageContext.getOut_0().print_1((("Exception: " + ::jstr(e)) + "<br>"));
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e2 = jcaught1;
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LICENSINGERROR)) {
                    this.logUtil.put_4("Exception in Exception Handling", this, "search()", e);
                }
                } else {
                    throw jcaught1;
                }
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function viewSummary_0() {
        try {
            local anyType = ::InventoryHelperFactory().jinit_InventoryHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local helperClass = ::jgetclass(anyType);
            local method = helperClass.getMethod_2("viewSummary", null);
            local result = method.invoke_2(anyType, null);
            this.pageContext.getOut_0().print_1(result);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "LicensingException")) {
                local e = jcaught2;
            throw e;
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to View Summary";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "viewSummary()", e);
            }
            try {
                this.pageContext.getOut_0().print_1((error_ + "<br>"));
                this.pageContext.getOut_0().print_1((("Exception: " + ::jstr(e)) + "<br>"));
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local e2 = jcaught3;
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LICENSINGERROR)) {
                    this.logUtil.put_4("Exception in Exception Handling", this, "viewSummary())", e);
                }
                } else {
                    throw jcaught3;
                }
            }
            } else {
                throw jcaught2;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if ((this.getCommand_0() != null)) {
                if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_SEARCH()) == 0)) {
                    this.setName_1("Basic Search Inventory View");
                    this.setObjectFile_1("views.generic.inventory.AutoSearchValidationInventoryView");
                    this.search_0();
                    return ::jinheritedstatic(::InventoryTag, "EVAL_BODY_INCLUDE");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_VIEWSUMMARY()) == 0)) {
                    this.setName_1("Basic Inventory View");
                    this.setObjectFile_1("views.generic.inventory.AutoValidationInventoryView");
                    this.viewSummary_0();
                    return ::jinheritedstatic(::InventoryTag, "EVAL_BODY_INCLUDE");
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_VIEW()) == 0)) {
                    this.setName_1("Basic Inventory View");
                    this.setObjectFile_1("views.generic.inventory.AutoValidationInventoryView");
                    return ::StoreValidationTransformTag.doStartTag_0.call(this);
                } else {
                    throw ::Exception().jinit_Exception_1(("No Such View Command: " + ::jstr(this.getCommand_0())));
                }
            }
            throw ::Exception().jinit_Exception_1("Command Null");
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "LicensingException")) {
                local e = jcaught4;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::InventoryTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::InventoryTag, "SKIP_BODY");
            } else {
                throw jcaught4;
            }
        }
    }
}


