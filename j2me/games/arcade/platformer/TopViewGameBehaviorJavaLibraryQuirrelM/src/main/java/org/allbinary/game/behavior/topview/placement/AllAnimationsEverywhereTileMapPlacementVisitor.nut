/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview.placement

::AllAnimationsEverywhereTileMapPlacementVisitor <- class(::TileMapPlacementVisitor) {
    static jclassname = "AllAnimationsEverywhereTileMapPlacementVisitor";
    static jpackage = "org.allbinary.game.behavior.topview.placement";
    static jinterfaces = " ";

    function initFields_AllAnimationsEverywhereTileMapPlacementVisitor() {
    }

    function jinit_AllAnimationsEverywhereTileMapPlacementVisitor_0() {
        ::TileMapPlacementVisitor.jinit_TileMapPlacementVisitor_0.call(this);
        this.initFields_AllAnimationsEverywhereTileMapPlacementVisitor();
        return this;
    }
    

    function visit_2(lastMap, mapData) {
        local size = mapData.len();
        local size2 = ::jint(mapData[0].len() - 7);
        for (local index = 0; (index < size); index++) {
            for (local index2 = 0; (index2 < size2); index2 += (index2 <= 2147483640 ? 7 : 7 - 4294967296)) {
                mapData[index][index2] = 1;
                mapData[index][::jint(index2 + 1)] = 17;
                mapData[index][::jint(index2 + 2)] = 33;
                mapData[index][::jint(index2 + 3)] = 49;
                mapData[index][::jint(index2 + 4)] = 65;
                mapData[index][::jint(index2 + 5)] = 81;
                mapData[index][::jint(index2 + 6)] = 97;
            }
        }
    }
}


