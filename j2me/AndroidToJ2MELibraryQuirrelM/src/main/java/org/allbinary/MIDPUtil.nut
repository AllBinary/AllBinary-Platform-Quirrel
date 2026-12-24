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
// package org.allbinary

//like microemu-playn, so the languages without overloading can be generated. The J2ME version uses the MIDP overloads.
::MIDPUtil <- class(::JObject) {
    static jclassname = "MIDPUtil";
    static jpackage = "org.allbinary";
    static jinterfaces = " ";
    static jclinitstate = [0, "MIDPUtil"];

    function initFields_MIDPUtil() {
    }

    function jinit_MIDPUtil_0() {
        if (::MIDPUtil.jclinitstate[0] != 3) ::jclinit(::MIDPUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MIDPUtil();
        return this;
    }
    function staticGet_instance() {
        if (::MIDPUtil.jclinitstate[0] != 3) {
            ::jclinit(::MIDPUtil);
            if (!("MIDPUtil.instance" in ::jstatic)) {
                ::jstatic["MIDPUtil.instance"] <- null;
                ::jstatic["MIDPUtil.instance"] <- ::MIDPUtil().jinit_MIDPUtil_0();
            }
        }
        return ::jstatic["MIDPUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::MIDPUtil.jclinitstate[0] != 3) ::jclinit(::MIDPUtil);
        ::jstatic["MIDPUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MIDPUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MIDPUtil.staticGet_instance();
    }
    

    function createImageWH_2(width, height) {
        return ::Image.createImageWH_2(width, height);
    }
    

    function createImageFromByteArray_3(imageData, imageOffset, imageLength) {
        return ::Image.createImageFromByteArray_3(imageData, imageOffset, imageLength);
    }
    

    function createImageFromInputStream_1(inputStream) {
        return ::Image.createImageFromInputStream_1(inputStream);
    }
    

    function createPlayerFromInputStream_2(inputStream, type_) {
        return ::Manager.createPlayerFromInputStream_2(inputStream, type_);
    }
    

    function appendItem_2(form, item) {
        return form.appendItem_1(item);
    }
}


