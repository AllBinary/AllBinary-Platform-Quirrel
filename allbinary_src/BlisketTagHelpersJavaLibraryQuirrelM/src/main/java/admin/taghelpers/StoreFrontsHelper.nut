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

::StoreFrontsHelper <- class(::BasicTable) {
    static jclassname = "StoreFrontsHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    portion = null;
    commonPhoneStrings = null;

    function initFields_StoreFrontsHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.commonPhoneStrings = ::CommonPhoneStrings.getInstance_0();
    }
    function staticGet_CLASS() {
        if (!("StoreFrontsHelper.CLASS" in ::jstatic)) {
            ::jstatic["StoreFrontsHelper.CLASS"] <- null;
            ::jstatic["StoreFrontsHelper.CLASS"] <- "class";
        }
        return ::jstatic["StoreFrontsHelper.CLASS"];
    }
    function staticSet_CLASS(value) {
        ::jstatic["StoreFrontsHelper.CLASS"] <- value;
        return value;
    };
    function staticGet_TEXT() {
        if (!("StoreFrontsHelper.TEXT" in ::jstatic)) {
            ::jstatic["StoreFrontsHelper.TEXT"] <- null;
            ::jstatic["StoreFrontsHelper.TEXT"] <- "text";
        }
        return ::jstatic["StoreFrontsHelper.TEXT"];
    }
    function staticSet_TEXT(value) {
        ::jstatic["StoreFrontsHelper.TEXT"] <- value;
        return value;
    };
    

    function jinit_StoreFrontsHelper_2(hashMap, pageContext) {
        ::BasicTable.jinit_BasicTable_0.call(this);
        this.initFields_StoreFrontsHelper();
        this.portion = ::Portion().jinit_Portion_1(hashMap);
        return this;
    }
    

    function drop_0() {
        try {
            local success = ::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().dropTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, this.commonStrings.DROP);
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to drop storefronts table";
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
            local success = ::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().createTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "create()");
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to create new storefronts table";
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
            local result = ::AbSqlTableUtil.getInstance_0().restoreTable_2(::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0(), this.portion);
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
            local success = "Restore Successful";
            local result = ::AbSqlTableUtil.getInstance_0().backupTable_1(::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0());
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
    

    function generateSelect_0() {
        try {
            local success = ::CommonSeps.getInstance_0().SPACE;
            local storeNamesVector = ::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().getStoreFrontNames_0();
            local storeSelect = ::HtmlSelect().jinit_HtmlSelect_4(::StringUtil.getInstance_0().EMPTY_STRING, this.commonPhoneStrings.ONE, ::StoreFrontData.getInstance_0().SELECTSTORENAME, ::StringUtil.getInstance_0().EMPTY_STRING);
            storeSelect.addAttribute_2(::StoreFrontsHelper.staticGet_CLASS(), ::StoreFrontsHelper.staticGet_TEXT());
            local size = storeNamesVector.size_0();
            for (local index = 0; (index < size); index++) {
                local storeName = storeNamesVector.get_1(index);
                storeSelect.addOption_1(storeName);
            }
            success = (success + ::jstr(storeSelect));
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "generateSelect()");
            }
            return success;
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            local error_ = "Failed to generate storefronts select";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "generateSelect()", e);
            }
            return error_;
            } else {
                throw jcaught4;
            }
        }
    }
}


