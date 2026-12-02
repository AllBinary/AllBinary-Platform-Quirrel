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

::StoreFrontOrdersHistoryStatisticsView <- class(::JObject) {
    static jclassname = "StoreFrontOrdersHistoryStatisticsView";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics.orders.history";
    static jinterfaces = " DomNodeInterface ";
    storeFrontOrdersHistoryStatisticsInterface = null;

    function initFields_StoreFrontOrdersHistoryStatisticsView() {
        ;
    }
    

    function jinit_StoreFrontOrdersHistoryStatisticsView_1(storeFrontOrdersHistoryStatisticsInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontOrdersHistoryStatisticsView();
        this.storeFrontOrdersHistoryStatisticsInterface = storeFrontOrdersHistoryStatisticsInterface;
        return this;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.storeFrontOrdersHistoryStatisticsInterface.toHashMap_0();
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::StoreFrontOrdersHistoryStatisticsData.getInstance_0().NAME, hashMap);
        return node;
    }
}


