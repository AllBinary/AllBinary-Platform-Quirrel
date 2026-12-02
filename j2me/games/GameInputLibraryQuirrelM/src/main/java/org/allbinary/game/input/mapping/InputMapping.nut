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
// package org.allbinary.game.input.mapping

::InputMapping <- class(::JObject) {
    static jclassname = "InputMapping";
    static jpackage = "org.allbinary.game.input.mapping";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    hashtable = null;
    mappedList = null;

    function initFields_InputMapping() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        this.mappedList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_InputMapping_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputMapping();
        return this;
    }
    

    function getTotalMapped_0() {
        return this.hashtable.size_0();
    }
    

    function isDefaultNew_0() {
        return false;
    }
    

    function getDefault_0() {
        return ::InputToGameKeyMapping.getNullInstance_0();
    }
    

    function removeAll_0() {
        this.hashtable.clear_0();
        this.mappedList.clear_0();
    }
    

    function remove_2(input, mappedToInput) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local stringUtil = ::StringUtil.getInstance_0();
        stringBuffer.append_1(::CommonLabels.getInstance_0().START_LABEL);
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", input));
        stringBuffer.append_1(" == ");
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", mappedToInput));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "InputMapping::remove");
        local list = this.getMappedInput_1(input);
        if (::jcall(list, "contains_1", mappedToInput)) {
            list.remove_1(mappedToInput);
            this.mappedList.remove_1(mappedToInput);
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1("Removed: ");
            stringBuffer.append_1(::jcall(stringUtil, "toString_1", input));
            stringBuffer.append_1(" == ");
            stringBuffer.append_1(::jcall(stringUtil, "toString_1", mappedToInput));
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "InputMapping::remove");
        } else {
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1("Not Deleted: ");
            stringBuffer.append_1(::jcall(stringUtil, "toString_1", input));
            stringBuffer.append_1(" == ");
            stringBuffer.append_1(::jcall(stringUtil, "toString_1", mappedToInput));
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "InputMapping::remove");
        }
    }
    

    function addMapping_1(inputToGameKeyMapping) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function add_2(input, mappedToInput) {
        local list = this.getMappedInput_1(input);
        if (!::jcall(list, "contains_1", mappedToInput)) {
            list.add_1(mappedToInput);
            this.mappedList.add_1(mappedToInput);
        }
    }
    

    function isMapped_1(input) {
        return ::jcall(this.mappedList, "contains_1", input);
    }
    

    function getMappedInput_1(id) {
        local mappingInputCanBeNullList = this.hashtable.get_1(id);
        if ((mappingInputCanBeNullList == null)) {
            local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.hashtable.put_2(id, list);
            return list;
        }
        return mappingInputCanBeNullList;
    }
    

    function getHashtable_0() {
        return this.hashtable;
    }
}


