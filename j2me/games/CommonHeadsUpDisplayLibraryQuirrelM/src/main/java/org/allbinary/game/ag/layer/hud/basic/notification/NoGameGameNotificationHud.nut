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
// package org.allbinary.game.ag.layer.hud.basic.notification

::NoGameGameNotificationHud <- class(::GameNotificationHud) {
    static jclassname = "NoGameGameNotificationHud";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic.notification";
    static jinterfaces = " ";

    function initFields_NoGameGameNotificationHud() {
    }
    

    function jinit_NoGameGameNotificationHud_0() {
        ::GameNotificationHud.jinit_GameNotificationHud_4.call(this, ::BasicHudFactory.getInstance_0().TOPCENTER, ::BasicHudFactory.getInstance_0().HORIZONTAL, 2, ::BasicColorFactory.getInstance_0().RED);
        this.initFields_NoGameGameNotificationHud();
        this.updateMaxWidth = 40;
        this.updateMaxHeight = 14;
        return this;
    }
}


