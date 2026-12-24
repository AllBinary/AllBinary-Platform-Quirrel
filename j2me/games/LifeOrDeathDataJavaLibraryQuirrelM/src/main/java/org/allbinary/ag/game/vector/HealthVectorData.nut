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
// package org.allbinary.ag.game.vector

::HealthVectorData <- class(::JObject) {
    static jclassname = "HealthVectorData";
    static jpackage = "org.allbinary.ag.game.vector";
    static jinterfaces = " ";
    static jclinitstate = [0, "HealthVectorData"];

    function initFields_HealthVectorData() {
    }

    function jinit_HealthVectorData_0() {
        if (::HealthVectorData.jclinitstate[0] != 3) ::jclinit(::HealthVectorData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HealthVectorData();
        return this;
    }
    function staticGet_points() {
        if (::HealthVectorData.jclinitstate[0] != 3) {
            ::jclinit(::HealthVectorData);
            if (!("HealthVectorData.points" in ::jstatic)) {
                ::jstatic["HealthVectorData.points"] <- null;
                ::jstatic["HealthVectorData.points"] <- [[[2, 1], [3, 2], [3, 2], [4, 1], [4, 1], [5, 1], [5, 1], [6, 2], [6, 2], [6, 3], [6, 3], [3, 6], [3, 6], [0, 3], [0, 3], [0, 2], [0, 2], [1, 1], [1, 1], [2, 1], [1000, 1000]]];
            }
        }
        return ::jstatic["HealthVectorData.points"];
    }
    function staticSet_points(value) {
        if (::HealthVectorData.jclinitstate[0] != 3) ::jclinit(::HealthVectorData);
        ::jstatic["HealthVectorData.points"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HealthVectorData, ["points"]);
    }
}


