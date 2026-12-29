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
// package org.allbinary.media.graphics.geography.pathfinding

::StaticPathGenerator <- class(::JObject) {
    static jclassname = "StaticPathGenerator";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " PathGeneratorInterface ";
    logUtil = null;
    basicArrayListUtil = null;

    function initFields_StaticPathGenerator() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicArrayListUtil = ::BasicArrayListUtil.getInstance_0();
    }
    

    function jinit_StaticPathGenerator_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StaticPathGenerator();
        ::PreLogUtil.put_3("Using Static Path Finding", this, ::CommonStrings.getInstance_0().CONSTRUCTOR);
        return this;
    }
    

    function init_2(geographicMapInterface, totalPaths) {
    }
    

    function getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2(geographicMapCellPositionFactory, pathList) {
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = pathList.size_0();
        local basicGeographicMapCellPosition = null;
        local geographicMapCellPosition = null;
        for (local index = 0; (index < size); index++) {
            basicGeographicMapCellPosition = pathList.get_1(index);
            geographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(basicGeographicMapCellPosition.getColumn_0(), basicGeographicMapCellPosition.getRow_0());
            list.add_1(geographicMapCellPosition);
        }
        return list;
    }
    

    function createList_4(geographicMapInterface, geographicMapCellHistory, pathFindingInfo, totalPaths) {
        local commonStrings = ::CommonStrings.getInstance_0();
        try {
            local pathCacheFactory = ::PathCacheFactory.getInstance_0();
            local mapIdInteger = geographicMapInterface.getAllBinaryTiledLayer_0().getDataId_0();
            local list = pathCacheFactory.getOrCreate_1(mapIdInteger);
            if ((list == this.basicArrayListUtil.getImmutableInstance_0())) {
                list = ::BasicArrayListD().jinit_BasicArrayListD_0();
                local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
                local geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0();
                local id = (::GeographicPathData.getInstance_0().OFFSET + ::jcall(mapIdInteger, "intValue_0"));
                local basicList = pathCacheFactory.getOrCreate_1(smallIntegerSingletonFactory.getAt_1(id));
                local size = basicList.size_0();
                local pathList = null;
                for (local index = 0; (index < size); index++) {
                    pathList = this.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2(geographicMapCellPositionFactory, basicList.get_1(index));
                    list.add_1(pathList);
                }
                pathCacheFactory.add_2(mapIdInteger, list);
                pathCacheFactory.remove_1(smallIntegerSingletonFactory.getAt_1(id));
            }
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Using Cached Path(s): ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", list)), "toString_0"), this, commonStrings.GET_INSTANCE);
            return list;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            return ::BasicArrayListD().jinit_BasicArrayListD_0();
            } else {
                throw jcaught0;
            }
        }
    }
}


