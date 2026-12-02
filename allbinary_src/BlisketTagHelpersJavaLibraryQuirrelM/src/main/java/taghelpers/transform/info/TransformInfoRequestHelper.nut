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
// package taghelpers.transform.info

::TransformInfoRequestHelper <- class(::ModifyTable) {
    static jclassname = "TransformInfoRequestHelper";
    static jpackage = "taghelpers.transform.info";
    static jinterfaces = " ";
    logUtil = null;
    transformInfoInterface = null;

    function initFields_TransformInfoRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_TransformInfoRequestHelper_2(propertiesHashMap, pageContext) {
        ::ModifyTable.jinit_ModifyTable_0.call(this);
        this.initFields_TransformInfoRequestHelper();
        this.transformInfoInterface = ::TransformInfoHttpStoreNoManipulation().jinit_TransformInfoHttpStoreNoManipulation_2(propertiesHashMap, pageContext);
        return this;
    }
    

    function update_0() {
        try {
            local success = "Updated Successfully";
            local hashMapData = this.transformInfoInterface.toHashMap_0();
            ::TransformInfoEntityBuilder.getInstance_0().update_1(hashMapData);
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
    

    function insert_0() {
        try {
            local success = "Added TransformInfo Successfully";
            local values = this.transformInfoInterface.toVector_0();
            ::TransformInfoEntityBuilder.getInstance_0().insert_1(values);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "insert()");
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to add storefronts table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function delete_0() {
        try {
            local success = "Delete Successfully";
            ::TransformInfoEntityBuilder.getInstance_0().delete_1(this.transformInfoInterface.getKey_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "delete()");
            }
            return success;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to delete storefronts table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
}


