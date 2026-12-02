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
// package org.allbinary.logic.system.hardware.components.linux

::Cpu <- class(::JObject) {
    static jclassname = "Cpu";
    static jpackage = "org.allbinary.logic.system.hardware.components.linux";
    static jinterfaces = " CpuInterface HardwareComponentInterface ";
    logUtil = null;
    commonStrings = null;
    CPUFILE = null;
    cpuHashMap = null;

    function initFields_Cpu() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.CPUFILE = "/proc/cpuinfo";
        this.cpuHashMap = null;
    }
    

    function jinit_Cpu_1(filePath) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Cpu();
        this.init_1(filePath);
        return this;
    }
    

    function jinit_Cpu_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Cpu();
        this.init_1(this.CPUFILE);
        return this;
    }
    

    function init_1(filePath) {
        local lineNumberReader = null;
        try {
            this.init_2(lineNumberReader, filePath);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OS)) {
                this.logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Cpu Data: ").append_1(this.toString_0()), "toString_0"), this, this.commonStrings.CONSTRUCTOR, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function init_2(lineNumberReader, filePath) {
        local jthrown1 = null;
        try {
            try {
            local fileReader = ::FileReader().jinit_FileReader_1(filePath);
            lineNumberReader = ::LineNumberReader().jinit_LineNumberReader_1(fileReader);
            this.cpuHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            if ((lineNumberReader == null)) {
                local fileVector = ::SubDirectory.getInstance_0().search_2(filePath, ::AbFile.createAbFile_1(::FilePathData.getInstance_0().PATH_START));
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OS)) {
                    this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Cpu File BasicArrayList Size: ").appendint_1(fileVector.size_0()), "toString_0"), this, this.commonStrings.CONSTRUCTOR);
                }
                if (!::jcall(fileVector, "isEmpty_0")) {
                    local file = fileVector.get_1(0);
                    lineNumberReader = ::LineNumberReader().jinit_LineNumberReader_1(::FileReader().jinit_FileReader_1(file.getPath_0()));
                }
            }
            if ((lineNumberReader != null)) {
                local nextLine = lineNumberReader.readLine_0();
                while ((nextLine != null)) {
                    local index = ::jcall(nextLine, "indexOf_1", ':');
                    if ((index >= 0)) {
                        local key = ::jcall(nextLine, "substring_2", 0, index);
                        local valueIndex = ::jint(index + 1);
                        local value = ::jcall(nextLine, "substring_2", valueIndex, ::jcall(nextLine, "length_0"));
                        if ((::jcall(key, "indexOf_1", ::jcall(::CpuInfo.staticGet_PROCESSOR(), "toString_0")) >= 0)) {
                            this.cpuHashMap.put_2(::CpuInfo.staticGet_PROCESSOR(), value);
                        }
                        if ((::jcall(key, "indexOf_1", ::jcall(::CpuInfo.staticGet_VENDORID(), "toString_0")) >= 0)) {
                            this.cpuHashMap.put_2(::CpuInfo.staticGet_VENDORID(), value);
                        }
                        if ((::jcall(key, "indexOf_1", ::jcall(::CpuInfo.staticGet_CPUFAMILY(), "toString_0")) >= 0)) {
                            this.cpuHashMap.put_2(::CpuInfo.staticGet_CPUFAMILY(), value);
                        }
                        if ((::jcall(key, "indexOf_1", ::jcall(::CpuInfo.staticGet_MODEL(), "toString_0")) >= 0)) {
                            this.cpuHashMap.put_2(::CpuInfo.staticGet_MODEL(), value);
                        }
                        if ((::jcall(key, "indexOf_1", ::jcall(::CpuInfo.staticGet_MODELNAME(), "toString_0")) >= 0)) {
                            this.cpuHashMap.put_2(::CpuInfo.staticGet_MODELNAME(), value);
                        }
                        if ((::jcall(key, "indexOf_1", ::jcall(::CpuInfo.staticGet_STEPPING(), "toString_0")) >= 0)) {
                            this.cpuHashMap.put_2(::CpuInfo.staticGet_STEPPING(), value);
                        }
                        if ((::jcall(key, "indexOf_1", ::jcall(::CpuInfo.staticGet_CPUMHZ(), "toString_0")) >= 0)) {
                            this.cpuHashMap.put_2(::CpuInfo.staticGet_CPUMHZ(), value);
                        }
                        if ((::jcall(key, "indexOf_1", ::jcall(::CpuInfo.staticGet_CACHESIZE(), "toString_0")) >= 0)) {
                            this.cpuHashMap.put_2(::CpuInfo.staticGet_CACHESIZE(), value);
                        }
                    }
                    nextLine = lineNumberReader.readLine_0();
                }
            }
        } catch (jcaught1) {
            throw jcaught1;
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            if ((lineNumberReader != null)) {
                lineNumberReader.close_0();
            }
        if (jthrown1 != null) throw jthrown1;
    }
    

    function getProcessor_0() {
        return this.cpuHashMap.get_1(::CpuInfo.staticGet_PROCESSOR());
    }
    

    function getVendorId_0() {
        return this.cpuHashMap.get_1(::CpuInfo.staticGet_VENDORID());
    }
    

    function getCpuFamily_0() {
        return this.cpuHashMap.get_1(::CpuInfo.staticGet_CPUFAMILY());
    }
    

    function getModel_0() {
        return this.cpuHashMap.get_1(::CpuInfo.staticGet_MODEL());
    }
    

    function getModelName_0() {
        return this.cpuHashMap.get_1(::CpuInfo.staticGet_MODELNAME());
    }
    

    function getStepping_0() {
        return this.cpuHashMap.get_1(::CpuInfo.staticGet_STEPPING());
    }
    

    function getCpuSpeed_0() {
        return this.cpuHashMap.get_1(::CpuInfo.staticGet_CPUMHZ());
    }
    

    function getCacheSize_0() {
        return this.cpuHashMap.get_1(::CpuInfo.staticGet_CACHESIZE());
    }
    

    // jquirrel overload: CpuInterface
    function compareTo_1(cpuInterface) {
        return true;
    }
    

    // jquirrel overload: HardwareComponentInterface
    // Quirrel: compareTo_1 (componentInterface) left out: Java overloads with the same arity and the same body as the compareTo_1 above (Quirrel rejects a duplicate class member)
    

    function toString_0() {
        local commonLabels = ::CommonLabels.getInstance_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        stringMaker.append_1(::jcall(::CpuInfo.staticGet_PROCESSOR(), "toString_0")).append_1(commonLabels.COLON_SEP).append_1(this.getProcessor_0());
        stringMaker.append_1(commonSeps.NEW_LINE);
        stringMaker.append_1(::jcall(::CpuInfo.staticGet_VENDORID(), "toString_0")).append_1(commonLabels.COLON_SEP).append_1(this.getVendorId_0());
        stringMaker.append_1(commonSeps.NEW_LINE);
        stringMaker.append_1(::jcall(::CpuInfo.staticGet_CPUFAMILY(), "toString_0")).append_1(commonLabels.COLON_SEP).append_1(this.getCpuFamily_0());
        stringMaker.append_1(commonSeps.NEW_LINE);
        stringMaker.append_1(::jcall(::CpuInfo.staticGet_MODEL(), "toString_0")).append_1(commonLabels.COLON_SEP).append_1(this.getModel_0());
        stringMaker.append_1(commonSeps.NEW_LINE);
        stringMaker.append_1(::jcall(::CpuInfo.staticGet_MODELNAME(), "toString_0")).append_1(commonLabels.COLON_SEP).append_1(this.getModelName_0());
        stringMaker.append_1(commonSeps.NEW_LINE);
        stringMaker.append_1(::jcall(::CpuInfo.staticGet_STEPPING(), "toString_0")).append_1(commonLabels.COLON_SEP).append_1(this.getStepping_0());
        stringMaker.append_1(commonSeps.NEW_LINE);
        stringMaker.append_1(::jcall(::CpuInfo.staticGet_CPUMHZ(), "toString_0")).append_1(commonLabels.COLON_SEP).append_1(this.getCpuSpeed_0());
        stringMaker.append_1(commonSeps.NEW_LINE);
        stringMaker.append_1(::jcall(::CpuInfo.staticGet_CACHESIZE(), "toString_0")).append_1(commonLabels.COLON_SEP).append_1(this.getCacheSize_0());
        return ::jcall(stringMaker, "toString_0");
    }
}


