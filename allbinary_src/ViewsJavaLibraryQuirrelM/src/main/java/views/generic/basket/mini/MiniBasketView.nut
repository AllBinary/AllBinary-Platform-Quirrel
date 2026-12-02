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
// package views.generic.basket.mini

::MiniBasketView <- class(::HttpStoreComponentView) {
    static jclassname = "MiniBasketView";
    static jpackage = "views.generic.basket.mini";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;

    function initFields_MiniBasketView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_MiniBasketView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_MiniBasketView();
        return this;
    }
    

    function toXmlNode_1(document) {
        try {
            local basketInterface = this.getWeblisketSession_0().getOrder_0().getBasket_0();
            local basketNode = document.createElement_1(::BasketData.staticGet_BASKET());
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


