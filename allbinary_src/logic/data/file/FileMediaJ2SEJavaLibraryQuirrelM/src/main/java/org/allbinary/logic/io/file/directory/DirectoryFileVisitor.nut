/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.logic.io.file.directory

::DirectoryFileVisitor <- class(::JObject) {
    static jclassname = "DirectoryFileVisitor";
    static jpackage = "org.allbinary.logic.io.file.directory";
    static jinterfaces = " VisitorInterface FileFilter ";

    function initFields_DirectoryFileVisitor() {
    }
    

    function jinit_DirectoryFileVisitor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DirectoryFileVisitor();
        return this;
    }
    

    function accept_1(arg0) {
        return ::jcall((this.visit_1(arg0)), "booleanValue_0");
    }
    

    function visit_1(anyType) {
        local file = anyType;
        local index = 1;
        local aFile = file.getParentFile_0();
        while (true) {
            let jloopTestN66957 = (((function() { local jassign = aFile.getParentFile_0(); aFile = jassign; return jassign; }).call(this)) != null);
            if (!jloopTestN66957) break;
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        if ((file.isDirectory_0() && (index < 5))) {
            return true;
        }
        return false;
    }
}


