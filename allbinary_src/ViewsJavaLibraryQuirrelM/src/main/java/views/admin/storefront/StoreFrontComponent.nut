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
// package views.admin.storefront

::StoreFrontComponent <- class(::HttpStoreComponentView) {
    static jclassname = "StoreFrontComponent";
    static jpackage = "views.admin.storefront";
    static jinterfaces = " ";
    logUtil = null;
    newStoreFrontInterface = null;

    function initFields_StoreFrontComponent() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_StoreFrontComponent_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_StoreFrontComponent();
        this.newStoreFrontInterface = ::StoreFront().jinit_StoreFront_1(this.getPageContext_0().getRequest_0());
        if ((::jcall(this.newStoreFrontInterface, "getName_0") == null)) {
            this.newStoreFrontInterface.setName_1(this.getWeblisketSession_0().getStoreName_0());
        }
        return this;
    }
    

    function view_0() {
        try {
            return ::HttpStoreComponentView.view_0.call(this);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


