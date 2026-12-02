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

::RootContextView <- class(::HttpStoreComponentView) {
    static jclassname = "RootContextView";
    static jpackage = "views.business.context";
    static jinterfaces = " TransformTemplateInterface ";
    logUtil = null;

    function initFields_RootContextView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_RootContextView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_RootContextView();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, "RootContextView()");
        }
        return this;
    }
    

    function view_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("View Name: " + ::jcall(this.getTransformInfoInterface_0(), "getName_0")), this, "view()");
            }
            local viewName = this.getName_0();
            local componentInterface = ::TransformFactory.getInstance_0().getInstance_3(this.abeClientInformation, viewName, this.getTransformInfoInterface_0());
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
    

    function getName_0() {
        try {
            local objectConfig = ::NoTemplateTransformInfoObjectConfig().jinit_NoTemplateTransformInfoObjectConfig_2(this.getTransformInfoInterface_0(), this.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0());
            local componentsVector = objectConfig.getTransforms_0();
            if ((componentsVector.size_0() == 0)) {
                throw ::Exception().jinit_Exception_1("Template View Not Set - No Components");
            }
            if ((componentsVector.size_0() > 1)) {
                throw ::Exception().jinit_Exception_1(("To Many Root Template Views: " + ::jstr(componentsVector.size_0())));
            }
            local transformInfoInterface = componentsVector.get_1(0);
            local viewName = ::jcall(transformInfoInterface, "getName_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Root Template With View Name: " + viewName), this, "getName()");
            }
            if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", viewName)) {
                throw ::Exception().jinit_Exception_1("Template View Not Set - No View Name");
            }
            return viewName;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getName()", e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
}


