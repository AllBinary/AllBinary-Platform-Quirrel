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

::ShippingHelper <- class(::TagHelper) {
    static jclassname = "ShippingHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    weblisketSession = null;
    storeFrontInterface = null;
    propertiesHashMap = null;
    pageContext = null;
    request = null;
    shippingType = null;

    function initFields_ShippingHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.storeFrontInterface = null;
        this.propertiesHashMap = null;
        ;
        ;
        this.shippingType = null;
    }
    

    function jinit_ShippingHelper_2(hashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_ShippingHelper();
        this.pageContext = pageContext;
        this.request = pageContext.getRequest_0();
        local storeName = hashMap.get_1(::StoreFrontData.getInstance_0().NAME);
        if ((storeName != null)) {
            this.storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
        }
        this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, pageContext);
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        this.shippingType = this.request.getParameter_1(::ShippingMethodData.staticGet_NAME());
    }
    

    function setShippingType_0() {
        try {
            local success = "Successfully Set Shipping Type";
            local order = this.weblisketSession.getOrder_0();
            order.setShippingMethod_1(this.shippingType);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "setShippingType()");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to view Shipping Type";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setShippingType()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
}


