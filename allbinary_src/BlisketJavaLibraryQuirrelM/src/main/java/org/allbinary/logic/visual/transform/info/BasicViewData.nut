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
// package org.allbinary.logic.visual.transform.info

::BasicViewData <- class(::JObject) {
    static jclassname = "BasicViewData";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicViewData"];
    GENERICDIR = null;
    USERDIR = null;
    ADDRESSDIR = null;
    BILLINGADDRESSDIR = null;
    SHIPPINGADDRESSDIR = null;
    COMMERCEDIR = null;
    INVENTORYDIR = null;
    BASKETDIR = null;
    ITEMDIR = null;
    MONEYDIR = null;
    SHIPPINGDIR = null;
    ORDERDIR = null;
    ORDEREMAILDIR = null;
    ORDERHISTORYDIR = null;
    ORDERREVIEWDIR = null;
    PAYMENTDIR = null;
    GENERATIONDIR = null;
    PRODUCTSDIR = null;
    IGNOREXMLXSL = null;
    REVIEWORDERVIEWXSL = null;
    ORDERVIEWXSL = null;
    INVENTORYXSL = null;
    BASKETXSL = null;
    CHECKOUTBASKETXSL = null;
    MINIBASKETXSL = null;
    BILLINGADDRESSCHANGEFORMXSL = null;
    BILLINGADDRESSINPUTFORMXSL = null;
    BILLINGADDRESSVIEWXSL = null;
    SHIPPINGADDRESSCHANGEFORMXSL = null;
    SHIPPINGADDRESSINPUTFORMXSL = null;
    SHIPPINGADDRESSVIEWXSL = null;
    NEWTAXADDRESSXSL = null;
    EDITTAXADDRESSXSL = null;
    SHIPPINGMETHODSXSL = null;
    ORDERCUSTOMEREMAILVIEWXSL = null;
    ORDERMANAGEREMAILVIEWXSL = null;
    EDITCUSTOMERXSL = null;
    ORDERHISTORYXSL = null;
    PAYMENTVIEWXSL = null;
    SUMMARYXSL = null;
    PAYMENTGATEWAYOPTIONSXSL = null;
    MAKEPAYMENTVIEWXSL = null;

    function initFields_BasicViewData() {
        this.GENERICDIR = "generic/";
        this.USERDIR = (this.GENERICDIR + "user/");
        this.ADDRESSDIR = (this.USERDIR + "address/");
        this.BILLINGADDRESSDIR = (this.ADDRESSDIR + "billing/");
        this.SHIPPINGADDRESSDIR = (this.ADDRESSDIR + "shipping/");
        this.COMMERCEDIR = (this.USERDIR + "commerce/");
        this.INVENTORYDIR = (this.COMMERCEDIR + "inventory/");
        this.BASKETDIR = (this.INVENTORYDIR + "basket/");
        this.ITEMDIR = (this.INVENTORYDIR + "item/");
        this.MONEYDIR = (this.COMMERCEDIR + "money/");
        this.SHIPPINGDIR = (this.COMMERCEDIR + "shipping/");
        this.ORDERDIR = (this.INVENTORYDIR + "order/");
        this.ORDEREMAILDIR = (this.ORDERDIR + "email/");
        this.ORDERHISTORYDIR = (this.ORDERDIR + "history/");
        this.ORDERREVIEWDIR = (this.ORDERDIR + "review/");
        this.PAYMENTDIR = (this.MONEYDIR + "payment/");
        this.GENERATIONDIR = (this.GENERICDIR + "generation/");
        this.PRODUCTSDIR = (this.GENERICDIR + "products/");
        this.IGNOREXMLXSL = (this.GENERICDIR + "ignoreXmlView.xsl");
        this.REVIEWORDERVIEWXSL = (this.ORDERREVIEWDIR + "reviewOrderView.xsl");
        this.ORDERVIEWXSL = this.REVIEWORDERVIEWXSL;
        this.INVENTORYXSL = (this.INVENTORYDIR + "inventory.xsl");
        this.BASKETXSL = (this.BASKETDIR + "basket.xsl");
        this.CHECKOUTBASKETXSL = (this.BASKETDIR + "staticBasket.xsl");
        this.MINIBASKETXSL = (this.BASKETDIR + "miniBasket.xsl");
        this.BILLINGADDRESSCHANGEFORMXSL = (this.BILLINGADDRESSDIR + "billingAddressChangeForm.xsl");
        this.BILLINGADDRESSINPUTFORMXSL = (this.BILLINGADDRESSDIR + "billingAddressInputForm.xsl");
        this.BILLINGADDRESSVIEWXSL = (this.BILLINGADDRESSDIR + "billingAddressView.xsl");
        this.SHIPPINGADDRESSCHANGEFORMXSL = (this.SHIPPINGADDRESSDIR + "shippingAddressChangeForm.xsl");
        this.SHIPPINGADDRESSINPUTFORMXSL = (this.SHIPPINGADDRESSDIR + "shippingAddressInputForm.xsl");
        this.SHIPPINGADDRESSVIEWXSL = (this.SHIPPINGADDRESSDIR + "shippingAddressView.xsl");
        this.NEWTAXADDRESSXSL = (this.SHIPPINGADDRESSDIR + "newTaxAddressView.xsl");
        this.EDITTAXADDRESSXSL = (this.SHIPPINGADDRESSDIR + "editTaxAddressView.xsl");
        this.SHIPPINGMETHODSXSL = (this.SHIPPINGDIR + "shippingMethods.xsl");
        this.ORDERCUSTOMEREMAILVIEWXSL = (this.ORDEREMAILDIR + "orderCustomerEmailView.xsl");
        this.ORDERMANAGEREMAILVIEWXSL = (this.ORDEREMAILDIR + "orderManagerEmailView.xsl");
        this.EDITCUSTOMERXSL = (this.USERDIR + "editCustomerInputForm.xsl");
        this.ORDERHISTORYXSL = (this.ORDERHISTORYDIR + "orderHistory.xsl");
        this.PAYMENTVIEWXSL = (this.PAYMENTDIR + "paymentView.xsl");
        this.SUMMARYXSL = (this.ITEMDIR + "summary/summary.xsl");
        this.PAYMENTGATEWAYOPTIONSXSL = (this.PAYMENTDIR + "paymentGatewayOptions.xsl");
        this.MAKEPAYMENTVIEWXSL = ((this.PAYMENTDIR + "invoice/") + "makePayment.xsl");
    }
    function staticGet_instance() {
        if (::BasicViewData.jclinitstate[0] != 3) {
            ::jclinit(::BasicViewData);
            if (!("BasicViewData.instance" in ::jstatic)) {
                ::jstatic["BasicViewData.instance"] <- null;
                ::jstatic["BasicViewData.instance"] <- ::BasicViewData().jinit_BasicViewData_0();
            }
        }
        return ::jstatic["BasicViewData.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicViewData.jclinitstate[0] != 3) ::jclinit(::BasicViewData);
        ::jstatic["BasicViewData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicViewData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicViewData.staticGet_instance();
    }
    

    function jinit_BasicViewData_0() {
        if (::BasicViewData.jclinitstate[0] != 3) ::jclinit(::BasicViewData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicViewData();
        return this;
    }
}


