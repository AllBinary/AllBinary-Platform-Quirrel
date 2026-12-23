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
// package org.allbinary.input.automation.module.game

::GraphicsAnalysisUtil <- class(::JObject) {
    static jclassname = "GraphicsAnalysisUtil";
    static jpackage = "org.allbinary.input.automation.module.game";
    static jinterfaces = " ";

    function initFields_GraphicsAnalysisUtil() {
    }
    function staticGet_MAX() {
        if (!("GraphicsAnalysisUtil.MAX" in ::jstatic)) {
            ::jstatic["GraphicsAnalysisUtil.MAX"] <- 0;
            ::jstatic["GraphicsAnalysisUtil.MAX"] <- 122;
        }
        return ::jstatic["GraphicsAnalysisUtil.MAX"];
    }
    function staticSet_MAX(value) {
        ::jstatic["GraphicsAnalysisUtil.MAX"] <- value;
        return value;
    };
    

    function jinit_GraphicsAnalysisUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GraphicsAnalysisUtil();
        return this;
    }
    

    function getNominator_4(bufferedImage, min_x, max_x, y) {
        for (local index = ::jcall(max_x, "intValue_0"); (index > ::jcall(min_x, "intValue_0")); index -= (index >= -2147483647 ? 1 : 1 - 4294967296)) {
            local colorInteger = ::Integer.valueOf_1(bufferedImage.getRGB_2(index, ::jcall(y, "intValue_0")));
            local automaticCacheInterface = ::ColorCacheFactory.getInstance_0();
            local colorCacheable = automaticCacheInterface.get_1(colorInteger);
            local color = colorCacheable.getColor_0();
            if ((((color.getRed_0() < ::GraphicsAnalysisUtil.staticGet_MAX()) && (color.getGreen_0() < ::GraphicsAnalysisUtil.staticGet_MAX())) && (color.getBlue_0() < ::GraphicsAnalysisUtil.staticGet_MAX()))) {
            } else {
                return (::jint(index - ::jcall(min_x, "intValue_0"))).tofloat();
            }
        }
        return 0.0;
    }
}


