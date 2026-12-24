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
// package org.allbinary.logic.communication.http.file.upload

::AbFileUploadFactory <- class(::JObject) {
    static jclassname = "AbFileUploadFactory";
    static jpackage = "org.allbinary.logic.communication.http.file.upload";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbFileUploadFactory"];
    logUtil = null;

    function initFields_AbFileUploadFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::AbFileUploadFactory.jclinitstate[0] != 3) {
            ::jclinit(::AbFileUploadFactory);
            if (!("AbFileUploadFactory.instance" in ::jstatic)) {
                ::jstatic["AbFileUploadFactory.instance"] <- null;
                ::jstatic["AbFileUploadFactory.instance"] <- ::AbFileUploadFactory().jinit_AbFileUploadFactory_0();
            }
        }
        return ::jstatic["AbFileUploadFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AbFileUploadFactory.jclinitstate[0] != 3) ::jclinit(::AbFileUploadFactory);
        ::jstatic["AbFileUploadFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbFileUploadFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AbFileUploadFactory.staticGet_instance();
    }
    

    function jinit_AbFileUploadFactory_0() {
        if (::AbFileUploadFactory.jclinitstate[0] != 3) ::jclinit(::AbFileUploadFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbFileUploadFactory();
        return this;
    }
    

    function getFileItemStreamList_1(httpServletRequest) {
        try {
            local fileUpload = ::AbFileUpload().jinit_AbFileUpload_1(::AbFileItemFactory().jinit_AbFileItemFactory_0());
            local iterator = fileUpload.getItemIterator_1(httpServletRequest);
            local items = ::ArrayList().jinit_ArrayList_0();
            while (iterator.hasNext_0()) {
                local fileItemStream = iterator.next_0();
                ::HttpFileUploadUtil.log_1(fileItemStream);
                local fileItem = ::AbFileItem().jinit_AbFileItem_3(::jcall(fileItemStream, "getName_0"), fileItemStream.getFieldName_0(), ::jcall(::FileItemUtil.getInstance_0(), "getBytes_1", fileItemStream));
                items.add_1(fileItem);
            }
            return items;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "get()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getFileItemList_1(httpServletRequest) {
        try {
            local abFileUpload = ::AbFileUpload().jinit_AbFileUpload_1(::AbFileItemFactory().jinit_AbFileItemFactory_0());
            return abFileUpload.parseRequest_1(httpServletRequest);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "get()", e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
}


