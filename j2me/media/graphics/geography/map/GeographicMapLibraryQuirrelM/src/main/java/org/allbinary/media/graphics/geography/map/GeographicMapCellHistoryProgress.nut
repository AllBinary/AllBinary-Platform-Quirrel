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
// package org.allbinary.media.graphics.geography.map

::GeographicMapCellHistoryProgress <- class(::GeographicMapCellHistoryProgressBase) {
    static jclassname = "GeographicMapCellHistoryProgress";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    totalVisitedArray = null;
    geographicMapCellHistoryArray = null;

    function initFields_GeographicMapCellHistoryProgress() {
        this.totalVisitedArray = ::NullUtil.getInstance_0().NULL_INT_ARRAY;
        this.geographicMapCellHistoryArray = ::GeographicMapCellHistory.staticGet_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY();
    }
    

    function jinit_GeographicMapCellHistoryProgress_1(geographicMapCellHistoryArray) {
        ::GeographicMapCellHistoryProgressBase.jinit_GeographicMapCellHistoryProgressBase_0.call(this);
        this.initFields_GeographicMapCellHistoryProgress();
        this.geographicMapCellHistoryArray = geographicMapCellHistoryArray;
        this.init_0();
        return this;
    }
    

    function init_0() {
        this.totalVisitedArray = ::jnewarray(this.geographicMapCellHistoryArray.len(), 0);
    }
    

    function isAnyProgress_0() {
        local isProgressing = false;
        local size = this.geographicMapCellHistoryArray.len();
        local currentTotalVisited = 0;
        local totalVisited = 0;
        for (local index = 0; (index < size); index++) {
            totalVisited = this.geographicMapCellHistoryArray[index].getTotalVisited_0();
            currentTotalVisited = this.totalVisitedArray[index];
            if ((currentTotalVisited < totalVisited)) {
                isProgressing = true;
                this.totalVisitedArray[index] = totalVisited;
            }
        }
        return isProgressing;
    }
}


