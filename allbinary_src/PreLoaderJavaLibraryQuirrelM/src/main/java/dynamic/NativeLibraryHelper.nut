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
// package dynamic

::NativeLibraryHelper <- class(::JObject) {
    static jclassname = "NativeLibraryHelper";
    static jpackage = "dynamic";
    static jinterfaces = " ";
    library = null;

    function initFields_NativeLibraryHelper() {
        ;
    }
    

    function jinit_NativeLibraryHelper_1(library) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NativeLibraryHelper();
        this.library = library;
        return this;
    }
    

    function load_0() {
        ::System.loadLibrary_1(this.library);
    }
}


