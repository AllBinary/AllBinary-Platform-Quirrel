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

::PreviewGeneratorStoreFrontContextView <- class(::GeneratorStoreFrontContextView) {
    static jclassname = "PreviewGeneratorStoreFrontContextView";
    static jpackage = "views.business.context.modules.storefront.generator";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_PreviewGeneratorStoreFrontContextView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_PreviewGeneratorStoreFrontContextView_1(transformInfoInterface) {
        ::GeneratorStoreFrontContextView.jinit_GeneratorStoreFrontContextView_1.call(this, transformInfoInterface);
        this.initFields_PreviewGeneratorStoreFrontContextView();
        return this;
    }
    

    function view_0() {
        try {
            local httpTransformInfoInterface = this.getTransformInfoInterface_0();
            httpTransformInfoInterface.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().PARTIAL, (::CommonSeps.getInstance_0().SPACE + ::TransformInfosData.getInstance_0().PREVIEW));
            return this.view_1(::TransformInfosData.getInstance_0().PREVIEW);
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


