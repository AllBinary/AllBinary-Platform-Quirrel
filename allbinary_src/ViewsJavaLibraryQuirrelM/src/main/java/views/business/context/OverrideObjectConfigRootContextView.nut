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
// package views.business.context

::OverrideObjectConfigRootContextView <- class(::HttpStoreComponentView) {
    static jclassname = "OverrideObjectConfigRootContextView";
    static jpackage = "views.business.context";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_OverrideObjectConfigRootContextView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_OverrideObjectConfigRootContextView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_OverrideObjectConfigRootContextView();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, "OverrideObjectRootContextView()");
        }
        return this;
    }
    

    function view_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("View Name: " + ::jcall(this.getTransformInfoInterface_0(), "getName_0")), this, "view()");
            }
            local rootTransformInfoInterface = ::TransformInfoHttp().jinit_TransformInfoHttp_1(this.getTransformInfoInterface_0());
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.getTransformInfoInterface_0().getStoreName_0());
            stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
            local nameStart = ::jcall(stringBuffer, "toString_0");
            if ((::jcall(::jcall(this.getTransformInfoInterface_0(), "getName_0"), "indexOf_1", ::GeneratorTransformInfoData.staticGet_NAME()) > 0)) {
                rootTransformInfoInterface.setName_1((nameStart + ::GeneratorTransformInfoData.staticGet_NAME()));
            } else if ((::jcall(::jcall(this.getTransformInfoInterface_0(), "getName_0"), "indexOf_1", ::RootTransformInfoData.staticGet_NAME()) > 0)) {
                rootTransformInfoInterface.setName_1((nameStart + ::RootTransformInfoData.staticGet_NAME()));
            } else {
                throw ::Exception().jinit_Exception_1("Override Currently Not Supported");
            }
            local overrideObjectConfigDocument = this.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Retrieved OverrideObjectConfig: " + ::XmlDocumentHelper.toString_1(overrideObjectConfigDocument)), this, "view()");
            }
            local transformFactory = ::TransformFactory.getInstance_0();
            local rootComponentInterface = transformFactory.getInstance_3(this.abeClientInformation, ::jcall(rootTransformInfoInterface, "getName_0"), rootTransformInfoInterface);
            local transformTemplateInterface = rootComponentInterface;
            local componentInterface = transformFactory.getInstance_3(this.abeClientInformation, ::jcall(transformTemplateInterface, "getName_0"), rootComponentInterface.getTransformInfoInterface_0());
            local transformInfoObjectConfigInterface = ::TransformInfoObjectConfigAndManipulatorFactory.getInstance_0().getInstance_3(this.abeClientInformation, componentInterface.getTransformInfoInterface_0(), overrideObjectConfigDocument);
            componentInterface.getTransformInfoInterface_0().setObjectConfigInterface_1(transformInfoObjectConfigInterface);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Set OverrideObjectConfig: " + ::jcall(componentInterface.getTransformInfoInterface_0().getObjectConfigInterface_0(), "toString_0")), this, "view()");
            }
            return componentInterface.view_0();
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


