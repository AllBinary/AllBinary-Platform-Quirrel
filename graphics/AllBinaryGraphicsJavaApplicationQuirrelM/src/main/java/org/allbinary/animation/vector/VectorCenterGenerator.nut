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
// package org.allbinary.animation.vector

::VectorCenterGenerator <- class(::JObject) {
    static jclassname = "VectorCenterGenerator";
    static jpackage = "org.allbinary.animation.vector";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    minX = 0;
    minY = 0;
    maxX = 0;
    maxY = 0;
    dx = 0;
    dy = 0;
    width = 0;
    height = 0;

    function initFields_VectorCenterGenerator() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.minX = ::Integer.staticGet_MAX_VALUE();
        this.minY = ::Integer.staticGet_MAX_VALUE();
        this.maxX = ::Integer.staticGet_MIN_VALUE();
        this.maxY = ::Integer.staticGet_MIN_VALUE();
        this.dx = 0;
        this.dy = 0;
        this.width = 0;
        this.height = 0;
    }
    

    function jinit_VectorCenterGenerator_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VectorCenterGenerator();
        return this;
    }
    

    function calculate_1(hashMap) {
        local graphicItemArray = hashMap.keySet_0().toArray_0();
        local size = graphicItemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = hashMap.get_1(graphicItemArray[index]);
            if ((::jcall(item, "getName_0") == ::LinesGraphicItem.getStaticName_0())) {
                this.getInstance_1(item.getPointsInterface_0().getPoints_0());
            }
        }
        this.logUtil.putF_3(((((((("minX: " + ::jstr(this.minX)) + " minY: ") + ::jstr(this.minY)) + " maxX: ") + ::jstr(this.maxX)) + " maxY: ") + ::jstr(this.maxY)), this, this.commonStrings.GET_INSTANCE);
        this.setWidth_1(::jint(this.maxX - this.minX));
        this.setHeight_1(::jint(this.maxY - this.minY));
        local max = this.getWidth_0();
        if ((this.getHeight_0() > max)) {
            max = this.getHeight_0();
        }
        local middle = ::jint(max / 2);
        local commonLabels = ::CommonLabels.getInstance_0();
        local s = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(commonLabels.WIDTH_LABEL).appendint_1(this.getWidth_0()).append_1(commonLabels.HEIGHT_LABEL).appendint_1(this.getHeight_0()).append_1(" max: ").appendint_1(max).append_1(" middle: ").appendint_1(middle), "toString_0");
        this.logUtil.putF_3(s, this, this.commonStrings.GET_INSTANCE);
        local currentMiddleX = ::jint(this.minX + ::jint(this.getWidth_0() / 2));
        local currentMiddleY = ::jint(this.minY + ::jint(this.getHeight_0() / 2));
        this.dx = ::jint(middle - currentMiddleX);
        this.dy = ::jint(middle - currentMiddleY);
    }
    

    function transform_1(hashMap) {
        this.calculate_1(hashMap);
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(" dx: ").appendint_1(this.dx).append_1(" dy: ").appendint_1(this.dy), "toString_0"), this, this.commonStrings.GET_INSTANCE);
        local graphicItemArray = hashMap.keySet_0().toArray_0();
        local size = graphicItemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = hashMap.get_1(graphicItemArray[index]);
            local list = ::VectorCenterGenerator.translate_3(item.getPointsInterface_0().getPoints_0(), this.dx, this.dy);
            local newPoints = ::Points().jinit_Points_0();
            newPoints.addPoints_1(list);
            item.setPointsInterface_1(newPoints);
        }
    }
    

    function getInstance_1(pointVector) {
        try {
            local size = pointVector.size_0();
            for (local index = 0; (index < size); index++) {
                local point = pointVector.get_1(index);
                if ((point.getX_0() < this.minX)) {
                    this.minX = point.getX_0();
                }
                if ((point.getX_0() > this.maxX)) {
                    this.maxX = point.getX_0();
                }
                if ((point.getY_0() < this.minY)) {
                    this.minY = point.getY_0();
                }
                if ((point.getY_0() > this.maxY)) {
                    this.maxY = point.getY_0();
                }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function translate_3(list, x, y) {
        local graphicsPipe = ::BasicGraphicsPipeline().jinit_BasicGraphicsPipeline_1(list);
        graphicsPipe.createMatrix_0();
        graphicsPipe.translate_2(x, y);
        return graphicsPipe.getMatrix_0();
    }
    

    function getWidth_0() {
        return this.width;
    }
    

    function setWidth_1(width) {
        this.width = width;
    }
    

    function getHeight_0() {
        return this.height;
    }
    

    function setHeight_1(height) {
        this.height = height;
    }
}


