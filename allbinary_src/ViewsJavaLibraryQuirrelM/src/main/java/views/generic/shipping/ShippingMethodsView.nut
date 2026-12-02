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
// package views.generic.shipping

::ShippingMethodsView <- class(::HttpStoreComponentView) {
    static jclassname = "ShippingMethodsView";
    static jpackage = "views.generic.shipping";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    shippingMethods = null;
    storeFrontInterface = null;

    function initFields_ShippingMethodsView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
    }
    

    function jinit_ShippingMethodsView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_ShippingMethodsView();
        this.storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getTransformInfoInterface_0().getStoreName_0());
        this.shippingMethods = ::ShippingMethods().jinit_ShippingMethods_2(this.abeClientInformation, this.storeFrontInterface);
        return this;
    }
    

    function toXmlNode_1(document) {
        try {
            local shippingMethodsNode = document.createElement_1(::ShippingMethodsData.staticGet_SHIPPINGMETHODSORDERSUMMARIES());
            local order = this.getWeblisketSession_0().getOrder_0();
            local basket = this.getWeblisketSession_0().getOrder_0().getBasket_0();
            local shippingAddressesEntityInterface = ::ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.getWeblisketSession_0().getUserName_0());
            local streetAddress = shippingAddressesEntityInterface.getDefault_0();
            local shippingVector = this.shippingMethods.get_0();
            local size = shippingVector.size_0();
            for (local index = 0; (index < size); index++) {
                local shippingMethodNode = document.createElement_1(::ShippingMethodsData.staticGet_SHIPPINGMETHODORDERSUMMARY());
                local shipping = shippingVector.get_1(index);
                local shippingView = shipping;
                shippingMethodNode.appendChild_1(shippingView.toXmlNode_1(document));
                local shippingCost = shipping.getCost_1(order);
                local subTotal = basket.getSubTotal_0();
                local taxRate = ::TaxFactory.getInstance_0().getInstance_2(this.abeClientInformation, this.storeFrontInterface).getTaxRate_2(streetAddress, this.storeFrontInterface);
                local tax = ::Money().jinit_Money_0();
                local total = ::Money().jinit_Money_0();
                total.add_1(::jcall(shippingCost, "toString_0"));
                total.add_1(::jcall(subTotal, "toString_0"));
                tax.add_1(::jcall(total, "toString_0"));
                tax.multiply_1(taxRate);
                total.add_1(::jcall(tax, "toString_0"));
                shippingMethodNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::ShippingMethodsData.staticGet_SHIPPINGCOST(), ::jcall(shippingCost, "toString_0")));
                shippingMethodNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::ShippingMethodsData.staticGet_TAXRATE(), ::jcall(taxRate, "toString_0")));
                shippingMethodNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::ShippingMethodsData.staticGet_SUBTOTAL(), ::jcall(subTotal, "toString_0")));
                shippingMethodNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::ShippingMethodsData.staticGet_TAX(), ::jcall(tax, "toString_0")));
                shippingMethodNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::ShippingMethodsData.staticGet_TOTAL(), ::jcall(total, "toString_0")));
                shippingMethodNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::EntryData.getInstance_0().DEFAULT, ::jcall(this.shippingMethods.getDefault_0(), "getName_0")));
                shippingMethodsNode.appendChild_1(shippingMethodNode);
            }
            return shippingMethodsNode;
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
            local error_ = "Failed to view ShippingMethods";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
}


