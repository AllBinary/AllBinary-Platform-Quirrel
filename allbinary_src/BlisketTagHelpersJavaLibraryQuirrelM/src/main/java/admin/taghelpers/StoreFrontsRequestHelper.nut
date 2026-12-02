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

::StoreFrontsRequestHelper <- class(::ModifyTable) {
    static jclassname = "StoreFrontsRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    abeClientInformation = null;
    pageContext = null;
    request = null;
    weblisketSession = null;
    storeName = null;
    modifyingStoreFrontInterface = null;
    portion = null;

    function initFields_StoreFrontsRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        ;
        ;
        ;
        this.storeName = null;
        this.modifyingStoreFrontInterface = null;
        ;
    }
    

    function jinit_StoreFrontsRequestHelper_2(hashMap, pageContext) {
        ::ModifyTable.jinit_ModifyTable_0.call(this);
        this.initFields_StoreFrontsRequestHelper();
        this.pageContext = pageContext;
        this.request = pageContext.getRequest_0();
        this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, pageContext);
        this.portion = ::Portion().jinit_Portion_1(hashMap);
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        this.storeName = this.weblisketSession.getStoreName_0();
        this.modifyingStoreFrontInterface = ::StoreFront().jinit_StoreFront_1(this.request);
    }
    

    function update_0() {
        try {
            local success = "Updated Successfully";
            local hashMapData = this.modifyingStoreFrontInterface.toHashMap_0();
            ::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().update_1(hashMapData);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "update()");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to update storefronts table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function sendStoreCreatedEmails_0() {
        local storeManagerEmailSubject = ("Store Manager Nofification For Store: " + ::jcall(this.modifyingStoreFrontInterface, "getName_0"));
        local adminEmailSubject = ("Admin Notification For Store: " + ::jcall(this.modifyingStoreFrontInterface, "getName_0"));
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Store Created: ");
        stringBuffer.append_1(::jcall(this.modifyingStoreFrontInterface, "getName_0"));
        stringBuffer.append_1("\n\n");
        stringBuffer.append_1("Click here for the Admin Interface:\n");
        stringBuffer.append_1(this.modifyingStoreFrontInterface.getCurrentHomeHostName_0());
        stringBuffer.append_1("/admin/login.jsp\n\n");
        stringBuffer.append_1("Goto Your Store:\n");
        stringBuffer.append_1(this.modifyingStoreFrontInterface.getCurrentHomeHostName_0());
        stringBuffer.append_1(::jcall(this.modifyingStoreFrontInterface, "getName_0"));
        stringBuffer.append_1("/index.jsp");
        stringBuffer.append_1("\n\n");
        stringBuffer.append_1("UserName: ");
        stringBuffer.append_1(this.weblisketSession.getUserName_0());
        local adminEmailTextBody = ::jcall(stringBuffer, "toString_0");
        local adminBasicEmailInfo = ::AdminEmailInfo().jinit_AdminEmailInfo_2(adminEmailSubject, adminEmailTextBody);
        local storeAdminBasicEmailInfo = ::StoreEmailInfo().jinit_StoreEmailInfo_3(this.modifyingStoreFrontInterface, storeManagerEmailSubject, adminEmailTextBody);
        local storeAdminEmailInfo = ::EmailInfo().jinit_EmailInfo_1(storeAdminBasicEmailInfo);
        local adminEmailInfo = ::EmailInfo().jinit_EmailInfo_1(adminBasicEmailInfo);
        local adminUserEmailEventHandler = ::AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(this.abeClientInformation, ::UserEmailEventNameData.staticGet_STORECREATED());
        local storeAdminUserEmailEventHandler = ::StoreAdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_3(::UserEmailEventNameData.staticGet_STORECREATED(), this.abeClientInformation, this.modifyingStoreFrontInterface);
        storeAdminUserEmailEventHandler.receiveEmailInfo_2(::UserEmailEventNameData.staticGet_STORECREATED(), storeAdminEmailInfo);
        adminUserEmailEventHandler.receiveEmailInfo_2(::UserEmailEventNameData.staticGet_STORECREATED(), adminEmailInfo);
    }
    

    function install_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Intall StoreFront Successfully: ");
            stringBuffer.appendint_1(::jcall(this.portion.getCurrent_0(), "intValue_0"));
            stringBuffer.append_1(" of ");
            stringBuffer.appendint_1(::jcall(this.portion.getTotal_0(), "intValue_0"));
            local success = ::jcall(stringBuffer, "toString_0");
            this.modifyingStoreFrontInterface.install_2(::jcall(this.portion.getCurrent_0(), "intValue_0"), ::jcall(this.portion.getTotal_0(), "intValue_0"));
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "install()");
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to Install storefront";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "install()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function insert_0() {
        try {
            local success = "Added Successfully";
            local values = this.modifyingStoreFrontInterface.toVector_0();
            ::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().insert_1(values);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "insert()");
            }
            return success;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to add storefront";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function delete_0() {
        try {
            local success = "Delete Successfully";
            ::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().delete_1(this.storeName);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "delete()");
            }
            return success;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            local error_ = "Failed to delete storefronts table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error_;
            } else {
                throw jcaught3;
            }
        }
    }
}


