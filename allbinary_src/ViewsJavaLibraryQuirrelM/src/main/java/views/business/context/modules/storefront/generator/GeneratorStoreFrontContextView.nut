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
// package views.business.context.modules.storefront.generator

::GeneratorStoreFrontContextView <- class(::HttpStoreComponentView) {
    static jclassname = "GeneratorStoreFrontContextView";
    static jpackage = "views.business.context.modules.storefront.generator";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_GeneratorStoreFrontContextView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_GeneratorStoreFrontContextView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_GeneratorStoreFrontContextView();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function view_1(group) {
        local result = ::TransformsGeneratorUtil.getInstance_0().generateComponentsFromObjectConfig_3(this.abeClientInformation, this.getTransformInfoInterface_0(), group);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPEXTRAOUTPUT)) {
            return result;
        } else {
            return ::StringUtil.getInstance_0().EMPTY_STRING;
        }
    }
    

    function view_0() {
        try {
            return this.view_1(::TransformInfosData.getInstance_0().ALL);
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


