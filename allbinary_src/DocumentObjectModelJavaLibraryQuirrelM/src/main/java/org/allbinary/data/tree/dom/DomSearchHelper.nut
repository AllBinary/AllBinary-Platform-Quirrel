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

::DomSearchHelper <- class(::JObject) {
    static jclassname = "DomSearchHelper";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";

    function initFields_DomSearchHelper() {
    }
    

    function jinit_DomSearchHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DomSearchHelper();
        return this;
    }
    

    function getNodeNoThrow_2(nodeName, nodeList) {
        local numberOfNodes = nodeList.getLength_0();
        for (local index = 0; (index < numberOfNodes); index++) {
            local node = nodeList.item_1(index);
            if ((::jcall(node.getNodeName_0(), "compareTo_1", nodeName) == 0)) {
                return node;
            }
        }
        return null;
    }
    

    function getNode_2(nodeName, nodeList) {
        local node = ::DomSearchHelper.getNodeNoThrow_2(nodeName, nodeList);
        if ((node != null)) {
            return node;
        } else {
            throw ::Exception().jinit_Exception_1((nodeName + " Node Not Found in search"));
        }
    }
    

    function getChildNodeList_2(nodeName, nodeList) {
        local node = ::DomSearchHelper.getNode_2(nodeName, nodeList);
        return node.getChildNodes_0();
    }
    

    function getAllNodes_2(nodeName, nodeList) {
        local vector = ::DomSearchHelper.getAllNodesNoThrow_2(nodeName, nodeList);
        if ((vector == null)) {
            throw ::Exception().jinit_Exception_1((nodeName + " Node Not Found in search"));
        } else {
            return vector;
        }
    }
    

    function getAllNodesNoThrow_2(nodeName, nodeList) {
        local nodeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local numberOfNodes = nodeList.getLength_0();
        for (local index = 0; (index < numberOfNodes); index++) {
            local node = nodeList.item_1(index);
            if ((::jcall(node.getNodeName_0(), "compareTo_1", nodeName) == 0)) {
                nodeVector.add_1(node);
            }
        }
        return nodeVector;
    }
}


