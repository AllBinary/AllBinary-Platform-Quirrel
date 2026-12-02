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
// package org.allbinary.graphics.pipeline

::GraphicsPipeline <- class(::BasicGraphicsPipeline) {
    static jclassname = "GraphicsPipeline";
    static jpackage = "org.allbinary.graphics.pipeline";
    static jinterfaces = " ";

    function initFields_GraphicsPipeline() {
    }
    

    function jinit_GraphicsPipeline_1(points) {
        ::BasicGraphicsPipeline.jinit_BasicGraphicsPipeline_1.call(this, points);
        this.initFields_GraphicsPipeline();
        return this;
    }
    

    function rotateTheta_1(aTheta) {
        local newVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = this.pointBasicArrayList.size_0();
        for (local index = 0; (index < size); index++) {
            local secondPoint = this.pointBasicArrayList.get_1(index);
            local secondX = ((((secondPoint.getX_0()).tofloat() * ::Math.cos_1(aTheta))) - (((secondPoint.getY_0()).tofloat() * ::Math.sin_1(aTheta))));
            local secondY = ((((secondPoint.getX_0()).tofloat() * ::Math.sin_1(aTheta))) + (((secondPoint.getY_0()).tofloat() * ::Math.cos_1(aTheta))));
            local point = ::PointFactory.getInstance_0().createXY_2((::jd2i(secondX)), (::jd2i(secondY)));
            newVector.add_1(point);
        }
        this.pointBasicArrayList = newVector;
    }
}


