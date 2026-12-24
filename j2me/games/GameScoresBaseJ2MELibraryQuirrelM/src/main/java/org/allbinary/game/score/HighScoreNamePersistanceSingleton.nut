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
// package org.allbinary.game.score

::HighScoreNamePersistanceSingleton <- class(::JObject) {
    static jclassname = "HighScoreNamePersistanceSingleton";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    static jclinitstate = [0, "HighScoreNamePersistanceSingleton"];
    logUtil = null;
    tsUtil = null;
    commonStrings = null;
    platformRecordIdUtil = null;
    RECORD_ID = null;
    name = null;
    nameBasicArrayList = null;

    function initFields_HighScoreNamePersistanceSingleton() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tsUtil = ::TsUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.platformRecordIdUtil = ::PlatformRecordIdUtil.getInstance_0();
        this.RECORD_ID = "_SN";
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.nameBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_HighScoreNamePersistanceSingleton_0() {
        if (::HighScoreNamePersistanceSingleton.jclinitstate[0] != 3) ::jclinit(::HighScoreNamePersistanceSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HighScoreNamePersistanceSingleton();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::HighScoreNamePersistanceSingleton.jclinitstate[0] != 3) {
            ::jclinit(::HighScoreNamePersistanceSingleton);
            if (!("HighScoreNamePersistanceSingleton.SINGLETON" in ::jstatic)) {
                ::jstatic["HighScoreNamePersistanceSingleton.SINGLETON"] <- null;
                ::jstatic["HighScoreNamePersistanceSingleton.SINGLETON"] <- ::HighScoreNamePersistanceSingleton().jinit_HighScoreNamePersistanceSingleton_0();
            }
        }
        return ::jstatic["HighScoreNamePersistanceSingleton.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::HighScoreNamePersistanceSingleton.jclinitstate[0] != 3) ::jclinit(::HighScoreNamePersistanceSingleton);
        ::jstatic["HighScoreNamePersistanceSingleton.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HighScoreNamePersistanceSingleton, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::HighScoreNamePersistanceSingleton.staticGet_SINGLETON();
    }
    

    function clear_0() {
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function deleteAll_2(abeClientInformation, gameInfo) {
        local size = this.nameBasicArrayList.size_0();
        for (local index = 0; (index < size); index++) {
            local integer = this.nameBasicArrayList.objectArray[index];
            this.delete_3(abeClientInformation, gameInfo, ::jcall(integer, "intValue_0"));
        }
        this.clear_0();
    }
    

    function getRecordId_1(abeClientInformation) {
        return this.platformRecordIdUtil.getRecordId_2(abeClientInformation, this.RECORD_ID);
    }
    

    function delete_3(abeClientInformation, gameInfo, deleteId) {
        local recordStore = ::NullRecordStore.staticGet_NULL_RECORD_STORE();
        local jthrown0 = null;
        try {
            try {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Deleting: ").appendint_1(deleteId), "toString_0"), this, this.commonStrings.delete_);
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
                ::PreLogUtil.put_3("Closing RecordStore", this, this.commonStrings.delete_);
                recordStore.closeRecordStore_0();
            }
        if (jthrown0 != null) throw jthrown0;
    }
    

    function getIds_0() {
        return this.nameBasicArrayList;
    }
    

    function load_2(abeClientInformation, gameInfo) {
        local recordStore = ::NullRecordStore.staticGet_NULL_RECORD_STORE();
        local jthrown1 = null;
        try {
            try {
            if ((this.name == ::StringUtil.getInstance_0().EMPTY_STRING)) {
                local LOADING_ID = "Loading id: ";
                recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(abeClientInformation), true);
                local recordEnum = recordStore.enumerateRecords_3(::NullRecordFilter.staticGet_NULL_RECORD_FILTER(), ::NullRecordComparator.staticGet_NULL_RECORD_COMPARATOR(), true);
                local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
                local recordAsBytes = null;
                local byteArrayInputStream = null;
                local inputStream = null;
                while (recordEnum.hasNextElement_0()) {
                    local id = recordEnum.nextRecordId_0();
                    this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(LOADING_ID).appendint_1(id), "toString_0"), this, this.commonStrings.LOAD);
                    recordAsBytes = this.tsUtil.getRecord_2(recordStore, id);
                    byteArrayInputStream = ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(recordAsBytes);
                    inputStream = ::DataInputStream().jinit_DataInputStream_1(byteArrayInputStream);
                    while ((inputStream.available_0() > 0)) {
                        this.name = inputStream.readUTF_0();
                    }
                    this.nameBasicArrayList.add_1(smallIntegerSingletonFactory.getAt_1(id));
                }
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.save_3(abeClientInformation, gameInfo, this.name);
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.EXCEPTION_LABEL).append_1(::ExceptionUtil.getInstance_0().getStackTrace_1(e)), "toString_0"), this, this.commonStrings.LOAD);
            } else {
                throw jcaught1;
            }
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            try {
                if ((recordStore != null)) {
                    ::PreLogUtil.put_3("Closing RecordStore", this, this.commonStrings.LOAD);
                    recordStore.closeRecordStore_0();
                }
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "RecordStoreException")) {
                    local e = jcaught2;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.LOAD, e);
                } else {
                    throw jcaught2;
                }
            }
        if (jthrown1 != null) throw jthrown1;
        return this.name;
    }
    

    function save_3(abeClientInformation, gameInfo, name) {
        local recordStore = ::NullRecordStore.staticGet_NULL_RECORD_STORE();
        local jthrown3 = null;
        try {
            try {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Saving: ").append_1(name), "toString_0"), this, this.commonStrings.SAVE);
            recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(abeClientInformation), true);
            local byteArrayOutputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            local outputStream = ::DataOutputStream().jinit_DataOutputStream_1(byteArrayOutputStream);
            outputStream.writeUTF_1(name);
            local savedGameBytes = byteArrayOutputStream.toByteArray_0();
            recordStore.addRecord_3(savedGameBytes, 0, savedGameBytes.len());
            this.name = name;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
            } else {
                throw jcaught3;
            }
        }
        } catch (jfinally3) {
            jthrown3 = jfinally3;
        }
            try {
                if ((recordStore != null)) {
                    ::PreLogUtil.put_3("Closing RecordStore", this, this.commonStrings.SAVE);
                    recordStore.closeRecordStore_0();
                }
            } catch (jcaught4v) {
                local jcaught4 = ::jcatch(jcaught4v);
                if (::jinstanceof(jcaught4, "RecordStoreException")) {
                    local e = jcaught4;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
                } else {
                    throw jcaught4;
                }
            }
        if (jthrown3 != null) throw jthrown3;
    }
}


