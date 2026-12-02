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
    idGeneratorEntity = null;
    name = null;

    function initFields_UniqueIdGenerator() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.name = null;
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
        this.idGeneratorEntity = ::IdGeneratorEntityFactory.getInstance_0();
        return this;
    }
    

    function initialize_1(value) {
        try {
            local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            vector.add_1(this.name);
            vector.add_1(::jcall(::Long.valueOf_1(value), "toString_0"));
            this.idGeneratorEntity.insert_1(vector);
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
        this.name = name;
    }
    

    function getNext_0() {
        try {
            local idLong = this.idGeneratorEntity.get_1(this.name);
            local newValue = ::Long.valueOf_1((::jcall(idLong, "longValue_0") + 1));
            this.idGeneratorEntity.update_2(this.name, newValue);
            return ::jcall(idLong, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().IDLOGGING)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "getNext", e);
            }
            return "Error";
            } else {
                throw jcaught1;
            }
        }
    }
}


