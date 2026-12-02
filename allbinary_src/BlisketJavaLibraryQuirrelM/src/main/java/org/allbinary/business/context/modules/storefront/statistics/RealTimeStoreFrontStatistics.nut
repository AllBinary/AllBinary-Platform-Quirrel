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
// package org.allbinary.business.context.modules.storefront.statistics

::RealTimeStoreFrontStatistics <- class(::JObject) {
    static jclassname = "RealTimeStoreFrontStatistics";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics";
    static jinterfaces = " StoreFrontStatisticsInterface ";
    storeFrontAdvertisementsStatisticsInterface = null;
    storeFrontUsersStatisticsInterface = null;
    storeFrontInventoryStatisticsInterface = null;
    storeFrontOrderHistoryStatisticsInterface = null;

    function initFields_RealTimeStoreFrontStatistics() {
        ;
        ;
        ;
        ;
    }
    

    function jinit_RealTimeStoreFrontStatistics_1(storeFrontInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RealTimeStoreFrontStatistics();
        this.storeFrontAdvertisementsStatisticsInterface = ::StoreFrontAdvertisementsStatistics().jinit_StoreFrontAdvertisementsStatistics_1(storeFrontInterface);
        this.storeFrontUsersStatisticsInterface = ::StoreFrontUsersStatistics().jinit_StoreFrontUsersStatistics_1(storeFrontInterface);
        this.storeFrontInventoryStatisticsInterface = ::StoreFrontInventoryStatistics().jinit_StoreFrontInventoryStatistics_1(storeFrontInterface);
        this.storeFrontOrderHistoryStatisticsInterface = ::StoreFrontOrdersHistoryStatistics().jinit_StoreFrontOrdersHistoryStatistics_1(storeFrontInterface);
        return this;
    }
    

    function getAdvertisements_0() {
        return this.storeFrontAdvertisementsStatisticsInterface;
    }
    

    function getUsers_0() {
        return this.storeFrontUsersStatisticsInterface;
    }
    

    function getInventory_0() {
        return this.storeFrontInventoryStatisticsInterface;
    }
    

    function getOrders_0() {
        return this.storeFrontOrderHistoryStatisticsInterface;
    }
}


