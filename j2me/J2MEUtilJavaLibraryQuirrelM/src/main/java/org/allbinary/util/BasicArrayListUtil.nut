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
// package org.allbinary.util

::BasicArrayListUtil <- class(::JObject) {
    static jclassname = "BasicArrayListUtil";
    static jpackage = "org.allbinary.util";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicArrayListUtil"];
    NULL_ARRAY_OF_ARRAY = null;
    myRandomFactory = null;
    immutableInstance = null;

    function initFields_BasicArrayListUtil() {
        this.NULL_ARRAY_OF_ARRAY = ::jnewarray2(0, 0, null);
        this.myRandomFactory = ::MyRandomFactory.getInstance_0();
        this.immutableInstance = ::ImmutableBasicArrayList().jinit_ImmutableBasicArrayList_2("Immutable", 0);
    }

    function jinit_BasicArrayListUtil_0() {
        if (::BasicArrayListUtil.jclinitstate[0] != 3) ::jclinit(::BasicArrayListUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicArrayListUtil();
        return this;
    }
    function staticGet_instance() {
        if (::BasicArrayListUtil.jclinitstate[0] != 3) {
            ::jclinit(::BasicArrayListUtil);
            if (!("BasicArrayListUtil.instance" in ::jstatic)) {
                ::jstatic["BasicArrayListUtil.instance"] <- null;
                ::jstatic["BasicArrayListUtil.instance"] <- ::BasicArrayListUtil().jinit_BasicArrayListUtil_0();
            }
        }
        return ::jstatic["BasicArrayListUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicArrayListUtil.jclinitstate[0] != 3) ::jclinit(::BasicArrayListUtil);
        ::jstatic["BasicArrayListUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicArrayListUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicArrayListUtil.staticGet_instance();
    }
    

    function getRandom_1(list) {
        local i_random = this.getRandomIndex_1(list);
        return list.objectArray[i_random];
    }
    

    function getRandomIndex_1(list) {
        return this.myRandomFactory.getAbsoluteNextInt_1(list.size_0());
    }
    

    function reverse_1(list) {
        local lastMinusOneIndex = ::jint(list.size_0() - 2);
        local temp = null;
        local size = (lastMinusOneIndex / 2);
        local secondSwapIndex = 0;
        for (local index = 0; (index <= size); index += (index != 2147483647 ? 1 : -4294967295)) {
            secondSwapIndex = ::jint(lastMinusOneIndex - index);
            temp = list.removeAt_1(index);
            list.addAt_2(index, list.removeAt_1(secondSwapIndex));
            list.addAt_2(::jint(secondSwapIndex + 1), temp);
        }
    }
    

    function log_1(list) {
        local S_LABEL = " s: ";
        local size = list.size_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::CommonLabels.getInstance_0().TOTAL_LABEL);
        stringBuffer.appendint_1(size);
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            local usedList = list.objectArray[index];
            stringBuffer.append_1(S_LABEL);
            stringBuffer.appendint_1(usedList.size_0());
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getImmutableInstance_0() {
        return this.immutableInstance;
    }
    

    function main_1(args) {
        if (::BasicArrayListUtil.jclinitstate[0] != 3) ::jclinit(::BasicArrayListUtil);
        local commonPhoneStrings = ::CommonPhoneStrings.getInstance_0();
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        list.add_1(commonPhoneStrings.ONE);
        list.add_1(commonPhoneStrings.TWO);
        list.add_1(commonPhoneStrings.THREE);
        list.add_1(commonPhoneStrings.FOUR);
        list.add_1(commonPhoneStrings.FIVE);
        list.add_1(commonPhoneStrings.SIX);
        list.add_1(commonPhoneStrings.SEVEN);
        list.add_1(commonPhoneStrings.EIGHT);
        list.add_1(commonPhoneStrings.NINE);
        ::BasicArrayListUtil.getInstance_0().reverse_1(list);
        ::System.staticGet_out().println_1(::jcall(list, "toString_0"));
    }
}


