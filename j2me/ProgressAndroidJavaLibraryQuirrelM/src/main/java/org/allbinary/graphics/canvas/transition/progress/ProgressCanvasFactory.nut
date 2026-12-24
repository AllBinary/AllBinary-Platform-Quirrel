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
// package org.allbinary.graphics.canvas.transition.progress

::ProgressCanvasFactory <- class(::JObject) {
    static jclassname = "ProgressCanvasFactory";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " ";
    static jclinitstate = [0, "ProgressCanvasFactory"];

    function initFields_ProgressCanvasFactory() {
    }

    function jinit_ProgressCanvasFactory_0() {
        if (::ProgressCanvasFactory.jclinitstate[0] != 3) ::jclinit(::ProgressCanvasFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ProgressCanvasFactory();
        return this;
    }
    function staticGet_PROGRESS_FORM_SCREEN() {
        if (::ProgressCanvasFactory.jclinitstate[0] != 3) {
            ::jclinit(::ProgressCanvasFactory);
            if (!("ProgressCanvasFactory.PROGRESS_FORM_SCREEN" in ::jstatic)) {
                ::jstatic["ProgressCanvasFactory.PROGRESS_FORM_SCREEN"] <- null;
                ::jstatic["ProgressCanvasFactory.PROGRESS_FORM_SCREEN"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["ProgressCanvasFactory.PROGRESS_FORM_SCREEN"];
    }
    function staticSet_PROGRESS_FORM_SCREEN(value) {
        if (::ProgressCanvasFactory.jclinitstate[0] != 3) ::jclinit(::ProgressCanvasFactory);
        ::jstatic["ProgressCanvasFactory.PROGRESS_FORM_SCREEN"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ProgressCanvasFactory, ["PROGRESS_FORM_SCREEN"]);
    }
    

    function getInstance_0() {
        if (::ProgressCanvasFactory.jclinitstate[0] != 3) ::jclinit(::ProgressCanvasFactory);
        if ((::ProgressCanvasFactory.staticGet_PROGRESS_FORM_SCREEN() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::ProgressCanvasFactory.staticSet_PROGRESS_FORM_SCREEN(::AndroidBasicTitleProgressBar().jinit_AndroidBasicTitleProgressBar_3(::StringUtil.getInstance_0().EMPTY_STRING, ::BasicColorFactory.getInstance_0().BLACK, ::BasicColorFactory.getInstance_0().WHITE));
        }
        return ::ProgressCanvasFactory.staticGet_PROGRESS_FORM_SCREEN();
    }
    

    function getLazyInstance_0() {
        if (::ProgressCanvasFactory.jclinitstate[0] != 3) ::jclinit(::ProgressCanvasFactory);
        return ::NullPaintable.getInstance_0();
    }
}


