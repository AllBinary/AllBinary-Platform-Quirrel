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
// package org.allbinary.game.rand

//Do not use in client code for money related things.
::MyRandomFactory <- class(::JObject) {
    static jclassname = "MyRandomFactory";
    static jpackage = "org.allbinary.game.rand";
    static jinterfaces = " ";
    static jclinitstate = [0, "MyRandomFactory"];
    mathUtil = null;
    rand = null;

    function initFields_MyRandomFactory() {
        this.mathUtil = ::MathUtil.getInstance_0();
        ;
    }
    function staticGet_instance() {
        if (::MyRandomFactory.jclinitstate[0] != 3) {
            ::jclinit(::MyRandomFactory);
            if (!("MyRandomFactory.instance" in ::jstatic)) {
                ::jstatic["MyRandomFactory.instance"] <- null;
                ::jstatic["MyRandomFactory.instance"] <- ::MyRandomFactory().jinit_MyRandomFactory_0();
            }
        }
        return ::jstatic["MyRandomFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::MyRandomFactory.jclinitstate[0] != 3) ::jclinit(::MyRandomFactory);
        ::jstatic["MyRandomFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MyRandomFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MyRandomFactory.staticGet_instance();
    }
    

    function jinit_MyRandomFactory_0() {
        if (::MyRandomFactory.jclinitstate[0] != 3) ::jclinit(::MyRandomFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MyRandomFactory();
        this.rand = ::Random().jinit_Random_1(::System.currentTimeMillis_0());
        return this;
    }
    

    function setSeed_1(seed) {
        this.rand = ::Random().jinit_Random_1(seed);
    }
    

    function getNextInt_1(range) {
        local div = ::jint((::jint(::Integer.staticGet_MAX_VALUE() / range)) + 1);
        return (::jint(this.rand.nextInt_0() / div));
    }
    

    function getAbsoluteNextInt_1(range) {
        return this.mathUtil.abs_1(this.getNextInt_1(range));
    }
    

    function getAbsoluteNextIntAllowZero_1(range) {
        if ((range == 0)) {
            return 0;
        } else {
            return this.mathUtil.abs_1(this.getNextInt_1(range));
        }
    }
    

    function shuffle_1(intArray) {
        this.shuffleTotal_2(intArray, ::jint(intArray.len() * 7));
    }
    

    function shuffleTotal_2(intArray, shuffleTotal) {
        local size = intArray.len();
        local randomIndex = 0;
        local randomIndex2 = 0;
        local value = 0;
        for (local index = 0; (index < shuffleTotal); index++) {
            randomIndex = this.getAbsoluteNextIntAllowZero_1(size);
            randomIndex2 = this.getAbsoluteNextIntAllowZero_1(size);
            value = intArray[randomIndex];
            intArray[randomIndex] = intArray[randomIndex2];
            intArray[randomIndex2] = value;
        }
    }
    

    function shuffle2_2(intArray, intArray2) {
        this.shuffle2Total_3(intArray, intArray2, ::jint(intArray.len() * 7));
    }
    

    function shuffle2Total_3(intArray, intArray2, shuffleTotal) {
        local size = intArray.len();
        local randomIndex = 0;
        local randomIndex2 = 0;
        local value = 0;
        local value2 = 0;
        for (local index = 0; (index < shuffleTotal); index++) {
            randomIndex = this.getAbsoluteNextIntAllowZero_1(size);
            randomIndex2 = this.getAbsoluteNextIntAllowZero_1(size);
            value = intArray[randomIndex];
            value2 = intArray2[randomIndex];
            intArray[randomIndex] = intArray[randomIndex2];
            intArray[randomIndex2] = value;
            intArray2[randomIndex] = intArray2[randomIndex2];
            intArray2[randomIndex2] = value2;
        }
    }
    

    function main_1(args) {
        if (::MyRandomFactory.jclinitstate[0] != 3) ::jclinit(::MyRandomFactory);
        local randomFactory = ::MyRandomFactory.getInstance_0();
        local stringBuilder = ::StringMaker().jinit_StringMaker_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        local size2 = 100;
        for (local index = 0; (index < size2); index++) {
            stringBuilder.appendint_1(randomFactory.getAbsoluteNextInt_1(3)).append_1(commonSeps.COMMA);
        }
        ::System.staticGet_out().println_1(::jcall(stringBuilder, "toString_0"));
        stringBuilder.delete_2(0, ::jcall(stringBuilder, "length_0"));
        local intArray = ::jnewarray(52, 0);
        local intArray2 = ::jnewarray(52, 0);
        local size = intArray.len();
        for (local index = 0; (index < size); index++) {
            intArray[index] = index;
            intArray2[index] = index;
        }
        randomFactory.shuffle2_2(intArray, intArray2);
        for (local index = 0; (index < size); index++) {
            stringBuilder.appendint_1(intArray[index]).append_1(commonSeps.COMMA);
        }
        ::System.staticGet_out().println_1(::jcall(stringBuilder, "toString_0"));
        stringBuilder.delete_2(0, ::jcall(stringBuilder, "length_0"));
        for (local index = 0; (index < size); index++) {
            stringBuilder.appendint_1(intArray2[index]).append_1(commonSeps.COMMA);
        }
        ::System.staticGet_out().println_1(::jcall(stringBuilder, "toString_0"));
        local found = false;
        for (local index = 0; (index < size); index++) {
            found = false;
            for (local index2 = 0; (index2 < size); index2++) {
                if ((intArray[index2] == index)) {
                    found = true;
                }
            }
            if (!found) {
                throw ::RuntimeException().jinit_RuntimeException_0();
            }
        }
    }
}


