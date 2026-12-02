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
// package views.business.context.modules.storefront.customizer.includes.style.theme

::ThemeCustomizerView <- class(::HttpStoreComponentView) {
    static jclassname = "ThemeCustomizerView";
    static jpackage = "views.business.context.modules.storefront.customizer.includes.style.theme";
    static jinterfaces = " ";
    logUtil = null;
    validationInterface = null;

    function initFields_ThemeCustomizerView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.validationInterface = null;
    }
    

    function jinit_ThemeCustomizerView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_ThemeCustomizerView();
        return this;
    }
    

    function addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this.validationInterface);
    }
    

    function view_0() {
        try {
            this.addDomNodeInterfaces_0();
            return ::HttpStoreComponentView.view_0.call(this);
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


