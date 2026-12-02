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
// package views.business.context.modules.storefront.customizer.bodies.generic.title

::TitleBodyCustomizerView <- class(::HttpStoreComponentView) {
    static jclassname = "TitleBodyCustomizerView";
    static jpackage = "views.business.context.modules.storefront.customizer.bodies.generic.title";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    titleBody = null;

    function initFields_TitleBodyCustomizerView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.titleBody = null;
    }
    function staticGet_NAME() {
        if (!("TitleBodyCustomizerView.NAME" in ::jstatic)) {
            ::jstatic["TitleBodyCustomizerView.NAME"] <- null;
            ::jstatic["TitleBodyCustomizerView.NAME"] <- "None";
        }
        return ::jstatic["TitleBodyCustomizerView.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["TitleBodyCustomizerView.NAME"] <- value;
        return value;
    };
    

    function jinit_TitleBodyCustomizerView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_TitleBodyCustomizerView();
        return this;
    }
    

    function addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this.titleBody);
        this.addDomNodeInterface_1(this);
    }
    

    function toXmlNode_1(document) {
        local pageName = ::TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(::jcall(this.getTransformInfoInterface_0(), "getName_0"), this.getWeblisketSession_0().getStoreName_0());
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", pageName)) {
            pageName = ::TitleBodyCustomizerView.staticGet_NAME();
        }
        return ::ModDomHelper.createNameValueNodes_3(document, ::PageData.getInstance_0().NAME, pageName);
    }
    

    function view_0() {
        try {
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


