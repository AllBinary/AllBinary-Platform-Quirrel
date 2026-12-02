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

::StoreFrontInventoryStatistics <- class(::JObject) {
    static jclassname = "StoreFrontInventoryStatistics";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics.inventory";
    static jinterfaces = " StoreFrontInventoryStatisticsInterface ";
    totalNumberOfItems = 0;
    totalInventorySaleValueMoney = null;

    function initFields_StoreFrontInventoryStatistics() {
        this.totalNumberOfItems = 0;
        ;
    }
    

    function jinit_StoreFrontInventoryStatistics_1(storeFrontInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontInventoryStatistics();
        this.totalInventorySaleValueMoney = ::Money().jinit_Money_0();
        local inventoryEntityInterface = ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0();
        local itemVector = inventoryEntityInterface.getItems_1(storeFrontInterface);
        local size = itemVector.size_0();
        for (local index = 0; (index < size); index++) {
            local itemInterface = itemVector.get_1(index);
            local numberInStock = ::jcall(::Integer.valueOf_1(itemInterface.getNumber_0()), "intValue_0");
            this.totalNumberOfItems = (this.totalNumberOfItems + numberInStock);
            local itemPriceMoney = itemInterface.getPrice_0();
            itemPriceMoney.multiply_1(numberInStock);
            this.totalInventorySaleValueMoney.add_1(::jcall(itemPriceMoney, "toString_0"));
        }
        return this;
    }
    

    function getNumber_0() {
        return this.totalNumberOfItems;
    }
    

    function getTotal_0() {
        return this.totalInventorySaleValueMoney;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::StoreFrontInventoryStatisticsData.getInstance_0().NUMBEROFITEMS, ::jcall(this.getNumber_0(), "toString_0"));
        hashMap.put_2(::StoreFrontInventoryStatisticsData.getInstance_0().TOTALVALUE, ::jcall(this.getTotal_0(), "toString_0"));
        return hashMap;
    }
    

    function toVector_0() {
        return null;
    }
    

    function getKey_0() {
        return null;
    }
}


