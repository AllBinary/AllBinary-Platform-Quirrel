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
// package views.compound.objectConfig

::CompoundContextTransformInfoObjectConfig <- class(::GenericStoreTransformInfoObjectConfig) {
    static jclassname = "CompoundContextTransformInfoObjectConfig";
    static jpackage = "views.compound.objectConfig";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_CompoundContextTransformInfoObjectConfig() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_CompoundContextTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface) {
        ::GenericStoreTransformInfoObjectConfig.jinit_GenericStoreTransformInfoObjectConfig_2.call(this, abeClientInformation, transformInfoInterface);
        this.initFields_CompoundContextTransformInfoObjectConfig();
        return this;
    }
    

    function jinit_CompoundContextTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document) {
        ::GenericStoreTransformInfoObjectConfig.jinit_GenericStoreTransformInfoObjectConfig_3.call(this, abeClientInformation, transformInfoInterface, document);
        this.initFields_CompoundContextTransformInfoObjectConfig();
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()));
        return this;
    }
    

    function jinit_CompoundContextTransformInfoObjectConfig_4(abeClientInformation, transformInfoInterface, name, type_) {
        ::GenericStoreTransformInfoObjectConfig.jinit_GenericStoreTransformInfoObjectConfig_4.call(this, abeClientInformation, transformInfoInterface, name, type_);
        this.initFields_CompoundContextTransformInfoObjectConfig();
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()));
        return this;
    }
    

    function get_0() {
        local storeName = this.getTransformInfoInterface_0().getStoreName_0();
        local httpTransformInfoInterface = this.getTransformInfoInterface_0();
        local templateNameOverride = ::StringUtil.getInstance_0().getNonNull_1(httpTransformInfoInterface.getPropertiesHashMap_0().get_1(::TransformInfoData.getInstance_0().PARTIAL));
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(storeName);
        stringBuffer.append_1(templateNameOverride);
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(::RootTransformInfoData.staticGet_NAME());
        local rootComponentInterface = ::TransformFactory.getInstance_0().getInstance_3(this.abeClientInformation, ::jcall(stringBuffer, "toString_0"), this.getTransformInfoInterface_0());
        local viewVector = this.getTransformDomNodes_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Root View Called with: " + ::jstr(viewVector.size_0())), this, "get(transformInfoInterface)");
        }
        local rootView = rootComponentInterface.view_0();
        local startXMLHeader = "<xsl:text disable-output-escaping=\"yes\" ><![CDATA[";
        local endXMLHeader = "]]></xsl:text>";
        local size = viewVector.size_0();
        for (local index = 0; (index < size); index++) {
            local objectConfigTransformInfoDomNode = viewVector.get_1(index);
            local templateKey = objectConfigTransformInfoDomNode.getReplaceKey_0();
            local componentInterface = ::TransformFactory.getInstance_0().getInstance_3(this.abeClientInformation, ::jcall(objectConfigTransformInfoDomNode.getTransformInfoInterface_0(), "getName_0"), this.getTransformInfoInterface_0());
            local replacementViewString = componentInterface.view_0();
            replacementViewString = ::DocumentToNode.convertDocumentToNodeString_1(replacementViewString);
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1(startXMLHeader);
            stringBuffer.append_1(replacementViewString);
            stringBuffer.append_1(endXMLHeader);
            local templateValue = ::jcall(stringBuffer, "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1("Replacing: ");
                stringBuffer.append_1(templateKey);
                stringBuffer.append_1(" with ");
                stringBuffer.append_1(templateValue);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "get()");
            }
            local replace = ::Replace().jinit_Replace_2(templateKey, templateValue);
            rootView = replace.all_1(rootView);
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("End: Result of a compound view: " + rootView), this, "get()");
        }
        return rootView;
    }
    

    function createInputStream_0() {
        local completeTemplateViewBytes = ::jcall(this.get_0(), "getBytes_0");
        local bais = ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(completeTemplateViewBytes);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Template: " + ::jcall(::jnewstring(completeTemplateViewBytes), "toString_0")), this, "createInputStream()");
        }
        return bais;
    }
}


