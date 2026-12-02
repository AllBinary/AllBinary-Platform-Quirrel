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

::DirectoryOrIncludeFileExtensionBooleanFileVisitor <- class(::IncludeFileExtensionsBooleanFileVisitor) {
    static jclassname = "DirectoryOrIncludeFileExtensionBooleanFileVisitor";
    static jpackage = "org.allbinary.logic.io.file.directory";
    static jinterfaces = " ";
    includesString = null;

    function initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor() {
        ;
    }
    

    function jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(filterStringBasicArrayList) {
        ::IncludeFileExtensionsBooleanFileVisitor.jinit_IncludeFileExtensionsBooleanFileVisitor_1.call(this, filterStringBasicArrayList);
        this.initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor();
        this.includesString = null;
        return this;
    }
    

    function jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2(filterStringBasicArrayList, includesString) {
        ::IncludeFileExtensionsBooleanFileVisitor.jinit_IncludeFileExtensionsBooleanFileVisitor_1.call(this, filterStringBasicArrayList);
        this.initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor();
        this.includesString = includesString;
        return this;
    }
    

    function visit_1(file) {
        if (file.isDirectory_0()) {
            return true;
        }
        if (((this.includesString == null) || (::jcall(file.getAbsolutePath_0(), "indexOf_1", this.includesString) >= 0))) {
            return ::IncludeFileExtensionsBooleanFileVisitor.visit_1.call(this, file);
        } else {
            return false;
        }
    }
}


