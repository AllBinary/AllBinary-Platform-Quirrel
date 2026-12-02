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

::BasicItemView <- class(::JObject) {
    static jclassname = "BasicItemView";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    commonStrings = null;
    basicItemData = null;
    itemInterface = null;
    vector = null;

    function initFields_BasicItemView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        ;
        ;
    }
    

    function jinit_BasicItemView_2(itemInterface, vector) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicItemView();
        this.itemInterface = itemInterface;
        this.vector = vector;
        return this;
    }
    

    function toXmlNode_1(document) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.START, this, "toXmlNode");
        }
        local hashMap = this.itemInterface.toHashMap_0();
        local EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        hashMap.put_2(this.basicItemData.IMAGE, EMPTY_STRING);
        local stringUtil = ::StringUtil.getInstance_0();
        local keySet = hashMap.keySet_0();
        local node = document.createElement_1(this.basicItemData.ITEM);
        local nameArray = keySet.toArray_0();
        local size2 = nameArray.len();
        for (local index = 0; (index < size2); index++) {
            local name = nameArray[index];
            local value = hashMap.get_1(name);
            value = stringUtil.getNonNull_1(value);
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, name, value));
        }
        local totalNode = ::ModDomHelper.createNameValueNodes_3(document, this.basicItemData.TOTAL, ::jcall(this.itemInterface.getTotal_0(), "toString_0"));
        node.appendChild_1(totalNode);
        local size = this.vector.size_0();
        for (local index = 0; (index < size); index++) {
            local domNodeInterface = this.vector.get_1(index);
            local customNode = domNodeInterface.toXmlNode_1(document);
            node.appendChild_1(customNode);
        }
        return node;
    }
    

    function toXmlDoc_0() {
        return null;
    }
    

    function view_0() {
        return null;
    }
}


