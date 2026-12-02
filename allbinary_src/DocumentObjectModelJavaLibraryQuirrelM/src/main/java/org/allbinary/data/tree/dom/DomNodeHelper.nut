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
// package org.allbinary.data.tree.dom

::DomNodeHelper <- class(::JObject) {
    static jclassname = "DomNodeHelper";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";

    function initFields_DomNodeHelper() {
    }
    

    function jinit_DomNodeHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DomNodeHelper();
        return this;
    }
    

    function getFirstChildElement_1(parentNode) {
        local node = parentNode.getFirstChild_0();
        if (((node != null) && (node.getNodeType_0() != ::Node.staticGet_ELEMENT_NODE()))) {
            local nodeList = parentNode.getChildNodes_0();
            for (local index = 0; (index < nodeList.getLength_0()); index++) {
                node = nodeList.item_1(index);
                if ((node.getNodeType_0() == 1)) {
                    break;
                }
            }
        }
        return node;
    }
    

    function getTextNodeValue_1(node) {
        local nodeTextNode = node.getFirstChild_0();
        if ((nodeTextNode != null)) {
            return nodeTextNode.getNodeValue_0();
        } else {
            return ::StringUtil.getInstance_0().EMPTY_STRING;
        }
    }
    

    function getTextNodeValue_2(nodeName, nodeList) {
        local node = ::DomSearchHelper.getNode_2(nodeName, nodeList);
        return ::DomNodeHelper.getTextNodeValue_1(node);
    }
    

    function getTextNodesValue_1(node) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local nodeList = node.getChildNodes_0();
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local nodeTextNode = nodeList.item_1(index);
            if ((nodeTextNode.getNodeType_0() == ::Node.staticGet_TEXT_NODE())) {
                if ((nodeTextNode != null)) {
                    stringBuffer.append_1(nodeTextNode.getNodeValue_0());
                }
            }
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


