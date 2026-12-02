// Generated Code Do Not Modify
// package org.allbinary.animation.vector

::ARectangleFilledAnimation <- class(::RectangleFilledAnimation) {
    static jclassname = "ARectangleFilledAnimation";
    static jpackage = "org.allbinary.animation.vector";
    static jinterfaces = " ";
    x = 0;
    y = 0;

    function initFields_ARectangleFilledAnimation() {
        this.x = 0;
        this.y = 0;
    }
    

    function jinit_ARectangleFilledAnimation_0() {
        ::RectangleFilledAnimation.jinit_RectangleFilledAnimation_3.call(this, 0, 0, ::BasicColorFactory.getInstance_0().BLACK);
        this.initFields_ARectangleFilledAnimation();
        return this;
    }
    

    function nextFrame_0() {
    }
    

    function paintXY_3(graphics, unusedX, unusedY) {
        ::RectangleFilledAnimation.paintXY_3.call(this, graphics, this.x, this.y);
    }
}


