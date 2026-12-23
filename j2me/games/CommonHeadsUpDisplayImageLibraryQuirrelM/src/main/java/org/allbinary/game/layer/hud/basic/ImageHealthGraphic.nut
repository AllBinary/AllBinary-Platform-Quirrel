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
// package org.allbinary.game.layer.hud.basic

::ImageHealthGraphic <- class(::HealthGraphic) {
    static jclassname = "ImageHealthGraphic";
    static jpackage = "org.allbinary.game.layer.hud.basic";
    static jinterfaces = " ";
    image = null;

    function initFields_ImageHealthGraphic() {
        ;
    }
    

    function jinit_ImageHealthGraphic_4(animationInterface, healthInterface, location, direction) {
        ::HealthGraphic.jinit_HealthGraphic_4.call(this, animationInterface, healthInterface, location, direction);
        this.initFields_ImageHealthGraphic();
        this.image = ::jnewarray(this.healthInterface.getMaxHealth_0(), null);
        local imageCacheFactory = ::ImageCacheFactory.getInstance_0();
        for (local numOfHealth = 0; (numOfHealth <= this.max); numOfHealth += (numOfHealth != 2147483647 ? 1 : -4294967295)) {
            this.image[numOfHealth] = imageCacheFactory.get_3(this, ::jint(numOfHealth + ::jint(1 * 10)), 10);
        }
        for (local numOfHealth = 0; (numOfHealth <= this.max); numOfHealth += (numOfHealth != 2147483647 ? 1 : -4294967295)) {
            for (local index = 0; (index < numOfHealth); index++) {
                this.animationInterface.paint_3(this.image[numOfHealth].getGraphics_0(), ::jint(numOfHealth * 10), 0);
            }
        }
        return this;
    }
    

    function paint_1(graphics) {
        graphics.drawImage_4(this.image[this.max], this.x, this.y, ::Anchor.staticGet_TOP_LEFT());
    }
}


