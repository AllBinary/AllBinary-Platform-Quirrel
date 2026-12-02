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

::BasicFileFilterUtil <- class(::JObject) {
    static jclassname = "BasicFileFilterUtil";
    static jpackage = "org.allbinary.logic.io.file.filter";
    static jinterfaces = " ";

    function initFields_BasicFileFilterUtil() {
    }
    

    function jinit_BasicFileFilterUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicFileFilterUtil();
        return this;
    }
    

    function getInstance_1(extension) {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        vector.add_1(extension);
        local includeFileExtensionsBooleanFileVisitor = ::IncludeFileExtensionsBooleanFileVisitor().jinit_IncludeFileExtensionsBooleanFileVisitor_1(vector);
        return ::VisitorFileFilter().jinit_VisitorFileFilter_1(includeFileExtensionsBooleanFileVisitor);
    }
}


