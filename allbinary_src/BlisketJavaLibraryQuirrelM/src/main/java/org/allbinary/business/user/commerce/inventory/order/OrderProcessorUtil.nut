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
// package org.allbinary.business.user.commerce.inventory.order

::OrderProcessorUtil <- class(::JObject) {
    static jclassname = "OrderProcessorUtil";
    static jpackage = "org.allbinary.business.user.commerce.inventory.order";
    static jinterfaces = " ";
    ORDER_PROCESSED = null;

    function initFields_OrderProcessorUtil() {
        this.ORDER_PROCESSED = "Order Processed";
    }

    function jinit_OrderProcessorUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrderProcessorUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("OrderProcessorUtil.instance" in ::jstatic)) {
            ::jstatic["OrderProcessorUtil.instance"] <- null;
            ::jstatic["OrderProcessorUtil.instance"] <- ::OrderProcessorUtil().jinit_OrderProcessorUtil_0();
        }
        return ::jstatic["OrderProcessorUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["OrderProcessorUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::OrderProcessorUtil.staticGet_instance();
    }
    

    function process_2(userName, order) {
        local orderItems = ::OrderItemsEntity().jinit_OrderItemsEntity_0();
        local orderHistory = ::OrderHistoryEntity().jinit_OrderHistoryEntity_0();
        order.setId_1(::OrderIdGenerator().jinit_OrderIdGenerator_0().getNext_0());
        orderItems.insert_2(userName, order);
        orderHistory.insert_2(userName, order);
        return this.ORDER_PROCESSED;
    }
}


