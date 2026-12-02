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

::ItemView <- class(::JObject) {
    static jclassname = "ItemView";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item";
    static jinterfaces = " ";
    itemInterface = null;
    vector = null;

    function initFields_ItemView() {
        ;
        ;
    }
    

    function jinit_ItemView_2(itemInterface, vector) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ItemView();
        this.itemInterface = itemInterface;
        this.vector = vector;
        return this;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.itemInterface.toHashMap_0();
        local keySet = hashMap.keySet_0();
        local node = document.createElement_1(::ItemData.staticGet_ITEM());
        local basicItemView = ::BasicItemView().jinit_BasicItemView_2(this.itemInterface, this.vector);
        node.appendChild_1(basicItemView.toXmlNode_1(document));
        local stringUtil = ::StringUtil.getInstance_0();
        local nameArray = keySet.toArray_0();
        local size = nameArray.len();
        for (local index = 0; (index < size); index++) {
            local name = nameArray[index];
            local value = hashMap.get_1(name);
            value = stringUtil.getNonNull_1(value);
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, name, value));
        }
        local shippingAddressNode = document.createElement_1(::StreetAddressData.staticGet_NAME());
        shippingAddressNode.appendChild_1(this.itemInterface.getShippingAddress_0().toXmlNode_1(document));
        return node;
    }
}


