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
// package org.allbinary.logic.io.file.filter

::VisitorFileFilter <- class(::JObject) {
    static jclassname = "VisitorFileFilter";
    static jpackage = "org.allbinary.logic.io.file.filter";
    static jinterfaces = " FileFilter ";
    booleanVisitorInterface = null;

    function initFields_VisitorFileFilter() {
        ;
    }
    

    function jinit_VisitorFileFilter_1(booleanVisitorInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VisitorFileFilter();
        this.booleanVisitorInterface = booleanVisitorInterface;
        return this;
    }
    

    // jquirrel overload: File
    function accept_1_jo1(file) {
        local abFile = ::FileWrapperUtil.wrapFile_1(file);
        local isFileAcceptable = ::jcall((this.booleanVisitorInterface.visit_1(abFile)), "booleanValue_0");
        return (isFileAcceptable || file.isDirectory_0());
    }
    

    // jquirrel overload: AbFile
    function accept_1_jo2(file) {
        local isFileAcceptable = ::jcall((this.booleanVisitorInterface.visit_1(file)), "booleanValue_0");
        return (isFileAcceptable || file.isDirectory_0());
    }

    // Quirrel: Java overloads of accept_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function accept_1(jarg0) {
        if (::jquirreloverload([jarg0], "File")) return this.accept_1_jo1(jarg0);
        return this.accept_1_jo2(jarg0);
    }
}


