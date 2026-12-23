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

::DownloadFileServlet <- class(::HttpServlet) {
    static jclassname = "DownloadFileServlet";
    static jpackage = "org.allbinary.servlet.file";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    DOWNLOAD = null;
    DEFAULT_BUFFER_SIZE = 0;

    function initFields_DownloadFileServlet() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.DOWNLOAD = "download";
        this.DEFAULT_BUFFER_SIZE = 16384;
    }

    function jinit_DownloadFileServlet_0() {
        ::HttpServlet.jinit_HttpServlet_0.call(this);
        this.initFields_DownloadFileServlet();
        return this;
    }
    

    function processRequest_2(request, response) {
        local inputStream = null;
        local jthrown0 = null; local jfin0 = null; local jret0 = null;
        try {
            try {
            ::BlisketServletUtil.getInstance_0().init_1(request);
            local requestPath = request.getRequestURI_0();
            if ((requestPath == null)) {
                response.sendError_1(::HttpServletResponse.staticGet_SC_NOT_FOUND());
                { jret0 = null; jfin0 = "r:"; throw ::jfinallyjump; }
            }
            local beginIndex = ::jcall(requestPath, "indexOf_1", this.DOWNLOAD);
            local filePath = ::StringUtil.getInstance_0().EMPTY_STRING;
            if ((beginIndex >= 0)) {
                filePath = ::jcall(requestPath, "substring_1", ::jint(beginIndex + ::jcall(this.DOWNLOAD, "length_0")));
            } else {
                response.sendError_1(::HttpServletResponse.staticGet_SC_NOT_FOUND());
            }
            local file = ::AbFile.createAbFile_1((::URLGLOBALS.getWebappPath_0() + filePath));
            if (!file.exists_0()) {
                response.sendError_1(::HttpServletResponse.staticGet_SC_NOT_FOUND());
                { jret0 = null; jfin0 = "r:"; throw ::jfinallyjump; }
            }
            local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
            local authenticationHelper = ::AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(hashMap, request);
            if (authenticationHelper.isAuthenticated_0()) {
                if (::AuthenticationHelperUtil.getInstance_0().isAuthorized_2(authenticationHelper, filePath)) {
                    inputStream = ::CloudStreamUtil.getInstance_0().getFile_1(file);
                    local contentType = this.getServletContext_0().getMimeType_1(::jcall(file, "getName_0"));
                    if ((contentType == null)) {
                        contentType = "application/octet-stream";
                    }
                    response.reset_0();
                    response.setBufferSize_1(this.DEFAULT_BUFFER_SIZE);
                    response.setContentType_1(contentType);
                    response.setHeader_2("Content-Length", ::String.valueOf_1(::jcall(file, "length_0")));
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("attachment; filename=\"");
                    stringBuffer.append_1(::jcall(file, "getName_0"));
                    stringBuffer.append_1(::CommonSeps.getInstance_0().QUOTE);
                    response.setHeader_2("Content-Disposition", ::jcall(stringBuffer, "toString_0"));
                    ::StreamUtil.getInstance_0().get_3(inputStream, response.getOutputStream_0(), ::jnewarray(16348, 0));
                } else {
                    response.sendError_2(::HttpServletResponse.staticGet_SC_UNAUTHORIZED(), "You are not Authorized");
                }
            } else {
                response.sendError_2(::HttpServletResponse.staticGet_SC_UNAUTHORIZED(), "Please Login");
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "processRequest()", e);
            }
            response.sendError_1(::HttpServletResponse.staticGet_SC_NOT_FOUND());
            } else {
                throw jcaught0;
            }
        }
        } catch (jfinally0) {
            if (jfinally0 != ::jfinallyjump) jthrown0 = jfinally0;
        }
            ::StreamUtil.getInstance_0().close_1(response.getOutputStream_0());
            if (!::StreamUtil.getInstance_0().close_1(inputStream)) {
            }
        if (jthrown0 != null) throw jthrown0;
        if (jfin0 != null) {
            if (jfin0 == "r:") return jret0;
        }
    }
    

    function doGet_2(request, response) {
        this.processRequest_2(request, response);
    }
    

    function doPost_2(request, response) {
        this.processRequest_2(request, response);
    }
    

    function getServletInfo_0() {
        return "Serves Up Cloud Files";
    }
}


