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

::Basket <- class(::JObject) {
    static jclassname = "Basket";
    static jpackage = "org.allbinary.business.user.commerce.inventory.basket";
    static jinterfaces = " BasketInterface Serializable ";
    items = null;

    function initFields_Basket() {
        this.items = ::StdUtil.getInstance_0().createHashMap_0();
    }
    

    function jinit_Basket_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Basket();
        return this;
    }
    

    function addItem_2(id, num) {
        if (this.items.containsKey_1(id)) {
            local oldNumStr = ::jnewstring(this.items.get_1(id));
            local oldNumInt = ::Integer.valueOf_1(oldNumStr);
            local numInt = ::Integer.valueOf_1(num);
            local newNumInt = ::jint(::jcall(oldNumInt, "intValue_0") + ::jcall(numInt, "intValue_0"));
            this.items.put_2(id, ::jcall(newNumInt, "toString_0"));
        } else {
            this.items.put_2(id, num);
        }
    }
    

    function removeItem_1(id) {
        this.items.remove_1(id);
    }
    

    function adjustItem_2(id, num) {
        if ((::jcall(::Integer.valueOf_1(num), "intValue_0") > 0)) {
            this.items.put_2(id, num);
        } else {
            this.items.remove_1(id);
        }
    }
    

    function getTotalWeight_0() {
        local itemsAndNumberInBasket = this.getItems_0();
        local totalWeight = ::Money().jinit_Money_0();
        if ((itemsAndNumberInBasket.size_0() > 0)) {
            local items = itemsAndNumberInBasket.keySet_0();
            local product = null;
            local weightFloat = null;
            local itemArray = items.toArray_0();
            local size = itemArray.len();
            for (local index = 0; (index < size); index++) {
                product = ::jnewstring(itemArray[index]);
                weightFloat = ::jtofloat(::InventoryEntity().jinit_InventoryEntity_0().getWeight_1(product));
                weightFloat = ::jtofloat(::jtofloat(::jcall(this.getNumberOf_1(product), "floatValue_0") * ::jcall(weightFloat, "floatValue_0")));
                totalWeight.add_1(::jcall(weightFloat, "toString_0"));
            }
        }
        return ::jcall(totalWeight, "toString_0");
    }
    

    function getNumberOfItems_0() {
        return this.items.size_0();
    }
    

    function getIds_0() {
        local set = this.items.keySet_0();
        return set;
    }
    

    function getItems_0() {
        return this.items;
    }
    

    function getNumberOf_1(product) {
        local numStr = this.items.get_1(product);
        return ::Integer.valueOf_1(numStr);
    }
    

    function getSubTotal_0() {
        local itemsAndNumberInBasket = this.getItems_0();
        local subTotal = ::Money().jinit_Money_0();
        if ((itemsAndNumberInBasket.size_0() > 0)) {
            local items = itemsAndNumberInBasket.keySet_0();
            local inventoryEntityFactory = ::InventoryEntityFactory.getInstance_0();
            local inventoryEntity = inventoryEntityFactory.getInventoryEntityInstance_0();
            local itemArray = items.toArray_0();
            local size = itemArray.len();
            for (local index = 0; (index < size); index++) {
                local product = ::jnewstring(itemArray[index]);
                local itemInterface = inventoryEntity.getItem_1(product);
                local productTotal = itemInterface.getPrice_0();
                productTotal.multiply_1(::jcall(this.getNumberOf_1(product), "intValue_0"));
                subTotal.add_1(::jcall(productTotal, "toString_0"));
            }
        }
        return subTotal;
    }
}


