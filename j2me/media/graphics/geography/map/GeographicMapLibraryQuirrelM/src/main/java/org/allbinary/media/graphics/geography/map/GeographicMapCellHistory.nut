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

::GeographicMapCellHistory <- class(::JObject) {
    static jclassname = "GeographicMapCellHistory";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " UpdateMyFontInterface ";
    static jclinitstate = [0, "GeographicMapCellHistory"];
    logUtil = null;
    booleanFactory = null;
    list = null;
    visitedList = null;
    MISSED_INFO = null;
    animation = null;
    myFontProcessor = null;
    totalVisited = 0;
    halfWidth = 0;
    fontHeight = 0;
    RED = 0;

    function initFields_GeographicMapCellHistory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.booleanFactory = ::BooleanFactory.getInstance_0();
        ;
        ;
        this.MISSED_INFO = "Missed";
        this.animation = ::TextAnimation().jinit_TextAnimation_2(this.MISSED_INFO, ::AnimationBehavior.getInstance_0());
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        ;
        this.halfWidth = 0;
        this.fontHeight = 0;
        this.RED = ::jcall(::BasicColorFactory.getInstance_0().RED, "intValue_0");
    }
    function staticGet_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY() {
        if (::GeographicMapCellHistory.jclinitstate[0] != 3) {
            ::jclinit(::GeographicMapCellHistory);
            if (!("GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY" in ::jstatic)) {
                ::jstatic["GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY"] <- null;
                ::jstatic["GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY"];
    }
    function staticSet_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(value) {
        if (::GeographicMapCellHistory.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellHistory);
        ::jstatic["GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GeographicMapCellHistory, ["NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY"]);
    }
    

    function jinit_GeographicMapCellHistory_0() {
        if (::GeographicMapCellHistory.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellHistory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeographicMapCellHistory();
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.visitedList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.init_0();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function getTotalVisited_0() {
        return this.totalVisited;
    }
    

    function getTotalNotVisited_0() {
        return ::jint(this.getSize_0() - this.totalVisited);
    }
    

    function getSize_0() {
        return this.list.size_0();
    }
    

    function trackAll_1(list) {
        local size = list.size_0();
        this.list.ensureCapacity_1(size);
        this.visitedList.ensureCapacity_1(size);
        local geographicMapCellPosition = null;
        for (local index = 0; (index < size); index++) {
            geographicMapCellPosition = list.get_1(index);
            this.track_1(geographicMapCellPosition);
        }
    }
    

    function track_1(geographicMapCellPosition) {
        if (!::jcall(this.list, "contains_1", geographicMapCellPosition)) {
            this.list.add_1(geographicMapCellPosition);
            this.visitedList.add_1(this.booleanFactory.FALSE);
        }
    }
    

    function getTracked_0() {
        return this.list;
    }
    

    function getVisited_0() {
        return this.visitedList;
    }
    

    function getAfterIfNotLast_1(geographicMapCellPosition) {
        local localList = this.list;
        local index = ::jcall(localList, "indexOf_1", geographicMapCellPosition);
        if ((localList.size_0() > ::jint(index + 1))) {
            return localList.get_1(::jint(index + 1));
        }
        return geographicMapCellPosition;
    }
    

    function getFirstUnvisited_0() {
        local localList = this.list;
        local localVisitedList = this.visitedList;
        local size = localVisitedList.size_0();
        local value = null;
        for (local index = 0; (index < size); index++) {
            value = this.visitedList.get_1(index);
            if ((value == this.booleanFactory.FALSE)) {
                return localList.get_1(index);
            }
        }
        return localList.get_1(0);
    }
    

    function getFirstUnvisitedIndex_0() {
        local localVisitedList = this.visitedList;
        local size = localVisitedList.size_0();
        local value = null;
        for (local index = 0; (index < size); index++) {
            value = this.visitedList.get_1(index);
            if ((value == this.booleanFactory.FALSE)) {
                return index;
            }
        }
        return 0;
    }
    

    function getInPathButNotTracked_1(pathList) {
        local inPathButNotTrackedList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local localList = this.list;
        local size = pathList.size_0();
        local geographicMapCellPosition = null;
        for (local index = 0; (index < size); index++) {
            geographicMapCellPosition = pathList.get_1(index);
            if (!::jcall(localList, "contains_1", geographicMapCellPosition)) {
                inPathButNotTrackedList.add_1(geographicMapCellPosition);
            }
        }
        return inPathButNotTrackedList;
    }
    

    function isVisited_1(geographicMapCellPosition) {
        local index = ::jcall(this.list, "indexOf_1", geographicMapCellPosition);
        if ((index != ::jint(-1))) {
            local value = this.visitedList.get_1(index);
            if ((value == this.booleanFactory.TRUE)) {
                return true;
            }
        } else {
        }
        return false;
    }
    

    function visit_1(geographicMapCellPosition) {
        local index = ::jcall(this.list, "indexOf_1", geographicMapCellPosition);
        local value = null;
        if ((index != ::jint(-1))) {
            value = this.visitedList.get_1(index);
            local TRUE = this.booleanFactory.TRUE;
            if ((value != TRUE)) {
                this.visitedList.set_2(index, TRUE);
                this.totalVisited += (this.totalVisited != 2147483647 ? 1 : -4294967295);
                return true;
            }
        } else {
        }
        return false;
    }
    

    function isAllVisited_0() {
        if ((this.totalVisited == ::jint(this.getSize_0() - 1))) {
            return true;
        } else {
            return false;
        }
    }
    

    function isAllVisited2_0() {
        if ((this.totalVisited == this.getSize_0())) {
            return true;
        } else {
            return false;
        }
    }
    

    function isPortionVisited_1(basicDecimal) {
        local size = this.getSize_0();
        local numberRequired = ::jint((::jint(size << (basicDecimal.getScaledFactor_0() & 31))) / ::jint(basicDecimal.getUnscaled_0()));
        local numberNotVisited = ::jint(::jint(this.getSize_0() - 1) - this.totalVisited);
        if ((::jint(size - numberNotVisited) > numberRequired)) {
            return true;
        } else {
            return false;
        }
    }
    

    function reset_0() {
        local localVisitedList = this.visitedList;
        local localFalseBoolean = this.booleanFactory.FALSE;
        local size = localVisitedList.size_0();
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            localVisitedList.set_2(index, localFalseBoolean);
        }
        this.totalVisited = 0;
    }
    

    function paintNotVisitedRelativeToPoint_3(graphics, tiledLayer, point) {
        local x = ::jint(point.getX_0() - tiledLayer.getXP_0());
        local y = ::jint(point.getY_0() - tiledLayer.getYP_0());
        if ((this.halfWidth == 0)) {
            this.halfWidth = ((graphics.getFont_0().stringWidth_1(this.MISSED_INFO) >> (1 & 31)));
        }
        local height = ::jint(2 * this.fontHeight);
        this.animation.paintXY_3(graphics, ::jint(x + this.halfWidth), ::jint(y + (height)));
    }
    

    function paintNotVisited_2(graphics, geographicMapInterface) {
        try {
            this.myFontProcessor.process_1(graphics);
            graphics.setColor_1(this.RED);
            local localVisitedList = this.visitedList;
            local size = localVisitedList.size_0();
            local geographicMapCellPosition = null;
            local isCellVisitedBoolean = null;
            for (local index = size; ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
                geographicMapCellPosition = this.list.get_1(index);
                isCellVisitedBoolean = localVisitedList.get_1(index);
                if (!::jcall(isCellVisitedBoolean, "booleanValue_0")) {
                    this.paintNotVisitedRelativeToPoint_3(graphics, geographicMapInterface.getAllBinaryTiledLayer_0(), geographicMapCellPosition.getPoint_0());
                }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "paintNotVisited", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function init_0() {
        this.list.clear_0();
        this.visitedList.clear_0();
        this.totalVisited = 0;
    }
}


