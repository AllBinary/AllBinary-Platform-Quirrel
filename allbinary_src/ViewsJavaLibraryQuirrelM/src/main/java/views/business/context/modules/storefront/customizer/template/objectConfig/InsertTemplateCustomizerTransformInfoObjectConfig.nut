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
// package views.business.context.modules.storefront.customizer.template.objectConfig

::InsertTemplateCustomizerTransformInfoObjectConfig <- class(::NoTemplateTransformInfoObjectConfig) {
    static jclassname = "InsertTemplateCustomizerTransformInfoObjectConfig";
    static jpackage = "views.business.context.modules.storefront.customizer.template.objectConfig";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_InsertTemplateCustomizerTransformInfoObjectConfig() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_InsertTemplateCustomizerTransformInfoObjectConfig_1(transformInfoInterface) {
        ::NoTemplateTransformInfoObjectConfig.jinit_NoTemplateTransformInfoObjectConfig_1.call(this, transformInfoInterface);
        this.initFields_InsertTemplateCustomizerTransformInfoObjectConfig();
        return this;
    }
    

    function jinit_InsertTemplateCustomizerTransformInfoObjectConfig_2(transformInfoInterface, document) {
        ::NoTemplateTransformInfoObjectConfig.jinit_NoTemplateTransformInfoObjectConfig_2.call(this, transformInfoInterface, document);
        this.initFields_InsertTemplateCustomizerTransformInfoObjectConfig();
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()));
        return this;
    }
    

    function jinit_InsertTemplateCustomizerTransformInfoObjectConfig_3(transformInfoInterface, name, type_) {
        ::NoTemplateTransformInfoObjectConfig.jinit_NoTemplateTransformInfoObjectConfig_3.call(this, transformInfoInterface, name, type_);
        this.initFields_InsertTemplateCustomizerTransformInfoObjectConfig();
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()));
        return this;
    }
    

    function set_1(aParentViewName) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Setting: " + aParentViewName), this, "set()");
        }
        local document = this.toXmlDoc_0();
        local parentComponentsNodeList = document.getElementsByTagName_1(::TransformInfosData.getInstance_0().NAME);
        if (((parentComponentsNodeList != null) && (parentComponentsNodeList.getLength_0() > 0))) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3("Replacing", this, "set()");
            }
            local componentNode = parentComponentsNodeList.item_1(0).getChildNodes_0().item_1(0);
            if ((componentNode != null)) {
                document.removeChild_1(componentNode);
            }
            parentComponentsNodeList.item_1(0).appendChild_1(::TransformInfoDomNodeView().jinit_TransformInfoDomNodeView_1(aParentViewName).toXmlNode_1(document));
        } else {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3("Setting", this, "set()");
            }
            local objectConfigNode = document.getElementsByTagName_1(::TransformInfoObjectConfigData.getInstance_0().NAME).item_1(0);
            local parentComponentsNode = document.createElement_1(::TransformInfosData.getInstance_0().NAME);
            objectConfigNode.appendChild_1(parentComponentsNode);
            local transformInfoDomNodeView = ::TransformInfoDomNodeView().jinit_TransformInfoDomNodeView_1(aParentViewName);
            parentComponentsNode.appendChild_1(transformInfoDomNodeView.toXmlNode_1(document));
        }
    }
}


