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
// package org.allbinary.content

::NotificationBuilderAPI23 <- class(::NotificationBuilder) {
    static jclassname = "NotificationBuilderAPI23";
    static jpackage = "org.allbinary.content";
    static jinterfaces = " ";

    function initFields_NotificationBuilderAPI23() {
    }

    function jinit_NotificationBuilderAPI23_0() {
        ::NotificationBuilder.jinit_NotificationBuilder_0.call(this);
        this.initFields_NotificationBuilderAPI23();
        return this;
    }
    

    function build_5(context, command, message, integer, pendingIntent) {
        local notification = ::Builder().jinit_Builder_1(context).setSmallIcon_1(::jcall(integer, "intValue_0")).setTicker_1(message).setWhen_1(::System.currentTimeMillis_0()).setContentTitle_1(command.getLabel_0()).setContentText_1(message).setContentIntent_1(pendingIntent).build_0();
        return notification;
    }
}


