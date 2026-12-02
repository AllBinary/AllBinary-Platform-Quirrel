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
// package org.allbinary.logic.system.loader

::NativeLibraryHelperWrapper <- class(::JObject) {
    static jclassname = "NativeLibraryHelperWrapper";
    static jpackage = "org.allbinary.logic.system.loader";
    static jinterfaces = " ";
    libraryName = null;
    loader = null;
    anyType = null;

    function initFields_NativeLibraryHelperWrapper() {
        this.libraryName = null;
        this.loader = null;
        this.anyType = null;
    }
    

    function jinit_NativeLibraryHelperWrapper_1(libraryName) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NativeLibraryHelperWrapper();
        this.setLibraryName_1(libraryName);
        return this;
    }
    

    function load_0() {
        local params = ::jnewarray(1, null);
        params[0] = this.getLibraryName_0();
        local classes = ::jnewarray(1, null);
        classes[0] = ::jgetclass(this.getLibraryName_0());
        this.loader = ::NativeLibraryClassLoader().jinit_NativeLibraryClassLoader_1(::jgetclass(this).getClassLoader_0());
        local myClass = this.loader.loadClass_1("dynamic.NativeLibraryHelper");
        local constructor_ = myClass.getConstructor_1(classes);
        this.anyType = constructor_.newInstance_1(params);
        local commonStrings = ::CommonStrings.getInstance_0();
        local method = ::jgetclass(this.anyType).getMethod_2(commonStrings.LOAD, null);
        method.invoke_2(this.anyType, null);
    }
    

    function unload_0() {
        this.anyType = null;
        this.loader = null;
        ::System.gc_0();
        ::System.gc_0();
    }
    

    function toString_0() {
        return ("Library: " + ::jstr(this.getLibraryName_0()));
    }
    

    function getLibraryName_0() {
        return this.libraryName;
    }
    

    function setLibraryName_1(libraryName) {
        this.libraryName = libraryName;
    }
}


