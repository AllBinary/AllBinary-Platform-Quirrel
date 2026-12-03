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

//Note: if request is destroyed or messed up this will not work. Use fileRequestParams
::RequestParams <- class(::JObject) {
    static jclassname = "RequestParams";
    static jpackage = "org.allbinary.logic.communication.http.request";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    map = null;
    KEY = null;
    VALUE = null;

    function initFields_RequestParams() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        this.KEY = "Key: ";
        this.VALUE = " Value: ";
    }
    

    function jinit_RequestParams_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RequestParams();
        this.logUtil.putF_3("New RequestParams Size: 0", this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    // jquirrel overload: HttpServletRequest
    function jinit_RequestParams_1_jo1(request) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RequestParams();
        this.map = request.getParameterMap_0();
        this.logUtil.putF_3(("RequestParams Size: " + ::jstr(this.getMap_0().keySet_0().size_0())), this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    // jquirrel overload: PageContext
    function jinit_RequestParams_1_jo2(pageContext) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RequestParams();
        this.map = pageContext.getRequest_0().getParameterMap_0();
        this.logUtil.putF_3(("Request Params Size: " + ::jstr(this.getMap_0().keySet_0().size_0())), this, this.commonStrings.CONSTRUCTOR);
        return this;
    }

    // Quirrel: Java overloads of jinit_RequestParams_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_RequestParams_1(jarg0) {
        if (::jquirreloverload([jarg0], "HttpServletRequest")) return this.jinit_RequestParams_1_jo1(jarg0);
        return this.jinit_RequestParams_1_jo2(jarg0);
    }
    

    function setMap_1(map) {
        this.map = map;
    }
    

    function getMap_0() {
        return this.map;
    }
    

    function toXmlNode_1(document) {
        try {
            local node = document.createElement_1(::RequestData.staticGet_REQUEST());
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            local keys = this.map.keySet_0();
            local keyArray = keys.toArray_0();
            local size = keyArray.len();
            for (local i = 0; (i < size); i++) {
                local key = keyArray[i];
                local values = this.map.get_1(key);
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(this.KEY);
                stringBuffer.append_1(key);
                stringBuffer.append_1(this.VALUE);
                stringBuffer.append_1(values[0]);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "toXmlNode(document)");
                node.appendChild_1(::ModDomHelper.createNameValueNodes_4(document, ::RequestData.staticGet_PARAMETER(), ::jnewstring(key), ::jnewstring(values[0])));
            }
            return node;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "toXmlNode(document)", e);
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local keys = this.map.keySet_0();
        local keyArray = keys.toArray_0();
        local size = keyArray.len();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        for (local i = 0; (i < size); i++) {
            local key = keyArray[i];
            local values = this.map.get_1(key);
            hashMap.put_2(::jnewstring(key), ::jnewstring(values[0]));
        }
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1("RequestParams: ");
        stringBuffer.append_1(::jcall(this.map, "toString_0"));
        stringBuffer.append_1("\ntoHashMap: ");
        stringBuffer.append_1(::jcall(hashMap, "toString_0"));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "toHashMap()");
        return hashMap;
    }
}


