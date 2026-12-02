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

::ShippingAddressView <- class(::HttpStoreComponentView) {
    static jclassname = "ShippingAddressView";
    static jpackage = "views.generic.address.shipping";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    request = null;
    streetAddress = null;

    function initFields_ShippingAddressView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.streetAddress = null;
    }
    

    function jinit_ShippingAddressView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_ShippingAddressView();
        local httpTransformInfoInterface = this.getTransformInfoInterface_0();
        this.request = httpTransformInfoInterface.getPageContext_0().getRequest_0();
        return this;
    }
    

    function getRequest_0() {
        return this.request;
    }
    

    function toXmlNode_1(document) {
        try {
            local formNode = document.createElement_1(::StreetAddressData.staticGet_FORM());
            formNode.appendChild_1(this.streetAddress.toXmlNode_1(document));
            return formNode;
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
        this.addDomNodeInterface_1(::StatesView().jinit_StatesView_0());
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


