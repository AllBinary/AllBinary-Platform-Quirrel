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
// package org.allbinary.logic.math.permutations

::OrderedObjectArrayPermutationUtil <- class(::JObject) {
    static jclassname = "OrderedObjectArrayPermutationUtil";
    static jpackage = "org.allbinary.logic.math.permutations";
    static jinterfaces = " ";
    static jclinitstate = [0, "OrderedObjectArrayPermutationUtil"];
    TOTAL_ITERATIONS_TABLE = null;
    FINISHED = null;

    function initFields_OrderedObjectArrayPermutationUtil() {
        this.TOTAL_ITERATIONS_TABLE = "Total Iterations: ";
        this.FINISHED = "\nFINISHED";
    }
    function staticGet_instance() {
        if (::OrderedObjectArrayPermutationUtil.jclinitstate[0] != 3) {
            ::jclinit(::OrderedObjectArrayPermutationUtil);
            if (!("OrderedObjectArrayPermutationUtil.instance" in ::jstatic)) {
                ::jstatic["OrderedObjectArrayPermutationUtil.instance"] <- null;
                ::jstatic["OrderedObjectArrayPermutationUtil.instance"] <- ::OrderedObjectArrayPermutationUtil().jinit_OrderedObjectArrayPermutationUtil_0();
            }
        }
        return ::jstatic["OrderedObjectArrayPermutationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::OrderedObjectArrayPermutationUtil.jclinitstate[0] != 3) ::jclinit(::OrderedObjectArrayPermutationUtil);
        ::jstatic["OrderedObjectArrayPermutationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OrderedObjectArrayPermutationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OrderedObjectArrayPermutationUtil.staticGet_instance();
    }
    

    function jinit_OrderedObjectArrayPermutationUtil_0() {
        if (::OrderedObjectArrayPermutationUtil.jclinitstate[0] != 3) ::jclinit(::OrderedObjectArrayPermutationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrderedObjectArrayPermutationUtil();
        return this;
    }
    

    function getNext_1(data) {
        local length = data.len();
        local i = ::jint(length - 1);
        local tsUtil = ::TsUtil.getInstance_0();
        while ((::jcall(tsUtil, "hashCode_1", data[::jint(i - 1)]) >= ::jcall(tsUtil, "hashCode_1", data[i]))) {
            i = ::jint(i - 1);
        }
        local j = length;
        while ((::jcall(tsUtil, "hashCode_1", data[::jint(j - 1)]) <= ::jcall(tsUtil, "hashCode_1", data[::jint(i - 1)]))) {
            j = ::jint(j - 1);
        }
        this.swap_3(data, ::jint(i - 1), ::jint(j - 1));
        i += (i != 2147483647 ? 1 : -4294967295);
        j = length;
        while ((i < j)) {
            this.swap_3(data, ::jint(i - 1), ::jint(j - 1));
            i += (i != 2147483647 ? 1 : -4294967295);
            j -= (j != -2147483648 ? 1 : -4294967295);
        }
    }
    

    function swap_3(data, a, b) {
        local temp = data[a];
        data[a] = data[b];
        data[b] = temp;
    }
    

    function factorial_1(dataLength) {
        local temp = 1;
        if ((dataLength > 1)) {
            for (local i = 1; (i <= dataLength); i += (i != 2147483647 ? 1 : -4294967295)) {
                temp = (temp * i);
            }
        }
        return temp;
    }
    

    function generate_2(data, visitor) {
        local iterations = this.factorial_1(data.len());
        ::System.staticGet_out().print_1(this.TOTAL_ITERATIONS_TABLE);
        ::System.staticGet_out().println_1(iterations);
        for (local count = 0; (count < (iterations - 1)); count++) {
            this.getNext_1(data);
            visitor.visit_1(this);
        }
        ::System.staticGet_out().println_1(this.FINISHED);
    }
    

    function main_1(args) {
        if (::OrderedObjectArrayPermutationUtil.jclinitstate[0] != 3) ::jclinit(::OrderedObjectArrayPermutationUtil);
        local TOTAL = 7;
        local data = ::jnewarray(TOTAL, null);
        for (local i = 0; (i < TOTAL); i++) {
            data[i] = ::ComparableObject().jinit_ComparableObject_0();
        }
        ::Arrays.sort_1(data);
        local permutationVisitor = ::ObjectPermutationVisitor().jinit_ObjectPermutationVisitor_1(data);
        local ORIGINAL_DATA_LABEL = "Original Data: ";
        ::System.staticGet_out().print_1(ORIGINAL_DATA_LABEL);
        permutationVisitor.visit_1(data);
        ::OrderedObjectArrayPermutationUtil.getInstance_0().generate_2(data, permutationVisitor);
    }
}


