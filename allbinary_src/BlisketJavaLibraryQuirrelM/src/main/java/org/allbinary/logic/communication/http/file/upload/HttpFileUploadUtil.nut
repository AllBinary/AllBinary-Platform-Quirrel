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

::HttpFileUploadUtil <- class(::JObject) {
    static jclassname = "HttpFileUploadUtil";
    static jpackage = "org.allbinary.logic.communication.http.file.upload";
    static jinterfaces = " ";
    static jclinitstate = [0, "HttpFileUploadUtil"];
    logUtil = null;

    function initFields_HttpFileUploadUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::HttpFileUploadUtil.jclinitstate[0] != 3) {
            ::jclinit(::HttpFileUploadUtil);
            if (!("HttpFileUploadUtil.instance" in ::jstatic)) {
                ::jstatic["HttpFileUploadUtil.instance"] <- null;
                ::jstatic["HttpFileUploadUtil.instance"] <- ::HttpFileUploadUtil().jinit_HttpFileUploadUtil_0();
            }
        }
        return ::jstatic["HttpFileUploadUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::HttpFileUploadUtil.jclinitstate[0] != 3) ::jclinit(::HttpFileUploadUtil);
        ::jstatic["HttpFileUploadUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HttpFileUploadUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::HttpFileUploadUtil.staticGet_instance();
    }
    

    function jinit_HttpFileUploadUtil_0() {
        if (::HttpFileUploadUtil.jclinitstate[0] != 3) ::jclinit(::HttpFileUploadUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HttpFileUploadUtil();
        return this;
    }
    

    function isValid_1(anyType) {
        if (((anyType != null) && !(::jinstanceof(anyType, "String")))) {
            if (::jinstanceof(anyType, "FileItem")) {
                return true;
            } else {
                throw ::Exception().jinit_Exception_1(("Object Not Instance Of FileItem but is: " + ::ClassUtil.viewAll_2(anyType, ::CommonSeps.getInstance_0().NEW_LINE)));
            }
        }
        return false;
    }
    

    // jquirrel overload: FileItemStream
    function log_1_jo1(fileItem) {
        if (::HttpFileUploadUtil.jclinitstate[0] != 3) ::jclinit(::HttpFileUploadUtil);
        local logUtil = ::LogUtil.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        stringBuffer.append_1("FileItem Log:");
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1("Content Type:");
        stringBuffer.append_1(fileItem.getContentType_0());
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1("Field Name:");
        stringBuffer.append_1(fileItem.getFieldName_0());
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1("Name:");
        stringBuffer.append_1(::jcall(fileItem, "getName_0"));
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1("Size:");
        stringBuffer.append_1(" Not Calculated Yet");
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTP)) {
            logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::HttpFileUploadUtil.getInstance_0(), "log()");
        }
    }
    

    // jquirrel overload: FileItem
    function log_1_jo2(fileItem) {
        if (::HttpFileUploadUtil.jclinitstate[0] != 3) ::jclinit(::HttpFileUploadUtil);
        local logUtil = ::LogUtil.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        stringBuffer.append_1("FileItem Log:");
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1("Content Type:");
        stringBuffer.append_1(fileItem.getContentType_0());
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1("Field Name:");
        stringBuffer.append_1(fileItem.getFieldName_0());
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1("Name:");
        stringBuffer.append_1(::jcall(fileItem, "getName_0"));
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1("Size:");
        stringBuffer.appendlong_1(fileItem.getSize_0());
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
            logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::HttpFileUploadUtil.getInstance_0(), "log()");
        }
    }

    // Quirrel: Java overloads of log_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function log_1(jarg0) {
        if (::jquirreloverload([jarg0], "FileItemStream")) return this.log_1_jo1(jarg0);
        return this.log_1_jo2(jarg0);
    }
}


