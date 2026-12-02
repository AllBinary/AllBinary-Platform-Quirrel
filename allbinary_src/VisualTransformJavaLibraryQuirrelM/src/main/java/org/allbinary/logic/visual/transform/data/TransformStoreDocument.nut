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
// package org.allbinary.logic.visual.transform.data

::TransformStoreDocument <- class(::TransformHttpRequestDocument) {
    static jclassname = "TransformStoreDocument";
    static jpackage = "org.allbinary.logic.visual.transform.data";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_TransformStoreDocument() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_TransformStoreDocument_2(pageContext, weblisketSession) {
        ::TransformHttpRequestDocument.jinit_TransformHttpRequestDocument_2.call(this, pageContext, weblisketSession);
        this.initFields_TransformStoreDocument();
        try {
            local storeName = weblisketSession.getStoreName_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Using Session StoreName: " + storeName), this, this.commonStrings.CONSTRUCTOR);
            }
            this.getBaseNode_0().appendChild_1(::StoreFrontViewFactory.getInstance_1(storeName).toXmlNode_1(this.getDoc_0()));
            this.getBaseNode_0().appendChild_1(::RequestParams().jinit_RequestParams_1(pageContext.getRequest_0()).toXmlNode_1(this.getDoc_0()));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function jinit_TransformStoreDocument_1(searchRequest) {
        ::TransformHttpRequestDocument.jinit_TransformHttpRequestDocument_1.call(this, searchRequest);
        this.initFields_TransformStoreDocument();
        try {
            this.getBaseNode_0().appendChild_1(::StoreFrontViewFactory.getInstance_1(::jcall(searchRequest.getStoreFront_0(), "getName_0")).toXmlNode_1(this.getDoc_0()));
            this.getBaseNode_0().appendChild_1(searchRequest.getParams_0().getParamsNode_1(this.getDoc_0()));
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
        return this;
    }
}


