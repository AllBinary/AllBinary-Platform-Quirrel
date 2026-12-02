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
// package org.allbinary.business.user.commerce.inventory.item

::Item <- class(::BasicItem) {
    static jclassname = "Item";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item";
    static jinterfaces = " OrderItemInterface ";
    group = null;
    tax = null;
    shippingType = null;
    shippingCost = null;
    shippedDate = null;
    shippingAddress = null;
    special = null;

    function initFields_Item() {
        ;
        ;
        ;
        ;
        this.shippedDate = null;
        ;
        this.special = null;
    }
    

    function jinit_Item_1(itemHashMap) {
        ::BasicItem.jinit_BasicItem_1.call(this, itemHashMap);
        this.initFields_Item();
        this.setData_1(itemHashMap);
        return this;
    }
    

    function jinit_Item_0() {
        ::BasicItem.jinit_BasicItem_0.call(this);
        this.initFields_Item();
        local EMPTY = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.group = EMPTY;
        this.tax = EMPTY;
        this.shippingType = EMPTY;
        this.shippingCost = EMPTY;
        this.shippingAddress = ::StreetAddress().jinit_StreetAddress_0();
        return this;
    }
    

    function setData_1(itemHashMap) {
        this.group = itemHashMap.get_1(::ShippingMethodData.staticGet_GROUP());
        this.tax = itemHashMap.get_1(::OrderHistoryData.staticGet_TAX());
        this.shippingType = itemHashMap.get_1(::ShippingMethodData.staticGet_NAME());
        this.shippingCost = itemHashMap.get_1(::ShippingMethodData.staticGet_COST());
        this.shippedDate = itemHashMap.get_1(::OrderHistoryData.staticGet_SHIPPEDDATE());
        itemHashMap.put_2(::StreetAddressData.staticGet_NAME(), itemHashMap.get_1(::ShippingAddressData.staticGet_NAME()));
        itemHashMap.put_2(::StreetAddressData.staticGet_STREET(), itemHashMap.get_1(::ShippingAddressData.staticGet_STREET()));
        itemHashMap.put_2(::StreetAddressData.staticGet_CITY(), itemHashMap.get_1(::ShippingAddressData.staticGet_CITY()));
        itemHashMap.put_2(::StreetAddressData.staticGet_STATE(), itemHashMap.get_1(::ShippingAddressData.staticGet_STATE()));
        itemHashMap.put_2(::StreetAddressData.staticGet_CODE(), itemHashMap.get_1(::ShippingAddressData.staticGet_CODE()));
        itemHashMap.put_2(::StreetAddressData.staticGet_COUNTRY(), itemHashMap.get_1(::ShippingAddressData.staticGet_COUNTRY()));
        this.shippingAddress = ::StreetAddress().jinit_StreetAddress_1(itemHashMap);
    }
    

    function setGroup_1(value) {
        this.group = value;
    }
    

    function setTax_1(value) {
        this.tax = value;
    }
    

    function setShippingType_1(value) {
        this.shippingType = value;
    }
    

    function setShippingCost_1(value) {
        this.shippingCost = value;
    }
    

    function setShippingAddress_1(value) {
        this.shippingAddress = value;
    }
    

    function setSpecial_1(value) {
        this.special = value;
    }
    

    function getGroup_0() {
        return this.group;
    }
    

    function getTax_0() {
        return this.tax;
    }
    

    function getShippingType_0() {
        return this.shippingType;
    }
    

    function getShippingCost_0() {
        return this.shippingCost;
    }
    

    function getShippingAddress_0() {
        return this.shippingAddress;
    }
    

    function getSpecial_0() {
        return this.special;
    }
    

    function toHashMap_0() {
        local hashMap = ::BasicItem.toHashMap_0.call(this);
        hashMap.put_2(::ShippingMethodData.staticGet_GROUP(), this.group);
        hashMap.put_2(::OrderHistoryData.staticGet_TAX(), this.tax);
        hashMap.put_2(::ShippingMethodData.staticGet_NAME(), this.shippingType);
        hashMap.put_2(::ShippingMethodData.staticGet_COST(), this.shippingCost);
        hashMap.put_2(::OrderHistoryData.staticGet_SHIPPEDDATE(), this.shippedDate);
        hashMap.put_2(::EntryData.getInstance_0().SPECIAL, this.special);
        return hashMap;
    }
}


