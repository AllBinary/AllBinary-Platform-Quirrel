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
// package org.allbinary.logic.visual.transform.info

::TransformInfoPropertiesFactory <- class(::JObject) {
    static jclassname = "TransformInfoPropertiesFactory";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformInfoPropertiesFactory"];
    logUtil = null;

    function initFields_TransformInfoPropertiesFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::TransformInfoPropertiesFactory.jclinitstate[0] != 3) {
            ::jclinit(::TransformInfoPropertiesFactory);
            if (!("TransformInfoPropertiesFactory.instance" in ::jstatic)) {
                ::jstatic["TransformInfoPropertiesFactory.instance"] <- null;
                ::jstatic["TransformInfoPropertiesFactory.instance"] <- ::TransformInfoPropertiesFactory().jinit_TransformInfoPropertiesFactory_0();
            }
        }
        return ::jstatic["TransformInfoPropertiesFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformInfoPropertiesFactory.jclinitstate[0] != 3) ::jclinit(::TransformInfoPropertiesFactory);
        ::jstatic["TransformInfoPropertiesFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformInfoPropertiesFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformInfoPropertiesFactory.staticGet_instance();
    }
    

    function jinit_TransformInfoPropertiesFactory_0() {
        if (::TransformInfoPropertiesFactory.jclinitstate[0] != 3) ::jclinit(::TransformInfoPropertiesFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoPropertiesFactory();
        return this;
    }
    

    function getInstance_1(node) {
        local transformInfoChildNodeList = node.getChildNodes_0();
        local transformInfoData = ::TransformInfoData.getInstance_0();
        local attributes = node.getAttributes_0();
        local attrNode = attributes.getNamedItem_1(transformInfoData.NAME);
        local name = attrNode.getValue_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(((::CommonLabels.getInstance_0().NEXT + " View Name: ") + name), this, "toTransformInfoPropertiesHashMap()");
        }
        local labelNode = ::DomSearchHelper.getNodeNoThrow_2(transformInfoData.LABEL, transformInfoChildNodeList);
        local label = ::DomNodeHelper.getTextNodesValue_1(labelNode);
        if ((label == null)) {
            label = name;
        }
        local descriptionNode = ::DomSearchHelper.getNode_2(transformInfoData.DESCRIPTION, transformInfoChildNodeList);
        local description = ::DomNodeHelper.getTextNodesValue_1(descriptionNode);
        local objectFileNode = ::DomSearchHelper.getNode_2(transformInfoData.OBJECTFILENAME, transformInfoChildNodeList);
        local objectFileName = ::DomNodeHelper.getTextNodeValue_1(objectFileNode);
        local objectConfigFileNode = ::DomSearchHelper.getNode_2(transformInfoData.OBJECTCONFIGFILENAME, transformInfoChildNodeList);
        local objectConfigFileName = ::DomNodeHelper.getTextNodeValue_1(objectConfigFileNode);
        local templateFileNode = ::DomSearchHelper.getNode_2(transformInfoData.TEMPLATEFILENAME, transformInfoChildNodeList);
        local templateFileName = ::DomNodeHelper.getTextNodeValue_1(templateFileNode);
        local transformInfoProperties = ::TransformInfoProperties().jinit_TransformInfoProperties_6(name, label, description, objectFileName, objectConfigFileName, templateFileName);
        return transformInfoProperties;
    }
}


