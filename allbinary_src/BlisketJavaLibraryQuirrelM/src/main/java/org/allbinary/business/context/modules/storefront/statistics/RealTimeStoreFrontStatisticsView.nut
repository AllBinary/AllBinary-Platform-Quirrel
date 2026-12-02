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

::RealTimeStoreFrontStatisticsView <- class(::JObject) {
    static jclassname = "RealTimeStoreFrontStatisticsView";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics";
    static jinterfaces = " DomNodeInterface ";
    storeFrontStatisticsInterface = null;
    userRole = null;

    function initFields_RealTimeStoreFrontStatisticsView() {
        ;
        ;
    }
    

    function jinit_RealTimeStoreFrontStatisticsView_2(storeFrontStatisticsInterface, userRole) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RealTimeStoreFrontStatisticsView();
        this.storeFrontStatisticsInterface = storeFrontStatisticsInterface;
        this.userRole = userRole;
        return this;
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::StoreFrontStatisticsData.getInstance_0().NAME);
        local storeFrontAdvertisementsStatisticsInterface = this.storeFrontStatisticsInterface.getAdvertisements_0();
        local storeFrontAdvertisementsStatisticsDomNodeInterface = ::StoreFrontAdvertisementsStatisticsView().jinit_StoreFrontAdvertisementsStatisticsView_1(storeFrontAdvertisementsStatisticsInterface);
        node.appendChild_1(storeFrontAdvertisementsStatisticsDomNodeInterface.toXmlNode_1(document));
        local storeFrontInventoryStatisticsInterface = this.storeFrontStatisticsInterface.getInventory_0();
        local storeFrontInventoryStatisticsDomNodeInterface = ::StoreFrontInventoryStatisticsView().jinit_StoreFrontInventoryStatisticsView_1(storeFrontInventoryStatisticsInterface);
        node.appendChild_1(storeFrontInventoryStatisticsDomNodeInterface.toXmlNode_1(document));
        local storeFrontOrdersHistoryStatisticsInterface = this.storeFrontStatisticsInterface.getOrders_0();
        local storeFrontOrdersHistoryStatisticsDomNodeInterface = ::StoreFrontOrdersHistoryStatisticsView().jinit_StoreFrontOrdersHistoryStatisticsView_1(storeFrontOrdersHistoryStatisticsInterface);
        node.appendChild_1(storeFrontOrdersHistoryStatisticsDomNodeInterface.toXmlNode_1(document));
        if ((this.userRole == ::UserRoleFactory.getInstance_0().ADMINISTRATOR)) {
            local storeFrontUsersStatisticsInterface = this.storeFrontStatisticsInterface.getUsers_0();
            local storeFrontUsersStatisticsDomNodeInterface = ::StoreFrontUsersStatisticsView().jinit_StoreFrontUsersStatisticsView_1(storeFrontUsersStatisticsInterface);
            node.appendChild_1(storeFrontUsersStatisticsDomNodeInterface.toXmlNode_1(document));
        }
        return node;
    }
}


