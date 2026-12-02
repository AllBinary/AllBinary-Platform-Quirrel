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
// package org.allbinary.logic.visual.transform.info.objectConfig

::GenericStoreTransformInfoObjectConfig <- class(::TransformInfoObjectConfig) {
    static jclassname = "GenericStoreTransformInfoObjectConfig";
    static jpackage = "org.allbinary.logic.visual.transform.info.objectConfig";
    static jinterfaces = " ";
    logUtil = null;
    abeClientInformation = null;

    function initFields_GenericStoreTransformInfoObjectConfig() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_GenericStoreTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface) {
        ::TransformInfoObjectConfig.jinit_TransformInfoObjectConfig_1.call(this, transformInfoInterface);
        this.initFields_GenericStoreTransformInfoObjectConfig();
        this.abeClientInformation = abeClientInformation;
        return this;
    }
    

    function jinit_GenericStoreTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document) {
        ::TransformInfoObjectConfig.jinit_TransformInfoObjectConfig_2.call(this, transformInfoInterface, document);
        this.initFields_GenericStoreTransformInfoObjectConfig();
        this.abeClientInformation = abeClientInformation;
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()));
        return this;
    }
    

    function jinit_GenericStoreTransformInfoObjectConfig_4(abeClientInformation, transformInfoInterface, name, type_) {
        ::TransformInfoObjectConfig.jinit_TransformInfoObjectConfig_3.call(this, transformInfoInterface, name, type_);
        this.initFields_GenericStoreTransformInfoObjectConfig();
        this.abeClientInformation = abeClientInformation;
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()));
        return this;
    }
    

    function generate_1(objectConfigDocument) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("TransformInfo: ");
            if ((this.getTransformInfoInterface_0() != null)) {
                stringBuffer.append_1(::jcall(this.getTransformInfoInterface_0(), "getName_0"));
            } else {
                stringBuffer.append_1("No Owner!?#@");
            }
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "generate()");
        }
        local transformInfoHttpStoreInterface = this.getTransformInfoInterface_0();
        local objectConfigDocumentString = ::XmlDocumentHelper.toString_1(objectConfigDocument);
        local replaceHashMap = this.createReplaceHashMap_2(transformInfoHttpStoreInterface, objectConfigDocumentString);
        return this.generate_2(objectConfigDocumentString, replaceHashMap);
    }
    

    function createReplaceHashMap_2(transformInfoHttpStoreInterface, objectConfigDocumentString) {
        local storeName = transformInfoHttpStoreInterface.getStoreName_0();
        local hashMap = this.createHashMap_2(transformInfoHttpStoreInterface, objectConfigDocumentString);
        local transformInfoObjectConfigData = ::TransformInfoObjectConfigData.getInstance_0();
        hashMap.put_2((transformInfoObjectConfigData.VARKEY + ::StoreFrontData.getInstance_0().NAME), storeName);
        local pageName = ::TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(::jcall(this.getTransformInfoInterface_0(), "getName_0"), storeName);
        hashMap.put_2((transformInfoObjectConfigData.VARKEY + ::TransformInfoData.getInstance_0().PARTIAL), pageName);
        return hashMap;
    }
    

    function createHashMap_2(transformInfoHttpStoreInterface, objectConfigDocumentString) {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local storeName = transformInfoHttpStoreInterface.getStoreName_0();
        local propertiesHashMap = transformInfoHttpStoreInterface.getPropertiesHashMap_0();
        local templateNameOverride = ::StringUtil.getInstance_0().getNonNull_1(propertiesHashMap.get_1(::TransformInfoData.getInstance_0().PARTIAL));
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("TemplateNameOverride: " + templateNameOverride), this, "generate()");
        }
        local templateNameStringBuffer = ::StringMaker().jinit_StringMaker_0();
        templateNameStringBuffer.append_1(storeName);
        templateNameStringBuffer.append_1(templateNameOverride);
        templateNameStringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        templateNameStringBuffer.append_1(::RootTransformInfoData.staticGet_NAME());
        local templateNameKey = (::TransformInfoObjectConfigData.getInstance_0().VARKEY + ::TransformInfoData.getInstance_0().OWNER);
        if ((::jcall(objectConfigDocumentString, "indexOf_1", templateNameKey) != ::jint(-1))) {
            local templateInterface = ::TransformTemplateFactory.getInstance_0().getInstance_4(this.abeClientInformation, ::jcall(templateNameStringBuffer, "toString_0"), transformInfoHttpStoreInterface.getPropertiesHashMap_0(), transformInfoHttpStoreInterface.getPageContext_0());
            local selectedTemplate = ::jcall(templateInterface, "getName_0");
            hashMap.put_2(templateNameKey, selectedTemplate);
        }
        return hashMap;
    }
    

    function generate_2(objectConfigDocumentString, hashMap) {
        local replace = ::Replace().jinit_Replace_1(hashMap);
        local newObjectConfigDocument = ::DomDocumentHelper.create_1(replace.all_1(objectConfigDocumentString));
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Final ObjectConfig: " + ::XmlDocumentHelper.toString_1(newObjectConfigDocument)), this, "generate()");
        }
        return newObjectConfigDocument;
    }
}


