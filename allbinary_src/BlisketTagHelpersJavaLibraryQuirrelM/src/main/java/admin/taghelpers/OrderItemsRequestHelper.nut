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

::OrderItemsRequestHelper <- class(::TagHelper) {
    static jclassname = "OrderItemsRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    request = null;
    id = null;
    groupId = null;
    status = null;

    function initFields_OrderItemsRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.id = null;
        this.groupId = null;
        this.status = null;
    }
    

    function jinit_OrderItemsRequestHelper_2(hashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_OrderItemsRequestHelper();
        this.request = pageContext.getRequest_0();
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        this.id = this.request.getParameter_1(::OrderData.staticGet_ID());
        this.groupId = this.request.getParameter_1(::ShippingMethodData.staticGet_GROUP());
        this.status = this.request.getParameter_1(::OrderHistoryData.staticGet_STATUS());
    }
    

    function setOrderStatus_1(newStatus) {
        try {
            if ((newStatus == null)) {
                newStatus = this.status;
            }
            local success = ("Status successfully set to: " + newStatus);
            ::OrderItemsEntityFactory.getInstance_0().setStatus_3(this.id, this.groupId, newStatus);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "setOrderStatus(newStatus)");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to view order table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setOrderStatus(newStatus)", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function setOrderStatus_0() {
        try {
            local success = ("Status successfully set to: " + this.status);
            ::OrderItemsEntityFactory.getInstance_0().setStatus_3(this.id, this.groupId, this.status);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "setOrderStatus(newStatus)");
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to view order table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setOrderStatus(newStatus)", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
}


