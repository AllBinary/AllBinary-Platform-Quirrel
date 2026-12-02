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

::NativeLibraryClassLoader <- class(::ClassLoader) {
    static jclassname = "NativeLibraryClassLoader";
    static jpackage = "org.allbinary.logic.system.loader";
    static jinterfaces = " ";
    message = null;

    function initFields_NativeLibraryClassLoader() {
        this.message = "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries";
    }
    

    function jinit_NativeLibraryClassLoader_1(parent) {
        ::ClassLoader.jinit_ClassLoader_1.call(this, parent);
        this.initFields_NativeLibraryClassLoader();
        return this;
    }
}


