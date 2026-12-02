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
// package views.business.context.modules.storefront.customizer.bodies.generic

::GenericBodyCustomizerView <- class(::HttpStoreComponentView) {
    static jclassname = "GenericBodyCustomizerView";
    static jpackage = "views.business.context.modules.storefront.customizer.bodies.generic";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    body = null;

    function initFields_GenericBodyCustomizerView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.body = null;
    }
    function staticGet_NAME() {
        if (!("GenericBodyCustomizerView.NAME" in ::jstatic)) {
            ::jstatic["GenericBodyCustomizerView.NAME"] <- null;
            ::jstatic["GenericBodyCustomizerView.NAME"] <- "None";
        }
        return ::jstatic["GenericBodyCustomizerView.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["GenericBodyCustomizerView.NAME"] <- value;
        return value;
    };
    

    function jinit_GenericBodyCustomizerView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_GenericBodyCustomizerView();
        return this;
    }
    

    function addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this.body);
        this.addDomNodeInterface_1(this);
    }
    

    function toXmlNode_1(document) {
        local pageName = ::TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(::jcall(this.getTransformInfoInterface_0(), "getName_0"), this.getWeblisketSession_0().getStoreName_0());
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", pageName)) {
            pageName = ::GenericBodyCustomizerView.staticGet_NAME();
        }
        return ::ModDomHelper.createNameValueNodes_3(document, ::PageData.getInstance_0().NAME, pageName);
    }
    

    function view_0() {
        try {
            this.addDomNodeInterfaces_0();
            local success = ::XmlDocumentHelper.toString_1(this.getDoc_0());
            local result = ::StoreTransformer().jinit_StoreTransformer_2(this.abeClientInformation, this.getTransformInfoInterface_0()).translate_1(success);
            return ::StringEscapeUtils.unescapeHtml3_1(result);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


