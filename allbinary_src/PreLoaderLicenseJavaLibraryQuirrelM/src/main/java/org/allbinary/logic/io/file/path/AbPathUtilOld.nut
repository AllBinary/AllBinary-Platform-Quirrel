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
// package org.allbinary.logic.io.file.path

//Used to correct user input for paths
::AbPathUtilOld <- class(::JObject) {
    static jclassname = "AbPathUtilOld";
    static jpackage = "org.allbinary.logic.io.file.path";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbPathUtilOld"];
    logUtil = null;
    abPathData = null;
    filePathData = null;

    function initFields_AbPathUtilOld() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.abPathData = ::AbPathData.getInstance_0();
        this.filePathData = ::FilePathData.getInstance_0();
    }
    function staticGet_instance() {
        if (::AbPathUtilOld.jclinitstate[0] != 3) {
            ::jclinit(::AbPathUtilOld);
            if (!("AbPathUtilOld.instance" in ::jstatic)) {
                ::jstatic["AbPathUtilOld.instance"] <- null;
                ::jstatic["AbPathUtilOld.instance"] <- ::AbPathUtilOld().jinit_AbPathUtilOld_0();
            }
        }
        return ::jstatic["AbPathUtilOld.instance"];
    }
    function staticSet_instance(value) {
        if (::AbPathUtilOld.jclinitstate[0] != 3) ::jclinit(::AbPathUtilOld);
        ::jstatic["AbPathUtilOld.instance"] <- value;
        return value;
    };
    function staticGet_MIN() {
        if (!("AbPathUtilOld.MIN" in ::jstatic)) ::jstatic["AbPathUtilOld.MIN"] <- 4;
        return ::jstatic["AbPathUtilOld.MIN"];
    }
    function staticSet_MIN(value) {
        if (::AbPathUtilOld.jclinitstate[0] != 3) ::jclinit(::AbPathUtilOld);
        ::jstatic["AbPathUtilOld.MIN"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbPathUtilOld, ["instance", "MIN"]);
    }
    

    function getInstance_0() {
        return ::AbPathUtilOld.staticGet_instance();
    }
    

    function jinit_AbPathUtilOld_0() {
        if (::AbPathUtilOld.jclinitstate[0] != 3) ::jclinit(::AbPathUtilOld);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbPathUtilOld();
        return this;
    }
    

    // jquirrel overload: AbFilePath
    function getExtension_1_jo1(abFilePath) {
        return this.getExtension_1(::jcall(abFilePath, "toString_0"));
    }
    

    // jquirrel overload: AbPath
    // Quirrel: getExtension_1 (abPath) left out: Java overloads with the same arity and the same body as the getExtension_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: String
    function getExtension_1_jo2(filePath) {
        if ((::jcall(filePath, "length_0") < ::AbPathUtilOld.staticGet_MIN())) {
            throw ::Exception().jinit_Exception_1("Could not be a file path since its less that 4 characters");
        }
        local beginIndex = ::jint(::jcall(filePath, "length_0") - ::AbPathUtilOld.staticGet_MIN());
        local extension = ::jcall(filePath, "substring_1", ::jint(beginIndex + 1));
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("FileExtension: " + extension), this, "getExtension()");
        }
        return extension;
    }

    // Quirrel: Java overloads of getExtension_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getExtension_1(jarg0) {
        if (::jquirreloverload([jarg0], "AbFilePath")) return this.getExtension_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "AbPath")) return this.getExtension_1_jo1(jarg0);
        return this.getExtension_1_jo2(jarg0);
    }
    

    // jquirrel overload: AbFilePath
    function getWithoutExtension_1_jo1(abFilePath) {
        return this.getWithoutExtension_1(::jcall(abFilePath, "toString_0"));
    }
    

    // jquirrel overload: AbPath
    // Quirrel: getWithoutExtension_1 (abPath) left out: Java overloads with the same arity and the same body as the getWithoutExtension_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: String
    function getWithoutExtension_1_jo2(filePath) {
        if ((::jcall(filePath, "length_0") < ::AbPathUtilOld.staticGet_MIN())) {
            throw ::Exception().jinit_Exception_1("Could not be a file path since its less that 4 characters");
        }
        local endIndex = ::jint(::jcall(filePath, "length_0") - ::AbPathUtilOld.staticGet_MIN());
        local pathWithoutExtension = ::jcall(filePath, "substring_2", 0, endIndex);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("FileWithoutExtension: " + pathWithoutExtension), this, "getWithoutExtension()");
        }
        return pathWithoutExtension;
    }

    // Quirrel: Java overloads of getWithoutExtension_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getWithoutExtension_1(jarg0) {
        if (::jquirreloverload([jarg0], "AbFilePath")) return this.getWithoutExtension_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "AbPath")) return this.getWithoutExtension_1_jo1(jarg0);
        return this.getWithoutExtension_1_jo2(jarg0);
    }
    

    function isValid_1(path) {
        if (this.isValidStart_1(path)) {
            if (this.isValidEnd_1(path)) {
                return true;
            }
        }
        return false;
    }
    

    function isValidStart_1(path) {
        if ((::jcall(path, "charAt_1", 0) == this.abPathData.SEPARATORCHAR)) {
            return true;
        } else {
            return false;
        }
    }
    

    function isValidEnd_1(path) {
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", path)) {
            return false;
        }
        if ((::jcall(path, "charAt_1", ::jint(::jcall(path, "length_0") - 1)) == this.abPathData.SEPARATORCHAR)) {
            return true;
        } else {
            return false;
        }
    }
    

    function adjustStart_1(path) {
        if (!this.isValidStart_1(path)) {
            path = (this.abPathData.SEPARATOR + path);
        }
        return path;
    }
    

    function adjustEnd_1(path) {
        if (!this.isValidEnd_1(path)) {
            path = (path + this.abPathData.SEPARATOR);
        }
        return path;
    }
    

    function adjust_1(path) {
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", path)) {
            return this.abPathData.SEPARATOR;
        }
        if ((::jcall(path, "indexOf_1", "\\") >= 0)) {
            path = ::jcall(path, "replace_2", '\\', this.abPathData.SEPARATORCHAR);
        }
        return path;
    }
    

    function getNameFromPath_1(categoryPath) {
        local endIndex = ::jcall(categoryPath, "lastIndexOf_1", this.abPathData.SEPARATOR);
        if ((endIndex < 0)) {
            endIndex = ::jcall(categoryPath, "lastIndexOf_1", this.filePathData.SEPARATORCHAR);
        }
        if ((endIndex < 0)) {
            return categoryPath;
        }
        if ((::jcall(categoryPath, "length_0") == ::jint(endIndex + 1))) {
            local categoryName = ::jcall(categoryPath, "substring_2", 0, endIndex);
            return this.getNameFromPath_1(categoryName);
        } else {
            local categoryName = ::jcall(categoryPath, "substring_1", ::jint(endIndex + 1));
            return categoryName;
        }
    }
    

    function removeNameFromPath_1(categoryPath) {
        local endIndex = ::jcall(categoryPath, "lastIndexOf_1", this.abPathData.SEPARATOR);
        if ((endIndex < 0)) {
            endIndex = ::jcall(categoryPath, "lastIndexOf_1", this.filePathData.SEPARATORCHAR);
        }
        if ((endIndex < 0)) {
            return ::AbPath.createAbPath_0();
        }
        if ((::jcall(categoryPath, "length_0") == ::jint(endIndex + 1))) {
            return this.removeNameFromPath_1(::jcall(categoryPath, "substring_2", 0, ::jint(endIndex - 1)));
        } else {
            local categoryName = ::jcall(categoryPath, "substring_2", 0, endIndex);
            return ::AbPath().jinit_AbPath_2(categoryName, ::StringUtil.getInstance_0().EMPTY_STRING);
        }
    }
}


