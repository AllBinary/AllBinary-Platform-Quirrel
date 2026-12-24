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
// package org.allbinary.business.context.modules.storefront.statistics.orders

::StoreFrontOrdersStatisticsData <- class(::JObject) {
    static jclassname = "StoreFrontOrdersStatisticsData";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics.orders";
    static jinterfaces = " ";
    static jclinitstate = [0, "StoreFrontOrdersStatisticsData"];
    NAME = null;

    function initFields_StoreFrontOrdersStatisticsData() {
        this.NAME = "STOREFRONT_ORDERS_STATISTICS_NAME";
    }
    function staticGet_instance() {
        if (::StoreFrontOrdersStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::StoreFrontOrdersStatisticsData);
            if (!("StoreFrontOrdersStatisticsData.instance" in ::jstatic)) {
                ::jstatic["StoreFrontOrdersStatisticsData.instance"] <- null;
                ::jstatic["StoreFrontOrdersStatisticsData.instance"] <- ::StoreFrontOrdersStatisticsData().jinit_StoreFrontOrdersStatisticsData_0();
            }
        }
        return ::jstatic["StoreFrontOrdersStatisticsData.instance"];
    }
    function staticSet_instance(value) {
        if (::StoreFrontOrdersStatisticsData.jclinitstate[0] != 3) ::jclinit(::StoreFrontOrdersStatisticsData);
        ::jstatic["StoreFrontOrdersStatisticsData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StoreFrontOrdersStatisticsData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StoreFrontOrdersStatisticsData.staticGet_instance();
    }
    

    function jinit_StoreFrontOrdersStatisticsData_0() {
        if (::StoreFrontOrdersStatisticsData.jclinitstate[0] != 3) ::jclinit(::StoreFrontOrdersStatisticsData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontOrdersStatisticsData();
        return this;
    }
}


