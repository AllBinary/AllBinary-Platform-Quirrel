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
// package servlet.request

::RequestHandler <- class(::HttpServlet) {
    static jclassname = "RequestHandler";
    static jpackage = "servlet.request";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_RequestHandler() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_RequestHandler_0() {
        ::HttpServlet.jinit_HttpServlet_0.call(this);
        this.initFields_RequestHandler();
        return this;
    }
    

    function init_1(config) {
        ::HttpServlet.init_1.call(this, config);
    }
    

    function destroy_0() {
    }
    

    function processRequest_2(request, response) {
        try {
            response.setContentType_1("text/html");
            local out = response.getWriter_0();
            local workflowInterface = ::RequestWorkFlowFactory.getInstance_4(request, response, this.getServletConfig_0(), this.getServletContext_0());
            if ((workflowInterface != null)) {
                out.print_1(workflowInterface.process_0());
            }
            out.flush_0();
            out.close_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SERVLETERROR)) {
                this.logUtil.put_4("Servlet LicensingException", this, "processRequest()", e);
            }
            response.sendRedirect_1(this.abcs.globals.URLGLOBALS.LICENSEERRORPAGE);
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SERVLETERROR)) {
                this.logUtil.put_4("Servlet Exception", this, "processRequest()", e);
            }
            response.sendRedirect_1(this.abcs.globals.URLGLOBALS.ERRORPAGE);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function doGet_2(request, response) {
        this.processRequest_2(request, response);
    }
    

    function doPost_2(request, response) {
        this.processRequest_2(request, response);
    }
    

    function getServletInfo_0() {
        return "WorkFlow Request Handler";
    }
}


