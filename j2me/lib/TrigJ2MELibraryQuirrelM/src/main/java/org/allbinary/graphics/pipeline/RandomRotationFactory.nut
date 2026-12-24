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

::RandomRotationFactory <- class(::JObject) {
    static jclassname = "RandomRotationFactory";
    static jpackage = "org.allbinary.graphics.pipeline";
    static jinterfaces = " ";
    static jclinitstate = [0, "RandomRotationFactory"];
    myRandomFactory = null;
    angleFactory = null;

    function initFields_RandomRotationFactory() {
        this.myRandomFactory = ::MyRandomFactory.getInstance_0();
        this.angleFactory = ::AngleFactory.getInstance_0();
    }

    function jinit_RandomRotationFactory_0() {
        if (::RandomRotationFactory.jclinitstate[0] != 3) ::jclinit(::RandomRotationFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RandomRotationFactory();
        return this;
    }
    function staticGet_instance() {
        if (::RandomRotationFactory.jclinitstate[0] != 3) {
            ::jclinit(::RandomRotationFactory);
            if (!("RandomRotationFactory.instance" in ::jstatic)) {
                ::jstatic["RandomRotationFactory.instance"] <- null;
                ::jstatic["RandomRotationFactory.instance"] <- ::RandomRotationFactory().jinit_RandomRotationFactory_0();
            }
        }
        return ::jstatic["RandomRotationFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::RandomRotationFactory.jclinitstate[0] != 3) ::jclinit(::RandomRotationFactory);
        ::jstatic["RandomRotationFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RandomRotationFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::RandomRotationFactory.staticGet_instance();
    }
    

    function getInstanceList_2(vector, howMuch) {
        local graphicsPipe = ::BasicGraphicsPipeline().jinit_BasicGraphicsPipeline_1(vector);
        graphicsPipe.createMatrix_0();
        graphicsPipe.rotateToAngle_1(this.angleFactory.getAt_1(this.getNextRandomAngle_1(howMuch)));
        return graphicsPipe.getMatrix_0();
    }
    

    function getNextRandomAngle_1(howMuch) {
        return this.myRandomFactory.getNextInt_1(::jint(howMuch * 10));
    }
}


