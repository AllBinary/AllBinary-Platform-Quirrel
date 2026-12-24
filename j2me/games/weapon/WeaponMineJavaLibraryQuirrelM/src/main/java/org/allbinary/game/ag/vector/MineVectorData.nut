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
// package org.allbinary.game.ag.vector

::MineVectorData <- class(::JObject) {
    static jclassname = "MineVectorData";
    static jpackage = "org.allbinary.game.ag.vector";
    static jinterfaces = " ";
    static jclinitstate = [0, "MineVectorData"];

    function initFields_MineVectorData() {
    }
    function staticGet_points() {
        if (::MineVectorData.jclinitstate[0] != 3) {
            ::jclinit(::MineVectorData);
            if (!("MineVectorData.points" in ::jstatic)) {
                ::jstatic["MineVectorData.points"] <- null;
                ::jstatic["MineVectorData.points"] <- [[[10, 5], [2, 6], [1000, 1000], [2, 2], [10, 9], [1000, 1000], [10, 2], [2, 9], [1000, 1000], [2, 5], [10, 6], [1000, 1000], [7, 9], [5, 2], [1000, 1000], [7, 2], [5, 9], [1000, 1000]]];
            }
        }
        return ::jstatic["MineVectorData.points"];
    }
    function staticSet_points(value) {
        if (::MineVectorData.jclinitstate[0] != 3) ::jclinit(::MineVectorData);
        ::jstatic["MineVectorData.points"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MineVectorData, ["points"]);
    }
    

    function jinit_MineVectorData_0() {
        if (::MineVectorData.jclinitstate[0] != 3) ::jclinit(::MineVectorData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MineVectorData();
        return this;
    }
}


