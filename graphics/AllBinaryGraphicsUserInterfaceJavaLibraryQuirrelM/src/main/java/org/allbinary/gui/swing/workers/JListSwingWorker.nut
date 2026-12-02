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
// package org.allbinary.gui.swing.workers

::JListSwingWorker <- class(::SwingWorker) {
    static jclassname = "JListSwingWorker";
    static jpackage = "org.allbinary.gui.swing.workers";
    static jinterfaces = " ";
    jList = null;
    listModel = null;

    function initFields_JListSwingWorker() {
        this.jList = null;
        this.listModel = null;
    }
    

    function jinit_JListSwingWorker_2(jList, listModel) {
        ::SwingWorker.jinit_SwingWorker_0.call(this);
        this.initFields_JListSwingWorker();
        this.setJList_1(jList);
        this.setListModel_1(listModel);
        return this;
    }
    

    function doInBackground_0() {
        return null;
    }
    

    function done_0() {
        this.getJList_0().setModel_1(this.getListModel_0());
    }
    

    function getJList_0() {
        return this.jList;
    }
    

    function setJList_1(jList) {
        this.jList = jList;
    }
    

    function getListModel_0() {
        return this.listModel;
    }
    

    function setListModel_1(listModel) {
        this.listModel = listModel;
    }
}


