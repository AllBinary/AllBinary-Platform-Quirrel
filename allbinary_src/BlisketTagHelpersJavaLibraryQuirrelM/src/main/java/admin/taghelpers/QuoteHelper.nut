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

::QuoteHelper <- class(::BasicTable) {
    static jclassname = "QuoteHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    abeClientInformation = null;
    weblisketSession = null;
    storeFrontInterface = null;
    portion = null;

    function initFields_QuoteHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        ;
        this.storeFrontInterface = null;
        ;
    }
    

    function jinit_QuoteHelper_2(hashMap, pageContext) {
        ::BasicTable.jinit_BasicTable_0.call(this);
        this.initFields_QuoteHelper();
        local storeName = hashMap.get_1(::StoreFrontData.getInstance_0().NAME);
        if ((storeName != null)) {
            this.storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
        } else {
            this.storeFrontInterface = ::StoreFront().jinit_StoreFront_0();
        }
        this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, pageContext);
        this.portion = ::Portion().jinit_Portion_1(hashMap);
        return this;
    }
    

    function emailUser_1(quoteRequest) {
        local user = ::UserEntityFactory.getInstance_0().getUser_1(quoteRequest.getUserName_0());
        local userEmailSubject = "Quote Request Receipt";
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("This is just a verification email. ");
        stringBuffer.append_1("We usually respond to quote request within 24 hours.");
        stringBuffer.append_1("\n\nThank You For Your Business.");
        local userEmailTextBody = ::jcall(stringBuffer, "toString_0");
        local basicEmailInfo = ::StoreEmailInfo().jinit_StoreEmailInfo_3(this.storeFrontInterface, userEmailSubject, userEmailTextBody);
        local emailInfo = ::EmailInfo().jinit_EmailInfo_1(basicEmailInfo);
        local userEmailEventHandler = ::UserEmailEventHandlerSingletons.getInstance_0().getInstance_3(this.abeClientInformation, ::UserEmailEventNameData.staticGet_QUOTEREQUEST(), user);
        userEmailEventHandler.receiveEmailInfo_2(::UserEmailEventNameData.staticGet_QUOTEREQUEST(), emailInfo);
    }
    

    function emailAdmins_1(quoteRequest) {
        local adminEmailSubject = "Quote Request";
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("\nUserName: ");
        stringBuffer.append_1(quoteRequest.getUserName_0());
        stringBuffer.append_1("\nProject Info: \n");
        stringBuffer.append_1(quoteRequest.getProjectInfo_0());
        stringBuffer.append_1("\nUser Comments: \n");
        stringBuffer.append_1(quoteRequest.getUserComments_0());
        stringBuffer.append_1("\nBudget: \n");
        stringBuffer.append_1(quoteRequest.getBudget_0());
        stringBuffer.append_1("\nTime Frame: \n");
        stringBuffer.append_1(quoteRequest.getTimeFrame_0());
        stringBuffer.append_1("\nComments: \n");
        stringBuffer.append_1(quoteRequest.getComments_0());
        local adminEmailTextBody = ::jcall(stringBuffer, "toString_0");
        local basicEmailInfo = ::StoreEmailInfo().jinit_StoreEmailInfo_3(this.storeFrontInterface, adminEmailSubject, adminEmailTextBody);
        local emailInfo = ::EmailInfo().jinit_EmailInfo_1(basicEmailInfo);
        local storeAdminUserEmailEventHandler = ::AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(this.abeClientInformation, ::UserEmailEventNameData.staticGet_QUOTEREQUEST());
        local adminUserEmailEventHandler = ::StoreAdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_3(::UserEmailEventNameData.staticGet_QUOTEREQUEST(), this.abeClientInformation, this.storeFrontInterface);
        storeAdminUserEmailEventHandler.receiveEmailInfo_2(::UserEmailEventNameData.staticGet_QUOTEREQUEST(), emailInfo);
        adminUserEmailEventHandler.receiveEmailInfo_2(::UserEmailEventNameData.staticGet_QUOTEREQUEST(), emailInfo);
    }
    

    function email_0() {
        try {
            local quoteRequestEntity = ::QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0();
            local userName = this.weblisketSession.getUserName_0();
            local vector = quoteRequestEntity.getIds_1(userName);
            local id = 0;
            local size = vector.size_0();
            for (local index = 0; (index < size); index++) {
                local nextId = ::jcall((vector.get_1(index)), "intValue_0");
                if ((id < nextId)) {
                    id = nextId;
                }
            }
            local quoteRequest = quoteRequestEntity.get_2(userName, id);
            if ((quoteRequest != null)) {
                this.emailUser_1(quoteRequest);
                this.emailAdmins_1(quoteRequest);
                return "Thank You For Your Business.<p/>";
            } else {
                throw ::Exception().jinit_Exception_1("No Quote Request");
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "email", e);
            }
            return "Thank You For Your Business.<p>";
            } else {
                throw jcaught0;
            }
        }
    }
    

    function drop_0() {
        try {
            local success = ::QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().dropTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, this.commonStrings.DROP);
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to drop QuoteRequest table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function create_0() {
        try {
            local success = ::QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().createTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "create()");
            }
            return success;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to create new QuoteRequest table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function restore_0() {
        try {
            local success = "Restore Successful";
            local result = ::AbSqlTableUtil.getInstance_0().restoreTable_2(::QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0(), this.portion);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "restore()");
            }
            return result;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            local error_ = "Failed to restore backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error_;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function backup_0() {
        try {
            local success = "Restore Successful";
            local result = ::AbSqlTableUtil.getInstance_0().backupTable_1(::QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "backup()");
            }
            return result;
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            local error_ = "Failed to make backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error_;
            } else {
                throw jcaught4;
            }
        }
    }
}


