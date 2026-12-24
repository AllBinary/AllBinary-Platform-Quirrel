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

::StoreFrontOrdersHistoryStatisticsData <- class(::JObject) {
    static jclassname = "StoreFrontOrdersHistoryStatisticsData";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics.orders.history";
    static jinterfaces = " ";
    static jclinitstate = [0, "StoreFrontOrdersHistoryStatisticsData"];
    NAME = null;
    NUMBEROFORDERS = null;
    SUBTOTAL = null;
    SHIPPINGCOST = null;
    TAXES = null;
    TOTAL = null;

    function initFields_StoreFrontOrdersHistoryStatisticsData() {
        this.NAME = "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME";
        this.NUMBEROFORDERS = "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS";
        this.SUBTOTAL = "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL";
        this.SHIPPINGCOST = "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST";
        this.TAXES = "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES";
        this.TOTAL = "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL";
    }
    function staticGet_instance() {
        if (::StoreFrontOrdersHistoryStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::StoreFrontOrdersHistoryStatisticsData);
            if (!("StoreFrontOrdersHistoryStatisticsData.instance" in ::jstatic)) {
                ::jstatic["StoreFrontOrdersHistoryStatisticsData.instance"] <- null;
                ::jstatic["StoreFrontOrdersHistoryStatisticsData.instance"] <- ::StoreFrontOrdersHistoryStatisticsData().jinit_StoreFrontOrdersHistoryStatisticsData_0();
            }
        }
        return ::jstatic["StoreFrontOrdersHistoryStatisticsData.instance"];
    }
    function staticSet_instance(value) {
        if (::StoreFrontOrdersHistoryStatisticsData.jclinitstate[0] != 3) ::jclinit(::StoreFrontOrdersHistoryStatisticsData);
        ::jstatic["StoreFrontOrdersHistoryStatisticsData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StoreFrontOrdersHistoryStatisticsData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StoreFrontOrdersHistoryStatisticsData.staticGet_instance();
    }
    

    function jinit_StoreFrontOrdersHistoryStatisticsData_0() {
        if (::StoreFrontOrdersHistoryStatisticsData.jclinitstate[0] != 3) ::jclinit(::StoreFrontOrdersHistoryStatisticsData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontOrdersHistoryStatisticsData();
        return this;
    }
}


