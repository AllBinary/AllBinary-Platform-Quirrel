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

::JvmStatisticsMapping <- class(::JvmStatistics) {
    static jclassname = "JvmStatisticsMapping";
    static jpackage = "org.allbinary.logic.communication.java.vm.stats";
    static jinterfaces = " TableMappingInterface ";

    function initFields_JvmStatisticsMapping() {
    }
    

    function jinit_JvmStatisticsMapping_0() {
        ::JvmStatistics.jinit_JvmStatistics_0.call(this);
        this.initFields_JvmStatisticsMapping();
        return this;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::JvmStatisticsData.staticGet_FREE_MEMORY_BYTES(), this.getFreeMemoryBytesString_0());
        hashMap.put_2(::JvmStatisticsData.staticGet_FREE_MEMORY_KILOBYTES(), this.getFreeMemoryKilobytesString_0());
        hashMap.put_2(::JvmStatisticsData.staticGet_FREE_MEMORY_MEGABYTES(), this.getFreeMemoryMegabytesString_0());
        hashMap.put_2(::JvmStatisticsData.staticGet_MAX_MEMORY_BYTES(), this.getMaxMemoryBytesString_0());
        hashMap.put_2(::JvmStatisticsData.staticGet_MAX_MEMORY_KILOBYTES(), this.getMaxMemoryKilobytesString_0());
        hashMap.put_2(::JvmStatisticsData.staticGet_MAX_MEMORY_MEGABYTES(), this.getMaxMemoryMegabytesString_0());
        hashMap.put_2(::JvmStatisticsData.staticGet_NUMBER_OF_THREADS(), this.getNumberOfThreadsString_0());
        hashMap.put_2(::JvmStatisticsData.staticGet_TOTAL_MEMORY_BYTES(), this.getTotalMemoryBytesString_0());
        hashMap.put_2(::JvmStatisticsData.staticGet_TOTAL_MEMORY_KILOBYTES(), this.getTotalMemoryKilobytesString_0());
        hashMap.put_2(::JvmStatisticsData.staticGet_TOTAL_MEMORY_MEGABYTES(), this.getTotalMemoryMegabytesString_0());
        return hashMap;
    }
    

    function getKey_0() {
        return ::JvmStatisticsData.staticGet_NAME();
    }
    

    function toVector_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        vector.add_1(this.getFreeMemoryBytesString_0());
        vector.add_1(this.getFreeMemoryKilobytesString_0());
        vector.add_1(this.getFreeMemoryMegabytesString_0());
        vector.add_1(this.getMaxMemoryBytesString_0());
        vector.add_1(this.getMaxMemoryKilobytesString_0());
        vector.add_1(this.getMaxMemoryMegabytesString_0());
        vector.add_1(this.getNumberOfThreadsString_0());
        vector.add_1(this.getTotalMemoryBytesString_0());
        vector.add_1(this.getTotalMemoryKilobytesString_0());
        vector.add_1(this.getTotalMemoryMegabytesString_0());
        return vector;
    }
}


