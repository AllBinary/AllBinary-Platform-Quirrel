// Generated Code Do Not Modify
// package org.allbinary.game.collision

::Collision2DProcessor <- class(::CollisionProcessor) {
    static jclassname = "Collision2DProcessor";
    static jpackage = "org.allbinary.game.collision";
    static jinterfaces = " ";

    function initFields_Collision2DProcessor() {
    }

    function jinit_Collision2DProcessor_0() {
        ::CollisionProcessor.jinit_CollisionProcessor_0.call(this);
        this.initFields_Collision2DProcessor();
        return this;
    }
    

    function isCollision_2(myLayer, myLayer2) {
        if (((((myLayer2.getXP_0() >= myLayer.getX2_0()) || (myLayer2.getYP_0() >= myLayer.getY2_0())) || (myLayer2.getX2_0() <= myLayer.getXP_0())) || (myLayer2.getY2_0() <= myLayer.getYP_0()))) {
            return false;
        } else {
            return true;
        }
    }
}


