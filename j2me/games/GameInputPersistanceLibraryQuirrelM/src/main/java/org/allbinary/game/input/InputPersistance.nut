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
// package org.allbinary.game.input

//GameInputPersistanceLibrary
::InputPersistance <- class(::BasicPersitance) {
    static jclassname = "InputPersistance";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    tsUtil = null;
    hashtableUtil = null;

    function initFields_InputPersistance() {
        this.tsUtil = ::TsUtil.getInstance_0();
        this.hashtableUtil = ::HashtableUtil.getInstance_0();
    }
    

    function jinit_InputPersistance_1(name) {
        ::BasicPersitance.jinit_BasicPersitance_1.call(this, name);
        this.initFields_InputPersistance();
        return this;
    }
    

    function loadAll_1(abeClientInformation) {
        local recordStore = ::NullRecordStore.staticGet_NULL_RECORD_STORE();
        local jthrown0 = null;
        try {
            try {
            recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(abeClientInformation), true);
            local recordEnum = recordStore.enumerateRecords_3(::NullRecordFilter.staticGet_NULL_RECORD_FILTER(), ::NullRecordComparator.staticGet_NULL_RECORD_COMPARATOR(), true);
            local gameActionInputId = 0;
            local inputId = 0;
            local gameActionInput = null;
            local input = null;
            local hashtable = null;
            local gameKeyFactory = ::GameKeyMappingFactory.getInstance_0();
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            local inputFactory = ::InputFactory.getInstance_0();
            local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
            local stdUtil = ::StdUtil.getInstance_0();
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
                    hashtable = stdUtil.createHashtable_0();
                    local value = 0;
                    while ((inputStream.available_0() > 0)) {
                        local gameActionInputIdAsString = inputStream.readUTF_0();
                        value = ::Integer.parseInt_1(gameActionInputIdAsString);
                        gameActionInputId = value;
                        inputStream.readUTF_0();
                        value = ::Integer.parseInt_1(inputStream.readUTF_0());
                        inputId = value;
                        gameActionInput = gameKeyFactory.getGameKey_1(::jint(gameActionInputId));
                        input = inputFactory.getInstanceById_1(::jint(inputId));
                        if (((input == inputFactory.NO_INPUT) || (gameActionInput == null))) {
                            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                            if ((input == inputFactory.NO_INPUT)) {
                                stringBuffer.append_1(this.persistanceStrings.ERROR_LOADING_ID);
                                stringBuffer.appendlong_1(inputId);
                                stringBuffer.append_1(this.persistanceStrings.GAME_ACTION_INPUT);
                                stringBuffer.appendlong_1(gameActionInputId);
                                ::PreLogUtil.put_3(::jcall(stringBuffer, "toString_0"), this, this.persistanceStrings.LOAD_ALL);
                            }
                            if ((gameActionInput == null)) {
                                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                                stringBuffer.append_1(this.persistanceStrings.ERROR_LOADING);
                                stringBuffer.appendlong_1(gameActionInputId);
                                stringBuffer.append_1(this.persistanceStrings.ID);
                                stringBuffer.appendlong_1(inputId);
                                ::PreLogUtil.put_3(::jcall(stringBuffer, "toString_0"), this, this.persistanceStrings.LOAD_ALL);
                            }
                        } else {
                        }
                        hashtable.put_2(input, gameActionInput);
                    }
                    this.valueList.add_1(hashtable);
                    this.idList.add_1(smallIntegerSingletonFactory.getAt_1(id));
                } else {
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
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            ::PreLogUtil.put_3(::jcall(stringBuffer.append_1(this.persistanceStrings.SAVING).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", hashtable)), "toString_0"), this, this.commonStrings.SAVE);
            recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(abeClientInformation), true);
            local byteArrayOutputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            local outputStream = ::DataOutputStream().jinit_DataOutputStream_1(byteArrayOutputStream);
            local gameActionInput = null;
            local list = null;
            local input = null;
            local savedGameBytes = null;
            local commonSeps = ::CommonSeps.getInstance_0();
            local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
            local inputObjectArray = this.hashtableUtil.getKeysAsArray_1(hashtable);
            local size = inputObjectArray.len();
            for (local index = 0; (index < size); index++) {
                gameActionInput = inputObjectArray[index];
                list = hashtable.get_1(inputObjectArray[index]);
                for (local index2 = 0; (index2 < list.size_0()); index2++) {
                    local gameActionInputIdAsString = ::jcall(smallIntegerSingletonFactory.getAt_1(gameActionInput.getId_0()), "toString_0");
                    outputStream.writeUTF_1(gameActionInputIdAsString);
                    outputStream.writeUTF_1(commonSeps.EQUALS);
                    input = list.objectArray[index2];
                    local inputIdAsString = ::jcall(smallIntegerSingletonFactory.getAt_1(input.getId_0()), "toString_0");
                    outputStream.writeUTF_1(inputIdAsString);
                }
            }
            savedGameBytes = byteArrayOutputStream.toByteArray_0();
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
}


