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
// package org.allbinary.data.tree.dom

::FileTableMapping <- class(::JObject) {
    static jclassname = "FileTableMapping";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " TableMappingInterface ";
    file = null;

    function initFields_FileTableMapping() {
        ;
    }
    

    function jinit_FileTableMapping_1(file) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileTableMapping();
        this.file = file;
        return this;
    }
    

    function getKey_0() {
        return this.file.getPath_0();
    }
    

    function toVector_0() {
        local filePropertyVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        filePropertyVector.add_1(this.file.getAbsolutePath_0());
        filePropertyVector.add_1(this.file.getCanonicalPath_0());
        filePropertyVector.add_1(::jcall(this.file, "getName_0"));
        filePropertyVector.add_1(this.file.getParent_0());
        filePropertyVector.add_1(this.file.getPath_0());
        return filePropertyVector;
    }
    

    function toHashMap_0() {
        local filePropertyHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local pathData = ::AbPathData.getInstance_0();
        local pathUtil = ::PathUtil.getInstance_0();
        local rootFileName = pathData.getNameFromPath_1(pathUtil.getWithoutExtension_1(this.file.getPath_0()));
        local fileData = ::FileData.getInstance_0();
        filePropertyHashMap.put_2(fileData.ROOT_NAME, rootFileName);
        filePropertyHashMap.put_2(fileData.ISFILE, ::jcall(::Boolean.valueOf_1(this.file.isFile_0()), "toString_0"));
        filePropertyHashMap.put_2(fileData.ISDIRECTORY, ::jcall(::Boolean.valueOf_1(this.file.isDirectory_0()), "toString_0"));
        filePropertyHashMap.put_2(fileData.ISHIDDEN, ::jcall(::Boolean.valueOf_1(this.file.isHidden_0()), "toString_0"));
        filePropertyHashMap.put_2(fileData.ISABSOLUTE, ::jcall(::Boolean.valueOf_1(this.file.isAbsolute_0()), "toString_0"));
        filePropertyHashMap.put_2(fileData.ABSOLUTE_PATH, this.file.getAbsolutePath_0());
        filePropertyHashMap.put_2(fileData.CANONICAL_PATH, this.file.getCanonicalPath_0());
        filePropertyHashMap.put_2(fileData.NAME, ::jcall(this.file, "getName_0"));
        filePropertyHashMap.put_2(fileData.PARENT, this.file.getParent_0());
        filePropertyHashMap.put_2(fileData.PATH, this.file.getPath_0());
        return filePropertyHashMap;
    }
}


