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
// package org.allbinary.dom

::DomHelper <- class(::JObject) {
    static jclassname = "DomHelper";
    static jpackage = "org.allbinary.dom";
    static jinterfaces = " ";
    static jclinitstate = [0, "DomHelper"];
    logUtil = null;

    function initFields_DomHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::DomHelper.jclinitstate[0] != 3) {
            ::jclinit(::DomHelper);
            if (!("DomHelper.instance" in ::jstatic)) {
                ::jstatic["DomHelper.instance"] <- null;
                ::jstatic["DomHelper.instance"] <- ::DomHelper().jinit_DomHelper_0();
            }
        }
        return ::jstatic["DomHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::DomHelper.jclinitstate[0] != 3) ::jclinit(::DomHelper);
        ::jstatic["DomHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DomHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DomHelper.staticGet_instance();
    }
    

    function jinit_DomHelper_0() {
        if (::DomHelper.jclinitstate[0] != 3) ::jclinit(::DomHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DomHelper();
        return this;
    }
    

    function createDocument_0() {
        try {
            local factory = ::DocumentBuilderFactory.newInstance_0();
            local builder = factory.newDocumentBuilder_0();
            local document = builder.newDocument_0();
            return document;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function createDocument_1(xmlFile) {
        try {
            local factory = ::DocumentBuilderFactory.newInstance_0();
            local builder = factory.newDocumentBuilder_0();
            local document = builder.parse_1(xmlFile);
            return document;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function toString_1(document) {
        try {
            local domSource = ::DOMSource().jinit_DOMSource_1(document);
            local byteArrayOutputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            local streamResult = ::StreamResult().jinit_StreamResult_1(byteArrayOutputStream);
            local copyTransformerFactory = ::TransformerFactory.newInstance_0();
            local copyTransformer = copyTransformerFactory.newTransformer_0();
            copyTransformer.transform_2(domSource, streamResult);
            return ::jcall(byteArrayOutputStream, "toString_0");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            throw e;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function save_2(file, document) {
        try {
            local copyTransformerFactory = ::TransformerFactory.newInstance_0();
            local copyTransformer = copyTransformerFactory.newTransformer_0();
            local domSource = ::DOMSource().jinit_DOMSource_1(document);
            file.createNewFile_0();
            local streamResult = ::StreamResult().jinit_StreamResult_1(file);
            copyTransformer.transform_2(domSource, streamResult);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            throw e;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function getChildNodeList_2(nodeName, nodeList) {
        local numberOfNodes = nodeList.getLength_0();
        for (local index = 0; (index < numberOfNodes); index++) {
            local node = nodeList.item_1(index);
            if ((::jcall(node.getNodeName_0(), "compareTo_1", nodeName) == 0)) {
                return node.getChildNodes_0();
            }
        }
        throw ::Exception().jinit_Exception_1((nodeName + " Node Not Found"));
    }
    

    function getChildrenWithoutTextNodes_2(nodeName, nodeList) {
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local childNodeList = this.getChildNodeList_2(nodeName, nodeList);
        local numberOfChildren = childNodeList.getLength_0();
        for (local index = 0; (index < numberOfChildren); index++) {
            local node = childNodeList.item_1(index);
            if ((node.getNodeType_0() != ::Node.staticGet_TEXT_NODE())) {
                list.add_1(node);
            }
        }
        return list;
    }
    

    function getWithoutTextNodes_1(nodeList) {
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local numberOfChildren = nodeList.getLength_0();
        for (local index = 0; (index < numberOfChildren); index++) {
            local node = nodeList.item_1(index);
            if ((node.getNodeType_0() != ::Node.staticGet_TEXT_NODE())) {
                list.add_1(node);
            }
        }
        return list;
    }
    

    // jquirrel overload: String NodeList
    function searchNodeList_2_jo1(nodeName, nodeList) {
        local numberOfNodes = nodeList.getLength_0();
        for (local index = 0; (index < numberOfNodes); index++) {
            local node = nodeList.item_1(index);
            this.logUtil.putF_3(("NodeName: " + ::jstr(node.getNodeName_0())), this, "searchNodeList");
            if ((::jcall(node.getNodeName_0(), "compareTo_1", nodeName) == 0)) {
                return node;
            }
        }
        throw ::Exception().jinit_Exception_1((nodeName + " Node Not Found in search"));
    }
    

    // jquirrel overload: String BasicArrayList
    function searchNodeList_2_jo2(nodeName, nodeList) {
        local numberOfNodes = nodeList.size_0();
        for (local index = 0; (index < numberOfNodes); index++) {
            local node = nodeList.get_1(index);
            this.logUtil.putF_3(("NodeName: " + ::jstr(node.getNodeName_0())), this, "searchNodeList");
            if ((::jcall(node.getNodeName_0(), "compareTo_1", nodeName) == 0)) {
                return node;
            }
        }
        throw ::Exception().jinit_Exception_1((nodeName + " Node Not Found in search"));
    }

    // Quirrel: Java overloads of searchNodeList_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function searchNodeList_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "String NodeList")) return this.searchNodeList_2_jo1(jarg0, jarg1);
        return this.searchNodeList_2_jo2(jarg0, jarg1);
    }
}


