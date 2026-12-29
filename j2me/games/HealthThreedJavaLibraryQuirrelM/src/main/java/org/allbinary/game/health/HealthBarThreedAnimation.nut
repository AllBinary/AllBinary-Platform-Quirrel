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
// package org.allbinary.game.health

::HealthBarThreedAnimation <- class(::HealthBarAnimation) {
    static jclassname = "HealthBarThreedAnimation";
    static jpackage = "org.allbinary.game.health";
    static jinterfaces = " ";
    rectangle = null;
    basicColorFactory_pHealthBarThreedAnimation = null;
    object3dProcessor = null;

    function initFields_HealthBarThreedAnimation() {
        ;
        this.basicColorFactory_pHealthBarThreedAnimation = ::BasicColorFactory.getInstance_0();
        this.object3dProcessor = ::Object3dProcessorUtil.getInstance_0().getInstanceObject3dProcessor_0();
    }
    

    function jinit_HealthBarThreedAnimation_2(layerInterface, location) {
        ::HealthBarAnimation.jinit_HealthBarAnimation_2.call(this, layerInterface, location);
        this.initFields_HealthBarThreedAnimation();
        this.basicColor = this.basicColorFactory_pHealthBarThreedAnimation.GREEN;
        this.colorP = ::jcall(this.basicColor, "intValue_0");
        this.rectangle = ::Rectangle().jinit_Rectangle_5(0, 0, 1, 1, this.basicColor);
        this.rectangle.setDoubleSidedEnabled_1(true);
        this.rectangle.setNormalsEnabled_1(false);
        this.rectangle.setTexturesEnabled_1(false);
        return this;
    }
    

    function updateColor_0() {
        local colorBufferList = this.rectangle.getVertices_0().getColor4BufferList_0();
        local size = colorBufferList.size_0();
        for (local index = size; ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            colorBufferList.set_2(index, this.basicColor);
        }
    }
    

    function updateSize_0() {
        local number3dBufferList = this.rectangle.getVertices_0().getPointsOnFacesNumber3dBufferList_0();
        local width = this.x2;
        local height = (this.thickness * 2);
        local segsH = 1;
        local segsW = 1;
        local row = 0;
        local col = 0;
        local w = ::jtofloat(::jint(width / segsW));
        local h = ::jtofloat(::jint(height / segsH));
        local width5 = ::jtofloat(::jfdiv((::jtofloat(width)).tofloat(), ::jtofloat(2.0)));
        local height5 = ::jtofloat(::jfdiv((::jtofloat(height)).tofloat(), ::jtofloat(2.0)));
        local index = 0;
        for (row = 0; (row <= segsH); row += (row != 2147483647 ? 1 : -4294967295)) {
            for (col = 0; (col <= segsW); col += (col != 2147483647 ? 1 : -4294967295)) {
                number3dBufferList.set_4((index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1), ::jtofloat(::jtofloat(::jtofloat(col) * w) - width5), ::jtofloat(::jtofloat(::jtofloat(row) * h) - height5), ::jtofloat(0.0));
            }
        }
    }
    

    function onHealthChange_1(newX2) {
        ::HealthBarAnimation.onHealthChange_1.call(this, newX2);
        this.updateColor_0();
        this.updateSize_0();
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
        local openGLESGraphics = graphics;
        local gl = openGLESGraphics.getGl10_0();
        local viewPosition = this.allbinaryLayer.getViewPosition_0();
        local positionNumber3d = this.rectangle.getPosition_0();
        positionNumber3d.x = -(::jtofloat(viewPosition.getX_0()));
        positionNumber3d.z = -(::jtofloat(viewPosition.getY_0()));
        positionNumber3d.y = (viewPosition.getZ_0() + this.allbinaryLayer.getHeight_0());
        this.object3dProcessor.drawObject_2(gl, this.rectangle);
    }
}


