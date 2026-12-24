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
// package org.allbinary.logic.communication.java.vm.stats

::JvmStatisticsData <- class(::JObject) {
    static jclassname = "JvmStatisticsData";
    static jpackage = "org.allbinary.logic.communication.java.vm.stats";
    static jinterfaces = " ";
    static jclinitstate = [0, "JvmStatisticsData"];

    function initFields_JvmStatisticsData() {
    }
    function staticGet_JVM_STATISTICS() {
        if (!("JvmStatisticsData.JVM_STATISTICS" in ::jstatic)) ::jstatic["JvmStatisticsData.JVM_STATISTICS"] <- "JVM_STATISTICS_";
        return ::jstatic["JvmStatisticsData.JVM_STATISTICS"];
    }
    function staticSet_JVM_STATISTICS(value) {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::jstatic["JvmStatisticsData.JVM_STATISTICS"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (::JvmStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::JvmStatisticsData);
            if (!("JvmStatisticsData.NAME" in ::jstatic)) {
                ::jstatic["JvmStatisticsData.NAME"] <- null;
                ::jstatic["JvmStatisticsData.NAME"] <- (::JvmStatisticsData.staticGet_JVM_STATISTICS() + "NAME");
            }
        }
        return ::jstatic["JvmStatisticsData.NAME"];
    }
    function staticSet_NAME(value) {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::jstatic["JvmStatisticsData.NAME"] <- value;
        return value;
    };
    function staticGet_TOTAL_MEMORY_BYTES() {
        if (::JvmStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::JvmStatisticsData);
            if (!("JvmStatisticsData.TOTAL_MEMORY_BYTES" in ::jstatic)) {
                ::jstatic["JvmStatisticsData.TOTAL_MEMORY_BYTES"] <- null;
                ::jstatic["JvmStatisticsData.TOTAL_MEMORY_BYTES"] <- (::JvmStatisticsData.staticGet_JVM_STATISTICS() + "TOTAL_MEMORY_BYTES");
            }
        }
        return ::jstatic["JvmStatisticsData.TOTAL_MEMORY_BYTES"];
    }
    function staticSet_TOTAL_MEMORY_BYTES(value) {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::jstatic["JvmStatisticsData.TOTAL_MEMORY_BYTES"] <- value;
        return value;
    };
    function staticGet_TOTAL_MEMORY_KILOBYTES() {
        if (::JvmStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::JvmStatisticsData);
            if (!("JvmStatisticsData.TOTAL_MEMORY_KILOBYTES" in ::jstatic)) {
                ::jstatic["JvmStatisticsData.TOTAL_MEMORY_KILOBYTES"] <- null;
                ::jstatic["JvmStatisticsData.TOTAL_MEMORY_KILOBYTES"] <- (::JvmStatisticsData.staticGet_JVM_STATISTICS() + "TOTAL_MEMORY_KILOBYTES");
            }
        }
        return ::jstatic["JvmStatisticsData.TOTAL_MEMORY_KILOBYTES"];
    }
    function staticSet_TOTAL_MEMORY_KILOBYTES(value) {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::jstatic["JvmStatisticsData.TOTAL_MEMORY_KILOBYTES"] <- value;
        return value;
    };
    function staticGet_TOTAL_MEMORY_MEGABYTES() {
        if (::JvmStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::JvmStatisticsData);
            if (!("JvmStatisticsData.TOTAL_MEMORY_MEGABYTES" in ::jstatic)) {
                ::jstatic["JvmStatisticsData.TOTAL_MEMORY_MEGABYTES"] <- null;
                ::jstatic["JvmStatisticsData.TOTAL_MEMORY_MEGABYTES"] <- (::JvmStatisticsData.staticGet_JVM_STATISTICS() + "TOTAL_MEMORY_MEGABYTES");
            }
        }
        return ::jstatic["JvmStatisticsData.TOTAL_MEMORY_MEGABYTES"];
    }
    function staticSet_TOTAL_MEMORY_MEGABYTES(value) {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::jstatic["JvmStatisticsData.TOTAL_MEMORY_MEGABYTES"] <- value;
        return value;
    };
    function staticGet_FREE_MEMORY_BYTES() {
        if (::JvmStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::JvmStatisticsData);
            if (!("JvmStatisticsData.FREE_MEMORY_BYTES" in ::jstatic)) {
                ::jstatic["JvmStatisticsData.FREE_MEMORY_BYTES"] <- null;
                ::jstatic["JvmStatisticsData.FREE_MEMORY_BYTES"] <- (::JvmStatisticsData.staticGet_JVM_STATISTICS() + "FREE_MEMORY_BYTES");
            }
        }
        return ::jstatic["JvmStatisticsData.FREE_MEMORY_BYTES"];
    }
    function staticSet_FREE_MEMORY_BYTES(value) {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::jstatic["JvmStatisticsData.FREE_MEMORY_BYTES"] <- value;
        return value;
    };
    function staticGet_FREE_MEMORY_KILOBYTES() {
        if (::JvmStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::JvmStatisticsData);
            if (!("JvmStatisticsData.FREE_MEMORY_KILOBYTES" in ::jstatic)) {
                ::jstatic["JvmStatisticsData.FREE_MEMORY_KILOBYTES"] <- null;
                ::jstatic["JvmStatisticsData.FREE_MEMORY_KILOBYTES"] <- (::JvmStatisticsData.staticGet_JVM_STATISTICS() + "FREE_MEMORY_KILOBYTES");
            }
        }
        return ::jstatic["JvmStatisticsData.FREE_MEMORY_KILOBYTES"];
    }
    function staticSet_FREE_MEMORY_KILOBYTES(value) {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::jstatic["JvmStatisticsData.FREE_MEMORY_KILOBYTES"] <- value;
        return value;
    };
    function staticGet_FREE_MEMORY_MEGABYTES() {
        if (::JvmStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::JvmStatisticsData);
            if (!("JvmStatisticsData.FREE_MEMORY_MEGABYTES" in ::jstatic)) {
                ::jstatic["JvmStatisticsData.FREE_MEMORY_MEGABYTES"] <- null;
                ::jstatic["JvmStatisticsData.FREE_MEMORY_MEGABYTES"] <- (::JvmStatisticsData.staticGet_JVM_STATISTICS() + "FREE_MEMORY_MEGABYTES");
            }
        }
        return ::jstatic["JvmStatisticsData.FREE_MEMORY_MEGABYTES"];
    }
    function staticSet_FREE_MEMORY_MEGABYTES(value) {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::jstatic["JvmStatisticsData.FREE_MEMORY_MEGABYTES"] <- value;
        return value;
    };
    function staticGet_MAX_MEMORY_BYTES() {
        if (::JvmStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::JvmStatisticsData);
            if (!("JvmStatisticsData.MAX_MEMORY_BYTES" in ::jstatic)) {
                ::jstatic["JvmStatisticsData.MAX_MEMORY_BYTES"] <- null;
                ::jstatic["JvmStatisticsData.MAX_MEMORY_BYTES"] <- (::JvmStatisticsData.staticGet_JVM_STATISTICS() + "MAX_MEMORY_BYTES");
            }
        }
        return ::jstatic["JvmStatisticsData.MAX_MEMORY_BYTES"];
    }
    function staticSet_MAX_MEMORY_BYTES(value) {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::jstatic["JvmStatisticsData.MAX_MEMORY_BYTES"] <- value;
        return value;
    };
    function staticGet_MAX_MEMORY_KILOBYTES() {
        if (::JvmStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::JvmStatisticsData);
            if (!("JvmStatisticsData.MAX_MEMORY_KILOBYTES" in ::jstatic)) {
                ::jstatic["JvmStatisticsData.MAX_MEMORY_KILOBYTES"] <- null;
                ::jstatic["JvmStatisticsData.MAX_MEMORY_KILOBYTES"] <- (::JvmStatisticsData.staticGet_JVM_STATISTICS() + "MAX_MEMORY_KILOBYTES");
            }
        }
        return ::jstatic["JvmStatisticsData.MAX_MEMORY_KILOBYTES"];
    }
    function staticSet_MAX_MEMORY_KILOBYTES(value) {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::jstatic["JvmStatisticsData.MAX_MEMORY_KILOBYTES"] <- value;
        return value;
    };
    function staticGet_MAX_MEMORY_MEGABYTES() {
        if (::JvmStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::JvmStatisticsData);
            if (!("JvmStatisticsData.MAX_MEMORY_MEGABYTES" in ::jstatic)) {
                ::jstatic["JvmStatisticsData.MAX_MEMORY_MEGABYTES"] <- null;
                ::jstatic["JvmStatisticsData.MAX_MEMORY_MEGABYTES"] <- (::JvmStatisticsData.staticGet_JVM_STATISTICS() + "MAX_MEMORY_MEGABYTES");
            }
        }
        return ::jstatic["JvmStatisticsData.MAX_MEMORY_MEGABYTES"];
    }
    function staticSet_MAX_MEMORY_MEGABYTES(value) {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::jstatic["JvmStatisticsData.MAX_MEMORY_MEGABYTES"] <- value;
        return value;
    };
    function staticGet_NUMBER_OF_THREADS() {
        if (::JvmStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::JvmStatisticsData);
            if (!("JvmStatisticsData.NUMBER_OF_THREADS" in ::jstatic)) {
                ::jstatic["JvmStatisticsData.NUMBER_OF_THREADS"] <- null;
                ::jstatic["JvmStatisticsData.NUMBER_OF_THREADS"] <- (::JvmStatisticsData.staticGet_JVM_STATISTICS() + "NUMBER_OF_THREADS");
            }
        }
        return ::jstatic["JvmStatisticsData.NUMBER_OF_THREADS"];
    }
    function staticSet_NUMBER_OF_THREADS(value) {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::jstatic["JvmStatisticsData.NUMBER_OF_THREADS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::JvmStatisticsData, ["JVM_STATISTICS", "NAME", "TOTAL_MEMORY_BYTES", "TOTAL_MEMORY_KILOBYTES", "TOTAL_MEMORY_MEGABYTES", "FREE_MEMORY_BYTES", "FREE_MEMORY_KILOBYTES", "FREE_MEMORY_MEGABYTES", "MAX_MEMORY_BYTES", "MAX_MEMORY_KILOBYTES", "MAX_MEMORY_MEGABYTES", "NUMBER_OF_THREADS"]);
    }
    

    function jinit_JvmStatisticsData_0() {
        if (::JvmStatisticsData.jclinitstate[0] != 3) ::jclinit(::JvmStatisticsData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_JvmStatisticsData();
        return this;
    }
}


