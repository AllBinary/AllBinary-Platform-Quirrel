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
// package org.allbinary.logic.io

::BufferedWriterUtil <- class(::JObject) {
    static jclassname = "BufferedWriterUtil";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    static jclinitstate = [0, "BufferedWriterUtil"];
    logUtil = null;
    commonStrings = null;
    commonLabels = null;
    REMOVING_OLD = null;

    function initFields_BufferedWriterUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonLabels = ::CommonLabels.getInstance_0();
        this.REMOVING_OLD = "Remove old for overwriting: ";
    }

    function jinit_BufferedWriterUtil_0() {
        if (::BufferedWriterUtil.jclinitstate[0] != 3) ::jclinit(::BufferedWriterUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BufferedWriterUtil();
        return this;
    }
    function staticGet_instance() {
        if (::BufferedWriterUtil.jclinitstate[0] != 3) {
            ::jclinit(::BufferedWriterUtil);
            if (!("BufferedWriterUtil.instance" in ::jstatic)) {
                ::jstatic["BufferedWriterUtil.instance"] <- null;
                ::jstatic["BufferedWriterUtil.instance"] <- ::BufferedWriterUtil().jinit_BufferedWriterUtil_0();
            }
        }
        return ::jstatic["BufferedWriterUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::BufferedWriterUtil.jclinitstate[0] != 3) ::jclinit(::BufferedWriterUtil);
        ::jstatic["BufferedWriterUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BufferedWriterUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BufferedWriterUtil.staticGet_instance();
    }
    

    // jquirrel overload: String String
    function overwrite_2_jo1(path, data) {
        local abFile = ::AbFile.createAbFile_1(path);
        if (abFile.exists_0()) {
            this.logUtil.putF_3((this.REMOVING_OLD + path), this, this.commonStrings.CREATE);
            abFile.delete_0();
        } else {
            local name = ::AbPathData.getInstance_0().removeNameFromPath_1(path);
            local abFileDirectory = ::AbFile.createAbFile_1(name);
            if (abFileDirectory.exists_0()) {
            } else {
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                this.logUtil.putF_3(::jcall(stringBuilder.append_1(this.commonStrings.CREATE).append_1(this.commonLabels.COLON_SEP).append_1(name), "toString_0"), this, this.commonStrings.CREATE);
                local result = abFileDirectory.mkdirs_0();
                stringBuilder.delete_2(0, ::jcall(stringBuilder, "length_0"));
                this.logUtil.putF_3(::jcall(stringBuilder.append_1(this.commonLabels.RESULT_).appendboolean_1(result), "toString_0"), this, this.commonStrings.CREATE);
            }
        }
        this.write_2(abFile, data);
    }
    

    // jquirrel overload: AbFile String
    function overwrite_2_jo2(abFile, data) {
        if (abFile.exists_0()) {
            this.logUtil.putF_3((this.REMOVING_OLD + abFile.getPath_0()), this, this.commonStrings.CREATE);
            abFile.delete_0();
        } else {
            local name = ::AbPathData.getInstance_0().removeNameFromPath_1(abFile.getAbsolutePath_0());
            local abFileDirectory = ::AbFile.createAbFile_1(name);
            if (abFileDirectory.exists_0()) {
            } else {
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                this.logUtil.putF_3(::jcall(stringBuilder.append_1(this.commonStrings.CREATE).append_1(this.commonLabels.COLON_SEP).append_1(name), "toString_0"), this, this.commonStrings.CREATE);
                local result = abFileDirectory.mkdirs_0();
                stringBuilder.delete_2(0, ::jcall(stringBuilder, "length_0"));
                this.logUtil.putF_3(::jcall(stringBuilder.append_1(this.commonLabels.RESULT_).appendboolean_1(result), "toString_0"), this, this.commonStrings.CREATE);
            }
        }
        this.write_2(abFile, data);
    }

    // Quirrel: Java overloads of overwrite_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function overwrite_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "String String")) return this.overwrite_2_jo1(jarg0, jarg1);
        return this.overwrite_2_jo2(jarg0, jarg1);
    }
    

    function write_2(abFile, data) {
        local fileOut = ::BufferedWriter().jinit_BufferedWriter_1(::FileWriter().jinit_FileWriter_1(::AbFileNativeUtil.get_1(abFile)));
        fileOut.write_3(data, 0, ::jcall(data, "length_0"));
        fileOut.newLine_0();
        fileOut.flush_0();
    }
}


