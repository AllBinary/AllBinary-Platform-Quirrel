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
// package org.allbinary.logic.system

::SoftwareInformation <- class(::JObject) {
    static jclassname = "SoftwareInformation";
    static jpackage = "org.allbinary.logic.system";
    static jinterfaces = " ";
    name = null;
    shortName = null;
    version = null;

    function initFields_SoftwareInformation() {
        ;
        ;
        ;
    }
    

    function jinit_SoftwareInformation_3(name, version, shortName) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SoftwareInformation();
        this.name = name;
        this.version = version;
        this.shortName = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(shortName).append_1(::KotlinUtil.getShortName_0()), "toString_0");
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getVersion_0() {
        return this.version;
    }
    

    function toShortString_0() {
        return this.shortName;
    }
    

    function toString_0() {
        local NAME = "Name: ";
        local VERSION = "Version: ";
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(NAME);
        stringBuffer.append_1(this.getName_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(VERSION);
        stringBuffer.append_1(this.getVersion_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


