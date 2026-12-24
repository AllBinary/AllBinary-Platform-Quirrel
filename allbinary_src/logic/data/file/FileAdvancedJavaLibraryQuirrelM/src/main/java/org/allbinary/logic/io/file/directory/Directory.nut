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

::Directory <- class(::JObject) {
    static jclassname = "Directory";
    static jpackage = "org.allbinary.logic.io.file.directory";
    static jinterfaces = " ";
    static jclinitstate = [0, "Directory"];

    function initFields_Directory() {
    }
    function staticGet_instance() {
        if (::Directory.jclinitstate[0] != 3) {
            ::jclinit(::Directory);
            if (!("Directory.instance" in ::jstatic)) {
                ::jstatic["Directory.instance"] <- null;
                ::jstatic["Directory.instance"] <- ::Directory().jinit_Directory_0();
            }
        }
        return ::jstatic["Directory.instance"];
    }
    function staticSet_instance(value) {
        if (::Directory.jclinitstate[0] != 3) ::jclinit(::Directory);
        ::jstatic["Directory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Directory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::Directory.staticGet_instance();
    }
    

    function jinit_Directory_0() {
        if (::Directory.jclinitstate[0] != 3) ::jclinit(::Directory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Directory();
        return this;
    }
    

    // jquirrel overload: AbPath
    function create_1_jo1(directoryAbPath) {
        return this.create_1(directoryAbPath.toFileSystemString_0());
    }
    

    // jquirrel overload: AbPath
    function remove_1_jo1(existingDirectoryAbPath) {
        this.remove_1(existingDirectoryAbPath.toFileSystemString_0());
    }
    

    // jquirrel overload: String
    function create_1_jo2(directory) {
        try {
            local directoryFile = ::FileFactory.getInstance_0().getInstance_1(directory);
            if (!directoryFile.isDirectory_0()) {
                ::PreLogUtil.put_3(("Creating Directories: " + directory), this, "create");
                if (!directoryFile.mkdirs_0()) {
                    return false;
                }
            }
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.putOE_4(("Error Creating Directories: " + directory), this, "create", e);
            return false;
            } else {
                throw jcaught0;
            }
        }
    }

    // Quirrel: Java overloads of create_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function create_1(jarg0) {
        if (::jquirreloverload([jarg0], "AbPath")) return this.create_1_jo1(jarg0);
        return this.create_1_jo2(jarg0);
    }
    

    // jquirrel overload: String
    function remove_1_jo2(existingDirectory) {
        local existingDirectoryFile = ::FileFactory.getInstance_0().getInstance_1(existingDirectory);
        if (existingDirectoryFile.isDirectory_0()) {
            if ((existingDirectoryFile.list_0().len() > 0)) {
                throw ::Exception().jinit_Exception_1((("Did not remove category: " + existingDirectory) + " because files exist"));
            } else if (existingDirectoryFile.delete_0()) {
                ::PreLogUtil.put_3(("Successfully Removed: " + existingDirectory), "Directory", "remove");
            }
        } else {
            throw ::Exception().jinit_Exception_1(("Category Directory Is Missing:" + existingDirectory));
        }
    }

    // Quirrel: Java overloads of remove_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function remove_1(jarg0) {
        if (::jquirreloverload([jarg0], "AbPath")) return this.remove_1_jo1(jarg0);
        return this.remove_1_jo2(jarg0);
    }
    

    // jquirrel overload: FileFilter AbFile
    function search_2_jo1(fileFilter, file) {
        return this.search_3(fileFilter, file, false);
    }
    

    // jquirrel overload: FileFilter AbFile boolean
    function search_3_jo1(fileFilter, file, isRecursiveSearch) {
        local fileList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local recursiveFileList = null;
        if (file.isDirectory_0()) {
            local fileArray = file.listFilesFileFilter_1(fileFilter);
            if ((fileArray == null)) {
                return fileList;
            }
            local files = ::FileWrapperUtil.wrapFiles_1(fileArray);
            if ((files == null)) {
                return fileList;
            }
            local size = files.len();
            for (local index = 0; (index < size); index++) {
                fileList.add_1(files[index]);
                if (isRecursiveSearch) {
                    recursiveFileList = this.search_3(fileFilter, files[index], isRecursiveSearch);
                    fileList.addAllList_1(recursiveFileList);
                }
            }
        }
        return fileList;
    }
    

    function search_1(file) {
        return this.search_2(file, false);
    }
    

    // jquirrel overload: AbFile boolean
    function search_2_jo2(file, isRecursiveSearch) {
        local fileList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local recursiveFileList = null;
        if (file.isDirectory_0()) {
            local fileArray = file.listFiles_0();
            if ((fileArray == null)) {
                return fileList;
            }
            local files = ::FileWrapperUtil.wrapFiles_1(fileArray);
            if ((files == null)) {
                return fileList;
            }
            for (local index = 0; (index < files.len()); index++) {
                fileList.add_1(files[index]);
                if (isRecursiveSearch) {
                    recursiveFileList = this.search_2(files[index], isRecursiveSearch);
                    fileList.addAllList_1(recursiveFileList);
                }
            }
        }
        return fileList;
    }

    // Quirrel: Java overloads of search_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function search_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "FileFilter AbFile")) return this.search_2_jo1(jarg0, jarg1);
        if (::jquirreloverload([jarg0, jarg1], "AbFile boolean")) return this.search_2_jo2(jarg0, jarg1);
        if (::jquirreloverload([jarg0, jarg1], "String AbFile")) return this.search_2_jo1(jarg0, jarg1);
        return this.search_2_jo1(jarg0, jarg1);
    }
    

    // jquirrel overload: String AbFile
    // Quirrel: search_2 (searchValue, file) left out: Java overloads with the same arity and the same body as the search_2 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: String AbFile boolean
    function search_3_jo2(searchValue, file, isRecursiveSearch) {
        local fileList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local recursiveFileList = null;
        if (file.isDirectory_0()) {
            local fileArray = file.listFiles_0();
            if ((fileArray == null)) {
                return fileList;
            }
            local files = ::FileWrapperUtil.wrapFiles_1(fileArray);
            if ((files == null)) {
                return fileList;
            }
            for (local index = 0; (index < files.len()); index++) {
                if ((::jcall(files[index].getPath_0(), "indexOf_1", searchValue) >= 0)) {
                    fileList.add_1(files[index]);
                }
                if (isRecursiveSearch) {
                    recursiveFileList = this.search_3(searchValue, files[index], isRecursiveSearch);
                    fileList.addAllList_1(recursiveFileList);
                }
            }
        }
        return fileList;
    }
    

    // jquirrel overload: int AbFile
    // Quirrel: search_2 (level, file) left out: Java overloads with the same arity and the same body as the search_2 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: int AbFile boolean
    function search_3_jo3(level, file, isRecursiveSearch) {
        local fileList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local recursiveFileList = null;
        if (file.isDirectory_0()) {
            local fileArray = file.listFiles_0();
            if ((fileArray == null)) {
                return fileList;
            }
            local files = ::FileWrapperUtil.wrapFiles_1(fileArray);
            if ((files == null)) {
                return fileList;
            }
            for (local index = 0; (index < files.len()); index++) {
                fileList.add_1(files[index]);
                if ((level <= 0)) {
                    return fileList;
                }
                recursiveFileList = this.search_3(::jint(level - 1), files[index], isRecursiveSearch);
                fileList.addAllList_1(recursiveFileList);
            }
        }
        return fileList;
    }

    // Quirrel: Java overloads of search_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function search_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "FileFilter AbFile boolean")) return this.search_3_jo1(jarg0, jarg1, jarg2);
        if (::jquirreloverload([jarg0, jarg1, jarg2], "String AbFile boolean")) return this.search_3_jo2(jarg0, jarg1, jarg2);
        return this.search_3_jo3(jarg0, jarg1, jarg2);
    }
}


