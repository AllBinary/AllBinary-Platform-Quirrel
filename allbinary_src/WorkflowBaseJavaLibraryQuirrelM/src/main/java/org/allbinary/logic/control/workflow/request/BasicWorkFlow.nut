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
// package org.allbinary.logic.control.workflow.request

::BasicWorkFlow <- class(::JObject) {
    static jclassname = "BasicWorkFlow";
    static jpackage = "org.allbinary.logic.control.workflow.request";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    workFlowDoc = null;
    workFlowName = null;
    storeName = null;

    function initFields_BasicWorkFlow() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_BasicWorkFlow_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicWorkFlow();
        this.workFlowName = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.workFlowDoc = ::DomDocumentHelper.create_0();
        local workFlowNode = this.workFlowDoc.createElement_1(::WorkFlowData.getInstance_0().WORKFLOW);
        this.workFlowDoc.appendChild_1(workFlowNode);
        return this;
    }
    

    function jinit_BasicWorkFlow_2(hashMap, pageContext) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicWorkFlow();
        local weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, pageContext);
        this.storeName = weblisketSession.getStoreName_0();
        local requestHashMap = ::RequestParams().jinit_RequestParams_1(pageContext).toHashMap_0();
        this.workFlowName = requestHashMap.get_1(::WorkFlowData.getInstance_0().NAME);
        this.workFlowDoc = ::DomDocumentHelper.create_1(requestHashMap.get_1(::WorkFlowData.getInstance_0().DATA));
        return this;
    }
    

    function jinit_BasicWorkFlow_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicWorkFlow();
        this.workFlowName = hashMap.get_1(::WorkFlowData.getInstance_0().NAME);
        this.storeName = hashMap.get_1(::StoreFrontData.getInstance_0().NAME);
        this.workFlowDoc = ::DomDocumentHelper.create_1(hashMap.get_1(::WorkFlowData.getInstance_0().DATA));
        return this;
    }
    

    function getName_0() {
        return this.workFlowName;
    }
    

    function getStoreName_0() {
        return this.storeName;
    }
    

    function getKey_0() {
        return this.getName_0();
    }
    

    function toVector_0() {
        local values = ::BasicArrayListD().jinit_BasicArrayListD_0();
        values.add_1(this.workFlowName);
        values.add_1(this.storeName);
        values.add_1(::XmlDocumentHelper.toString_1(this.workFlowDoc));
        local calendar = ::Calendar.getInstance_0();
        local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
        values.add_1(time);
        values.add_1(time);
        return values;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::WorkFlowData.getInstance_0().NAME, this.workFlowName);
        hashMap.put_2(::StoreFrontData.getInstance_0().NAME, this.storeName);
        hashMap.put_2(::WorkFlowData.getInstance_0().DATA, ::XmlDocumentHelper.toString_1(this.workFlowDoc));
        local calendar = ::Calendar.getInstance_0();
        local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
        hashMap.put_2(::EntryData.getInstance_0().LASTMODIFIED, time);
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        try {
            local hashMap = this.toHashMap_0();
            local keySet = hashMap.keySet_0();
            local node = document.createElement_1(::WorkFlowData.getInstance_0().WORKFLOW);
            local nameArray = keySet.toArray_0();
            local size = nameArray.len();
            for (local index = 0; (index < size); index++) {
                local name = nameArray[index];
                local value = hashMap.get_1(name);
                node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, name, value));
            }
            return node;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "toXmlNode()", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toXmlDoc_0() {
        try {
            return this.workFlowDoc;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "toXmlDoc()", e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function isValid_0() {
        try {
            local returnBoolean = true;
            if ((this.workFlowName == null)) {
                returnBoolean = false;
            }
            return returnBoolean;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to validate", this, this.commonStrings.IS_VALID, e);
            }
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function validationInfo_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            if ((this.workFlowName == null)) {
                stringBuffer.append_1("No WorkFlow name specified.");
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Getting Validation Info";
            } else {
                throw jcaught3;
            }
        }
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
}


