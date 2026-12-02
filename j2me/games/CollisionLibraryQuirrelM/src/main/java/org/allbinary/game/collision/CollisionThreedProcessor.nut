// Generated Code Do Not Modify
// package org.allbinary.game.collision

::CollisionThreedProcessor <- class(::CollisionProcessor) {
    static jclassname = "CollisionThreedProcessor";
    static jpackage = "org.allbinary.game.collision";
    static jinterfaces = " ";

    function initFields_CollisionThreedProcessor() {
    }

    function jinit_CollisionThreedProcessor_0() {
        ::CollisionProcessor.jinit_CollisionProcessor_0.call(this);
        this.initFields_CollisionThreedProcessor();
        return this;
    }
    

    function isCollision_2(myLayer, myLayer2) {
        if (((((((myLayer2.getXP_0() >= myLayer.getX2_0()) || (myLayer2.getYP_0() >= myLayer.getY2_0())) || (myLayer2.getX2_0() <= myLayer.getXP_0())) || (myLayer2.getY2_0() <= myLayer.getYP_0())) || (myLayer2.getZP_0() < myLayer.getZ2_0())) || (myLayer2.getZ2_0() > myLayer.getZP_0()))) {
            return false;
        } else {
            return true;
        }
    }
}


