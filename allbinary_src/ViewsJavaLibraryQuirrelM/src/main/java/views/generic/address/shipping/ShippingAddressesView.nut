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
// package views.generic.address.shipping

::ShippingAddressesView <- class(::HttpStoreComponentView) {
    static jclassname = "ShippingAddressesView";
    static jpackage = "views.generic.address.shipping";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    request = null;
    streetAddressList = null;

    function initFields_ShippingAddressesView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.streetAddressList = null;
    }
    

    function jinit_ShippingAddressesView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_ShippingAddressesView();
        local httpTransformInfoInterface = this.getTransformInfoInterface_0();
        this.request = httpTransformInfoInterface.getPageContext_0().getRequest_0();
        return this;
    }
    

    function getRequest_0() {
        return this.request;
    }
    

    function toXmlNode_1(document) {
        try {
            local billingAddressesNode = document.createElement_1(::ShippingAddressData.staticGet_MULTIPLE());
            local size = this.streetAddressList.size_0();
            for (local index = 0; (index < size); index++) {
                local streetAddress = this.streetAddressList.get_1(index);
                billingAddressesNode.appendChild_1(streetAddress.toXmlNode_1(document));
            }
            billingAddressesNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::StreetAddressData.staticGet_NUMBEROFADDRESSES(), ::jcall(this.streetAddressList.size_0(), "toString_0")));
            return billingAddressesNode;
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


