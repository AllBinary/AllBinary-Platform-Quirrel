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
    static jclinitstate = [0, "StoreFrontInventoryStatisticsData"];
    NAME = null;
    NUMBEROFITEMS = null;
    TOTALVALUE = null;

    function initFields_StoreFrontInventoryStatisticsData() {
        this.NAME = "STOREFRONT_INVENTORY_STATISTICS_NAME";
        this.NUMBEROFITEMS = "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS";
        this.TOTALVALUE = "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE";
    }
    function staticGet_instance() {
        if (::StoreFrontInventoryStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::StoreFrontInventoryStatisticsData);
            if (!("StoreFrontInventoryStatisticsData.instance" in ::jstatic)) {
                ::jstatic["StoreFrontInventoryStatisticsData.instance"] <- null;
                ::jstatic["StoreFrontInventoryStatisticsData.instance"] <- ::StoreFrontInventoryStatisticsData().jinit_StoreFrontInventoryStatisticsData_0();
            }
        }
        return ::jstatic["StoreFrontInventoryStatisticsData.instance"];
    }
    function staticSet_instance(value) {
        if (::StoreFrontInventoryStatisticsData.jclinitstate[0] != 3) ::jclinit(::StoreFrontInventoryStatisticsData);
        ::jstatic["StoreFrontInventoryStatisticsData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StoreFrontInventoryStatisticsData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StoreFrontInventoryStatisticsData.staticGet_instance();
    }
    

    function jinit_StoreFrontInventoryStatisticsData_0() {
        if (::StoreFrontInventoryStatisticsData.jclinitstate[0] != 3) ::jclinit(::StoreFrontInventoryStatisticsData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontInventoryStatisticsData();
        return this;
    }
}


