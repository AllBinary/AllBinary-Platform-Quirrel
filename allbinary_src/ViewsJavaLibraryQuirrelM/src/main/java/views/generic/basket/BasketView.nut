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
// package views.generic.basket

::BasketView <- class(::HttpStoreComponentView) {
    static jclassname = "BasketView";
    static jpackage = "views.generic.basket";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    request = null;

    function initFields_BasketView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_BasketView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_BasketView();
        this.request = this.getPageContext_0().getRequest_0();
        return this;
    }
    

    function toXmlNode_1(document) {
        try {
            local inventoryEntity = ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0();
            local basketInterface = this.getWeblisketSession_0().getOrder_0().getBasket_0();
            local basketNode = document.createElement_1(::BasketData.staticGet_BASKET());
            local itemsAndNumberInBasket = basketInterface.getItems_0();
            local numberOfResults = 1;
            local items = itemsAndNumberInBasket.keySet_0();
            local productArray = items.toArray_0();
            local size = productArray.len();
            for (local index = 0; (index < size); index++) {
                local product = ::jnewstring(productArray[index]);
                local itemInterface = inventoryEntity.getItem_1(product);
                if ((itemInterface != null)) {
                    local basicItemView = ::BasicItemView().jinit_BasicItemView_2(itemInterface, ::BasicArrayListD().jinit_BasicArrayListD_0());
                    local node = basicItemView.toXmlNode_1(document);
                    local numberInBasket = ::jcall(basketInterface.getNumberOf_1(product), "toString_0");
                    node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::BasketData.staticGet_ITEMTOTALINBASKET(), numberInBasket));
                    local itemPrice = itemInterface.getPrice_0();
                    local itemTotal = ::Money().jinit_Money_1(itemPrice);
                    itemTotal.multiply_1(::jcall(basketInterface.getNumberOf_1(product), "intValue_0"));
                    node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::BasketData.staticGet_ITEMTOTAL(), ::jcall(itemTotal, "toString_0")));
                    basketNode.appendChild_1(node);
                } else {
                    this.logUtil.putF_3(("Product Failed: " + product), this, "toXmlNode");
                }
                numberOfResults += (numberOfResults != 2147483647 ? 1 : -4294967295);
            }
            local totalNumberNode = document.createElement_1(::SearchData.staticGet_TOTAL_NUMBER_ITEMS());
            local totalNumberTextNode = document.createTextNode_1(::jcall(basketInterface.getNumberOfItems_0(), "toString_0"));
            totalNumberNode.appendChild_1(totalNumberTextNode);
            local totalWeightNode = document.createElement_1(::BasketData.staticGet_TOTALWEIGHT());
            local totalWeightTextNode = document.createTextNode_1(::jcall(basketInterface.getTotalWeight_0(), "toString_0"));
            totalWeightNode.appendChild_1(totalWeightTextNode);
            local subTotalNode = document.createElement_1(::BasketData.staticGet_SUBTOTAL());
            local subTotalTextNode = document.createTextNode_1(::jcall(basketInterface.getSubTotal_0(), "toString_0"));
            subTotalNode.appendChild_1(subTotalTextNode);
            basketNode.appendChild_1(totalNumberNode);
            basketNode.appendChild_1(totalWeightNode);
            basketNode.appendChild_1(subTotalNode);
            return basketNode;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this);
    }
    

    function view_0() {
        try {
            this.addDomNodeInterfaces_0();
            return ::HttpStoreComponentView.view_0.call(this);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
}


