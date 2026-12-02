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

::BasketHelper <- class(::TagHelper) {
    static jclassname = "BasketHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    weblisketSession = null;
    storeFrontInterface = null;
    propertiesHashMap = null;
    pageContext = null;
    MAX = 0;

    function initFields_BasketHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.storeFrontInterface = null;
        ;
        ;
        this.MAX = 200;
    }
    

    function jinit_BasketHelper_2(hashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_BasketHelper();
        this.propertiesHashMap = hashMap;
        this.pageContext = pageContext;
        local storeName = this.propertiesHashMap.get_1(::StoreFrontData.getInstance_0().NAME);
        if ((storeName != null)) {
            this.storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
        }
        this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, pageContext);
        return this;
    }
    

    function isBasketEmpty_0() {
        try {
            local basket = this.weblisketSession.getOrder_0().getBasket_0();
            if ((::jcall(basket.getNumberOfItems_0(), "intValue_0") <= 0)) {
                return true;
            } else {
                return false;
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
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
}


