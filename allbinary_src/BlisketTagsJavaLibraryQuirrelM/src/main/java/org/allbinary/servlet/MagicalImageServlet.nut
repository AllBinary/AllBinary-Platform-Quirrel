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
// package org.allbinary.servlet

::MagicalImageServlet <- class(::HttpServlet) {
    static jclassname = "MagicalImageServlet";
    static jpackage = "org.allbinary.servlet";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;

    function initFields_MagicalImageServlet() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_MagicalImageServlet_0() {
        ::HttpServlet.jinit_HttpServlet_0.call(this);
        this.initFields_MagicalImageServlet();
        return this;
    }
    

    function processRequest_2(request, response) {
        local inputStream = null;
        local jthrown0 = null;
        try {
            try {
            ::BlisketServletUtil.getInstance_0().init_1(request);
            local requestURI = request.getRequestURI_0();
            local file = ::AbFile.createAbFile_1((::URLGLOBALS.getWebappPath_0() + requestURI));
            inputStream = ::CloudStreamUtil.getInstance_0().getFileAnyWhere_1(file);
            local outputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_1(8000);
            local byteArray = ::StreamUtil.getInstance_0().getByteArray_3(inputStream, outputStream, ::jnewarray(16384, 0));
            response.setContentType_1("image/jpeg;charset=utf-8");
            response.getOutputStream_0().write_1(byteArray);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "processRequest()", e);
            }
            } else {
                throw jcaught0;
            }
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            ::StreamUtil.getInstance_0().close_1(response.getOutputStream_0());
            if (!::StreamUtil.getInstance_0().close_1(inputStream)) {
                response.sendError_1(::HttpServletResponse.staticGet_SC_NOT_FOUND());
            }
        if (jthrown0 != null) throw jthrown0;
    }
    

    function doGet_2(request, response) {
        this.processRequest_2(request, response);
    }
    

    function doPost_2(request, response) {
        this.processRequest_2(request, response);
    }
    

    function getServletInfo_0() {
        return "Serves Up Image From Local or Cloud";
    }
}


