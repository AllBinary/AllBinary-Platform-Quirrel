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

::MultipartRequestParams <- class(::RequestParams) {
    static jclassname = "MultipartRequestParams";
    static jpackage = "org.allbinary.logic.communication.http.request";
    static jinterfaces = " ";
    logUtil = null;
    special = false;

    function initFields_MultipartRequestParams() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.special = false;
    }
    

    // jquirrel overload: HttpServletRequest
    function jinit_MultipartRequestParams_1_jo1(request) {
        ::RequestParams.jinit_RequestParams_0.call(this);
        this.initFields_MultipartRequestParams();
        this.processMultipartRequest_1(request);
        return this;
    }
    

    // jquirrel overload: PageContext
    function jinit_MultipartRequestParams_1_jo2(pageContext) {
        ::RequestParams.jinit_RequestParams_0.call(this);
        this.initFields_MultipartRequestParams();
        this.processMultipartRequest_1(pageContext.getRequest_0());
        return this;
    }

    // Quirrel: Java overloads of jinit_MultipartRequestParams_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_MultipartRequestParams_1(jarg0) {
        if (::jquirreloverload([jarg0], "HttpServletRequest")) return this.jinit_MultipartRequestParams_1_jo1(jarg0);
        return this.jinit_MultipartRequestParams_1_jo2(jarg0);
    }
    

    function setSpecial_0() {
        this.special = true;
    }
    

    function processMultipartRequest_1(request) {
        try {
            local specialRequest = ::StdUtil.getInstance_0().createHashMap_0();
            local multipartRequestList = ::AbFileUploadFactory.getInstance_0().getFileItemStreamList_1(request);
            if ((multipartRequestList != null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                    this.logUtil.putF_3(("FileItem List Size: " + ::jstr(multipartRequestList.size_0())), this, "processMultipartRequest()");
                }
                local fileItemArray = multipartRequestList.toArray_0();
                local size = fileItemArray.len();
                for (local index = 0; (index < size); index++) {
                    local fileItem = fileItemArray[index];
                    local name = ::jcall(fileItem, "getName_0");
                    if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", name)) {
                        specialRequest.put_2(fileItem.getFieldName_0(), fileItem.getString_0());
                    } else {
                        specialRequest.put_2(fileItem.getFieldName_0(), fileItem);
                    }
                }
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                    this.logUtil.putF_3(("Special Request Data: " + ::jcall(specialRequest, "toString_0")), this, "processMultipartRequest()");
                }
                this.setSpecial_0();
                this.setMap_1(specialRequest);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "InvalidContentTypeException")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                this.logUtil.putF_3("Using Normal RequestParams", this, "processMultipartRequest()");
            }
            ::RequestParams.setMap_1.call(this, request.getParameterMap_0());
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUESTERROR)) {
                this.logUtil.putF_3("Should Not Occur", this, "processMultipartRequest()");
            }
            ::RequestParams.setMap_1.call(this, request.getParameterMap_0());
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toHashMap_0() {
        if (this.special) {
            return this.getMap_0();
        } else {
            return ::RequestParams.toHashMap_0.call(this);
        }
    }
}


