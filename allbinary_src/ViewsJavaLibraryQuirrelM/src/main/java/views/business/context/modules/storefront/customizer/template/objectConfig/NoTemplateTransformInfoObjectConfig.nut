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

::NoTemplateTransformInfoObjectConfig <- class(::TransformInfoObjectConfig) {
    static jclassname = "NoTemplateTransformInfoObjectConfig";
    static jpackage = "views.business.context.modules.storefront.customizer.template.objectConfig";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_NoTemplateTransformInfoObjectConfig() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_NoTemplateTransformInfoObjectConfig_1(transformInfoInterface) {
        ::TransformInfoObjectConfig.jinit_TransformInfoObjectConfig_1.call(this, transformInfoInterface);
        this.initFields_NoTemplateTransformInfoObjectConfig();
        return this;
    }
    

    function jinit_NoTemplateTransformInfoObjectConfig_2(transformInfoInterface, document) {
        ::TransformInfoObjectConfig.jinit_TransformInfoObjectConfig_2.call(this, transformInfoInterface, document);
        this.initFields_NoTemplateTransformInfoObjectConfig();
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()));
        return this;
    }
    

    function jinit_NoTemplateTransformInfoObjectConfig_3(transformInfoInterface, name, type_) {
        ::TransformInfoObjectConfig.jinit_TransformInfoObjectConfig_3.call(this, transformInfoInterface, name, type_);
        this.initFields_NoTemplateTransformInfoObjectConfig();
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()));
        return this;
    }
    

    function generate_1(objectConfigDocument) {
        local docString = ::XmlDocumentHelper.toString_1(objectConfigDocument);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Initial ObjectConfig: " + docString), this, "generate()");
        }
        local storeName = this.getTransformInfoInterface_0().getStoreName_0();
        local viewName = ::jcall(this.getTransformInfoInterface_0(), "getName_0");
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local VARKEY = ::TransformInfoObjectConfigData.getInstance_0().VARKEY;
        hashMap.put_2((VARKEY + ::StoreFrontData.getInstance_0().NAME), storeName);
        hashMap.put_2((VARKEY + ::TransformInfoData.getInstance_0().OWNER), viewName);
        local pageName = ::TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(::jcall(this.getTransformInfoInterface_0(), "getName_0"), this.getTransformInfoInterface_0().getStoreName_0());
        hashMap.put_2((VARKEY + ::TransformInfoData.getInstance_0().PARTIAL), pageName);
        local replace = ::Replace().jinit_Replace_1(hashMap);
        local newObjectConfigDocument = ::DomDocumentHelper.create_1(replace.all_1(docString));
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Final ObjectConfig: " + ::XmlDocumentHelper.toString_1(newObjectConfigDocument)), this, "generate()");
        }
        return newObjectConfigDocument;
    }
}


