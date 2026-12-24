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

::SubDirectory <- class(::JObject) {
    static jclassname = "SubDirectory";
    static jpackage = "org.allbinary.logic.io.file.directory";
    static jinterfaces = " ";
    static jclinitstate = [0, "SubDirectory"];
    directory = null;

    function initFields_SubDirectory() {
        this.directory = ::Directory.getInstance_0();
    }
    function staticGet_instance() {
        if (::SubDirectory.jclinitstate[0] != 3) {
            ::jclinit(::SubDirectory);
            if (!("SubDirectory.instance" in ::jstatic)) {
                ::jstatic["SubDirectory.instance"] <- null;
                ::jstatic["SubDirectory.instance"] <- ::SubDirectory().jinit_SubDirectory_0();
            }
        }
        return ::jstatic["SubDirectory.instance"];
    }
    function staticSet_instance(value) {
        if (::SubDirectory.jclinitstate[0] != 3) ::jclinit(::SubDirectory);
        ::jstatic["SubDirectory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SubDirectory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SubDirectory.staticGet_instance();
    }
    

    function jinit_SubDirectory_0() {
        if (::SubDirectory.jclinitstate[0] != 3) ::jclinit(::SubDirectory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SubDirectory();
        return this;
    }
    

    // jquirrel overload: FileFilter AbFile
    function search_2(fileFilter, file) {
        return this.directory.search_3(fileFilter, file, true);
    }
    

    function search_1(file) {
        return this.directory.search_2(file, true);
    }
    

    // jquirrel overload: String AbFile
    // Quirrel: search_2 (searchValue, file) left out: Java overloads with the same arity and the same body as the search_2 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: int AbFile
    // Quirrel: search_2 (level, file) left out: Java overloads with the same arity and the same body as the search_2 above (Quirrel rejects a duplicate class member)
    

    function toString_1(files) {
        if (::SubDirectory.jclinitstate[0] != 3) ::jclinit(::SubDirectory);
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local NEW_LINE = ::CommonSeps.getInstance_0().NEW_LINE;
        local size = files.size_0();
        for (local index = 0; (index < size); index++) {
            local file = files.get_1(index);
            stringBuffer.append_1(file.getPath_0());
            stringBuffer.append_1(NEW_LINE);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


