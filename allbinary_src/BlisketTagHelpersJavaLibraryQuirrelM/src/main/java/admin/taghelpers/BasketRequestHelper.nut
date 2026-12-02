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
// package admin.taghelpers

::BasketRequestHelper <- class(::TagHelper) {
    static jclassname = "BasketRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    basicItemData = null;
    weblisketSession = null;
    storeFrontInterface = null;
    propertiesHashMap = null;
    pageContext = null;
    request = null;
    id = null;
    num = null;
    MAX = 0;

    function initFields_BasketRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        ;
        this.storeFrontInterface = null;
        ;
        ;
        ;
        this.id = null;
        this.num = null;
        this.MAX = 200;
    }
    

    function jinit_BasketRequestHelper_2(propertiesHashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_BasketRequestHelper();
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        this.request = pageContext.getRequest_0();
        local storeName = propertiesHashMap.get_1(::StoreFrontData.getInstance_0().NAME);
        if ((storeName != null)) {
            this.storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
        } else {
            this.storeFrontInterface = ::StoreFront().jinit_StoreFront_0();
        }
        this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(propertiesHashMap, pageContext);
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        this.id = this.request.getParameter_1(this.basicItemData.ID);
        this.num = this.request.getParameter_1(::BasketData.staticGet_ITEMTOTALINBASKET());
    }
    

    function addItemToBasket_0() {
        try {
            if (((this.id != null) && (this.num != null))) {
                local basket = this.weblisketSession.getOrder_0().getBasket_0();
                if ((::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.id) == null)) {
                    return false;
                }
                basket.addItem_2(this.id, this.num);
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3("Successfully added item to Basket", this, "addItemToBasket()");
            }
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "addItemToBasket()", e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function removeItemFromBasket_0() {
        try {
            if ((this.id != null)) {
                local basket = this.weblisketSession.getOrder_0().getBasket_0();
                basket.removeItem_1(this.id);
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3("Successfully removed item from Basket", this, "removeItemFromBasket()");
            }
            return true;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "removeItemFromBasket()", e);
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function adjustBasket_0() {
        try {
            local basket = this.weblisketSession.getOrder_0().getBasket_0();
            if (((this.id != null) && (this.num != null))) {
                basket.adjustItem_2(this.id, this.num);
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3("Successfull Adjusted Basket", this, "adjustBasket()");
            }
            return true;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "adjustBasket()", e);
            }
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
}


