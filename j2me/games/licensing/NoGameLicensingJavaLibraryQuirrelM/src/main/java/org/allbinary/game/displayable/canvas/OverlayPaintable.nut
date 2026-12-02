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
// package org.allbinary.game.displayable.canvas

::OverlayPaintable <- class(::InitUpdatePaintable) {
    static jclassname = "OverlayPaintable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_OverlayPaintable() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_OverlayPaintable_0() {
        ::InitUpdatePaintable.jinit_InitUpdatePaintable_0.call(this);
        this.initFields_OverlayPaintable();
        return this;
    }
    

    function update_0() {
        try {
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function paint_1(graphics) {
    }
}


