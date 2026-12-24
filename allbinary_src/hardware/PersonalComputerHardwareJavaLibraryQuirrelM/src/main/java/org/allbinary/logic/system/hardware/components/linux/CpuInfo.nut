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

::CpuInfo <- class(::JObject) {
    static jclassname = "CpuInfo";
    static jpackage = "org.allbinary.logic.system.hardware.components.linux";
    static jinterfaces = " ";
    static jclinitstate = [0, "CpuInfo"];
    name = null;

    function initFields_CpuInfo() {
        ;
    }
    function staticGet_PROCESSOR() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.PROCESSOR" in ::jstatic)) {
                ::jstatic["CpuInfo.PROCESSOR"] <- null;
                ::jstatic["CpuInfo.PROCESSOR"] <- ::CpuInfo().jinit_CpuInfo_1("processor");
            }
        }
        return ::jstatic["CpuInfo.PROCESSOR"];
    }
    function staticSet_PROCESSOR(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.PROCESSOR"] <- value;
        return value;
    };
    function staticGet_VENDORID() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.VENDORID" in ::jstatic)) {
                ::jstatic["CpuInfo.VENDORID"] <- null;
                ::jstatic["CpuInfo.VENDORID"] <- ::CpuInfo().jinit_CpuInfo_1("vendor_id");
            }
        }
        return ::jstatic["CpuInfo.VENDORID"];
    }
    function staticSet_VENDORID(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.VENDORID"] <- value;
        return value;
    };
    function staticGet_CPUFAMILY() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.CPUFAMILY" in ::jstatic)) {
                ::jstatic["CpuInfo.CPUFAMILY"] <- null;
                ::jstatic["CpuInfo.CPUFAMILY"] <- ::CpuInfo().jinit_CpuInfo_1("cpu family");
            }
        }
        return ::jstatic["CpuInfo.CPUFAMILY"];
    }
    function staticSet_CPUFAMILY(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.CPUFAMILY"] <- value;
        return value;
    };
    function staticGet_MODEL() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.MODEL" in ::jstatic)) {
                ::jstatic["CpuInfo.MODEL"] <- null;
                ::jstatic["CpuInfo.MODEL"] <- ::CpuInfo().jinit_CpuInfo_1("model");
            }
        }
        return ::jstatic["CpuInfo.MODEL"];
    }
    function staticSet_MODEL(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.MODEL"] <- value;
        return value;
    };
    function staticGet_MODELNAME() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.MODELNAME" in ::jstatic)) {
                ::jstatic["CpuInfo.MODELNAME"] <- null;
                ::jstatic["CpuInfo.MODELNAME"] <- ::CpuInfo().jinit_CpuInfo_1("model name");
            }
        }
        return ::jstatic["CpuInfo.MODELNAME"];
    }
    function staticSet_MODELNAME(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.MODELNAME"] <- value;
        return value;
    };
    function staticGet_STEPPING() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.STEPPING" in ::jstatic)) {
                ::jstatic["CpuInfo.STEPPING"] <- null;
                ::jstatic["CpuInfo.STEPPING"] <- ::CpuInfo().jinit_CpuInfo_1("stepping");
            }
        }
        return ::jstatic["CpuInfo.STEPPING"];
    }
    function staticSet_STEPPING(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.STEPPING"] <- value;
        return value;
    };
    function staticGet_CPUMHZ() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.CPUMHZ" in ::jstatic)) {
                ::jstatic["CpuInfo.CPUMHZ"] <- null;
                ::jstatic["CpuInfo.CPUMHZ"] <- ::CpuInfo().jinit_CpuInfo_1("cpu MHz");
            }
        }
        return ::jstatic["CpuInfo.CPUMHZ"];
    }
    function staticSet_CPUMHZ(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.CPUMHZ"] <- value;
        return value;
    };
    function staticGet_CACHESIZE() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.CACHESIZE" in ::jstatic)) {
                ::jstatic["CpuInfo.CACHESIZE"] <- null;
                ::jstatic["CpuInfo.CACHESIZE"] <- ::CpuInfo().jinit_CpuInfo_1("cache size");
            }
        }
        return ::jstatic["CpuInfo.CACHESIZE"];
    }
    function staticSet_CACHESIZE(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.CACHESIZE"] <- value;
        return value;
    };
    function staticGet_FDIVBUG() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.FDIVBUG" in ::jstatic)) {
                ::jstatic["CpuInfo.FDIVBUG"] <- null;
                ::jstatic["CpuInfo.FDIVBUG"] <- ::CpuInfo().jinit_CpuInfo_1("fdiv_bug");
            }
        }
        return ::jstatic["CpuInfo.FDIVBUG"];
    }
    function staticSet_FDIVBUG(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.FDIVBUG"] <- value;
        return value;
    };
    function staticGet_HLTBUG() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.HLTBUG" in ::jstatic)) {
                ::jstatic["CpuInfo.HLTBUG"] <- null;
                ::jstatic["CpuInfo.HLTBUG"] <- ::CpuInfo().jinit_CpuInfo_1("hlt_bug");
            }
        }
        return ::jstatic["CpuInfo.HLTBUG"];
    }
    function staticSet_HLTBUG(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.HLTBUG"] <- value;
        return value;
    };
    function staticGet_F00FBUG() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.F00FBUG" in ::jstatic)) {
                ::jstatic["CpuInfo.F00FBUG"] <- null;
                ::jstatic["CpuInfo.F00FBUG"] <- ::CpuInfo().jinit_CpuInfo_1("f00f_bug");
            }
        }
        return ::jstatic["CpuInfo.F00FBUG"];
    }
    function staticSet_F00FBUG(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.F00FBUG"] <- value;
        return value;
    };
    function staticGet_COMABUG() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.COMABUG" in ::jstatic)) {
                ::jstatic["CpuInfo.COMABUG"] <- null;
                ::jstatic["CpuInfo.COMABUG"] <- ::CpuInfo().jinit_CpuInfo_1("coma_bug");
            }
        }
        return ::jstatic["CpuInfo.COMABUG"];
    }
    function staticSet_COMABUG(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.COMABUG"] <- value;
        return value;
    };
    function staticGet_FPU() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.FPU" in ::jstatic)) {
                ::jstatic["CpuInfo.FPU"] <- null;
                ::jstatic["CpuInfo.FPU"] <- ::CpuInfo().jinit_CpuInfo_1("fpu");
            }
        }
        return ::jstatic["CpuInfo.FPU"];
    }
    function staticSet_FPU(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.FPU"] <- value;
        return value;
    };
    function staticGet_FPUEXCEPTION() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.FPUEXCEPTION" in ::jstatic)) {
                ::jstatic["CpuInfo.FPUEXCEPTION"] <- null;
                ::jstatic["CpuInfo.FPUEXCEPTION"] <- ::CpuInfo().jinit_CpuInfo_1("fpu_exception");
            }
        }
        return ::jstatic["CpuInfo.FPUEXCEPTION"];
    }
    function staticSet_FPUEXCEPTION(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.FPUEXCEPTION"] <- value;
        return value;
    };
    function staticGet_CPUIDLEVEL() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.CPUIDLEVEL" in ::jstatic)) {
                ::jstatic["CpuInfo.CPUIDLEVEL"] <- null;
                ::jstatic["CpuInfo.CPUIDLEVEL"] <- ::CpuInfo().jinit_CpuInfo_1("cache size");
            }
        }
        return ::jstatic["CpuInfo.CPUIDLEVEL"];
    }
    function staticSet_CPUIDLEVEL(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.CPUIDLEVEL"] <- value;
        return value;
    };
    function staticGet_WP() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.WP" in ::jstatic)) {
                ::jstatic["CpuInfo.WP"] <- null;
                ::jstatic["CpuInfo.WP"] <- ::CpuInfo().jinit_CpuInfo_1("yes");
            }
        }
        return ::jstatic["CpuInfo.WP"];
    }
    function staticSet_WP(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.WP"] <- value;
        return value;
    };
    function staticGet_FLAGS() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.FLAGS" in ::jstatic)) {
                ::jstatic["CpuInfo.FLAGS"] <- null;
                ::jstatic["CpuInfo.FLAGS"] <- ::CpuInfo().jinit_CpuInfo_1("flags");
            }
        }
        return ::jstatic["CpuInfo.FLAGS"];
    }
    function staticSet_FLAGS(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.FLAGS"] <- value;
        return value;
    };
    function staticGet_BOGOMIPS() {
        if (::CpuInfo.jclinitstate[0] != 3) {
            ::jclinit(::CpuInfo);
            if (!("CpuInfo.BOGOMIPS" in ::jstatic)) {
                ::jstatic["CpuInfo.BOGOMIPS"] <- null;
                ::jstatic["CpuInfo.BOGOMIPS"] <- ::CpuInfo().jinit_CpuInfo_1("bogomips");
            }
        }
        return ::jstatic["CpuInfo.BOGOMIPS"];
    }
    function staticSet_BOGOMIPS(value) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::jstatic["CpuInfo.BOGOMIPS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CpuInfo, ["PROCESSOR", "VENDORID", "CPUFAMILY", "MODEL", "MODELNAME", "STEPPING", "CPUMHZ", "CACHESIZE", "FDIVBUG", "HLTBUG", "F00FBUG", "COMABUG", "FPU", "FPUEXCEPTION", "CPUIDLEVEL", "WP", "FLAGS", "BOGOMIPS"]);
    }
    

    function jinit_CpuInfo_1(name) {
        if (::CpuInfo.jclinitstate[0] != 3) ::jclinit(::CpuInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CpuInfo();
        this.name = name;
        return this;
    }
    

    function toString_0() {
        return this.name;
    }
}


