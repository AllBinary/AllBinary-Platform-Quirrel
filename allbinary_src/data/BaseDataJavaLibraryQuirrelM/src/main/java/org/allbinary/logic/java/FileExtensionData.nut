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
// package org.allbinary.logic.java

::FileExtensionData <- class(::JObject) {
    static jclassname = "FileExtensionData";
    static jpackage = "org.allbinary.logic.java";
    static jinterfaces = " ";
    static jclinitstate = [0, "FileExtensionData"];
    DOT_JAVA_SOURCE = null;
    JAVA_SOURCE = null;

    function initFields_FileExtensionData() {
        this.DOT_JAVA_SOURCE = ".java";
        this.JAVA_SOURCE = "java";
    }
    function staticGet_instance() {
        if (::FileExtensionData.jclinitstate[0] != 3) {
            ::jclinit(::FileExtensionData);
            if (!("FileExtensionData.instance" in ::jstatic)) {
                ::jstatic["FileExtensionData.instance"] <- null;
                ::jstatic["FileExtensionData.instance"] <- ::FileExtensionData().jinit_FileExtensionData_0();
            }
        }
        return ::jstatic["FileExtensionData.instance"];
    }
    function staticSet_instance(value) {
        if (::FileExtensionData.jclinitstate[0] != 3) ::jclinit(::FileExtensionData);
        ::jstatic["FileExtensionData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileExtensionData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FileExtensionData.staticGet_instance();
    }
    

    function jinit_FileExtensionData_0() {
        if (::FileExtensionData.jclinitstate[0] != 3) ::jclinit(::FileExtensionData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileExtensionData();
        return this;
    }
}


