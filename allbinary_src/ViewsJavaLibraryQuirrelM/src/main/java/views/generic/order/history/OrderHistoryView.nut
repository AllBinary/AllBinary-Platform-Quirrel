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
// package views.generic.order.history

::OrderHistoryView <- class(::HttpStoreComponentView) {
    static jclassname = "OrderHistoryView";
    static jpackage = "views.generic.order.history";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    request = null;
    shipped = null;
    partiallyShipped = null;
    processing = null;
    preprocessing = null;
    cancelled = null;

    function initFields_OrderHistoryView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_OrderHistoryView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_OrderHistoryView();
        this.request = this.getPageContext_0().getRequest_0();
        this.preprocessing = this.request.getParameter_1(::OrderHistoryData.staticGet_PREPROCESSINGNAME());
        this.shipped = this.request.getParameter_1(::OrderHistoryData.staticGet_SHIPPEDNAME());
        this.partiallyShipped = this.request.getParameter_1(::OrderHistoryData.staticGet_PARTIALLYSHIPPEDNAME());
        this.processing = this.request.getParameter_1(::OrderHistoryData.staticGet_PROCESSINGNAME());
        this.cancelled = this.request.getParameter_1(::OrderHistoryData.staticGet_CANCELLEDNAME());
        return this;
    }
    

    function toXmlNode_1(document) {
        try {
            local node = document.createElement_1(::OrderData.staticGet_ORDERS());
            local orderHistoryEntity = ::OrderHistoryEntity().jinit_OrderHistoryEntity_0();
            local orderReviewVector = orderHistoryEntity.getOrders_1(this.getWeblisketSession_0().getUserName_0());
            local size = orderReviewVector.size_0();
            for (local index = 0; (index < size); index++) {
                local orderHistory = orderReviewVector.get_1(index);
                local orderHistoryNode = orderHistory.toXmlNode_1(document);
                local orderNode = document.createElement_1(orderHistory.getPaymentMethod_0());
                node.appendChild_1(orderHistory.toXmlNode_1(document));
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3("Attempt to View a users order history", this, "view");
            }
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::OrderHistoryData.staticGet_PREPROCESSINGNAME(), ::OrderHistoryData.staticGet_PREPROCESSING()));
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::OrderHistoryData.staticGet_PROCESSINGNAME(), ::OrderHistoryData.staticGet_PROCESSING()));
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::OrderHistoryData.staticGet_CANCELLEDNAME(), ::OrderHistoryData.staticGet_CANCELLED()));
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::OrderHistoryData.staticGet_PARTIALLYSHIPPEDNAME(), ::OrderHistoryData.staticGet_PARTIALLYSHIPPED()));
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::OrderHistoryData.staticGet_SHIPPEDNAME(), ::OrderHistoryData.staticGet_SHIPPED()));
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::GLOBALS2.staticGet_VIEWNAME(), ::GLOBALS2.staticGet_VIEW()));
            return node;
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


