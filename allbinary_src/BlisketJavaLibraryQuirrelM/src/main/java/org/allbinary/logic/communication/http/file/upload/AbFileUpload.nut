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
// package org.allbinary.logic.communication.http.file.upload

::AbFileUpload <- class(::FileUpload) {
    static jclassname = "AbFileUpload";
    static jpackage = "org.allbinary.logic.communication.http.file.upload";
    static jinterfaces = " ";

    function initFields_AbFileUpload() {
    }
    

    function jinit_AbFileUpload_1(fileItemFactory) {
        ::FileUpload.jinit_FileUpload_1.call(this, fileItemFactory);
        this.initFields_AbFileUpload();
        return this;
    }
    

    function getItemIterator_1(request) {
        return ::FileUpload.getItemIterator_1.call(this, ::ServletRequestContext().jinit_ServletRequestContext_1(request));
    }
}


