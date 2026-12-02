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

::StoreFrontAdvertisementsStatistics <- class(::JObject) {
    static jclassname = "StoreFrontAdvertisementsStatistics";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics.advertisements";
    static jinterfaces = " StoreFrontAdvertisementsStatisticsInterface ";

    function initFields_StoreFrontAdvertisementsStatistics() {
    }
    

    function jinit_StoreFrontAdvertisementsStatistics_1(storeFrontInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontAdvertisementsStatistics();
        return this;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        return hashMap;
    }
    

    function toVector_0() {
        return null;
    }
    

    function getKey_0() {
        return null;
    }
}


