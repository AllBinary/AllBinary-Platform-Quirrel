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

::FileLockUtil <- class(::JObject) {
    static jclassname = "FileLockUtil";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";
    static jclinitstate = [0, "FileLockUtil"];
    logUtil = null;

    function initFields_FileLockUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::FileLockUtil.jclinitstate[0] != 3) {
            ::jclinit(::FileLockUtil);
            if (!("FileLockUtil.instance" in ::jstatic)) {
                ::jstatic["FileLockUtil.instance"] <- null;
                ::jstatic["FileLockUtil.instance"] <- ::FileLockUtil().jinit_FileLockUtil_0();
            }
        }
        return ::jstatic["FileLockUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::FileLockUtil.jclinitstate[0] != 3) ::jclinit(::FileLockUtil);
        ::jstatic["FileLockUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileLockUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FileLockUtil.staticGet_instance();
    }
    

    function jinit_FileLockUtil_0() {
        if (::FileLockUtil.jclinitstate[0] != 3) ::jclinit(::FileLockUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileLockUtil();
        return this;
    }
    

    function getAll_2(vector, isReturnOnFailure) {
        local fileLockVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local file = vector.get_1(index);
            local fileLock = this.getLock_1(file);
            if ((fileLock != null)) {
                this.logUtil.putF_3(("File Lock Obtained: " + file.getAbsolutePath_0()), this, "getAll");
                fileLockVector.add_1(fileLock);
            } else if (isReturnOnFailure) {
                this.logUtil.putF_3(("Total Locks Obtained: " + ::jstr(fileLockVector.size_0())), this, "getAll");
                return fileLockVector;
            }
        }
        this.logUtil.putF_3(("Total Locks Obtained: " + ::jstr(fileLockVector.size_0())), this, "getAll");
        return fileLockVector;
    }
    

    function getAllPossible_1(vector) {
        return this.getAll_2(vector, false);
    }
    

    function getAllOrNone_1(vector) {
        local fileLockVector = this.getAll_2(vector, true);
        if ((vector.size_0() != fileLockVector.size_0())) {
            return ::BasicArrayListD().jinit_BasicArrayListD_0();
        } else {
            return fileLockVector;
        }
    }
    

    // jquirrel overload: AbFile
    function getLock_1_jo1(file) {
        local jthrown0 = null; local jfin0 = null; local jret0 = null;
        try {
            try {
            { jret0 = this.getLock_1(::AbFileOutputStream.createFromAbFileAppend_2(file, true)); jfin0 = "r:"; throw ::jfinallyjump; }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4("Exception returns null", this, "getLock", e);
            { jret0 = null; jfin0 = "r:"; throw ::jfinallyjump; }
            } else {
                throw jcaught0;
            }
        }
        } catch (jfinally0) {
            if (jfinally0 != ::jfinallyjump) jthrown0 = jfinally0;
        }
        if (jthrown0 != null) throw jthrown0;
        if (jfin0 != null) {
            if (jfin0 == "r:") return jret0;
        }
    }
    

    // jquirrel overload: AbFileOutputStream
    function getLock_1_jo2(fileOutputStream) {
        local jthrown1 = null; local jfin1 = null; local jret1 = null;
        try {
            try {
            local fileLock = this.getLock_1(fileOutputStream.getChannel_0());
            { jret1 = fileLock; jfin1 = "r:"; throw ::jfinallyjump; }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4("Exception returns null", this, "getLock", e);
            { jret1 = null; jfin1 = "r:"; throw ::jfinallyjump; }
            } else {
                throw jcaught1;
            }
        }
        } catch (jfinally1) {
            if (jfinally1 != ::jfinallyjump) jthrown1 = jfinally1;
        }
            this.logUtil.putF_3("Finally - Closing FileOutputStream", this, "getLock");
            ::StreamUtil.getInstance_0().close_1(fileOutputStream);
        if (jthrown1 != null) throw jthrown1;
        if (jfin1 != null) {
            if (jfin1 == "r:") return jret1;
        }
    }
    

    // jquirrel overload: FileChannel
    function getLock_1_jo3(fileChannel) {
        local jthrown2 = null; local jfin2 = null; local jret2 = null;
        try {
            try {
            local fileLock = fileChannel.tryLock_0();
            { jret2 = fileLock; jfin2 = "r:"; throw ::jfinallyjump; }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4("Exception returns null", this, "getLock", e);
            { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
            } else {
                throw jcaught2;
            }
        }
        } catch (jfinally2) {
            if (jfinally2 != ::jfinallyjump) jthrown2 = jfinally2;
        }
            this.logUtil.putF_3("Finally - Closing FileChannel", this, "getLock");
            fileChannel.close_0();
        if (jthrown2 != null) throw jthrown2;
        if (jfin2 != null) {
            if (jfin2 == "r:") return jret2;
        }
    }

    // Quirrel: Java overloads of getLock_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getLock_1(jarg0) {
        if (::jquirreloverload([jarg0], "AbFile")) return this.getLock_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "AbFileOutputStream")) return this.getLock_1_jo2(jarg0);
        return this.getLock_1_jo3(jarg0);
    }
}


