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

::GeographicMapCellPositionFactory <- class(::GeographicMapCellPositionBaseFactory) {
    static jclassname = "GeographicMapCellPositionFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    static jclinitstate = [0, "GeographicMapCellPositionFactory"];
    logUtil = null;

    function initFields_GeographicMapCellPositionFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_GeographicMapCellPositionFactory_0() {
        if (::GeographicMapCellPositionFactory.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellPositionFactory);
        ::GeographicMapCellPositionBaseFactory.jinit_GeographicMapCellPositionBaseFactory_0.call(this);
        this.initFields_GeographicMapCellPositionFactory();
        return this;
    }
    function staticGet_hashtable() {
        if (::GeographicMapCellPositionFactory.jclinitstate[0] != 3) {
            ::jclinit(::GeographicMapCellPositionFactory);
            if (!("GeographicMapCellPositionFactory.hashtable" in ::jstatic)) {
                ::jstatic["GeographicMapCellPositionFactory.hashtable"] <- null;
                ::jstatic["GeographicMapCellPositionFactory.hashtable"] <- ::StdUtil.getInstance_0().createHashtable_0();
            }
        }
        return ::jstatic["GeographicMapCellPositionFactory.hashtable"];
    }
    function staticSet_hashtable(value) {
        if (::GeographicMapCellPositionFactory.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellPositionFactory);
        ::jstatic["GeographicMapCellPositionFactory.hashtable"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GeographicMapCellPositionFactory, ["hashtable"]);
    }
    

    function getInstance_1(geographicMapInterface) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        local geographicMapCellPositionFactoryCanBeNull = ::GeographicMapCellPositionFactory.staticGet_hashtable().get_1(allBinaryTiledLayer.getDataId_0());
        if ((geographicMapCellPositionFactoryCanBeNull == null)) {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Creating GeographicMapCellPositionFactory for TileLayer: ").appendint_1(::jcall(allBinaryTiledLayer.getDataId_0(), "intValue_0")), "toString_0"), this, commonStrings.GET_INSTANCE);
            geographicMapCellPositionFactoryCanBeNull = ::BasicGeographicMapCellPositionFactory().jinit_BasicGeographicMapCellPositionFactory_1(geographicMapInterface);
            ::GeographicMapCellPositionFactory.staticGet_hashtable().put_2(allBinaryTiledLayer.getDataId_0(), geographicMapCellPositionFactoryCanBeNull);
            return geographicMapCellPositionFactoryCanBeNull;
        } else {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Reusing GeographicMapCellPositionFactory for TileLayer: ").appendint_1(::jcall(allBinaryTiledLayer.getDataId_0(), "intValue_0")), "toString_0"), this, commonStrings.GET_INSTANCE);
            return geographicMapCellPositionFactoryCanBeNull;
        }
    }
    

    function getHashtable_0() {
        return ::GeographicMapCellPositionFactory.staticGet_hashtable();
    }
}


