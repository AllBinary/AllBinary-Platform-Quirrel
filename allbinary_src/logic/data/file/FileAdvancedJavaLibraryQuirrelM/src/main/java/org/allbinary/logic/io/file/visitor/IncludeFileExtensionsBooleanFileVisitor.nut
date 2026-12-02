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
// package org.allbinary.logic.io.file.visitor

::IncludeFileExtensionsBooleanFileVisitor <- class(::BooleanFileVisitor) {
    static jclassname = "IncludeFileExtensionsBooleanFileVisitor";
    static jpackage = "org.allbinary.logic.io.file.visitor";
    static jinterfaces = " ";

    function initFields_IncludeFileExtensionsBooleanFileVisitor() {
    }
    

    function jinit_IncludeFileExtensionsBooleanFileVisitor_1(filterStringBasicArrayList) {
        ::BooleanFileVisitor.jinit_BooleanFileVisitor_1.call(this, filterStringBasicArrayList);
        this.initFields_IncludeFileExtensionsBooleanFileVisitor();
        return this;
    }
    

    function visit_1(file) {
        if ((this.getFilterStringBasicArrayList_0().size_0() == 0)) {
            return false;
        }
        return ::BooleanFileVisitor.visit_1.call(this, file);
    }
    

    function visit_2(file, fileNameString) {
        local fileNameAndExtension = file.getPath_0();
        if ((::jcall(fileNameAndExtension, "length_0") > ::jcall(fileNameString, "length_0"))) {
            local startIndex = ::jint(::jcall(fileNameAndExtension, "length_0") - ::jcall(fileNameString, "length_0"));
            local fileName = ::jcall(fileNameAndExtension, "substring_1", startIndex);
            if ((::jcall(fileName, "compareTo_1", fileNameString) == 0)) {
                return true;
            }
        }
        return false;
    }
}


