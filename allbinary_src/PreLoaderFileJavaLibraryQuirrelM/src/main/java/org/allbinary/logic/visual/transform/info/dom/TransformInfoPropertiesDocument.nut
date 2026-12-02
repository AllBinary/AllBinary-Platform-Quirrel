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
// package org.allbinary.logic.visual.transform.info.dom

::TransformInfoPropertiesDocument <- class(::JObject) {
    static jclassname = "TransformInfoPropertiesDocument";
    static jpackage = "org.allbinary.logic.visual.transform.info.dom";
    static jinterfaces = " ";
    logUtil = null;
    document = null;

    function initFields_TransformInfoPropertiesDocument() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_TransformInfoPropertiesDocument_1(filePath) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoPropertiesDocument();
        local xmlFile = ::AbFile.createAbFile_1(filePath);
        this.document = ::DomDocumentFileHelper.createDocument_1(xmlFile);
        return this;
    }
    

    function toTransformInfoPropertiesHashMap_0() {
        try {
            local transformInfoPropertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            local transformInfosNode = this.document.getElementsByTagName_1(::TransformInfosData.getInstance_0().NAME).item_1(0);
            local transformInfosChildNodeList = transformInfosNode.getChildNodes_0();
            local transformInfoNodeVector = ::DomSearchHelper.getAllNodes_2(::TransformInfoData.getInstance_0().NAME, transformInfosChildNodeList);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Size: " + ::jstr(transformInfoNodeVector.size_0())), this, "toTransformInfoPropertiesHashMap()");
            }
            local size = transformInfoNodeVector.size_0();
            local node = null;
            local transformInfoProperties = null;
            for (local index = 0; (index < size); index++) {
                node = transformInfoNodeVector.get_1(index);
                transformInfoProperties = ::TransformInfoPropertiesFactory.getInstance_0().getInstance_1(node);
                transformInfoPropertiesHashMap.put_2(::jcall(transformInfoProperties, "getName_0"), transformInfoProperties);
            }
            return transformInfoPropertiesHashMap;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "toTransformInfoPropertiesHashMap()", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


