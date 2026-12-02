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
// package org.allbinary.business.context.modules.storefront.statistics.users

::StoreFrontUsersStatisticsView <- class(::JObject) {
    static jclassname = "StoreFrontUsersStatisticsView";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics.users";
    static jinterfaces = " DomNodeInterface ";
    storeFrontUsersStatisticsInterface = null;

    function initFields_StoreFrontUsersStatisticsView() {
        ;
    }
    

    function jinit_StoreFrontUsersStatisticsView_1(storeFrontUsersStatisticsInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontUsersStatisticsView();
        this.storeFrontUsersStatisticsInterface = storeFrontUsersStatisticsInterface;
        return this;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.storeFrontUsersStatisticsInterface.toHashMap_0();
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::StoreFrontUsersStatisticsData.getInstance_0().NAME, hashMap);
        return node;
    }
}


