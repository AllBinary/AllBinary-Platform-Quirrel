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

::StoreFrontAdvertisementsStatisticsView <- class(::JObject) {
    static jclassname = "StoreFrontAdvertisementsStatisticsView";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics.advertisements";
    static jinterfaces = " DomNodeInterface ";
    storeFrontAdvertisementsStatisticsInterface = null;

    function initFields_StoreFrontAdvertisementsStatisticsView() {
        ;
    }
    

    function jinit_StoreFrontAdvertisementsStatisticsView_1(storeFrontAdvertisementsStatisticsInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontAdvertisementsStatisticsView();
        this.storeFrontAdvertisementsStatisticsInterface = storeFrontAdvertisementsStatisticsInterface;
        return this;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.storeFrontAdvertisementsStatisticsInterface.toHashMap_0();
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::StoreFrontAdvertisementsStatisticsData.getInstance_0().NAME, hashMap);
        return node;
    }
}


