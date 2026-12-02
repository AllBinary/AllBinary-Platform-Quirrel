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
// package org.allbinary.graphics.j2me.workarea.canvas

::Grid <- class(::JObject) {
    static jclassname = "Grid";
    static jpackage = "org.allbinary.graphics.j2me.workarea.canvas";
    static jinterfaces = " ";
    grid = null;
    isGridOn = false;
    isGridPossible = false;
    zoom = 0;
    isChanged = false;

    function initFields_Grid() {
        ;
        this.isGridOn = true;
        this.isGridPossible = false;
        this.zoom = 3;
        this.isChanged = true;
    }
    

    function jinit_Grid_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Grid();
        return this;
    }
    

    function jinit_Grid_1(grid) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Grid();
        this.grid = grid.grid;
        this.showGrid_1(grid.isGridOn);
        this.isGridPossible = grid.isGridPossible;
        this.setZoom_1(grid.getZoom_0());
        return this;
    }
    

    function isGridOn_0() {
        return this.isGridOn;
    }
    

    function isGridPossible_0() {
        return this.isGridPossible;
    }
    

    function getGrid_0() {
        return this.grid;
    }
    

    function getZoom_0() {
        return this.zoom;
    }
    

    function showGrid_1(value) {
        this.isGridOn = value;
    }
    

    function setZoom_1(zoom) {
        this.zoom = zoom;
        if ((this.zoom < 1)) {
            zoom = 1;
        }
        this.isChanged = true;
    }
}


