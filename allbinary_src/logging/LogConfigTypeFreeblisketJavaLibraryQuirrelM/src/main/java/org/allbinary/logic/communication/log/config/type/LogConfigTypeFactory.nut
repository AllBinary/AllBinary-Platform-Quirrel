/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.logic.communication.log.config.type

::LogConfigTypeFactory <- class(::JObject) {
    static jclassname = "LogConfigTypeFactory";
    static jpackage = "org.allbinary.logic.communication.log.config.type";
    static jinterfaces = " ";
    static jclinitstate = [0, "LogConfigTypeFactory"];
    NO_DESCRIPTION = null;
    AUTHENTICATION = null;
    AUTHENTICATIONERROR = null;
    CATEGORY = null;
    CATEGORYERROR = null;
    CRYPT = null;
    CRYPTERROR = null;
    EMAILLOGGING = null;
    EMAILLOGGINGERROR = null;
    ENTITYFACTORYERROR = null;
    NETBEANS_MODULE = null;
    NETBEANS_MODULE_ERROR = null;
    FACTORYERROR = null;
    FILE = null;
    FILEERROR = null;
    HTTP = null;
    HTTPERROR = null;
    HTTPREQUEST = null;
    HTTPREQUESTERROR = null;
    IDLOGGING = null;
    JSPEXTRAOUTPUT = null;
    JSPTAGEXTRAOUTPUT = null;
    JSPTAG = null;
    JSPTAGERROR = null;
    LICENSING = null;
    LICENSINGERROR = null;
    LOADER = null;
    LOADERERROR = null;
    OS = null;
    OSERROR = null;
    PAYMENT = null;
    PAYMENTERROR = null;
    PRELOADER = null;
    PRELOADERERROR = null;
    PRODUCTSEARCHLOGGING = null;
    PRODUCTSEARCHLOGGINGERROR = null;
    SERVLET = null;
    SERVLETERROR = null;
    SHIPPINGERROR = null;
    SQLLOGGINGERROR = null;
    SQLLOGGING = null;
    SQLTAGS = null;
    SQLTAGSERROR = null;
    STYLE = null;
    STYLEERROR = null;
    TAGHELPER = null;
    TAGHELPERERROR = null;
    TAGHELPERFACTORY = null;
    TAGHELPERFACTORYERROR = null;
    TAX = null;
    TAXERROR = null;
    VALIDATION = null;
    VALIDATIONERROR = null;
    VIEW = null;
    VIEWERROR = null;
    VIEWFACTORYERROR = null;
    WORKFLOW = null;
    WORKFLOWERROR = null;
    XMLLOGGING = null;
    XMLLOGGINGERROR = null;
    XSLLOGGING = null;
    XSLLOGGINGERROR = null;
    REPLACE = null;
    REPLACE_INFO = null;
    REPLACEERROR = null;
    SQLLOGGINGPOOL = null;
    SQLLOGGINGPOOLERROR = null;
    STATICPAGEGENERATIONLOGGING = null;
    STATICPAGEGENERATIONLOGGINGERROR = null;

    function initFields_LogConfigTypeFactory() {
        this.NO_DESCRIPTION = "No Description";
        this.AUTHENTICATION = ::LogConfigType().jinit_LogConfigType_2("Authentication", this.NO_DESCRIPTION);
        this.AUTHENTICATIONERROR = ::LogConfigType().jinit_LogConfigType_2("Authentication Error", this.NO_DESCRIPTION);
        this.CATEGORY = ::LogConfigType().jinit_LogConfigType_2("Category", this.NO_DESCRIPTION);
        this.CATEGORYERROR = ::LogConfigType().jinit_LogConfigType_2("Category Error", this.NO_DESCRIPTION);
        this.CRYPT = ::LogConfigType().jinit_LogConfigType_2("Crypt", this.NO_DESCRIPTION);
        this.CRYPTERROR = ::LogConfigType().jinit_LogConfigType_2("Crypt Error", this.NO_DESCRIPTION);
        this.EMAILLOGGING = ::LogConfigType().jinit_LogConfigType_2("Email", this.NO_DESCRIPTION);
        this.EMAILLOGGINGERROR = ::LogConfigType().jinit_LogConfigType_2("Email Error", this.NO_DESCRIPTION);
        this.ENTITYFACTORYERROR = ::LogConfigType().jinit_LogConfigType_2("Entity Factory Error", this.NO_DESCRIPTION);
        this.NETBEANS_MODULE = ::LogConfigType().jinit_LogConfigType_2("NetBeans Module", this.NO_DESCRIPTION);
        this.NETBEANS_MODULE_ERROR = ::LogConfigType().jinit_LogConfigType_2("NetBeans Module Error", this.NO_DESCRIPTION);
        this.FACTORYERROR = ::LogConfigType().jinit_LogConfigType_2("General Factory Error", this.NO_DESCRIPTION);
        this.FILE = ::LogConfigType().jinit_LogConfigType_2("File", this.NO_DESCRIPTION);
        this.FILEERROR = ::LogConfigType().jinit_LogConfigType_2("File Error", this.NO_DESCRIPTION);
        this.HTTP = ::LogConfigType().jinit_LogConfigType_2("HTTP", this.NO_DESCRIPTION);
        this.HTTPERROR = ::LogConfigType().jinit_LogConfigType_2("HTTP Error", this.NO_DESCRIPTION);
        this.HTTPREQUEST = ::LogConfigType().jinit_LogConfigType_2("Http Request", this.NO_DESCRIPTION);
        this.HTTPREQUESTERROR = ::LogConfigType().jinit_LogConfigType_2("Http Request Error", this.NO_DESCRIPTION);
        this.IDLOGGING = ::LogConfigType().jinit_LogConfigType_2("ID Logging", this.NO_DESCRIPTION);
        this.JSPEXTRAOUTPUT = ::LogConfigType().jinit_LogConfigType_2("JSP Extra Output", this.NO_DESCRIPTION);
        this.JSPTAGEXTRAOUTPUT = ::LogConfigType().jinit_LogConfigType_2("JSP Tag Extra Output", this.NO_DESCRIPTION);
        this.JSPTAG = ::LogConfigType().jinit_LogConfigType_2("JSP Tag", this.NO_DESCRIPTION);
        this.JSPTAGERROR = ::LogConfigType().jinit_LogConfigType_2("JSP Tag Error", this.NO_DESCRIPTION);
        this.LICENSING = ::LogConfigType().jinit_LogConfigType_2("Licensing", this.NO_DESCRIPTION);
        this.LICENSINGERROR = ::LogConfigType().jinit_LogConfigType_2("Licensing Error", this.NO_DESCRIPTION);
        this.LOADER = ::LogConfigType().jinit_LogConfigType_2("Loader", this.NO_DESCRIPTION);
        this.LOADERERROR = ::LogConfigType().jinit_LogConfigType_2("Loader Error", this.NO_DESCRIPTION);
        this.OS = ::LogConfigType().jinit_LogConfigType_2("OS", this.NO_DESCRIPTION);
        this.OSERROR = ::LogConfigType().jinit_LogConfigType_2("OS Error", this.NO_DESCRIPTION);
        this.PAYMENT = ::LogConfigType().jinit_LogConfigType_2("Payment", this.NO_DESCRIPTION);
        this.PAYMENTERROR = ::LogConfigType().jinit_LogConfigType_2("Payment Error", this.NO_DESCRIPTION);
        this.PRELOADER = ::LogConfigType().jinit_LogConfigType_2("PreLoader", this.NO_DESCRIPTION);
        this.PRELOADERERROR = ::LogConfigType().jinit_LogConfigType_2("PreLoader Error", this.NO_DESCRIPTION);
        this.PRODUCTSEARCHLOGGING = ::LogConfigType().jinit_LogConfigType_2("Product Search Logging", this.NO_DESCRIPTION);
        this.PRODUCTSEARCHLOGGINGERROR = ::LogConfigType().jinit_LogConfigType_2("Product Search Logging Error", this.NO_DESCRIPTION);
        this.SERVLET = ::LogConfigType().jinit_LogConfigType_2("Servlet", this.NO_DESCRIPTION);
        this.SERVLETERROR = ::LogConfigType().jinit_LogConfigType_2("Servlet Error", this.NO_DESCRIPTION);
        this.SHIPPINGERROR = ::LogConfigType().jinit_LogConfigType_2("Shipping Error", this.NO_DESCRIPTION);
        this.SQLLOGGINGERROR = ::LogConfigType().jinit_LogConfigType_2("SQL Error", this.NO_DESCRIPTION);
        this.SQLLOGGING = ::LogConfigType().jinit_LogConfigType_2("SQL Logging", this.NO_DESCRIPTION);
        this.SQLTAGS = ::LogConfigType().jinit_LogConfigType_2("SQL Tag Logging", this.NO_DESCRIPTION);
        this.SQLTAGSERROR = ::LogConfigType().jinit_LogConfigType_2("SQL Tag Error", this.NO_DESCRIPTION);
        this.STYLE = ::LogConfigType().jinit_LogConfigType_2("Style", this.NO_DESCRIPTION);
        this.STYLEERROR = ::LogConfigType().jinit_LogConfigType_2("Style Error", this.NO_DESCRIPTION);
        this.TAGHELPER = ::LogConfigType().jinit_LogConfigType_2("Tag Helper", this.NO_DESCRIPTION);
        this.TAGHELPERERROR = ::LogConfigType().jinit_LogConfigType_2("Tag Helper Error", this.NO_DESCRIPTION);
        this.TAGHELPERFACTORY = ::LogConfigType().jinit_LogConfigType_2("Tag Helper Factory", this.NO_DESCRIPTION);
        this.TAGHELPERFACTORYERROR = ::LogConfigType().jinit_LogConfigType_2("Tag Helper Factory Error", this.NO_DESCRIPTION);
        this.TAX = ::LogConfigType().jinit_LogConfigType_2("Tax", this.NO_DESCRIPTION);
        this.TAXERROR = ::LogConfigType().jinit_LogConfigType_2("Tax Error", this.NO_DESCRIPTION);
        this.VALIDATION = ::LogConfigType().jinit_LogConfigType_2("Validation", this.NO_DESCRIPTION);
        this.VALIDATIONERROR = ::LogConfigType().jinit_LogConfigType_2("Validation Error", this.NO_DESCRIPTION);
        this.VIEW = ::LogConfigType().jinit_LogConfigType_2("View", this.NO_DESCRIPTION);
        this.VIEWERROR = ::LogConfigType().jinit_LogConfigType_2("View Error", this.NO_DESCRIPTION);
        this.VIEWFACTORYERROR = ::LogConfigType().jinit_LogConfigType_2("View Factory Error", this.NO_DESCRIPTION);
        this.WORKFLOW = ::LogConfigType().jinit_LogConfigType_2("Workflow", this.NO_DESCRIPTION);
        this.WORKFLOWERROR = ::LogConfigType().jinit_LogConfigType_2("Workflow Error", this.NO_DESCRIPTION);
        this.XMLLOGGING = ::LogConfigType().jinit_LogConfigType_2("XML Logging", this.NO_DESCRIPTION);
        this.XMLLOGGINGERROR = ::LogConfigType().jinit_LogConfigType_2("XML Logging Error", this.NO_DESCRIPTION);
        this.XSLLOGGING = ::LogConfigType().jinit_LogConfigType_2("XSL Logging", this.NO_DESCRIPTION);
        this.XSLLOGGINGERROR = ::LogConfigType().jinit_LogConfigType_2("XSL Logging Error", this.NO_DESCRIPTION);
        this.REPLACE = ::LogConfigType().jinit_LogConfigType_2("Replace", this.NO_DESCRIPTION);
        this.REPLACE_INFO = ::LogConfigType().jinit_LogConfigType_2("Replace Info", this.NO_DESCRIPTION);
        this.REPLACEERROR = ::LogConfigType().jinit_LogConfigType_2("Replace Error", this.NO_DESCRIPTION);
        this.SQLLOGGINGPOOL = ::LogConfigType().jinit_LogConfigType_2("SQL Pool", this.NO_DESCRIPTION);
        this.SQLLOGGINGPOOLERROR = ::LogConfigType().jinit_LogConfigType_2("SQL Pool Error", this.NO_DESCRIPTION);
        this.STATICPAGEGENERATIONLOGGING = ::LogConfigType().jinit_LogConfigType_2("Static Page Generation Logging", this.NO_DESCRIPTION);
        this.STATICPAGEGENERATIONLOGGINGERROR = ::LogConfigType().jinit_LogConfigType_2("Static Page Generation Logging Error", this.NO_DESCRIPTION);
    }
    function staticGet_instance() {
        if (::LogConfigTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::LogConfigTypeFactory);
            if (!("LogConfigTypeFactory.instance" in ::jstatic)) {
                ::jstatic["LogConfigTypeFactory.instance"] <- null;
                ::jstatic["LogConfigTypeFactory.instance"] <- ::LogConfigTypeFactory().jinit_LogConfigTypeFactory_0();
            }
        }
        return ::jstatic["LogConfigTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::LogConfigTypeFactory.jclinitstate[0] != 3) ::jclinit(::LogConfigTypeFactory);
        ::jstatic["LogConfigTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LogConfigTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LogConfigTypeFactory.staticGet_instance();
    }
    

    function jinit_LogConfigTypeFactory_0() {
        if (::LogConfigTypeFactory.jclinitstate[0] != 3) ::jclinit(::LogConfigTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogConfigTypeFactory();
        ::PreLogUtil.put_3("FreeBlisket", this, ::CommonStrings.getInstance_0().CONSTRUCTOR);
        return this;
    }
}


