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

::ModDomHelper <- class(::JObject) {
    static jclassname = "ModDomHelper";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";

    function initFields_ModDomHelper() {
    }
    

    function jinit_ModDomHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ModDomHelper();
        return this;
    }
    

    function createTextNode_3(document, name, text) {
        local newValueNode = document.createElement_1(name);
        local newValueTextNode = document.createTextNode_1(text);
        newValueNode.appendChild_1(newValueTextNode);
        return newValueNode;
    }
    

    function createValueNode_2(document, text) {
        return ::ModDomHelper.createTextNode_3(document, ::DomData.staticGet_VALUE(), text);
    }
    

    function createNameNode_2(document, text) {
        return ::ModDomHelper.createTextNode_3(document, ::DomData.staticGet_NAME(), text);
    }
    

    function createIndexNode_2(document, index) {
        return ::ModDomHelper.createTextNode_3(document, ::DomData.staticGet_INDEX(), ::jcall(index, "toString_0"));
    }
    

    // jquirrel overload: Document String String String
    function createNameValueNodes_4_jo1(document, elementName, nameText, valueText) {
        local newNode = document.createElement_1(elementName);
        newNode.appendChild_1(::ModDomHelper.createNameNode_2(document, nameText));
        newNode.appendChild_1(::ModDomHelper.createValueNode_2(document, valueText));
        return newNode;
    }
    

    // jquirrel overload: Document String String
    function createNameValueNodes_3_jo1(document, elementNameAndNameText, valueText) {
        local newNode = ::ModDomHelper.createNameValueNodes_4(document, elementNameAndNameText, elementNameAndNameText, valueText);
        return newNode;
    }
    

    // jquirrel overload: Document String int String
    function createNameValueIndexNodes_4_jo1(document, elementNameAndNameText, index, valueText) {
        local newNode = ::ModDomHelper.createNameValueNodes_3(document, elementNameAndNameText, valueText);
        newNode.appendChild_1(::ModDomHelper.createIndexNode_2(document, index));
        return newNode;
    }
    

    // jquirrel overload: Document String HashMap
    function createNameValueNodes_3_jo2(document, rootNode, hashMap) {
        local node = document.createElement_1(rootNode);
        return ::ModDomHelper.createNameValueNodes_3(document, node, hashMap);
    }
    

    // jquirrel overload: Document Node HashMap
    function createNameValueNodes_3_jo3(document, node, hashMap) {
        local stringUtil = ::StringUtil.getInstance_0();
        local keySet = hashMap.keySet_0();
        local keyArray = keySet.toArray_0();
        local size = keyArray.len();
        for (local i = 0; (i < size); i++) {
            local objectKey = keyArray[i];
            local name = objectKey;
            local anyType = hashMap.get_1(objectKey);
            if ((anyType == null)) {
                local value = stringUtil.EMPTY_STRING;
                node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, name, value));
            } else if (::jinstanceof(anyType, "String")) {
                local value = stringUtil.getNonNull_1(anyType);
                node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, name, value));
            } else if (::jinstanceof(anyType, "HashMap")) {
                node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, name, hashMap));
            } else {
                throw ::Exception().jinit_Exception_1(("HashMap value is the wrong instance and is: " + ::ClassUtil.viewAll_2(anyType, ::CommonSeps.getInstance_0().NEW_LINE)));
            }
        }
        return node;
    }

    // Quirrel: Java overloads of createNameValueNodes_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function createNameValueNodes_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "Document String String")) return this.createNameValueNodes_3_jo1(jarg0, jarg1, jarg2);
        if (::jquirreloverload([jarg0, jarg1, jarg2], "Document String HashMap")) return this.createNameValueNodes_3_jo2(jarg0, jarg1, jarg2);
        return this.createNameValueNodes_3_jo3(jarg0, jarg1, jarg2);
    }
    

    // jquirrel overload: Document String String BasicArrayList
    function createNameValueNodes_4_jo2(document, rootNodeName, duplicateNodeName, valueVector) {
        local stringUtil = ::StringUtil.getInstance_0();
        local node = document.createElement_1(rootNodeName);
        local size = valueVector.size_0();
        for (local i = 0; (i < size); i++) {
            local value = stringUtil.getNonNull_1(valueVector.get_1(i));
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, duplicateNodeName, value));
        }
        return node;
    }

    // Quirrel: Java overloads of createNameValueNodes_4 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function createNameValueNodes_4(jarg0, jarg1, jarg2, jarg3) {
        if (::jquirreloverload([jarg0, jarg1, jarg2, jarg3], "Document String String String")) return this.createNameValueNodes_4_jo1(jarg0, jarg1, jarg2, jarg3);
        return this.createNameValueNodes_4_jo2(jarg0, jarg1, jarg2, jarg3);
    }
    

    // jquirrel overload: Document String String BasicArrayList
    function createNameValueIndexNodes_4_jo2(document, rootNodeName, duplicateNodeName, valueVector) {
        local stringUtil = ::StringUtil.getInstance_0();
        local node = document.createElement_1(rootNodeName);
        local size = valueVector.size_0();
        for (local index = 0; (index < size); index++) {
            local value = stringUtil.getNonNull_1(valueVector.get_1(index));
            node.appendChild_1(::ModDomHelper.createNameValueIndexNodes_4(document, duplicateNodeName, index, value));
        }
        return node;
    }

    // Quirrel: Java overloads of createNameValueIndexNodes_4 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function createNameValueIndexNodes_4(jarg0, jarg1, jarg2, jarg3) {
        if (::jquirreloverload([jarg0, jarg1, jarg2, jarg3], "Document String int String")) return this.createNameValueIndexNodes_4_jo1(jarg0, jarg1, jarg2, jarg3);
        return this.createNameValueIndexNodes_4_jo2(jarg0, jarg1, jarg2, jarg3);
    }
    

    // jquirrel overload: Document String HashMap
    function createNodeWithValueNodes_3_jo1(document, rootNode, hashMap) {
        local node = document.createElement_1(rootNode);
        return ::ModDomHelper.createNodeWithValueNodes_3(document, node, hashMap);
    }
    

    // jquirrel overload: Document Node HashMap
    function createNodeWithValueNodes_3_jo2(document, node, hashMap) {
        local stringUtil = ::StringUtil.getInstance_0();
        local keySet = hashMap.keySet_0();
        local keyArray = keySet.toArray_0();
        local size = keyArray.len();
        for (local i = 0; (i < size); i++) {
            local name = keyArray[i];
            local anyType = hashMap.get_1(name);
            local value = stringUtil.getNonNull_1(anyType);
            node.appendChild_1(::ModDomHelper.createTextNode_3(document, name, value));
        }
        return node;
    }

    // Quirrel: Java overloads of createNodeWithValueNodes_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function createNodeWithValueNodes_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "Document String HashMap")) return this.createNodeWithValueNodes_3_jo1(jarg0, jarg1, jarg2);
        return this.createNodeWithValueNodes_3_jo2(jarg0, jarg1, jarg2);
    }
}


