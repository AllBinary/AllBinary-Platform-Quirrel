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

::JvmStatistics <- class(::JObject) {
    static jclassname = "JvmStatistics";
    static jpackage = "org.allbinary.logic.communication.java.vm.stats";
    static jinterfaces = " ";
    runtime = null;

    function initFields_JvmStatistics() {
        ;
    }
    

    function jinit_JvmStatistics_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_JvmStatistics();
        this.runtime = ::Runtime.getRuntime_0();
        return this;
    }
    

    function getFreeMemoryBytes_0() {
        return this.runtime.freeMemory_0();
    }
    

    function getFreeMemoryKilobytes_0() {
        return (this.getFreeMemoryBytes_0() / 1024);
    }
    

    function getFreeMemoryMegabytes_0() {
        return (this.getFreeMemoryKilobytes_0() / 1024);
    }
    

    function getMaxMemoryBytes_0() {
        return this.runtime.maxMemory_0();
    }
    

    function getMaxMemoryKilobytes_0() {
        return (this.getMaxMemoryBytes_0() / 1024);
    }
    

    function getMaxMemoryMegabytes_0() {
        return (this.getMaxMemoryKilobytes_0() / 1024);
    }
    

    function getTotalMemoryBytes_0() {
        return this.runtime.totalMemory_0();
    }
    

    function getTotalMemoryKilobytes_0() {
        return (this.getTotalMemoryBytes_0() / 1024);
    }
    

    function getTotalMemoryMegabytes_0() {
        return (this.getTotalMemoryKilobytes_0() / 1024);
    }
    

    function getFreeMemoryBytesLong_0() {
        return this.getFreeMemoryBytes_0();
    }
    

    function getFreeMemoryKilobytesLong_0() {
        return this.getFreeMemoryKilobytes_0();
    }
    

    function getFreeMemoryMegabytesLong_0() {
        return this.getFreeMemoryMegabytes_0();
    }
    

    function getMaxMemoryBytesLong_0() {
        return this.getMaxMemoryBytes_0();
    }
    

    function getMaxMemoryKilobytesLong_0() {
        return this.getMaxMemoryKilobytes_0();
    }
    

    function getMaxMemoryMegabytesLong_0() {
        return this.getMaxMemoryMegabytes_0();
    }
    

    function getTotalMemoryBytesLong_0() {
        return this.getTotalMemoryBytes_0();
    }
    

    function getTotalMemoryKilobytesLong_0() {
        return this.getTotalMemoryKilobytes_0();
    }
    

    function getTotalMemoryMegabytesLong_0() {
        return this.getTotalMemoryMegabytes_0();
    }
    

    function getFreeMemoryBytesString_0() {
        return ::jcall(this.getFreeMemoryBytesLong_0(), "toString_0");
    }
    

    function getFreeMemoryKilobytesString_0() {
        return ::jcall(this.getFreeMemoryKilobytesLong_0(), "toString_0");
    }
    

    function getFreeMemoryMegabytesString_0() {
        return ::jcall(this.getFreeMemoryMegabytesLong_0(), "toString_0");
    }
    

    function getMaxMemoryBytesString_0() {
        return ::jcall(this.getMaxMemoryBytesLong_0(), "toString_0");
    }
    

    function getMaxMemoryKilobytesString_0() {
        return ::jcall(this.getMaxMemoryKilobytesLong_0(), "toString_0");
    }
    

    function getMaxMemoryMegabytesString_0() {
        return ::jcall(this.getMaxMemoryMegabytesLong_0(), "toString_0");
    }
    

    function getTotalMemoryBytesString_0() {
        return ::jcall(this.getTotalMemoryBytesLong_0(), "toString_0");
    }
    

    function getTotalMemoryKilobytesString_0() {
        return ::jcall(this.getTotalMemoryKilobytesLong_0(), "toString_0");
    }
    

    function getTotalMemoryMegabytesString_0() {
        return ::jcall(this.getTotalMemoryMegabytesLong_0(), "toString_0");
    }
    

    function getNumberOfThreads_0() {
        return ::Thread.activeCount_0();
    }
    

    function getNumberOfThreadsLong_0() {
        return this.getNumberOfThreads_0();
    }
    

    function getNumberOfThreadsString_0() {
        return ::jcall(this.getNumberOfThreadsLong_0(), "toString_0");
    }
    

    function collectGarbage_0() {
        this.runtime.gc_0();
    }
}


