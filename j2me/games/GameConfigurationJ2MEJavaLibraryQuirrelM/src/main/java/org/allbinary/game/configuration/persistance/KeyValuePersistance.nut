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

::KeyValuePersistance <- class(::BasicPersitance) {
    static jclassname = "KeyValuePersistance";
    static jpackage = "org.allbinary.game.configuration.persistance";
    static jinterfaces = " ";
    tsUtil = null;

    function initFields_KeyValuePersistance() {
        this.tsUtil = ::TsUtil.getInstance_0();
    }
    

    function jinit_KeyValuePersistance_1(recordId) {
        ::BasicPersitance.jinit_BasicPersitance_1.call(this, recordId);
        this.initFields_KeyValuePersistance();
        return this;
    }
    

    function loadAll_1(abeClientInformation) {
        this.loadAllSize_2(abeClientInformation, 1);
    }
    

    function loadAllSize_2(abeClientInformation, size) {
        local recordStore = ::NullRecordStore.staticGet_NULL_RECORD_STORE();
        local jthrown0 = null;
        try {
            try {
            recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(abeClientInformation), true);
            local recordEnum = recordStore.enumerateRecords_3(::NullRecordFilter.staticGet_NULL_RECORD_FILTER(), ::NullRecordComparator.staticGet_NULL_RECORD_COMPARATOR(), true);
            local hashtable = null;
            local name = null;
            local value = null;
            local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            local recordAsBytes = null;
            local byteArrayInputStream = null;
            local inputStream = null;
            while (recordEnum.hasNextElement_0()) {
                local id = recordEnum.nextRecordId_0();
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                this.logUtil.putF_3(::jcall(stringBuffer.append_1(this.persistanceStrings.LOADING_ID).appendint_1(id), "toString_0"), this, this.persistanceStrings.LOAD_ALL);
                recordAsBytes = this.tsUtil.getRecord_2(recordStore, id);
                if ((recordAsBytes != null)) {
                    byteArrayInputStream = ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(recordAsBytes);
                    inputStream = ::DataInputStream().jinit_DataInputStream_1(byteArrayInputStream);
                    hashtable = ::ABHashtable().jinit_ABHashtable_0();
                    for (local index = 0; (index < size); index++) {
                        name = inputStream.readUTF_0();
                        inputStream.readUTF_0();
                        value = inputStream.readUTF_0();
                        hashtable.put_2(name, value);
                    }
                    this.valueList.add_1(hashtable);
                    this.idList.add_1(smallIntegerSingletonFactory.getAt_1(id));
                }
            }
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
                ::PreLogUtil.put_3(this.persistanceStrings.CLOSING_RECORDSTORE, this, this.persistanceStrings.LOAD_ALL);
                recordStore.closeRecordStore_0();
            }
        if (jthrown0 != null) throw jthrown0;
    }
    

    function save_2(abeClientInformation, hashtable) {
        local recordStore = ::NullRecordStore.staticGet_NULL_RECORD_STORE();
        local jthrown1 = null;
        try {
            try {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.persistanceStrings.SAVING).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", hashtable)), "toString_0"), this, this.commonStrings.SAVE);
            recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(abeClientInformation), true);
            local byteArrayOutputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            local outputStream = ::DataOutputStream().jinit_DataOutputStream_1(byteArrayOutputStream);
            local value = null;
            local commonSeps = ::CommonSeps.getInstance_0();
            local objectArray = ::HashtableUtil.getInstance_0().getKeysAsArray_1(hashtable);
            local anyType = null;
            local size = objectArray.len();
            for (local index = 0; (index < size); index++) {
                outputStream.writeUTF_1(objectArray[index]);
                outputStream.writeUTF_1(commonSeps.EQUALS);
                anyType = objectArray[index];
                value = hashtable.get_1(anyType);
                outputStream.writeUTF_1(value);
            }
            local tsUtil = ::TsUtil.getInstance_0();
            local savedGameBytes = tsUtil.getByteArray_1(::jcall(byteArrayOutputStream, "toString_0"));
            recordStore.addRecord_3(savedGameBytes, 0, savedGameBytes.len());
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            throw e;
            } else {
                throw jcaught1;
            }
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            if ((recordStore != null)) {
                ::PreLogUtil.put_3(this.persistanceStrings.CLOSING_RECORDSTORE, this, this.commonStrings.SAVE);
                recordStore.closeRecordStore_0();
            }
        if (jthrown1 != null) throw jthrown1;
    }
    

    function get_1(index) {
        local hashtable = this.valueList.objectArray[index];
        return hashtable;
    }
}


