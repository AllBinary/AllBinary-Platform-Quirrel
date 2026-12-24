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

::GeographicPathFinderBase <- class(::JObject) {
    static jclassname = "GeographicPathFinderBase";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " ";
    static jclinitstate = [0, "GeographicPathFinderBase"];
    commonStrings = null;

    function initFields_GeographicPathFinderBase() {
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_GeographicPathFinderBase_0() {
        if (::GeographicPathFinderBase.jclinitstate[0] != 3) ::jclinit(::GeographicPathFinderBase);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeographicPathFinderBase();
        return this;
    }
    function staticGet_NULL_GEOGRAPHIC_PATH_FINDER_BASE() {
        if (::GeographicPathFinderBase.jclinitstate[0] != 3) {
            ::jclinit(::GeographicPathFinderBase);
            if (!("GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE" in ::jstatic)) {
                ::jstatic["GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE"] <- null;
                ::jstatic["GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE"] <- ::GeographicPathFinderBase().jinit_GeographicPathFinderBase_0();
            }
        }
        return ::jstatic["GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE"];
    }
    function staticSet_NULL_GEOGRAPHIC_PATH_FINDER_BASE(value) {
        if (::GeographicPathFinderBase.jclinitstate[0] != 3) ::jclinit(::GeographicPathFinderBase);
        ::jstatic["GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GeographicPathFinderBase, ["NULL_GEOGRAPHIC_PATH_FINDER_BASE"]);
    }
    

    function searchTotalPath_3(startPathFindingNodeList, endPathFindingNodeList, totalPaths) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function searchTotalPathN_4(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


