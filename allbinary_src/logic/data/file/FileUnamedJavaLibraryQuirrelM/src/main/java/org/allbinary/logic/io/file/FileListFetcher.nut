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
// package org.allbinary.logic.io.file

::FileListFetcher <- class(::JObject) {
    static jclassname = "FileListFetcher";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";
    static jclinitstate = [0, "FileListFetcher"];
    subDirectory = null;

    function initFields_FileListFetcher() {
        this.subDirectory = ::SubDirectory.getInstance_0();
    }

    function jinit_FileListFetcher_0() {
        if (::FileListFetcher.jclinitstate[0] != 3) ::jclinit(::FileListFetcher);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileListFetcher();
        return this;
    }
    function staticGet_instance() {
        if (::FileListFetcher.jclinitstate[0] != 3) {
            ::jclinit(::FileListFetcher);
            if (!("FileListFetcher.instance" in ::jstatic)) {
                ::jstatic["FileListFetcher.instance"] <- null;
                ::jstatic["FileListFetcher.instance"] <- ::FileListFetcher().jinit_FileListFetcher_0();
            }
        }
        return ::jstatic["FileListFetcher.instance"];
    }
    function staticSet_instance(value) {
        if (::FileListFetcher.jclinitstate[0] != 3) ::jclinit(::FileListFetcher);
        ::jstatic["FileListFetcher.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileListFetcher, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FileListFetcher.staticGet_instance();
    }
    

    function getFiles_1(path) {
        try {
            local files = this.subDirectory.search_1(::AbFile.createAbFile_1(path));
            return files;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            e.printStackTrace_0();
            ::System.staticGet_out().println_1(((("Error: " + ::jstr(e)) + "\nMsg: ") + e.getMessage_0()));
            } else {
                throw jcaught0;
            }
        }
        return null;
    }
    

    // jquirrel overload: String []
    function getFiles_2_jo1(path, includeExtensions) {
        try {
            local includeExtensionBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local size = includeExtensions.len();
            for (local index = 0; (index < size); index++) {
                includeExtensionBasicArrayList.add_1(includeExtensions[index]);
            }
            local visitorFileFilter = ::VisitorFileFilter().jinit_VisitorFileFilter_1(::DirectoryOrIncludeFileExtensionBooleanFileVisitor().jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(includeExtensionBasicArrayList));
            local files = this.subDirectory.search_2(visitorFileFilter, ::AbFile.createAbFile_1(path));
            return files;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            e.printStackTrace_0();
            ::System.staticGet_out().println_1(((("Error: " + ::jstr(e)) + "\nMsg: ") + e.getMessage_0()));
            } else {
                throw jcaught1;
            }
        }
        return null;
    }
    

    // jquirrel overload: String String
    function getFiles_2_jo2(path, includeExtension) {
        try {
            local includeExtensionBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            includeExtensionBasicArrayList.add_1(includeExtension);
            local visitorFileFilter = ::VisitorFileFilter().jinit_VisitorFileFilter_1(::DirectoryOrIncludeFileExtensionBooleanFileVisitor().jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(includeExtensionBasicArrayList));
            local files = this.subDirectory.search_2(visitorFileFilter, ::AbFile.createAbFile_1(path));
            return files;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            e.printStackTrace_0();
            ::System.staticGet_out().println_1(((("Error: " + ::jstr(e)) + "\nMsg: ") + e.getMessage_0()));
            } else {
                throw jcaught2;
            }
        }
        return null;
    }

    // Quirrel: Java overloads of getFiles_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getFiles_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "String []")) return this.getFiles_2_jo1(jarg0, jarg1);
        return this.getFiles_2_jo2(jarg0, jarg1);
    }
    

    function getFiles_3(path, pathIncludes, includeExtension) {
        try {
            local includeExtensionBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            includeExtensionBasicArrayList.add_1(includeExtension);
            local visitorFileFilter = ::VisitorFileFilter().jinit_VisitorFileFilter_1(::DirectoryOrIncludeFileExtensionBooleanFileVisitor().jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2(includeExtensionBasicArrayList, pathIncludes));
            local files = this.subDirectory.search_2(visitorFileFilter, ::AbFile.createAbFile_1(path));
            return files;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            e.printStackTrace_0();
            ::System.staticGet_out().println_1(((("Error: " + ::jstr(e)) + "\nMsg: ") + e.getMessage_0()));
            } else {
                throw jcaught3;
            }
        }
        return null;
    }
    

    // jquirrel overload: String []
    function getTrackedFiles_2_jo1(path, includeExtensions) {
        try {
            local includeExtensionBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local size = includeExtensions.len();
            for (local index = 0; (index < size); index++) {
                includeExtensionBasicArrayList.add_1(includeExtensions[index]);
            }
            local visitorFileFilter = ::VisitorFileFilter().jinit_VisitorFileFilter_1(::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor().jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(includeExtensionBasicArrayList));
            local files = this.subDirectory.search_2(visitorFileFilter, ::AbFile.createAbFile_1(path));
            return files;
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            e.printStackTrace_0();
            ::System.staticGet_out().println_1(((("Error: " + ::jstr(e)) + "\nMsg: ") + e.getMessage_0()));
            } else {
                throw jcaught4;
            }
        }
        return null;
    }
    

    // jquirrel overload: String String
    function getTrackedFiles_2_jo2(path, includeExtension) {
        try {
            local includeExtensionBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            includeExtensionBasicArrayList.add_1(includeExtension);
            local visitorFileFilter = ::VisitorFileFilter().jinit_VisitorFileFilter_1(::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor().jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(includeExtensionBasicArrayList));
            local files = this.subDirectory.search_2(visitorFileFilter, ::AbFile.createAbFile_1(path));
            return files;
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            e.printStackTrace_0();
            ::System.staticGet_out().println_1(((("Error: " + ::jstr(e)) + "\nMsg: ") + e.getMessage_0()));
            } else {
                throw jcaught5;
            }
        }
        return null;
    }

    // Quirrel: Java overloads of getTrackedFiles_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getTrackedFiles_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "String []")) return this.getTrackedFiles_2_jo1(jarg0, jarg1);
        return this.getTrackedFiles_2_jo2(jarg0, jarg1);
    }
    

    function getDirectories_1(path) {
        try {
            local visitorFileFilter = ::VisitorFileFilter().jinit_VisitorFileFilter_1(::DirectoryBooleanFileVisitor().jinit_DirectoryBooleanFileVisitor_0());
            local files = this.subDirectory.search_2(visitorFileFilter, ::AbFile.createAbFile_1(path));
            return files;
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            e.printStackTrace_0();
            ::System.staticGet_out().println_1(((("Error: " + ::jstr(e)) + "\nMsg: ") + e.getMessage_0()));
            } else {
                throw jcaught6;
            }
        }
        return null;
    }
}


