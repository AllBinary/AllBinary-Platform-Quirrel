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
// package org.allbinary.business.advertisement

::Advertisements <- class(::JObject) {
    static jclassname = "Advertisements";
    static jpackage = "org.allbinary.business.advertisement";
    static jinterfaces = " ";
    bannerList = null;
    pageList = null;
    myRandomFactory = null;

    function initFields_Advertisements() {
        this.bannerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.pageList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.myRandomFactory = ::MyRandomFactory.getInstance_0();
    }

    function jinit_Advertisements_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Advertisements();
        return this;
    }
    

    function addPage_1(advertisementProcessorInterface) {
        if (!::jcall(this.pageList, "contains_1", advertisementProcessorInterface)) {
            this.pageList.add_1(advertisementProcessorInterface);
        }
    }
    

    function startRandomPage_0() {
        local size = this.pageList.size_0();
        if ((size > 0)) {
            local random = this.myRandomFactory.getAbsoluteNextInt_1(size);
            local advertisementProcessorInterface = this.pageList.objectArray[random];
            advertisementProcessorInterface.start_0();
        }
    }
    

    function processRandomPage_0() {
        if (::LockedUtil.getInstance_0().isLocked_0()) {
            local size = this.pageList.size_0();
            if ((size > 0)) {
                local random = this.myRandomFactory.getAbsoluteNextInt_1(size);
                local advertisementProcessorInterface = this.pageList.objectArray[random];
                advertisementProcessorInterface.process_0();
            }
        }
    }
    

    function stopAllPage_0() {
        for (local index = this.pageList.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            local advertisementProcessorInterface = this.pageList.objectArray[index];
            advertisementProcessorInterface.stop_0();
        }
    }
    

    function addBanner_1(advertisementProcessorInterface) {
        if (!::jcall(this.bannerList, "contains_1", advertisementProcessorInterface)) {
            this.bannerList.add_1(advertisementProcessorInterface);
        }
    }
    

    function startAll_0() {
        for (local index = this.bannerList.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            local advertisementProcessorInterface = this.bannerList.objectArray[index];
            advertisementProcessorInterface.start_0();
        }
    }
    

    function stopAllBanner_0() {
        for (local index = this.bannerList.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            local advertisementProcessorInterface = this.bannerList.objectArray[index];
            advertisementProcessorInterface.stop_0();
        }
    }
    

    function getBanner_1(index) {
        local advertisementProcessorInterface = this.bannerList.objectArray[index];
        return advertisementProcessorInterface;
    }
    

    function stopAll_0() {
        this.stopAllBanner_0();
        this.stopAllPage_0();
    }
}


