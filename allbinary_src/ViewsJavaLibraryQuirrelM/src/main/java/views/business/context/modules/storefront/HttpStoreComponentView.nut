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
// package views.business.context.modules.storefront

::HttpStoreComponentView <- class(::HttpComponentView) {
    static jclassname = "HttpStoreComponentView";
    static jpackage = "views.business.context.modules.storefront";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;

    function initFields_HttpStoreComponentView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    

    function jinit_HttpStoreComponentView_1(transformInfoInterface) {
        ::HttpComponentView.jinit_HttpComponentView_1.call(this, transformInfoInterface);
        this.initFields_HttpStoreComponentView();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setTransformDocumentInterface_1(::TransformStoreDocumentFactory.getInstance_2(this.getPageContext_0(), this.getWeblisketSession_0()));
        return this;
    }
    

    function view_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(this.commonStrings.START, this, "view");
            }
            this.toXmlDoc_0();
            local success = ::XmlDocumentHelper.toString_1(this.getDoc_0());
            local result = ::StoreTransformer().jinit_StoreTransformer_2(this.abeClientInformation, this.getTransformInfoInterface_0()).translate_1(success);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


