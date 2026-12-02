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
// package org.allbinary.business.user.commerce.inventory.basket

::BasketReview <- class(::JObject) {
    static jclassname = "BasketReview";
    static jpackage = "org.allbinary.business.user.commerce.inventory.basket";
    static jinterfaces = " ";
    items = null;

    function initFields_BasketReview() {
        this.items = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_BasketReview_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasketReview();
        return this;
    }
    

    function isValid_0() {
        return true;
    }
    

    function addItem_1(item) {
        this.items.add_1(item);
    }
    

    function getItems_0() {
        return this.items;
    }
    

    function removeItem_1(id) {
        local itemArray = this.items.toArray_0();
        local size = itemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = itemArray[index];
            if ((::jcall(item.getId_0(), "compareTo_1", id) == 0)) {
                this.items.remove_1(item);
            }
        }
    }
    

    function adjustItem_2(id, num) {
        local itemArray = this.items.toArray_0();
        local size = itemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = itemArray[index];
            if ((::jcall(item.getId_0(), "compareTo_1", id) == 0)) {
                item.setNumber_1(num);
            }
        }
    }
    

    function getTotalWeight_0() {
        local weightFloat = 0.0;
        local itemArray = this.items.toArray_0();
        local size = itemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = itemArray[index];
            weightFloat = ::jtofloat(weightFloat + ::jcall(::jtofloat(item.getWeight_0()), "floatValue_0"));
        }
        return ::jcall(::jtofloat(weightFloat), "toString_0");
    }
    

    function getNumberOfItems_0() {
        return this.items.size_0();
    }
    

    function getIds_0() {
        local idSet = ::HashSet().jinit_HashSet_0();
        local itemArray = this.items.toArray_0();
        local size = itemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = itemArray[index];
            idSet.add_1(item.getId_0());
        }
        return idSet;
    }
    

    function getNumberOf_1(id) {
        local itemArray = this.items.toArray_0();
        local size = itemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = itemArray[index];
            if ((::jcall(item.getId_0(), "compareTo_1", id) == 0)) {
                return item.getNumber_0();
            }
        }
        return 0;
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::BasketData.staticGet_BASKET());
        local itemArray = this.items.toArray_0();
        local size = itemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = itemArray[index];
            node.appendChild_1(::ItemView().jinit_ItemView_2(item, ::BasicArrayListD().jinit_BasicArrayListD_0()).toXmlNode_1(document));
        }
        return node;
    }
}


