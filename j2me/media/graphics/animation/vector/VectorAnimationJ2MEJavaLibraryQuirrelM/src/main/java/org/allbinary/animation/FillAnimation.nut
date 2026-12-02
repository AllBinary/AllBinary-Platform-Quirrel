// Generated Code Do Not Modify
// package org.allbinary.animation

::FillAnimation <- class(::IndexedAnimation) {
    static jclassname = "FillAnimation";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    pixelBuffer = null;
    width = 0;
    height = 0;

    function initFields_FillAnimation() {
        ;
        ;
        ;
    }
    

    function jinit_FillAnimation_4(pixelBuffer, width, height, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_FillAnimation();
        this.width = 100;
        this.height = 100;
        this.pixelBuffer = pixelBuffer;
        return this;
    }
    

    function setBasicColorP_1(basicColor) {
        local changed = false;
        if (((this.getBasicColorP_0() == null) || (::jcall(this.getBasicColorP_0(), "intValue_0") != ::jcall(basicColor, "intValue_0")))) {
            changed = true;
        }
        ::IndexedAnimation.setBasicColorP_1.call(this, basicColor);
        if (changed) {
            this.updateModifiers_0();
        }
    }
    

    function changeBasicColor_1(basicColor) {
        local changed = false;
        if (((this.getChangeBasicColor_0() == null) || (::jcall(this.getChangeBasicColor_0(), "intValue_0") != ::jcall(basicColor, "intValue_0")))) {
            changed = true;
        }
        ::IndexedAnimation.changeBasicColor_1.call(this, basicColor);
        if (changed) {
            this.updateModifiers_0();
        }
    }
    

    function setAlpha_1(alpha) {
        local changed = false;
        if ((this.alphaP != alpha)) {
            changed = true;
        }
        ::IndexedAnimation.setAlpha_1.call(this, alpha);
        if (changed) {
            this.updateModifiers_0();
        }
    }
    

    function setScale_2(scaleX, scaleY) {
    }
    

    function setMaxScale_2(maxScaleX, maxScaleY) {
    }
    

    function updateModifiers_0() {
    }
    

    function paint_1(g) {
        g.drawRGB_8(this.pixelBuffer, 0, this.width, 0, 0, this.width, this.height, true);
    }
}


