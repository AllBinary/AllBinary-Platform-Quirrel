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
// package org.allbinary.game.media.graphics.geography.map.racetrack

::SimplePathFinderGraphVisitorFactory <- class(::PathFinderGraphVisitorFactoryBase) {
    static jclassname = "SimplePathFinderGraphVisitorFactory";
    static jpackage = "org.allbinary.game.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    edgeMinimum = 0;
    minPathWeight = 0;
    maxPathWeight = 0;

    function initFields_SimplePathFinderGraphVisitorFactory() {
        ;
        ;
        ;
    }
    

    function jinit_SimplePathFinderGraphVisitorFactory_3(edgeMinimum, minPathWeight, maxPathWeight) {
        ::PathFinderGraphVisitorFactoryBase.jinit_PathFinderGraphVisitorFactoryBase_0.call(this);
        this.initFields_SimplePathFinderGraphVisitorFactory();
        this.edgeMinimum = edgeMinimum;
        this.minPathWeight = minPathWeight;
        this.maxPathWeight = maxPathWeight;
        return this;
    }
    

    function getInstance_1(geographicMapInterface) {
        return ::BasePathFinderGraphVisitor().jinit_BasePathFinderGraphVisitor_4(geographicMapInterface, this.edgeMinimum, this.minPathWeight, this.maxPathWeight);
    }
}


