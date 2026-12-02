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

::BasketTag <- class(::CustomTagSupport) {
    static jclassname = "BasketTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    command = null;
    storeName = null;
    propertiesHashMap = null;

    function initFields_BasketTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.command = null;
        this.storeName = null;
        this.propertiesHashMap = null;
    }
    

    function jinit_BasketTag_0() {
        ::CustomTagSupport.jinit_CustomTagSupport_0.call(this);
        this.initFields_BasketTag();
        return this;
    }
    

    function setCommand_1(command) {
        this.command = command;
    }
    

    function setStoreName_1(value) {
        this.storeName = value;
    }
    

    function isBasketEmpty_0() {
        try {
            local anyType = ::BasketHelperFactory().jinit_BasketHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local method = ::jgetclass(anyType).getMethod_2("isBasketEmpty", null);
            local emptyBoolean = method.invoke_2(anyType, null);
            return ::jcall(emptyBoolean, "booleanValue_0");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "isBasketEmpty()", e);
            }
            return true;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function addItemToBasket_0() {
        try {
            local anyType = ::BasketRequestHelperFactory().jinit_BasketRequestHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local method = ::jgetclass(anyType).getMethod_2("addItemToBasket", null);
            local emptyBoolean = method.invoke_2(anyType, null);
            return ::jcall(emptyBoolean, "booleanValue_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            throw e;
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to add item from Basket";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "addItemToBasket()", e);
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function removeItemFromBasket_0() {
        try {
            local anyType = ::BasketRequestHelperFactory().jinit_BasketRequestHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local method = ::jgetclass(anyType).getMethod_2("removeItemFromBasket", null);
            local emptyBoolean = method.invoke_2(anyType, null);
            return ::jcall(emptyBoolean, "booleanValue_0");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "LicensingException")) {
                local e = jcaught2;
            throw e;
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to remove item from Basket";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "removeItemFromBasket()", e);
            }
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function adjustBasket_0() {
        try {
            local anyType = ::BasketRequestHelperFactory().jinit_BasketRequestHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local method = ::jgetclass(anyType).getMethod_2("adjustBasket", null);
            local emptyBoolean = method.invoke_2(anyType, null);
            return ::jcall(emptyBoolean, "booleanValue_0");
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "LicensingException")) {
                local e = jcaught3;
            throw e;
            } else if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            local error_ = "Failed to Adjust Basket";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "adjustBasket()", e);
            }
            return false;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if ((this.command != null)) {
                this.propertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
                this.propertiesHashMap.put_2(::StoreFrontData.getInstance_0().NAME, this.storeName);
                if ((::jcall(this.command, "compareTo_1", ::BasketData.staticGet_INSERT()) == 0)) {
                    if (!this.addItemToBasket_0()) {
                        this.pageContext.getOut_0().println_1("Item is not currently being sold.<p/>");
                    }
                } else if ((::jcall(this.command, "compareTo_1", ::BasketData.staticGet_DELETE()) == 0)) {
                    this.removeItemFromBasket_0();
                } else if ((::jcall(this.command, "compareTo_1", ::BasketData.staticGet_ADJUST()) == 0)) {
                    this.adjustBasket_0();
                } else if ((::jcall(this.command, "compareTo_1", ::BasketData.staticGet_ISEMPTY()) == 0)) {
                    if (this.isBasketEmpty_0()) {
                        return this.EVAL_BODY_INCLUDE;
                    } else {
                        return ::jinheritedstatic(::BasketTag, "SKIP_BODY");
                    }
                }
            }
            return ::jinheritedstatic(::BasketTag, "SKIP_BODY");
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "LicensingException")) {
                local e = jcaught4;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::BasketTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::BasketTag, "SKIP_BODY");
            } else {
                throw jcaught4;
            }
        }
    }
}


