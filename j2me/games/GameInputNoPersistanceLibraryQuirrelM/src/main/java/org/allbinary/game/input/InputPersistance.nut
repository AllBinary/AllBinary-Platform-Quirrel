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

//GameInputNoPersistanceLibrary
::InputPersistance <- class(::BasicPersitance) {
    static jclassname = "InputPersistance";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    hashtableUtil = null;

    function initFields_InputPersistance() {
        this.hashtableUtil = ::HashtableUtil.getInstance_0();
    }
    

    function jinit_InputPersistance_1(name) {
        ::BasicPersitance.jinit_BasicPersitance_1.call(this, name);
        this.initFields_InputPersistance();
        return this;
    }
    

    function loadAll_1(abeClientInformation) {
        local recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(abeClientInformation), true);
        local recordEnum = recordStore.enumerateRecords_3(::NullRecordFilter.staticGet_NULL_RECORD_FILTER(), ::NullRecordComparator.staticGet_NULL_RECORD_COMPARATOR(), true);
        local hashtable = null;
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        local id = 0;
        while (recordEnum.hasNextElement_0()) {
            id = recordEnum.nextRecordId_0();
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            this.logUtil.putF_3(::jcall(stringBuffer.append_1(this.persistanceStrings.LOADING_ID).appendint_1(id), "toString_0"), this, this.persistanceStrings.LOAD_ALL);
            hashtable = ::StdUtil.getInstance_0().createHashtable_0();
            this.valueList.add_1(hashtable);
            this.idList.add_1(smallIntegerSingletonFactory.getAt_1(id));
        }
        recordStore.closeRecordStore_0();
    }
    

    function save_2(abeClientInformation, hashtable) {
        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.persistanceStrings.NOT_SAVING).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", hashtable)), "toString_0"), this, this.commonStrings.SAVE);
        local recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(abeClientInformation), true);
        local gameActionInput = null;
        local list = null;
        local input = null;
        local inputObjectArray = this.hashtableUtil.getKeysAsArray_1(hashtable);
        local size = inputObjectArray.len();
        for (local index = 0; (index < size); index++) {
            gameActionInput = inputObjectArray[index];
            list = hashtable.get_1(inputObjectArray[index]);
            for (local index2 = 0; (index2 < list.size_0()); index2++) {
                input = list.get_1(index2);
            }
        }
        recordStore.closeRecordStore_0();
    }
}


