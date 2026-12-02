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
// package org.allbinary.business.context.modules.storefront.statistics.inventory

::StoreFrontInventoryStatisticsData <- class(::JObject) {
    static jclassname = "StoreFrontInventoryStatisticsData";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics.inventory";
    static jinterfaces = " ";
    NAME = null;
    NUMBEROFITEMS = null;
    TOTALVALUE = null;

    function initFields_StoreFrontInventoryStatisticsData() {
        this.NAME = "STOREFRONT_INVENTORY_STATISTICS_NAME";
        this.NUMBEROFITEMS = "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS";
        this.TOTALVALUE = "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE";
    }
    function staticGet_instance() {
        if (!("StoreFrontInventoryStatisticsData.instance" in ::jstatic)) {
            ::jstatic["StoreFrontInventoryStatisticsData.instance"] <- null;
            ::jstatic["StoreFrontInventoryStatisticsData.instance"] <- ::StoreFrontInventoryStatisticsData().jinit_StoreFrontInventoryStatisticsData_0();
        }
        return ::jstatic["StoreFrontInventoryStatisticsData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["StoreFrontInventoryStatisticsData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::StoreFrontInventoryStatisticsData.staticGet_instance();
    }
    

    function jinit_StoreFrontInventoryStatisticsData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontInventoryStatisticsData();
        return this;
    }
}


