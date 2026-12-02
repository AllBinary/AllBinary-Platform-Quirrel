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
// package org.allbinary.business.context.modules.storefront.statistics.advertisements

::StoreFrontAdvertisementsStatisticsData <- class(::JObject) {
    static jclassname = "StoreFrontAdvertisementsStatisticsData";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics.advertisements";
    static jinterfaces = " ";
    NAME = null;

    function initFields_StoreFrontAdvertisementsStatisticsData() {
        this.NAME = "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME";
    }
    function staticGet_instance() {
        if (!("StoreFrontAdvertisementsStatisticsData.instance" in ::jstatic)) {
            ::jstatic["StoreFrontAdvertisementsStatisticsData.instance"] <- null;
            ::jstatic["StoreFrontAdvertisementsStatisticsData.instance"] <- ::StoreFrontAdvertisementsStatisticsData().jinit_StoreFrontAdvertisementsStatisticsData_0();
        }
        return ::jstatic["StoreFrontAdvertisementsStatisticsData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["StoreFrontAdvertisementsStatisticsData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::StoreFrontAdvertisementsStatisticsData.staticGet_instance();
    }
    

    function jinit_StoreFrontAdvertisementsStatisticsData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontAdvertisementsStatisticsData();
        return this;
    }
}


