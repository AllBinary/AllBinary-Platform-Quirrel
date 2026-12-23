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
// package org.allbinary.servlet.file

::UploadFileServlet <- class(::HttpServlet) {
    static jclassname = "UploadFileServlet";
    static jpackage = "org.allbinary.servlet.file";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    requestHashMap = null;
    fileName = null;

    function initFields_UploadFileServlet() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }

    function jinit_UploadFileServlet_0() {
        ::HttpServlet.jinit_HttpServlet_0.call(this);
        this.initFields_UploadFileServlet();
        return this;
    }
    

    function processRequest_2(request, response) {
        local isError = false;
        local inputStream = null;
        local jthrown0 = null; local jfin0 = null; local jret0 = null;
        try {
            try {
            ::BlisketServletUtil.getInstance_0().init_1(request);
            this.requestHashMap = ::MultipartRequestParams().jinit_MultipartRequestParams_1(request).toHashMap_0();
            local filePath = this.requestHashMap.get_1(::FileUploadData.getInstance_0().UPLOAD_TO_FILE_PATH);
            if ((filePath == null)) {
                isError = true;
                response.sendError_1(::HttpServletResponse.staticGet_SC_NOT_FOUND());
                { jret0 = null; jfin0 = "r:"; throw ::jfinallyjump; }
            }
            local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
            local authenticationHelper = ::AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(hashMap, request);
            if (authenticationHelper.isAuthenticated_0()) {
                if (::AuthenticationHelperUtil.getInstance_0().isAuthorized_2(authenticationHelper, filePath)) {
                    this.saveFile_1(filePath);
                    response.setContentType_1("text/plain");
                    response.getOutputStream_0().write_1(::jcall("OK!", "getBytes_0"));
                } else {
                    isError = true;
                    response.sendError_2(::HttpServletResponse.staticGet_SC_UNAUTHORIZED(), "You are not Authorized");
                }
            } else {
                isError = true;
                response.sendError_2(::HttpServletResponse.staticGet_SC_UNAUTHORIZED(), "Please Login");
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "processRequest()", e);
            }
            isError = true;
            response.sendError_1(::HttpServletResponse.staticGet_SC_NOT_FOUND());
            } else {
                throw jcaught0;
            }
        }
        } catch (jfinally0) {
            if (jfinally0 != ::jfinallyjump) jthrown0 = jfinally0;
        }
            if (!isError) {
                ::StreamUtil.getInstance_0().close_1(response.getOutputStream_0());
            }
            if (!::StreamUtil.getInstance_0().close_1(inputStream)) {
            }
        if (jthrown0 != null) throw jthrown0;
        if (jfin0 != null) {
            if (jfin0 == "r:") return jret0;
        }
    }
    

    function saveFile_1(filePath) {
        local fileOutputStream = null;
        local jthrown1 = null;
        try {
            try {
            local fileItem = this.requestHashMap.get_1(::FileUploadData.getInstance_0().FILE_DATA);
            if (((fileItem != null) && (fileItem.getSize_0() > 1))) {
                this.fileName = ::HttpRequestUtil.getInstance_0().generateFileName_1(::jcall(fileItem, "getName_0"));
                if ((::jcall(filePath, "endsWith_1", "/") || ::jcall(filePath, "endsWith_1", "\\"))) {
                    filePath = (filePath + this.fileName);
                }
                local file = ::AbFile.createAbFile_1((::URLGLOBALS.getWebappPath_0() + filePath));
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPREQUEST)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("Uploaded File: ");
                    stringBuffer.append_1(this.fileName);
                    stringBuffer.append_1(" New File: ");
                    stringBuffer.append_1(file.getPath_0());
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "saveFile()");
                }
                ::HttpFileUploadUtil.log_1(fileItem);
                local byteArray = fileItem.get_0();
                if (file.isFile_0()) {
                    file.delete_0();
                    file.createNewFile_0();
                }
                fileOutputStream = ::AbFileOutputStream.createFromAbFile_1(file);
                fileOutputStream.write_1(byteArray);
            }
        } catch (jcaught1) {
            throw jcaught1;
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            if ((fileOutputStream != null)) {
                fileOutputStream.close_0();
            }
        if (jthrown1 != null) throw jthrown1;
    }
    

    function doGet_2(request, response) {
        this.processRequest_2(request, response);
    }
    

    function doPost_2(request, response) {
        this.processRequest_2(request, response);
    }
    

    function getServletInfo_0() {
        return "Upload Cloud Files";
    }
}


