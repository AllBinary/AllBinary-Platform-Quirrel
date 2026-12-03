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

::TransformInfoDomNode <- class(::JObject) {
    static jclassname = "TransformInfoDomNode";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";
    logUtil = null;
    transformInfoInterface = null;
    mappedName = null;

    function initFields_TransformInfoDomNode() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
    }
    

    // jquirrel overload: Node
    function jinit_TransformInfoDomNode_1_jo1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoDomNode();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Constructing TransformInfo From TransformInfoDomNode: " + ::jstr(node.getNodeName_0())), this, "TransformInfoDomNode(Node node)");
        }
        local transformInfoData = ::TransformInfoData.getInstance_0();
        local attributes = node.getAttributes_0();
        local attrNode = attributes.getNamedItem_1(transformInfoData.NAME);
        local name = attrNode.getValue_0();
        local nodeList = node.getChildNodes_0();
        if ((nodeList.getLength_0() > 1)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Constructing Complete TransformInfo Node For: ");
                stringBuffer.append_1(name);
                stringBuffer.append_1(" with ");
                stringBuffer.appendint_1(::jint(nodeList.getLength_0()));
                stringBuffer.append_1(" children");
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "TransformInfoObjectConfigComponent(Node node)");
            }
            local objectFileNameNode = ::DomSearchHelper.getNode_2(transformInfoData.OBJECTFILENAME, nodeList);
            local objectFileName = ::DomNodeHelper.getTextNodeValue_1(objectFileNameNode);
            local objectConfigFileNameNode = ::DomSearchHelper.getNode_2(transformInfoData.OBJECTCONFIGFILENAME, nodeList);
            local objectConfigFileName = ::DomNodeHelper.getTextNodeValue_1(objectConfigFileNameNode);
            local templateFileNameNode = ::DomSearchHelper.getNode_2(transformInfoData.TEMPLATEFILENAME, nodeList);
            local templateFileName = ::DomNodeHelper.getTextNodeValue_1(templateFileNameNode);
            local dataFileNameNode = ::DomSearchHelper.getNode_2(transformInfoData.DATAFILENAME, nodeList);
            local dataFileName = ::DomNodeHelper.getTextNodeValue_1(dataFileNameNode);
            this.transformInfoInterface = ::TransformInfo().jinit_TransformInfo_5(name, objectFileName, objectConfigFileName, templateFileName, dataFileName);
        } else {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Constructing Partial TransformInfo Node For: ");
                stringBuffer.append_1(name);
                stringBuffer.append_1(" with ");
                stringBuffer.appendint_1(::jint(nodeList.getLength_0()));
                stringBuffer.append_1(" children");
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "TransformInfoObjectConfigComponent(Node node)");
            }
            this.transformInfoInterface = ::TransformInfo().jinit_TransformInfo_1(name);
        }
        local templateAttrNode = attributes.getNamedItem_1(transformInfoData.MAPPED);
        if ((templateAttrNode != null)) {
            this.mappedName = templateAttrNode.getValue_0();
        } else {
            this.mappedName = ::jcall(this.getTransformInfoInterface_0(), "getName_0");
        }
        return this;
    }
    

    // jquirrel overload: TransformInfoInterface
    function jinit_TransformInfoDomNode_1_jo2(transformInfoInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoDomNode();
        this.transformInfoInterface = transformInfoInterface;
        this.mappedName = ::jcall(transformInfoInterface, "getName_0");
        return this;
    }

    // Quirrel: Java overloads of jinit_TransformInfoDomNode_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_TransformInfoDomNode_1(jarg0) {
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_TransformInfoDomNode_1_jo1(jarg0);
        return this.jinit_TransformInfoDomNode_1_jo2(jarg0);
    }
    

    // jquirrel overload: TransformInfoInterface String
    function jinit_TransformInfoDomNode_2_jo1(transformInfoInterface, mappedName) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoDomNode();
        this.transformInfoInterface = transformInfoInterface;
        this.mappedName = mappedName;
        return this;
    }
    

    // jquirrel overload: String String
    function jinit_TransformInfoDomNode_2_jo2(name, mappedName) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoDomNode();
        this.transformInfoInterface = ::TransformInfo().jinit_TransformInfo_1(name);
        this.mappedName = mappedName;
        return this;
    }

    // Quirrel: Java overloads of jinit_TransformInfoDomNode_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_TransformInfoDomNode_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "TransformInfoInterface String")) return this.jinit_TransformInfoDomNode_2_jo1(jarg0, jarg1);
        return this.jinit_TransformInfoDomNode_2_jo2(jarg0, jarg1);
    }
    

    function getTransformInfoInterface_0() {
        return this.transformInfoInterface;
    }
    

    function getMappedName_0() {
        return this.mappedName;
    }
    

    function getReplaceKey_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("<transform:component name=\"");
        stringBuffer.append_1("body");
        stringBuffer.append_1("\"/>");
        local key = ::jcall(stringBuffer, "toString_0");
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Component Key: " + key), this, "getReplaceKey()");
        }
        return key;
    }
}


