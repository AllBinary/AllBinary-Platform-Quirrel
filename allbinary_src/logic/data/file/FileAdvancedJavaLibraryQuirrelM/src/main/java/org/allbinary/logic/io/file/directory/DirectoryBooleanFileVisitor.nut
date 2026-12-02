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
// package org.allbinary.logic.io.file.directory

::DirectoryBooleanFileVisitor <- class(::JObject) {
    static jclassname = "DirectoryBooleanFileVisitor";
    static jpackage = "org.allbinary.logic.io.file.directory";
    static jinterfaces = " VisitorInterface ";

    function initFields_DirectoryBooleanFileVisitor() {
    }
    

    function jinit_DirectoryBooleanFileVisitor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DirectoryBooleanFileVisitor();
        return this;
    }
    

    // jquirrel overload: Any
    function visit_1_jo1(anyType) {
        return this.visit_1(anyType);
    }
    

    // jquirrel overload: AbFile
    function visit_1_jo2(file) {
        if (file.isDirectory_0()) {
            return true;
        }
        return false;
    }

    // Quirrel: Java overloads of visit_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function visit_1(jarg0) {
        if (::jquirreloverload([jarg0], "Any")) return this.visit_1_jo1(jarg0);
        return this.visit_1_jo2(jarg0);
    }
}


