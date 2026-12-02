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
// package views.generic.order

::OrderView <- class(::HttpStoreComponentView) {
    static jclassname = "OrderView";
    static jpackage = "views.generic.order";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    request = null;
    order = null;
    orderHistory = null;
    basketReview = null;

    function initFields_OrderView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.order = null;
        this.orderHistory = null;
        this.basketReview = null;
    }
    

    function jinit_OrderView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_OrderView();
        this.request = this.getPageContext_0().getRequest_0();
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        local id = this.request.getParameter_1(::OrderData.staticGet_ID());
        if ((id == null)) {
            id = this.getWeblisketSession_0().getOrder_0().getId_0();
        }
        this.order = ::Order().jinit_Order_1(::Basket().jinit_Basket_0());
        this.order.setId_1(id);
    }
    

    function toXmlNode_1(document) {
        try {
            local orderHistoryNode = this.orderHistory.toXmlNode_1(document);
            local node = document.createElement_1(this.orderHistory.getPaymentMethod_0());
            orderHistoryNode.appendChild_1(this.basketReview.toXmlNode_1(document));
            node.appendChild_1(orderHistoryNode);
            return node;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            return null;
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


