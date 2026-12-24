/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package javax.microedition.lcdui

::ChoiceGroupImageFactory <- class(::JObject) {
    static jclassname = "ChoiceGroupImageFactory";
    static jpackage = "javax.microedition.lcdui";
    static jinterfaces = " ";
    static jclinitstate = [0, "ChoiceGroupImageFactory"];
    multiOff = null;
    multiOn = null;
    radioOff = null;
    radioOn = null;
    midpUtil = null;
    imgMultiOffO = null;
    imgMultiOnO = null;
    imgRadioOffO = null;
    imgRadioOnO = null;
    imgMultiOff = null;
    imgMultiOn = null;
    imgRadioOff = null;
    imgRadioOn = null;
    imageArray = null;

    function initFields_ChoiceGroupImageFactory() {
        this.multiOff = [::jbyte(::jint(-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, ::jbyte(::jint(-12)), ::jbyte(::jint(-117)), 0, 0, 0, 6, 80, 76, 84, 69, ::jbyte(::jint(-1)), ::jbyte(::jint(-1)), ::jbyte(::jint(-1)), ::jbyte(::jint(-69)), ::jbyte(::jint(-69)), ::jbyte(::jint(-69)), ::jbyte(::jint(-57)), 75, ::jbyte(::jint(-33)), ::jbyte(::jint(-8)), 0, 0, 0, 30, 73, 68, 65, 84, 120, ::jbyte(::jint(-38)), 99, 96, 96, 96, 96, 12, 101, ::jbyte(::jint(-8)), ::jbyte(::jint(-51)), ::jbyte(::jint(-32)), ::jbyte(::jint(-64)), 32, ::jbyte(::jint(-64)), ::jbyte(::jint(-60)), ::jbyte(::jint(-64)), ::jbyte(::jint(-64)), ::jbyte(::jint(-128)), 11, 51, ::jbyte(::jint(-122)), 50, ::jbyte(::jint(-4)), 6, 0, 63, 116, 3, 1, 53, ::jbyte(::jint(-108)), 39, ::jbyte(::jint(-26)), 0, 0, 0, 0, 73, 69, 78, 68, ::jbyte(::jint(-82)), 66, 96, ::jbyte(::jint(-126))];
        this.multiOn = [::jbyte(::jint(-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, ::jbyte(::jint(-12)), ::jbyte(::jint(-117)), 0, 0, 0, 12, 80, 76, 84, 69, ::jbyte(::jint(-1)), ::jbyte(::jint(-1)), ::jbyte(::jint(-1)), ::jbyte(::jint(-69)), ::jbyte(::jint(-69)), ::jbyte(::jint(-69)), 106, 106, 106, 2, 2, 2, 106, ::jbyte(::jint(-103)), 14, ::jbyte(::jint(-47)), 0, 0, 0, 53, 73, 68, 65, 84, 120, ::jbyte(::jint(-38)), 99, 96, 96, 124, ::jbyte(::jint(-64)), ::jbyte(::jint(-16)), ::jbyte(::jint(-1)), ::jbyte(::jint(-77)), 3, ::jbyte(::jint(-45)), 65, ::jbyte(::jint(-111)), 15, 76, 12, 108, 12, 76, 12, ::jbyte(::jint(-4)), 12, 76, 12, 18, 12, 76, ::jbyte(::jint(-68)), 127, 24, ::jbyte(::jint(-104)), 126, 45, 96, 96, ::jbyte(::jint(-7)), ::jbyte(::jint(-11)), ::jbyte(::jint(-109)), ::jbyte(::jint(-127)), ::jbyte(::jint(-23)), ::jbyte(::jint(-65)), 3, 3, ::jbyte(::jint(-29)), 127, ::jbyte(::jint(-122)), ::jbyte(::jint(-113)), 0, 5, 37, 12, ::jbyte(::jint(-34)), 1, ::jbyte(::jint(-99)), ::jbyte(::jint(-83)), 100, 0, 0, 0, 0, 73, 69, 78, 68, ::jbyte(::jint(-82)), 66, 96, ::jbyte(::jint(-126))];
        this.radioOff = [::jbyte(::jint(-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, ::jbyte(::jint(-44)), ::jbyte(::jint(-62)), ::jbyte(::jint(-97)), ::jbyte(::jint(-75)), 0, 0, 0, 9, 80, 76, 84, 69, ::jbyte(::jint(-1)), ::jbyte(::jint(-1)), ::jbyte(::jint(-1)), ::jbyte(::jint(-69)), ::jbyte(::jint(-69)), ::jbyte(::jint(-69)), 106, 106, 106, ::jbyte(::jint(-44)), 13, ::jbyte(::jint(-1)), ::jbyte(::jint(-24)), 0, 0, 0, 42, 73, 68, 65, 84, 120, ::jbyte(::jint(-38)), 99, 96, 90, ::jbyte(::jint(-59)), ::jbyte(::jint(-64)), 32, ::jbyte(::jint(-63)), 48, ::jbyte(::jint(-127)), 65, ::jbyte(::jint(-127)), 65, ::jbyte(::jint(-127)), 41, ::jbyte(::jint(-127)), ::jbyte(::jint(-31)), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, ::jbyte(::jint(-6)), ::jbyte(::jint(-63)), 80, ::jbyte(::jint(-64)), ::jbyte(::jint(-64)), ::jbyte(::jint(-76)), ::jbyte(::jint(-118)), 1, 0, 113, 24, 5, 61, 73, ::jbyte(::jint(-68)), ::jbyte(::jint(-100)), 98, 0, 0, 0, 0, 73, 69, 78, 68, ::jbyte(::jint(-82)), 66, 96, ::jbyte(::jint(-126))];
        this.radioOn = [::jbyte(::jint(-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, ::jbyte(::jint(-44)), ::jbyte(::jint(-62)), ::jbyte(::jint(-97)), ::jbyte(::jint(-75)), 0, 0, 0, 12, 80, 76, 84, 69, ::jbyte(::jint(-1)), ::jbyte(::jint(-1)), ::jbyte(::jint(-1)), ::jbyte(::jint(-69)), ::jbyte(::jint(-69)), ::jbyte(::jint(-69)), 106, 106, 106, 2, 2, 2, 106, ::jbyte(::jint(-103)), 14, ::jbyte(::jint(-47)), 0, 0, 0, 50, 73, 68, 65, 84, 120, ::jbyte(::jint(-38)), 5, ::jbyte(::jint(-63)), 65, 13, 0, 32, 12, 4, ::jbyte(::jint(-63)), ::jbyte(::jint(-19)), ::jbyte(::jint(-11)), ::jbyte(::jint(-117)), 1, 18, 68, ::jbyte(::jint(-100)), 10, 52, 19, 94, 72, 64, 17, 101, ::jbyte(::jint(-122)), 44, ::jbyte(::jint(-44)), ::jbyte(::jint(-29)), 98, ::jbyte(::jint(-52)), 89, 77, ::jbyte(::jint(-102)), 40, 2, 85, ::jbyte(::jint(-95)), ::jbyte(::jint(-73)), ::jbyte(::jint(-63)), ::jbyte(::jint(-104)), ::jbyte(::jint(-63)), 37, ::jbyte(::jint(-117)), 15, ::jbyte(::jint(-40)), 119, 10, 41, 78, 26, ::jbyte(::jint(-79)), 59, 0, 0, 0, 0, 73, 69, 78, 68, ::jbyte(::jint(-82)), 66, 96, ::jbyte(::jint(-126))];
        this.midpUtil = ::MIDPUtil.getInstance_0();
        this.imgMultiOffO = this.midpUtil.createImageFromByteArray_3(this.multiOff, 0, this.multiOff.len());
        this.imgMultiOnO = this.midpUtil.createImageFromByteArray_3(this.multiOn, 0, this.multiOn.len());
        this.imgRadioOffO = this.midpUtil.createImageFromByteArray_3(this.radioOff, 0, this.radioOff.len());
        this.imgRadioOnO = this.midpUtil.createImageFromByteArray_3(this.radioOn, 0, this.radioOn.len());
        this.imgMultiOff = this.imgMultiOffO;
        this.imgMultiOn = this.imgMultiOnO;
        this.imgRadioOff = this.imgRadioOffO;
        this.imgRadioOn = this.imgRadioOnO;
        this.imageArray = [this.imgMultiOff, this.imgMultiOn, this.imgRadioOff, this.imgRadioOn];
    }

    function jinit_ChoiceGroupImageFactory_0() {
        if (::ChoiceGroupImageFactory.jclinitstate[0] != 3) ::jclinit(::ChoiceGroupImageFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ChoiceGroupImageFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ChoiceGroupImageFactory.jclinitstate[0] != 3) {
            ::jclinit(::ChoiceGroupImageFactory);
            if (!("ChoiceGroupImageFactory.instance" in ::jstatic)) {
                ::jstatic["ChoiceGroupImageFactory.instance"] <- null;
                ::jstatic["ChoiceGroupImageFactory.instance"] <- ::ChoiceGroupImageFactory().jinit_ChoiceGroupImageFactory_0();
            }
        }
        return ::jstatic["ChoiceGroupImageFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ChoiceGroupImageFactory.jclinitstate[0] != 3) ::jclinit(::ChoiceGroupImageFactory);
        ::jstatic["ChoiceGroupImageFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ChoiceGroupImageFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ChoiceGroupImageFactory.staticGet_instance();
    }
    

    function getImageArray_0() {
        return this.imageArray;
    }
    

    function init_1(imageArray) {
        this.imgMultiOff = imageArray[0];
        this.imageArray[0] = this.imgMultiOff;
        this.imgMultiOn = imageArray[1];
        this.imageArray[1] = this.imgMultiOn;
        this.imgRadioOff = imageArray[2];
        this.imageArray[2] = this.imgRadioOff;
        this.imgRadioOn = imageArray[3];
        this.imageArray[3] = this.imgRadioOn;
    }
}


