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
// package org.allbinary.animation.image

::AnimationFactoryInitializationVisitor <- class(::JObject) {
    static jclassname = "AnimationFactoryInitializationVisitor";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    width = 0;
    height = 0;
    dx = 0;
    dy = 0;
    originalDx = 0;
    originalDy = 0;

    function initFields_AnimationFactoryInitializationVisitor() {
        this.width = 0;
        this.height = 0;
        this.dx = 0;
        this.dy = 0;
        this.originalDx = 0;
        this.originalDy = 0;
    }

    function jinit_AnimationFactoryInitializationVisitor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AnimationFactoryInitializationVisitor();
        return this;
    }
    

    function visit_0() {
    }
    

    function toString_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        local commonLabels = ::CommonLabels.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::PositionStrings.getInstance_0().DX_LABEL).appendfloat_1(::jtofloat(this.dx));
        stringBuffer.append_1(::PositionStrings.getInstance_0().DY_LABEL).appendfloat_1(::jtofloat(this.dy));
        stringBuffer.append_1(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint_1(this.width);
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint_1(this.height);
        return ::jcall(stringBuffer, "toString_0");
    }
}


