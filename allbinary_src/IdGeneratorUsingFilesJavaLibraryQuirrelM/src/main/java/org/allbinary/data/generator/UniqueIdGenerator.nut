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
// package org.allbinary.data.generator

::UniqueIdGenerator <- class(::JObject) {
    static jclassname = "UniqueIdGenerator";
    static jpackage = "org.allbinary.data.generator";
    static jinterfaces = " IdGeneratorInterface ";
    logUtil = null;
    newFile = null;
    id = 0;

    function initFields_UniqueIdGenerator() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.id = 0;
    }
    function staticGet_EXT() {
        if (!("UniqueIdGenerator.EXT" in ::jstatic)) {
            ::jstatic["UniqueIdGenerator.EXT"] <- null;
            ::jstatic["UniqueIdGenerator.EXT"] <- ".unq";
        }
        return ::jstatic["UniqueIdGenerator.EXT"];
    }
    function staticSet_EXT(value) {
        ::jstatic["UniqueIdGenerator.EXT"] <- value;
        return value;
    };
    

    function jinit_UniqueIdGenerator_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UniqueIdGenerator();
        return this;
    }
    

    function initialize_1(value) {
        try {
            this.newFile.createNewFile_0();
            local idData = ::DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(this.newFile);
            idData.writeLong_1(value);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().IDLOGGING)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "initialize", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function setFile_2(filePathName, name) {
        this.newFile = ::AbFile.createAbFile_1(filePathName);
    }
    

    function getNext_0() {
        local idData = null;
        local idOutData = null;
        local jthrown1 = null; local jfin1 = null; local jret1 = null;
        try {
            try {
            local idFile = ::AbFileInputStream.createFromAbFile_1(this.newFile);
            idData = ::AbDataInputStream().jinit_AbDataInputStream_1(idFile);
            this.id = idData.readLong_0();
            local idOutFile = ::AbFileOutputStream.createFromAbFile_1(this.newFile);
            idOutData = ::AbDataOutputStream().jinit_AbDataOutputStream_1(idOutFile);
            idOutData.writeLong_1((this.id + 1));
            local idLong = this.id;
            { jret1 = ::jcall(idLong, "toString_0"); jfin1 = "r:"; throw ::jfinallyjump; }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().IDLOGGING)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "getNext", e);
            }
            { jret1 = "Error"; jfin1 = "r:"; throw ::jfinallyjump; }
            } else {
                throw jcaught1;
            }
        }
        } catch (jfinally1) {
            if (jfinally1 != ::jfinallyjump) jthrown1 = jfinally1;
        }
            ::StreamUtil.getInstance_0().close_1(idData);
            ::StreamUtil.getInstance_0().close_1(idOutData);
        if (jthrown1 != null) throw jthrown1;
        if (jfin1 != null) {
            if (jfin1 == "r:") return jret1;
        }
    }
}


