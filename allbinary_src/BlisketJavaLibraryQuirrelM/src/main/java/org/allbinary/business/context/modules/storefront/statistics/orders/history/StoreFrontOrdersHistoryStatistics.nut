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
// package org.allbinary.business.context.modules.storefront.statistics.orders.history

::StoreFrontOrdersHistoryStatistics <- class(::JObject) {
    static jclassname = "StoreFrontOrdersHistoryStatistics";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics.orders.history";
    static jinterfaces = " StoreFrontOrdersHistoryStatisticsInterface ";
    numberOfOrdersLong = null;
    subTotalMoney = null;
    shippingCostMoney = null;
    taxesMoney = null;
    totalMoney = null;

    function initFields_StoreFrontOrdersHistoryStatistics() {
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_StoreFrontOrdersHistoryStatistics_1(storeFrontInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontOrdersHistoryStatistics();
        this.subTotalMoney = ::Money().jinit_Money_0();
        this.shippingCostMoney = ::Money().jinit_Money_0();
        this.taxesMoney = ::Money().jinit_Money_0();
        this.totalMoney = ::Money().jinit_Money_0();
        local orderHistoryEntityInterface = ::OrderHistoryEntityFactory.getInstance_0();
        local orderHistoryInterfaceVector = orderHistoryEntityInterface.getStoreOrders_1(storeFrontInterface);
        local numberOfOrders = 0;
        local orderHistoryInterface = null;
        local size = orderHistoryInterfaceVector.size_0();
        for (local index = 0; (index < size); index++) {
            orderHistoryInterface = orderHistoryInterfaceVector.get_1(index);
            numberOfOrders = (numberOfOrders + 1);
            this.subTotalMoney.add_1(orderHistoryInterface.getSubTotal_0());
            this.shippingCostMoney.add_1(orderHistoryInterface.getShippingCost_0());
            this.taxesMoney.add_1(orderHistoryInterface.getTaxes_0());
            this.totalMoney.add_1(orderHistoryInterface.getTotal_0());
        }
        this.numberOfOrdersLong = numberOfOrders;
        return this;
    }
    

    function getNumberOfOrders_0() {
        return this.numberOfOrdersLong;
    }
    

    function getSubTotal_0() {
        return this.subTotalMoney;
    }
    

    function getShippingCost_0() {
        return this.shippingCostMoney;
    }
    

    function getTaxes_0() {
        return this.taxesMoney;
    }
    

    function getTotal_0() {
        return this.totalMoney;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local storeFrontOrdersHistoryStatisticsData = ::StoreFrontOrdersHistoryStatisticsData.getInstance_0();
        hashMap.put_2(storeFrontOrdersHistoryStatisticsData.NUMBEROFORDERS, ::jcall(this.getNumberOfOrders_0(), "toString_0"));
        hashMap.put_2(storeFrontOrdersHistoryStatisticsData.SUBTOTAL, ::jcall(this.getSubTotal_0(), "toString_0"));
        hashMap.put_2(storeFrontOrdersHistoryStatisticsData.SHIPPINGCOST, ::jcall(this.getShippingCost_0(), "toString_0"));
        hashMap.put_2(storeFrontOrdersHistoryStatisticsData.TAXES, ::jcall(this.getTaxes_0(), "toString_0"));
        hashMap.put_2(storeFrontOrdersHistoryStatisticsData.TOTAL, ::jcall(this.getTotal_0(), "toString_0"));
        return hashMap;
    }
    

    function toVector_0() {
        return null;
    }
    

    function getKey_0() {
        return null;
    }
}


