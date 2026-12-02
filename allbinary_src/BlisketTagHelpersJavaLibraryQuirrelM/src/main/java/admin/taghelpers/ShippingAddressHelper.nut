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

::ShippingAddressHelper <- class(::BasicTable) {
    static jclassname = "ShippingAddressHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    stringUtil = null;
    weblisketSession = null;
    request = null;
    userName = null;
    streetAddress = null;
    portion = null;

    function initFields_ShippingAddressHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        ;
        ;
        this.userName = null;
        this.streetAddress = null;
        ;
    }
    

    function jinit_ShippingAddressHelper_2(hashMap, pageContext) {
        ::BasicTable.jinit_BasicTable_0.call(this);
        this.initFields_ShippingAddressHelper();
        this.request = pageContext.getRequest_0();
        this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, pageContext);
        this.portion = ::Portion().jinit_Portion_1(hashMap);
        this.getAddressForm_0();
        return this;
    }
    

    function getAddressForm_0() {
        this.userName = this.request.getParameter_1(::UserData.staticGet_USERNAME());
        if ((this.userName == null)) {
            this.userName = this.request.getParameter_1(::WeblisketSessionData.staticGet_REMOVABLEUSERNAME());
        }
        this.streetAddress = ::StreetAddress().jinit_StreetAddress_1(this.request);
    }
    

    function drop_0() {
        try {
            local success = ::ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.stringUtil.EMPTY_STRING).drop_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, this.commonStrings.DROP);
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to drop Admin table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function create_0() {
        try {
            local success = ::ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.stringUtil.EMPTY_STRING).createTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "create()");
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to create user table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function restore_0() {
        try {
            local success = "Restore Successful";
            local result = ::AbSqlTableUtil.getInstance_0().restoreTable_2(::ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(::StringUtil.getInstance_0().EMPTY_STRING), this.portion);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "restore()");
            }
            return result;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to restore backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function backup_0() {
        try {
            local success = "Backup Successful";
            local result = ::AbSqlTableUtil.getInstance_0().backupTable_1(::ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(::StringUtil.getInstance_0().EMPTY_STRING));
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "backup()");
            }
            return result;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            local error_ = "Failed to make backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error_;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function insert_0() {
        try {
            local success = "Successfully Added Shipping Address";
            ::ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.weblisketSession.getUserName_0()).add_1(this.streetAddress);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "insert");
            }
            return success;
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            local error_ = "Failed to add Shipping streetAddress";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "insert", e);
            }
            return error_;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function update_0() {
        try {
            local success = "Successfully Updated Shipping Address";
            ::ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.weblisketSession.getUserName_0()).update_1(this.streetAddress);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3("Successfull update of a Users Shipping Address table", this, "update()");
            }
            return success;
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            local error_ = "Failed update of a Users Shipping Address Table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "update", e);
            }
            return error_;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function setToBillingAddress_0() {
        try {
            local streetAddress = ::BillingAddressesEntityFactory.getInstance_0().getInstance_1(this.weblisketSession.getUserName_0()).getDefault_0();
            if ((streetAddress != null)) {
                ::ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.weblisketSession.getUserName_0()).add_1(streetAddress);
            } else {
                return "No Billing Address";
            }
            return ::StringUtil.getInstance_0().EMPTY_STRING;
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            local error_ = "Failed Setting Shipping address to Billing Address";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setToBillingAddress()", e);
            }
            return error_;
            } else {
                throw jcaught6;
            }
        }
    }
    

    function delete_0() {
        try {
            local success = "Successfully Removed Shipping Address";
            ::ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.weblisketSession.getUserName_0()).remove_1(this.streetAddress.getId_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "remove()");
            }
            return success;
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            local error_ = "Failed to remove Shipping Address";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "remove()", e);
            }
            return error_;
            } else {
                throw jcaught7;
            }
        }
    }
    

    function set_0() {
        try {
            local success = "Successfully Set Shipping Address";
            ::ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.weblisketSession.getUserName_0()).setDefault_1(this.streetAddress.getId_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "set()");
            }
            return success;
        } catch (jcaught8v) {
            local jcaught8 = ::jcatch(jcaught8v);
            if (::jinstanceof(jcaught8, "Exception")) {
                local e = jcaught8;
            local error_ = "Failed to set Shipping Address";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "set()", e);
            }
            return error_;
            } else {
                throw jcaught8;
            }
        }
    }
}


