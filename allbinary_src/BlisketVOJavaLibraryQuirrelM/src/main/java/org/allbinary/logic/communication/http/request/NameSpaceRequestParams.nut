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
// package org.allbinary.logic.communication.http.request

//containing string values and other hashmaps of the like
::NameSpaceRequestParams <- class(::RequestParams) {
    static jclassname = "NameSpaceRequestParams";
    static jpackage = "org.allbinary.logic.communication.http.request";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_NameSpaceRequestParams() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_NameSpaceRequestParams_0() {
        ::RequestParams.jinit_RequestParams_0.call(this);
        this.initFields_NameSpaceRequestParams();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3("Constructing empty", this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    // jquirrel overload: HttpServletRequest
    function jinit_NameSpaceRequestParams_1_jo1(httpServletRequest) {
        ::RequestParams.jinit_RequestParams_1.call(this, httpServletRequest);
        this.initFields_NameSpaceRequestParams();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3("Constructing from HttpServletRequest", this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    // jquirrel overload: PageContext
    function jinit_NameSpaceRequestParams_1_jo2(pageContext) {
        ::RequestParams.jinit_RequestParams_1.call(this, pageContext);
        this.initFields_NameSpaceRequestParams();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3("Constructing from PageContext", this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }

    // Quirrel: Java overloads of jinit_NameSpaceRequestParams_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_NameSpaceRequestParams_1(jarg0) {
        if (::jquirreloverload([jarg0], "HttpServletRequest")) return this.jinit_NameSpaceRequestParams_1_jo1(jarg0);
        return this.jinit_NameSpaceRequestParams_1_jo2(jarg0);
    }
    

    function createPackageNode_3(document, packageName, packagePropertiesHashMap) {
        local node = document.createElement_1(packageName);
        local propertyKeySet = packagePropertiesHashMap.keySet_0();
        local propertyKeySetArray = propertyKeySet.toArray_0();
        local size = propertyKeySetArray.len();
        for (local index = 0; (index < size); index++) {
            local propertyName = propertyKeySetArray[index];
            local propertyValue = packagePropertiesHashMap.get_1(propertyName);
            local propertyNode = ::ModDomHelper.createTextNode_3(document, propertyName, propertyValue);
            node.appendChild_1(propertyNode);
        }
        return node;
    }
    

    function createPackageMultiNode_4(document, nameSpaceRequestParam, packageName, packagePropertiesHashMap) {
        local beginIndex = ::jcall(packageName, "indexOf_1", '[');
        local indexValue = ::jcall(packageName, "substring_2", ::jint(beginIndex + 1), ::jint(::jcall(packageName, "length_0") - 1));
        local multiElementPackage = ::jcall(packageName, "substring_2", 0, beginIndex);
        local selectedValue = nameSpaceRequestParam.getValue_0();
        local propertyValue = packagePropertiesHashMap.get_1(::DomData.staticGet_VALUE());
        if ((::jcall(propertyValue, "compareTo_1", ::NameSpaceRequestParamData.staticGet_VALUE()) != 0)) {
            selectedValue = propertyValue;
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3(((((("\nAppending Multinode Element: " + multiElementPackage) + "[") + indexValue) + "] ") + selectedValue), this, "createPackageMultiNode");
        }
        local nextNode = ::ModDomHelper.createNameValueNodes_3(document, multiElementPackage, selectedValue);
        local indexNode = ::ModDomHelper.createTextNode_3(document, ::DomData.staticGet_INDEX(), indexValue);
        nextNode.appendChild_1(indexNode);
        return nextNode;
    }
    

    function getRootNode_3(rootElementPackage, packagePropertiesHashMap, document) {
        local rootNode = ::DomSearchHelper.getNodeNoThrow_2(rootElementPackage, document.getChildNodes_0());
        if ((rootNode == null)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                this.logUtil.putF_3((((("\nAppending Document Root: " + "\nElementName: ") + rootElementPackage) + "\nProperties: ") + ::jcall(packagePropertiesHashMap, "toString_0")), this, "getRootNode");
            }
            local node = this.createPackageNode_3(document, rootElementPackage, packagePropertiesHashMap);
            document.appendChild_1(node);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                this.logUtil.putF_3(("\nAppended Document Created: " + ::XmlDocumentHelper.toString_1(document)), this, "getRootNode");
            }
            return node;
        } else {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                this.logUtil.putF_3("\nUsing Existing Root Node", this, "getRootNode");
            }
            return rootNode;
        }
    }
    

    function addNewProperties_3(document, node, nextPackagePropertiesHashMap) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("\nAdding Any New Properties: ").append_1(::jcall(nextPackagePropertiesHashMap, "toString_0")).append_1("\nto node: ").append_1(node.getNodeName_0()), "toString_0"), this, "addNewProperties");
        }
        local propertyNameSet = nextPackagePropertiesHashMap.keySet_0();
        local propertyNameSetArray = propertyNameSet.toArray_0();
        local size = propertyNameSetArray.len();
        for (local index = 0; (index < size); index++) {
            local nextPropertyName = propertyNameSetArray[index];
            local propertyValue = ::StringUtil.getInstance_0().getNonNull_1(nextPackagePropertiesHashMap.get_1(nextPropertyName));
            local valueNode = ::DomSearchHelper.getNodeNoThrow_2(nextPropertyName, node.getChildNodes_0());
            if ((valueNode != null)) {
                local existingElementNodeTextNodeValue = ::DomNodeHelper.getTextNodeValue_1(valueNode);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                    this.logUtil.putF_3((((((((("\nIf property: \"" + nextPropertyName) + " is the same as:\n") + "Node: ") + ::jstr(node.getNodeName_0())) + " then: ") + propertyValue) + "==") + existingElementNodeTextNodeValue), this, "addNewProperties");
                }
                if ((::jcall(propertyValue, "compareTo_1", existingElementNodeTextNodeValue) != 0)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                        this.logUtil.putF_3("At least one Property from NameSpaceRequest Package was different from Node", this, "addNewProperties");
                    }
                    throw ::Exception().jinit_Exception_1("Property Modifications Should Not Occur");
                }
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                    this.logUtil.putF_3(((("Adding a new Property: " + nextPropertyName) + "=") + propertyValue), this, "addNewProperties");
                }
                local newPropertyNode = ::ModDomHelper.createTextNode_3(document, nextPropertyName, propertyValue);
                node.appendChild_1(newPropertyNode);
            }
        }
        return node;
    }
    

    function isElementValueTextNodeEqual_2(nextPackagePropertiesHashMap, node) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3(((("\nComparing the value property in: " + ::jcall(nextPackagePropertiesHashMap, "toString_0")) + "\nto node child leaves of node: ") + ::jstr(node.getNodeName_0())), this, "isElementValueTextNodeEqual");
        }
        local propertyValue = nextPackagePropertiesHashMap.get_1(::DomData.staticGet_VALUE());
        local valueNode = ::DomSearchHelper.getNodeNoThrow_2(::DomData.staticGet_VALUE(), node.getChildNodes_0());
        if ((valueNode != null)) {
            local existingElementNodeTextNodeValue = ::DomNodeHelper.getTextNodeValue_1(valueNode);
            if ((::jcall(propertyValue, "compareTo_1", existingElementNodeTextNodeValue) == 0)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                    this.logUtil.putF_3("Value Node is the same", this, "isElementValueTextNodeEqual");
                }
                return true;
            }
        } else {
            return true;
        }
        return false;
    }
    

    function isElementValueTextNodeUnique_2(nextPackagePropertiesHashMap, elementNodeVector) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3((("\nComparing Properties of: " + ::jstr(elementNodeVector.size_0())) + " Nodes"), this, "isElementValueTextNodeUnique");
        }
        local size = elementNodeVector.size_0();
        for (local index = 0; (index < size); index++) {
            local existingElementNode = elementNodeVector.get_1(index);
            if (this.isElementValueTextNodeEqual_2(nextPackagePropertiesHashMap, existingElementNode)) {
                return index;
            }
        }
        return ::jint(-1);
    }
    

    function addChildren_3(document, rootNode, nameSpaceRequestParam) {
        local node = rootNode;
        local packageVector = nameSpaceRequestParam.getPackages_0();
        local size = packageVector.size_0();
        for (local index = 1; (index < size); index++) {
            local nextPackageName = packageVector.get_1(index);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("\nTrying to Add Child to Node: ").append_1(node.getNodeName_0()).append_1("\nwith new PackageName: ").append_1(nextPackageName), "toString_0"), this, "addChildren");
            }
            local nextPackagePropertiesHashMap = nameSpaceRequestParam.getPackageProperties_1(index);
            local elementNodeVector = ::DomSearchHelper.getAllNodesNoThrow_2(nextPackageName, node.getChildNodes_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                this.logUtil.putF_3((("\nDocument Contains " + ::jstr(elementNodeVector.size_0())) + " Node(s) With Same Name"), this, "addChildren");
            }
            local isElementValueTextNodeUniqueIndex = this.isElementValueTextNodeUnique_2(nextPackagePropertiesHashMap, elementNodeVector);
            if (((((elementNodeVector.size_0() == 0) || (isElementValueTextNodeUniqueIndex == ::jint(-1)))) && !::jcall(nextPackageName, "endsWith_1", ::CommonSeps.getInstance_0().BRACKET_CLOSE))) {
                local nextNode = this.createPackageNode_3(document, nextPackageName, nextPackagePropertiesHashMap);
                node.appendChild_1(nextNode);
                node = nextNode;
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                    this.logUtil.putF_3(("\nAppended Package: " + ::jstr(node.getNodeName_0())), this, "addChildren");
                    this.logUtil.putF_3(("\nAppended Document Created: " + ::XmlDocumentHelper.toString_1(document)), this, "addChildren");
                }
            } else if (::jcall(nextPackageName, "endsWith_1", ::CommonSeps.getInstance_0().BRACKET_CLOSE)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                    this.logUtil.putF_3("Package is MultiNode: just append", this, "addChildren");
                }
                local nextNode = this.createPackageMultiNode_4(document, nameSpaceRequestParam, nextPackageName, nextPackagePropertiesHashMap);
                node.appendChild_1(nextNode);
                node = nextNode;
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                    this.logUtil.putF_3(("\nAppended Multinode Element: " + ::XmlDocumentHelper.toString_1(document)), this, "addChildren");
                }
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                    this.logUtil.putF_3("Value Node already exists: Now compare (properties to leaf nodes)", this, "addChildren");
                }
                local nodeNameDuplicateNode = elementNodeVector.get_1(isElementValueTextNodeUniqueIndex);
                node = this.addNewProperties_3(document, nodeNameDuplicateNode, nextPackagePropertiesHashMap);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                    this.logUtil.putF_3("\nDuplicate Node Found: Moving to next child ^", this, "addChildre");
                }
            }
        }
        return document;
    }
    

    function addNameSpace_3(key, value, document) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("NameSpace key: ").append_1(key).append_1(" Value: ").append_1(value), "toString_0"), this, "addNameSpace");
        }
        local nameSpaceRequestParam = ::NameSpaceRequestParam().jinit_NameSpaceRequestParam_2(key, value);
        local packageVector = nameSpaceRequestParam.getPackages_0();
        local size = packageVector.size_0();
        for (local index = 0; (index < size); index++) {
            local packageName = packageVector.get_1(index);
            local packagePropertiesHashMap = nameSpaceRequestParam.getPackageProperties_1(::jcall(packageVector, "indexOf_1", packageName));
            local rootNode = this.getRootNode_3(packageName, packagePropertiesHashMap, document);
            if ((index < ::jint(size - 1))) {
                return this.addChildren_3(document, rootNode, nameSpaceRequestParam);
            }
        }
        return document;
    }
    

    function toHashMap_0() {
        local document = ::DomDocumentHelper.create_0();
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local keys = this.getMap_0().keySet_0();
        local keyArray = keys.toArray_0();
        local keySize = keyArray.len();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3(("NameSpace Request Size: " + ::jstr(keys.size_0())), this, "toHashMap");
        }
        for (local i = 0; (i < keySize); i++) {
            local key = keyArray[i];
            local anyType = this.getMap_0().get_1(key);
            local className = ::jcall(::jgetclass(anyType), "getName_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                this.logUtil.putF_3(("Request Param Class: " + className), this, "toHashMap");
            }
            if (::jinstanceof(this.getMap_0().get_1(key), "String")) {
                local value = this.getMap_0().get_1(key);
                if ((::jcall(key, "indexOf_1", ::NameSpaceRequestParamData.staticGet_NAME()) < 0)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                        this.logUtil.putF_3(((("Not NameSpace key: " + key) + " Value: ") + value), this, "toHashMap()");
                    }
                    hashMap.put_2(::jnewstring(key), ::jnewstring(value));
                } else {
                    document = this.addNameSpace_3(::jnewstring(key), ::jnewstring(value), document);
                }
            } else if (::jinstanceof(this.getMap_0().get_1(key), "")) {
                local values = this.getMap_0().get_1(key);
                if ((::jcall(key, "indexOf_1", ::NameSpaceRequestParamData.staticGet_NAME()) < 0)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                        this.logUtil.putF_3(((("Not NameSpace key: " + key) + " Value: ") + values[0]), this, "toHashMap()");
                    }
                    hashMap.put_2(::jnewstring(key), ::jnewstring(values[0]));
                } else {
                    document = this.addNameSpace_3(::jnewstring(key), ::jnewstring(values[0]), document);
                }
            }
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            this.logUtil.putF_3(((((("NameSpaceRequestParams: " + ::jcall(this.getMap_0(), "toString_0")) + "\ntoHashMap(): ") + ::jcall(hashMap, "toString_0")) + "\nDocument Created: ") + ::XmlDocumentHelper.toString_1(document)), this, "toHashMap()");
        }
        hashMap.put_2(::NameSpaceRequestParamData.staticGet_DOCUMENT(), document);
        return hashMap;
    }
}


