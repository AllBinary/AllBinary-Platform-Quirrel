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
// package admin.taghelpers

::StaticPagesRequestHelper <- class(::AbContext) {
    static jclassname = "StaticPagesRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperInterface ";
    logUtil = null;
    abeClientInformation = null;
    request = null;
    storeName = null;
    searchParams = null;
    xslFile = null;

    function initFields_StaticPagesRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        ;
        this.storeName = null;
        this.searchParams = null;
        ;
    }
    

    function jinit_StaticPagesRequestHelper_2(propertiesHashMap, pageContext) {
        ::AbContext.jinit_AbContext_2.call(this, propertiesHashMap, pageContext);
        this.initFields_StaticPagesRequestHelper();
        this.request = pageContext.getRequest_0();
        this.xslFile = propertiesHashMap.get_1(::TransformInfoData.getInstance_0().TEMPLATEFILENAME);
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        this.storeName = this.request.getParameter_1(::StoreFrontData.getInstance_0().NAME);
        this.searchParams = ::SearchParams().jinit_SearchParams_1(this.request);
    }
    

    function email_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
                this.logUtil.putF_3("Generated Static Pages Notification Email", this, "email");
            }
            local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.storeName);
            local adminEmailSubject = "Generated Static Pages Email Notification";
            local adminEmailTextBody = ("Generated static pages for store: " + this.storeName);
            local adminBasicEmailInfo = ::AdminEmailInfo().jinit_AdminEmailInfo_2(adminEmailSubject, adminEmailTextBody);
            local storeAdminBasicEmailInfo = ::StoreEmailInfo().jinit_StoreEmailInfo_3(storeFrontInterface, adminEmailSubject, adminEmailTextBody);
            local storeAdminEmailInfo = ::EmailInfo().jinit_EmailInfo_1(storeAdminBasicEmailInfo);
            local adminEmailInfo = ::EmailInfo().jinit_EmailInfo_1(adminBasicEmailInfo);
            local adminUserEmailEventHandler = ::AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(this.abeClientInformation, ::UserEmailEventNameData.staticGet_STOREGENERATINGSTATICPAGES());
            local storeAdminUserEmailEventHandler = ::StoreAdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_3(::UserEmailEventNameData.staticGet_STOREGENERATINGSTATICPAGES(), this.abeClientInformation, storeFrontInterface);
            storeAdminUserEmailEventHandler.receiveEmailInfo_2(::UserEmailEventNameData.staticGet_STOREGENERATINGSTATICPAGES(), storeAdminEmailInfo);
            adminUserEmailEventHandler.receiveEmailInfo_2(::UserEmailEventNameData.staticGet_STOREGENERATINGSTATICPAGES(), adminEmailInfo);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "email", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function generateStaticPages_0() {
        try {
            local contentType = ::AcceptableResponseGenerator.getInstance_0().get_1(this.request);
            local searchRequest = ::SearchRequest().jinit_SearchRequest_6(null, this.searchParams, this.xslFile, contentType, this.getPropertiesHashMap_0(), this.getPageContext_0());
            local success = ::ProductListingFactory.getInstance_1(searchRequest).generateAll_1(this.storeName);
            this.email_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "generateStaticPages()");
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to generate staticpages table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "generateStaticPages()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function makePublic_0() {
        try {
            local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.storeName);
            local fromAbPath = ::AbPath().jinit_AbPath_2((storeFrontInterface.getTestHtmlPath_0() + storeFrontInterface.getStaticPath_0()), ::StringUtil.getInstance_0().EMPTY_STRING);
            local toAbPath = ::AbPath().jinit_AbPath_2((((::URLGLOBALS.getWebappPath_0() + ::jcall(storeFrontInterface, "getName_0")) + ::AbPathData.getInstance_0().SEPARATOR) + storeFrontInterface.getStaticPath_0()), ::StringUtil.getInstance_0().EMPTY_STRING);
            ::FileUtil.getInstance_0().copy_2(fromAbPath, toAbPath);
            local success = "Made Public";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "makePublic()");
            }
            return success;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to makePublic";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "makePublic()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
}


