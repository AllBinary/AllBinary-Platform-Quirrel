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
// package org.allbinary.business.user.commerce.inventory.order.status

::OrderStatusEmail <- class(::JObject) {
    static jclassname = "OrderStatusEmail";
    static jpackage = "org.allbinary.business.user.commerce.inventory.order.status";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    abeClientInformation = null;
    orderHistory = null;
    storeFrontInterface = null;
    user = null;

    function initFields_OrderStatusEmail() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
        ;
    }
    

    function jinit_OrderStatusEmail_2(abeClientInformation, orderHistory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrderStatusEmail();
        this.abeClientInformation = abeClientInformation;
        this.orderHistory = orderHistory;
        local storeName = orderHistory.getStoreName_0();
        this.storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
        this.user = ::UserEntityFactory.getInstance_0().getUser_1(orderHistory.getUserName_0());
        return this;
    }
    

    function process_0() {
        this.notifyStoreAdmin_0();
        this.notifyUser_0();
    }
    

    function notifyStoreAdmin_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
                this.logUtil.putF_3("Order Email", this, "emailStoreAdmin");
            }
            local adminEmailSubject = (("Order " + this.orderHistory.getStatus_0()) + " Attempt");
            local adminEmailTextBody = ((("Order attempt: " + this.orderHistory.getId_0()) + " Preprocessing by: ") + this.user.getUserName_0());
            local adminBasicEmailInfo = ::AdminEmailInfo().jinit_AdminEmailInfo_2(adminEmailSubject, adminEmailTextBody);
            local storeAdminBasicEmailInfo = ::StoreEmailInfo().jinit_StoreEmailInfo_3(this.storeFrontInterface, adminEmailSubject, adminEmailTextBody);
            local storeAdminEmailInfo = ::EmailInfo().jinit_EmailInfo_1(storeAdminBasicEmailInfo);
            local adminEmailInfo = ::EmailInfo().jinit_EmailInfo_1(adminBasicEmailInfo);
            local userEmailEventNameData = ::UserEmailEventNameData.getInstance_1(this.orderHistory.getStatus_0());
            local adminUserEmailEventHandler = ::AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(this.abeClientInformation, userEmailEventNameData);
            local storeAdminUserEmailEventHandler = ::StoreAdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_3(userEmailEventNameData, this.abeClientInformation, this.storeFrontInterface);
            storeAdminUserEmailEventHandler.receiveEmailInfo_2(userEmailEventNameData, storeAdminEmailInfo);
            adminUserEmailEventHandler.receiveEmailInfo_2(userEmailEventNameData, adminEmailInfo);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "emailAdmin", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function notifyUser_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
                this.logUtil.putF_3("Email User", this, "notifyUser()");
            }
            local subject = (("Order " + this.orderHistory.getStatus_0()) + " Attempt");
            local textBody = ((("Order attempt: " + this.orderHistory.getId_0()) + " Preprocessing by: ") + this.user.getUserName_0());
            local basicEmailInfo = ::StoreEmailInfo().jinit_StoreEmailInfo_3(this.storeFrontInterface, subject, textBody);
            local emailInfo = ::EmailInfo().jinit_EmailInfo_1(basicEmailInfo);
            local userEmailEventNameData = ::UserEmailEventNameData.getInstance_1(this.orderHistory.getStatus_0());
            local userEmailEventHandler = ::UserEmailEventHandlerSingletons.getInstance_0().getInstance_3(this.abeClientInformation, userEmailEventNameData, this.user);
            userEmailEventHandler.receiveEmailInfo_2(userEmailEventNameData, emailInfo);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "notifyUser", e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
}


