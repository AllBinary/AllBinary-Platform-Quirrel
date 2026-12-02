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
// package taghelpers

::OrderHistoryHelper <- class(::TagHelper) {
    static jclassname = "OrderHistoryHelper";
    static jpackage = "taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    weblisketSession = null;
    storeFrontInterface = null;
    propertiesHashMap = null;
    pageContext = null;
    request = null;
    streetAddress = null;
    id = null;
    groupId = null;
    status = null;
    newStatus = null;

    function initFields_OrderHistoryHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.weblisketSession = null;
        this.storeFrontInterface = null;
        ;
        ;
        ;
        this.streetAddress = null;
        this.id = null;
        this.groupId = null;
        this.status = null;
        ;
    }
    

    function jinit_OrderHistoryHelper_2(propertiesHashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_OrderHistoryHelper();
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        this.request = pageContext.getRequest_0();
        local storeName = propertiesHashMap.get_1(::StoreFrontData.getInstance_0().NAME);
        this.newStatus = propertiesHashMap.get_1(::OrderHistoryData.staticGet_STATUS());
        if ((storeName != null)) {
            this.storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
        }
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        this.id = this.request.getParameter_1(::OrderData.staticGet_ID());
        this.groupId = this.request.getParameter_1(::ShippingMethodData.staticGet_GROUP());
        if ((this.newStatus == null)) {
            this.newStatus = this.request.getParameter_1(::OrderHistoryData.staticGet_STATUS());
        }
    }
    

    function setOrderStatus_0() {
        try {
            local success = ("Status successfully set to: " + this.status);
            local orderReviewInterface = ::OrderHistoryFactory.getInstance_1(this.id);
            local status = orderReviewInterface.getStatus_0();
            if ((::jcall(status, "compareTo_1", ::OrderHistoryData.staticGet_CANCELLED()) == 0)) {
                return (("Order " + this.id) + " Already Cancelled<br/>");
            } else if ((::jcall(status, "compareTo_1", ::OrderHistoryData.staticGet_SHIPPED()) == 0)) {
                return (("Order " + this.id) + " Already Shipped. You can't cancel a shipped order.<br/>");
            } else if ((::jcall(status, "compareTo_1", ::OrderHistoryData.staticGet_PREPROCESSING()) == 0)) {
                return (("Order " + this.id) + " has been cancelled.<br/>");
            } else if ((::jcall(status, "compareTo_1", ::OrderHistoryData.staticGet_PARTIALLYSHIPPED()) == 0)) {
                return (("Order " + this.id) + " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>");
            } else if ((::jcall(status, "compareTo_1", ::OrderHistoryData.staticGet_PROCESSING()) == 0)) {
                local orderHistoryEntityInterface = ::OrderHistoryEntityFactory.getInstance_0();
                orderHistoryEntityInterface.setStatus_2(this.id, this.newStatus);
                return (("Order " + this.id) + " has been cancelled.<br/>");
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "setOrderStatus()");
            }
            return "Error Setting Order Status";
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to set order status";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setOrderStatus()", e);
            }
            return ((((error_ + "<br/>") + "Exception: ") + ::jstr(e)) + "<br/>");
            } else {
                throw jcaught0;
            }
        }
    }
}


