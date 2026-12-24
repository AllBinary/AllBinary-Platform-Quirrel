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
// package org.allbinary.input.automation

::ImageOutputData <- class(::JObject) {
    static jclassname = "ImageOutputData";
    static jpackage = "org.allbinary.input.automation";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageOutputData"];

    function initFields_ImageOutputData() {
    }
    function staticGet_SAVE_PATH() {
        if (::ImageOutputData.jclinitstate[0] != 3) {
            ::jclinit(::ImageOutputData);
            if (!("ImageOutputData.SAVE_PATH" in ::jstatic)) {
                ::jstatic["ImageOutputData.SAVE_PATH"] <- null;
                ::jstatic["ImageOutputData.SAVE_PATH"] <- ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::System.getProperty_1("user.dir")).appendchar_1(::FilePathData.getInstance_0().SEPARATORCHAR).append_1("saves").appendchar_1(::FilePathData.getInstance_0().SEPARATORCHAR), "toString_0");
            }
        }
        return ::jstatic["ImageOutputData.SAVE_PATH"];
    }
    function staticSet_SAVE_PATH(value) {
        if (::ImageOutputData.jclinitstate[0] != 3) ::jclinit(::ImageOutputData);
        ::jstatic["ImageOutputData.SAVE_PATH"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageOutputData, ["SAVE_PATH"]);
    }
    

    function jinit_ImageOutputData_0() {
        if (::ImageOutputData.jclinitstate[0] != 3) ::jclinit(::ImageOutputData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageOutputData();
        return this;
    }
}


