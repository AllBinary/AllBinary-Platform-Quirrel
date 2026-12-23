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

::PropsTileMapPlacementVisitor <- class(::TileMapPlacementVisitor) {
    static jclassname = "PropsTileMapPlacementVisitor";
    static jpackage = "org.allbinary.game.behavior.topview.placement";
    static jinterfaces = " ";
    logUtil = null;
    randomFactory = null;

    function initFields_PropsTileMapPlacementVisitor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.randomFactory = ::MyRandomFactory.getInstance_0();
    }

    function jinit_PropsTileMapPlacementVisitor_0() {
        ::TileMapPlacementVisitor.jinit_TileMapPlacementVisitor_0.call(this);
        this.initFields_PropsTileMapPlacementVisitor();
        return this;
    }
    

    function visit_2(lastMap, mapData) {
        local layerIndex = 0;
        local tileLayer = (lastMap.getLayer_1(layerIndex));
        local mapArray = tileLayer.getMapArray_0();
        local size = mapData.len();
        local size2 = mapData[0].len();
        for (local index = 0; (index < size); index++) {
            for (local index2 = 0; (index2 < size2); index2++) {
                if ((mapArray[index][index2] == 14)) {
                } else {
                    this.visit2_4(mapArray, mapData, index, index2);
                }
                if (((index % 7) == 0)) {
                    if ((mapArray[index][index2] == 19)) {
                        local randomInt = this.randomFactory.getAbsoluteNextIntAllowZero_1(3);
                        if ((randomInt == 0)) {
                            mapData[index][index2] = 1;
                        } else if ((randomInt == 1)) {
                            mapData[index][index2] = 81;
                        } else if ((randomInt == 2)) {
                            mapData[index][index2] = 97;
                        }
                    } else if ((mapArray[index][index2] == 17)) {
                        local randomInt = this.randomFactory.getAbsoluteNextIntAllowZero_1(3);
                        if ((randomInt == 0)) {
                            mapData[index][index2] = 17;
                        } else if ((randomInt == 1)) {
                            mapData[index][index2] = 81;
                        } else if ((randomInt == 2)) {
                            mapData[index][index2] = 97;
                        }
                    }
                }
                if (((index2 % 7) == 0)) {
                    if ((mapArray[index][index2] == 34)) {
                        local randomInt = this.randomFactory.getAbsoluteNextIntAllowZero_1(4);
                        if ((randomInt == 0)) {
                            mapData[index][index2] = 33;
                        } else if ((randomInt == 1)) {
                            mapData[index][index2] = 65;
                        } else if ((randomInt == 2)) {
                            mapData[index][index2] = 81;
                        } else if ((randomInt == 3)) {
                            mapData[index][index2] = 97;
                        }
                    }
                }
            }
        }
    }
    

    function visit2_4(mapArray, mapData, index, index2) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local countX = 0;
        local countY = 0;
        local index3 = ::jint(index - 1);
        for (local index4 = ::jint(index2 - 1); (index4 > 0); index4--) {
            index3 -= (index3 != -2147483648 ? 1 : -4294967295);
            if (((index3 < 0) || (index4 < 0))) {
                return;
            }
            if (((mapArray[index3][index4] != 14) || (mapData[index3][index4] != 0))) {
                if (((countX > 10) && (countY > 10))) {
                    for (local index5 = ::jint(index3 + 1); (index5 < ::jint(index - 1)); index5++) {
                        for (local index6 = ::jint(index4 + 1); (index6 < ::jint(index2 - 1)); index6++) {
                            if (((mapArray[index5][index6] != 14) || (mapData[index5][index6] != 0))) {
                                return;
                            }
                        }
                    }
                    local x = ::jint(index - ((countX / 2)));
                    local y = ::jint(index2 - ((countY / 2)));
                    if (((((x >= 0) && (y >= 0)) && (x < mapData.len())) && (y < mapData[0].len()))) {
                    }
                }
                return;
            }
            countY += (countY != 2147483647 ? 1 : -4294967295);
            countX += (countX != 2147483647 ? 1 : -4294967295);
        }
    }
}


