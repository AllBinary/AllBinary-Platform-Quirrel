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

::FileUploadData <- class(::JObject) {
    static jclassname = "FileUploadData";
    static jpackage = "org.allbinary.logic.communication.http.file.upload";
    static jinterfaces = " ";
    static jclinitstate = [0, "FileUploadData"];
    FILE = null;
    UPLOAD_TO_FILE_PATH = null;
    FILE_DATA = null;

    function initFields_FileUploadData() {
        this.FILE = "download_file_permissions.xml";
        this.UPLOAD_TO_FILE_PATH = "FILE_UPLOAD_UPLOAD_TO_FILE_PATH";
        this.FILE_DATA = "FILE_UPLOAD_FILE_DATA";
    }

    function jinit_FileUploadData_0() {
        if (::FileUploadData.jclinitstate[0] != 3) ::jclinit(::FileUploadData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileUploadData();
        return this;
    }
    function staticGet_instance() {
        if (::FileUploadData.jclinitstate[0] != 3) {
            ::jclinit(::FileUploadData);
            if (!("FileUploadData.instance" in ::jstatic)) {
                ::jstatic["FileUploadData.instance"] <- null;
                ::jstatic["FileUploadData.instance"] <- ::FileUploadData().jinit_FileUploadData_0();
            }
        }
        return ::jstatic["FileUploadData.instance"];
    }
    function staticSet_instance(value) {
        if (::FileUploadData.jclinitstate[0] != 3) ::jclinit(::FileUploadData);
        ::jstatic["FileUploadData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileUploadData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FileUploadData.staticGet_instance();
    }
}


