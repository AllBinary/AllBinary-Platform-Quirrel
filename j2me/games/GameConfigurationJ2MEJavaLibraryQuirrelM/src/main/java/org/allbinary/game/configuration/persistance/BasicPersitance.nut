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
// package org.allbinary.game.configuration.persistance

::BasicPersitance <- class(::JObject) {
    static jclassname = "BasicPersitance";
    static jpackage = "org.allbinary.game.configuration.persistance";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    persistanceStrings = null;
    platformRecordIdUtil = null;
    recordId = null;
    valueList = null;
    idList = null;

    function initFields_BasicPersitance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.persistanceStrings = ::PersistanceStrings.getInstance_0();
        this.platformRecordIdUtil = ::PlatformRecordIdUtil.getInstance_0();
        ;
        this.valueList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.idList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_BasicPersitance_1(recordId) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicPersitance();
        this.recordId = recordId;
        return this;
    }
    

    function deleteRecoreStore_1(abeClientInformation) {
        ::RecordStore.deleteRecordStore_1(this.getRecordId_1(abeClientInformation));
    }
    

    function deleteAll_1(abeClientInformation) {
        local size = this.idList.size_0();
        for (local index = 0; (index < size); index++) {
            local integer = this.idList.objectArray[index];
            this.delete_2(abeClientInformation, ::jcall(integer, "intValue_0"));
        }
        this.clear_0();
    }
    

    function delete_2(abeClientInformation, deleteId) {
        local recordStore = ::NullRecordStore.staticGet_NULL_RECORD_STORE();
        local jthrown0 = null;
        try {
            try {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.persistanceStrings.DELETING_WITH_ID).appendint_1(deleteId), "toString_0"), this, this.commonStrings.delete_);
            recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(abeClientInformation), true);
            recordStore.deleteRecord_1(deleteId);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            if ((recordStore != null)) {
                ::PreLogUtil.put_3(this.persistanceStrings.CLOSING_RECORDSTORE, this, this.commonStrings.delete_);
                recordStore.closeRecordStore_0();
            }
        if (jthrown0 != null) throw jthrown0;
    }
    

    function getRecordId_1(abeClientInformation) {
        return this.platformRecordIdUtil.getRecordId_2(abeClientInformation, this.recordId);
    }
    

    function getList_0() {
        return this.valueList;
    }
    

    function getIds_0() {
        return this.idList;
    }
    

    function clear_0() {
        this.valueList.clear_0();
        this.idList.clear_0();
    }
}


