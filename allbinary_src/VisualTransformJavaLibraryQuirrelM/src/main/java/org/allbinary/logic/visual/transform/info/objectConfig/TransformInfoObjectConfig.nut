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

::TransformInfoObjectConfig <- class(::JObject) {
    static jclassname = "TransformInfoObjectConfig";
    static jpackage = "org.allbinary.logic.visual.transform.info.objectConfig";
    static jinterfaces = " TransformInfoObjectConfigInterface ";
    logUtil = null;
    commonStrings = null;
    ownerTransformInfoInterface = null;
    document = null;
    outputTypeName = null;

    function initFields_TransformInfoObjectConfig() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        this.outputTypeName = null;
    }
    

    function jinit_TransformInfoObjectConfig_1(transformInfoInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoObjectConfig();
        this.ownerTransformInfoInterface = transformInfoInterface;
        this.createDocument_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("TransformInfo: ");
            if ((this.ownerTransformInfoInterface != null)) {
                stringBuffer.append_1(::jcall(this.ownerTransformInfoInterface, "getName_0"));
            } else {
                stringBuffer.append_1("No Owner!?#@");
            }
            stringBuffer.append_1("\nConstructed with document: ");
            stringBuffer.append_1(this.toString_0());
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "Constructor(TransformInfoInterface)");
        }
        return this;
    }
    

    function jinit_TransformInfoObjectConfig_2(transformInfoInterface, document) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoObjectConfig();
        this.ownerTransformInfoInterface = transformInfoInterface;
        this.document = document;
        local node = ::DomSearchHelper.getNodeNoThrow_2(::OutputTypeData.getInstance_0().NAME, this.getRootNode_0().getChildNodes_0());
        if ((node != null)) {
            this.setOutputTypeName_1(::DomNodeHelper.getTextNodeValue_1(node));
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("TransformInfo: ");
            if ((this.ownerTransformInfoInterface != null)) {
                stringBuffer.append_1(::jcall(this.ownerTransformInfoInterface, "getName_0"));
            } else {
                stringBuffer.append_1("No Owner!?#@");
            }
            stringBuffer.append_1("\nConstructed with document: ");
            stringBuffer.append_1(this.toString_0());
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "Constructor(TransformInfoInterface, Document)");
        }
        return this;
    }
    

    function jinit_TransformInfoObjectConfig_3(transformInfoInterface, name, type_) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoObjectConfig();
        this.ownerTransformInfoInterface = transformInfoInterface;
        this.createDocument_0();
        local configNameAttr = this.document.createAttribute_1(::TransformInfoObjectConfigData.getInstance_0().NAME);
        configNameAttr.setValue_1(name);
        local objectConfigNode = this.document.getElementsByTagName_1(::TransformInfoObjectConfigData.getInstance_0().NAME).item_1(0);
        objectConfigNode.appendChild_1(configNameAttr);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("TransformInfo: ");
            if ((this.ownerTransformInfoInterface != null)) {
                stringBuffer.append_1(::jcall(this.ownerTransformInfoInterface, "getName_0"));
            } else {
                stringBuffer.append_1("No Owner!?#@");
            }
            stringBuffer.append_1("\nConstructed with document: ");
            stringBuffer.append_1(this.toString_0());
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "Constructor(TransformInfoInterface, name, type)");
        }
        return this;
    }
    

    function createDocument_0() {
        this.document = ::DomDocumentHelper.create_0();
        local objectConfigNode = this.document.createElement_1(::TransformInfoObjectConfigData.getInstance_0().NAME);
        this.document.appendChild_1(objectConfigNode);
    }
    

    function getTransformInfoInterface_0() {
        return this.ownerTransformInfoInterface;
    }
    

    function toXmlDoc_0() {
        return this.document;
    }
    

    function setDocument_1(document) {
        this.document = document;
    }
    

    function containsView_1(transformInfoInterface) {
        local objectConfigNode = this.document.getElementsByTagName_1(::TransformInfoObjectConfigData.getInstance_0().NAME).item_1(0);
        local viewNodeList = objectConfigNode.getChildNodes_0();
        local numberOfViews = viewNodeList.getLength_0();
        for (local index = 0; (index < numberOfViews); index++) {
            local viewNode = viewNodeList.item_1(index);
            local viewAttributes = viewNode.getAttributes_0();
            local attrNode = viewAttributes.getNamedItem_1(::TransformInfoData.getInstance_0().NAME);
            if ((::jcall(::jcall(transformInfoInterface, "getName_0"), "compareTo_1", attrNode.getValue_0()) == 0)) {
                return true;
            }
        }
        return false;
    }
    

    function getTemplateAttributes_0() {
        local componentNode = this.document.getElementsByTagName_1(::TransformInfoObjectConfigData.getInstance_0().NAME).item_1(0);
        return componentNode.getAttributes_0();
    }
    

    function getName_0() {
        local attrNode = this.getTemplateAttributes_0().getNamedItem_1(::TransformInfoObjectConfigData.getInstance_0().NAME);
        return attrNode.getValue_0();
    }
    

    function setName_1(name) {
        local attrNode = this.getTemplateAttributes_0().getNamedItem_1(::TransformInfoObjectConfigData.getInstance_0().NAME);
        attrNode.setValue_1(name);
    }
    

    function getNodeVector_1(nodeName) {
        local componentsNodeList = this.document.getElementsByTagName_1(nodeName);
        if (((componentsNodeList != null) && (componentsNodeList.getLength_0() > 0))) {
            local viewNodeVector = ::DomSearchHelper.getAllNodes_2(::TransformInfoData.getInstance_0().NAME, componentsNodeList.item_1(0).getChildNodes_0());
            local numberOfViews = viewNodeVector.size_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Number Of ");
                stringBuffer.append_1(nodeName);
                stringBuffer.append_1(" Nodes: ");
                stringBuffer.appendint_1(numberOfViews);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "getNodeVector(nodename)");
            }
            return viewNodeVector;
        }
        return ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function getTransformDomNodes_1(nodeName) {
        local viewVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local viewNodeVector = this.getNodeVector_1(nodeName);
        local size = viewNodeVector.size_0();
        for (local index = 0; (index < size); index++) {
            local viewNode = viewNodeVector.get_1(index);
            viewVector.add_1(::TransformInfoDomNode().jinit_TransformInfoDomNode_1(viewNode));
        }
        return viewVector;
    }
    

    function getTransforms_1(nodeName) {
        local viewVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local viewNodeVector = this.getNodeVector_1(nodeName);
        local size = viewNodeVector.size_0();
        for (local index = 0; (index < size); index++) {
            local viewNode = viewNodeVector.get_1(index);
            viewVector.add_1(::TransformInfoDomNode().jinit_TransformInfoDomNode_1(viewNode).getTransformInfoInterface_0());
        }
        return viewVector;
    }
    

    function getTransformsGroup_1(group) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Started: " + group), this, "getTransformsGroup()");
        }
        local viewVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local GROUP = ::TransformInfosData.getInstance_0().GROUP;
        local componentsNodeList = this.document.getElementsByTagName_1(GROUP);
        if (((componentsNodeList != null) && (componentsNodeList.getLength_0() > 0))) {
            local componentsNode = componentsNodeList.item_1(0);
            local length = componentsNodeList.getLength_0();
            for (local index = 0; (index < length); index++) {
                local node = componentsNodeList.item_1(index);
                local attributes = node.getAttributes_0();
                local attrNode = attributes.getNamedItem_1(GROUP);
                local value = attrNode.getValue_0();
                if ((::jcall(value, "compareTo_1", group) == 0)) {
                    componentsNode = node;
                    break;
                }
            }
            local viewNodeVector = ::DomSearchHelper.getAllNodes_2(::TransformInfoData.getInstance_0().NAME, componentsNode.getChildNodes_0());
            local numberOfViews = viewNodeVector.size_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Number Of Nodes: " + ::jstr(numberOfViews)), this, "getTransformsGroup()");
            }
            local size = viewNodeVector.size_0();
            for (local index = 0; (index < size); index++) {
                local viewNode = viewNodeVector.get_1(index);
                viewVector.add_1(::TransformInfoDomNode().jinit_TransformInfoDomNode_1(viewNode));
            }
        } else {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                if ((componentsNodeList == null)) {
                    this.logUtil.putF_3("Number Of Nodes: NULL", this, "getTransformsGroup()");
                } else {
                    this.logUtil.putF_3("Number Of Nodes: 0", this, "getTransformsGroup()");
                }
            }
        }
        return viewVector;
    }
    

    function getTransformDomNodes_0() {
        return this.getTransformDomNodes_1(::TransformInfosData.getInstance_0().GROUP);
    }
    

    function getTransforms_0() {
        return this.getTransforms_1(::TransformInfosData.getInstance_0().NAME);
    }
    

    function getGroupTransforms_0() {
        return this.getTransforms_1(::TransformInfosData.getInstance_0().GROUP);
    }
    

    function getParentTransforms_0() {
        return this.getTransforms_1(::TransformInfoData.getInstance_0().PARENT);
    }
    

    function getRootNode_0() {
        return this.document.getElementsByTagName_1(::TransformInfoObjectConfigData.getInstance_0().NAME).item_1(0);
    }
    

    function setOutputTypeName_1(outputTypeName) {
        this.outputTypeName = outputTypeName;
    }
    

    function getOutputTypeName_0() {
        return this.outputTypeName;
    }
    

    function getInputOutputTypeName_0() {
        local node = ::DomSearchHelper.getNode_2(::InputOutputTypeData.getInstance_0().NAME, this.getRootNode_0().getChildNodes_0());
        return ::DomNodeHelper.getTextNodeValue_1(node);
    }
    

    function getInputOutputTypeFile_0() {
        local node = ::DomSearchHelper.getNode_2(::InputOutputTypeData.getInstance_0().FILE, this.getRootNode_0().getChildNodes_0());
        return ::DomNodeHelper.getTextNodeValue_1(node);
    }
    

    function getImportUriPath_0() {
        local node = ::DomSearchHelper.getNode_2(::XslData.getInstance_0().ROOT_IMPORT_URI, this.getRootNode_0().getChildNodes_0());
        return ::DomNodeHelper.getTextNodeValue_1(node);
    }
    

    function toString_0() {
        try {
            if ((this.document != null)) {
                return ::XmlDocumentHelper.toString_1(this.document);
            } else {
                return null;
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.putF_3("DOM Document error", this, this.commonStrings.TOSTRING);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


