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
// package org.allbinary.business.user.commerce.shipping.modules

::BasicWeightShippingModuleView <- class(::BasicWeightShippingModule) {
    static jclassname = "BasicWeightShippingModuleView";
    static jpackage = "org.allbinary.business.user.commerce.shipping.modules";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;

    function initFields_BasicWeightShippingModuleView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_BasicWeightShippingModuleView_0() {
        ::BasicWeightShippingModule.jinit_BasicWeightShippingModule_0.call(this);
        this.initFields_BasicWeightShippingModuleView();
        return this;
    }
    

    function isValid_0() {
        return null;
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function validationInfo_0() {
        return null;
    }
    

    function toXmlNode_1(document) {
        try {
            local shippingMethodNode = document.createElement_1(::ShippingMethodData.staticGet_NAME());
            shippingMethodNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::ShippingMethodData.staticGet_NAME(), this.getName_0()));
            shippingMethodNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::ShippingMethodData.staticGet_DESCRIPTION(), this.getDescription_0()));
            return shippingMethodNode;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "toXmlNode", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toXmlDoc_0() {
        try {
            local document = ::DomDocumentHelper.create_0();
            return document;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "toXmlDoc", e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function view_0() {
        try {
            return this.commonStrings.NOT_IMPLEMENTED;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view", e);
            }
            return null;
            } else {
                throw jcaught2;
            }
        }
    }
}


