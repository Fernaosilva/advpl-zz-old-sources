// ######################################################################################
// Projeto: BI-FW - Framework para BI
// Modulo : Main
// Fonte  : bifwThemes - Aplicadores de temas para o "TotvsSmartClient"
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "bifwIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} p11Theme
Aplicação do tema padrão 

@author		0548 - Alan Cândido
@version	P11
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
function p11Theme()
  local cButtonFocal := cButton := cCombo := cGet := cRadio := cCheck := cScrollDef := cListBox := cTree := ""
  local cScroll := cMultiget := cMeter := cTBrowse := cSpinBox := cToolBox := cBar := cPanel := cMenuBar := cMenu := ""
  local cMsgBar := ""
  local clBorder := " #d6e3ee"
  local clBackGround := "#FFFFFF"
  local clMenuBar := "#00FF00"
  local clMnItBack := "#FFFFFF"
  local clMnItBorda := " #d6e3ee"
  local cUniversal := ""
  
  cUniversal += "* { font-family: bold 'Verdana' }"
  cUniversal += "* { font-size: 22px; }"
  cUniversal += "* { font-color: #024670; }"

  
  cButtonFocal := "QPushButton { font-family: bold 'Verdana' }"
  cButtonFocal += "QPushButton { font-size: 11px; }"
  cButtonFocal += "QPushButton { color: #FFFFFF } "
  cButtonFocal += "QPushButton { border-image: url(rpo:fw_btn_focal.png) 3 3 3 3 stretch }"
  cButtonFocal += "QPushButton { border-top-width: 3px }"
  cButtonFocal += "QPushButton { border-left-width: 3px }"
  cButtonFocal += "QPushButton { border-right-width: 3px }"
  cButtonFocal += "QPushButton { border-bottom-width: 3px }"
  cButtonFocal += "QPushButton:pressed { color: #FFFFFF } "
  cButtonFocal += "QPushButton:pressed { border-image: url(rpo:fw_btn_pressed.png) 3 3 3 3 stretch }"                 
  cButtonFocal += "QPushButton:pressed { border-top-width: 3px }"                                                                                                                                         
  cButtonFocal += "QPushButton:pressed { border-left-width: 3px }"
  cButtonFocal += "QPushButton:pressed { border-right-width: 3px }"
  cButtonFocal += "QPushButton:pressed { border-bottom-width: 3px }"

  cButton := "QPushButton { font: bold 'Verdana' }"
  cButton += "QPushButton { font-size: 11px; }"
  cButton += "QPushButton { color: #024670 } "
  cButton += "QPushButton { border-image: url(rpo:fw_btn_normal.png) 3 3 3 3 stretch }"
  cButton += "QPushButton { border-top-width: 3px }"
  cButton += "QPushButton { border-left-width: 3px }"
  cButton += "QPushButton { border-right-width: 3px }"
  cButton += "QPushButton { border-bottom-width: 3px }"
  cButton += "QPushButton:pressed {      color: #FFFFFF } "
  cButton += "QPushButton:pressed {      border-image: url(rpo:fw_btn_pressed.png) 3 3 3 3 stretch }"                
  cButton += "QPushButton:pressed {      border-top-width: 3px }"
  cButton += "QPushButton:pressed {      border-left-width: 3px }"
  cButton += "QPushButton:pressed {      border-right-width: 3px }"
  cButton += "QPushButton:pressed {      border-bottom-width: 3px }"
  
  cCombo := "QComboBox { font: bold 'Verdana' }"
  cCombo += "QComboBox { font-size: 11px }"
  cCombo += "QComboBox { color: #2462a6 }"
  cCombo += "QComboBox { background-color: #ffffff }"
  cCombo += "QComboBox { min-height: 17px }"
  cCombo += "QComboBox { min-height: 17px }"
  cCombo += "QComboBox { padding-left: 0px }"
  cCombo += "QComboBox { border-style: solid }"
  cCombo += "QComboBox { border-image: url(rpo:fw_combobox_get_normal.png) 2 2 2 2 round }"
  cCombo += "QComboBox { border-width: 2px }"
  cCombo += "QComboBox:hover { color: #ffffff }"
  cCombo += "QComboBox:hover { border-style: solid }"
  cCombo += "QComboBox:hover { border-image: url(rpo:fw_combobox_get_hover.png) 2 2 2 2 round }"
  cCombo += "QComboBox:hover { border-width: 2px }"
  cCombo += "QComboBox:focus { color: #ffffff }"
  cCombo += "QComboBox:focus { border-style: solid }"
  cCombo += "QComboBox:focus { border-image: url(rpo:fw_combobox_get_selected.png) 2 2 2 2 round }"
  cCombo += "QComboBox:focus { border-width: 2px }"
  cCombo += "QComboBox::down-arrow{ image: url( rpo:fw_combobox_arrow_normal.png);}"
  cCombo += "QComboBox::down-arrow:pressed { image: url( rpo:fw_combobox_arrow_pressed.png);}"
  cCombo += "QComboBox::drop-down{ subcontrol-origin:padding; }"
  cCombo += "QComboBox::drop-down{ subcontrol-position:top right; }"
  cCombo += "QComboBox::drop-down{ width:17px; }"
  cCombo += "QComboBox::drop-down{ border-left-width:0px; }"
  cCombo += "QComboBox::drop-down{ border-top-right-radius:0px; }"
  cCombo += "QComboBox::drop-down{ border-bottom-right-radius:0px; }"
  cCombo += "QComboBox::indicator { image: url(rpo:fw_combobox_arrow_normal.png) }"
  cCombo += "QComboBox QListView{ color: #2462a6;}"
  cCombo += "QComboBox QListView{    border-width: 1px; border-style: flat; }"
  //cCombo += "QComboBox QListView{    border-image: url(rpo:fw_combobox_list.png) 1 1 1 1 stretch;}"
  //cCombo += "QComboBox QListView{    border-top-width: 1px }"                                                                                                                                        
  //            cCombo += "QComboBox QListView{    border-left-width: 1px }"
  //            cCombo += "QComboBox QListView{    border-right-width: 1px }"
  //            cCombo += "QComboBox QListView{    border-bottom-width: 1px }"
  //            cCombo += "QComboBox QListView{    color:white; border-width: 1px; border-style: solid}"
  //            cCombo += "QComboBox QListView{    border-width: 1px; }"
  //            cCombo += "QComboBox QListView{    color:white; border-width: 3px; border-style: solid}"
  //            cCombo += "QComboBox::indicator {                                                   image: url(rpo:x.png)}"                              
  //            c3Combo   := "Q3ComboBox{ max-height: 20px; min-height: 20px; border: 1px solid "+clBorder+"; background-color: #fff; }"+;
  //                         "Q3ComboBox::down-arrow{image: url(rpo:seta_combo.png);}"+;
  //                         "Q3ComboBox::drop-down{border-left: 1px solid "+clBorder+"; background-color: "+clBackGround+";}" +;
  //                         "Q3ComboBox QListView{border: 1px solid "+clBorder+"}"+;
  //                         ""+;
  //                         "Q3ComboBox:disabled{ background-color: "+clDisable+"; }"                                             
  //            cCombo    := "QComboBox{ max-height: 18px; min-height: 18px; border: 1px solid "+clBorder+"; }"+;
  //                         "QComboBox::down-arrow{image: url(rpo:seta_combo.png);}"+;
  //                         "QComboBox::drop-down{border-left: 1px solid "+clBorder+"; background-color: "+clBackGround+";}" +;
  //                         "QComboBox QListView{border: 1px solid "+clBorder+"}"+;
  //                         ""+;
  //                         "QComboBox:disabled{ background-color: "+clDisable+"; }"         

  //            cGet := "QLineEdit{ border: 1px solid "+clBorder+"; background-color: #fff;}"+;
  //                         "QLineEdit:disabled{ background-color: "+clDisable+"; }"                                                     

  cGet := "QLineEdit { font: 'Verdana' }"
  cGet += "QLineEdit { font-size: 10px; }"
  cGet += "QLineEdit { color: #2462a6 } "
  cGet += "QLineEdit { border-image: url(rpo:fw_get_normal.png) 2 2 2 2 round stretch }"                          
  cGet += "QLineEdit { border-top-width: 2px }"
  cGet += "QLineEdit { border-left-width: 2px }"
  cGet += "QLineEdit { border-right-width: 2px }"
  cGet += "QLineEdit { border-bottom-width: 2px }"
  cGet += "QLineEdit:hover { border-image: url(rpo:fw_get_hover.png) 2 2 2 2 round stretch }"               
  cGet += "QLineEdit:hover { border-top-width: 2px }"
  cGet += "QLineEdit:hover { border-left-width: 2px }"
  cGet += "QLineEdit:hover { border-right-width: 2px }"
  cGet += "QLineEdit:hover { border-bottom-width: 2px }"
  cGet += "QLineEdit:focus { border-image: url(rpo:fw_get_selected.png) 2 2 2 2 round stretch }"                          
  cGet += "QLineEdit:focus { border-top-width: 2px }"
  cGet += "QLineEdit:focus { border-left-width: 2px }"
  cGet += "QLineEdit:focus { border-right-width: 2px }"
  cGet += "QLineEdit:focus { border-bottom-width: 2px }"
  
//  cRadio := "QRadioButton { font: 'Verdana' }"
//  cRadio += "QRadioButton { font-size: 11px }"
  cRadio += "QRadioButton { background-repeat: repeat-x } "
  cRadio += "QRadioButton { background-repeat: repeat-y } "
  cRadio += "QRadioButton { max-height: 16px }"
  cRadio += "QRadioButton { min-height: 16px }"
  cRadio += "QRadioButton { spacing: 7px }"
  cRadio += "QRadioButton { padding-top: -1px }"
  cRadio += "QRadioButton { padding-bottom: -1px }"
  cRadio += "QRadioButton { color: #2462a6 } "
  cRadio += "QRadioButton { background-image: url(rpo:fw_radio_normal.png)}"
  cRadio += "QRadioButton:hover {           color: #0099FF } "
  cRadio += "QRadioButton:hover { background-image: url(rpo:fw_radio_hover.png) } "
  cRadio += "QRadioButton:checked { color: #005284 } "
  cRadio += "QRadioButton::indicator::checked { image: url(rpo:fw_radio_checked.png)}"
  cRadio += "QRadioButton::indicator::unchecked { image: url(rpo:fw_radio_unchecked.png)}"
  cRadio += "QWidget { border-width: 0px }"
  
//  cCheck := "QCheckBox { font: 'Verdana' }" // Fonte usada
//  cCheck += "QCheckBox { font-size: 11px }" // Tamanho da fonte
  cCheck += "QCheckBox { background-repeat: repeat-x } "
  cCheck += "QCheckBox { background-repeat: repeat-y } "
  cCheck += "QCheckBox { padding-top: 0px }"
  cCheck += "QCheckBox { max-height: 14px }" // Limitação de altura do check
  cCheck += "QCheckBox { min-height: 14px }" // Limitação de altura do check
  cCheck += "QCheckBox { color: #2462a6 } "  // cor da fonte normal
  cCheck += "QCheckBox { background-image: url(rpo:fw_checkbox_normal.png)}" // Imagem de fundo normal
  cCheck += "QCheckBox:hover { color: #0099FF } " // Cor da fonte no hover
  cCheck += "QCheckBox:hover { background-image: url(rpo:fw_checkbox_hover.png) } " // Imagem de fundo no hover
  cCheck += "QCheckBox::indicator::checked {image: url(rpo:fw_checkbox_checked.png);}" // Imagem quando estiver checado
  cCheck += "QCheckBox::indicator::unchecked {image: url(rpo:fw_checkbox_unchecked.png);}" // Imagem quando não estiver checado
  cCheck += "QWidget { border-width: 0px }"
  
  cScrollDef := "QScrollBar:horizontal{ background-image:url(rpo:fw_scroll_horizontal_bg.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar:horizontal{ background-repeat: repeat-x }"
  cScrollDef += "QScrollBar:horizontal{ border-top-width:2px; }"
  cScrollDef += "QScrollBar:horizontal{ border-right-width:2px; }"
  cScrollDef += "QScrollBar:horizontal{ border-bottom-width:2px; }"
  cScrollDef += "QScrollBar:horizontal{ border-left-width:2px; }"
  cScrollDef += "QScrollBar:horizontal{ margin: 0 15px 0px 16px; }"
  cScrollDef += "QScrollBar:horizontal{ max-height: 16px }"
  cScrollDef += "QScrollBar:horizontal{ min-height: 16px }"
  cScrollDef += "QScrollBar::handle:horizontal{ image:url(rpo:fw_scroll_horizontal.png); }"
  cScrollDef += "QScrollBar::handle:horizontal{ border-image:url(rpo:fw_scroll_horizontal_btn_center_normal.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar::handle:horizontal:pressed{ border-image:url(rpo:fw_scroll_horizontal_btn_center_pressed.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar::handle:horizontal{ border-top-width:2px; }"
  cScrollDef += "QScrollBar::handle:horizontal{ border-right-width:2px; }"
  cScrollDef += "QScrollBar::handle:horizontal{ border-bottom-width:2px; }"
  cScrollDef += "QScrollBar::handle:horizontal{ border-left-width:2px; }"
  cScrollDef += "QScrollBar::add-line:horizontal{ border-image:url(rpo:fw_scroll_horizontal_btn_right_normal.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar::add-line:horizontal:pressed{ border-image:url(rpo:fw_scroll_horizontal_btn_right_pressed.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar::add-line:horizontal{ border-top-width:2px; }"
  cScrollDef += "QScrollBar::add-line:horizontal{ border-right-width:2px; }"
  cScrollDef += "QScrollBar::add-line:horizontal{ border-bottom-width:2px; }"
  cScrollDef += "QScrollBar::add-line:horizontal{ border-left-width:2px; }"
  cScrollDef += "QScrollBar::add-line:horizontal{ width: 13px; }"
  cScrollDef += "QScrollBar::add-line:horizontal{ subcontrol-position:right; }"
  cScrollDef += "QScrollBar::add-line:horizontal{ subcontrol-origin:margin; }"
  cScrollDef += "QScrollBar::sub-line:horizontal{ border-image:url(rpo:fw_scroll_horizontal_btn_left_normal.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar::sub-line:horizontal:pressed{ border-image:url(rpo:fw_scroll_horizontal_btn_left_pressed.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar::sub-line:horizontal{ border-top-width:2px; }"
  cScrollDef += "QScrollBar::sub-line:horizontal{ border-right-width:2px; }"
  cScrollDef += "QScrollBar::sub-line:horizontal{ border-bottom-width:2px; }"
  cScrollDef += "QScrollBar::sub-line:horizontal{ border-left-width:2px; }"
  cScrollDef += "QScrollBar::sub-line:horizontal{ width: 13px; }"
  cScrollDef += "QScrollBar::sub-line:horizontal{ subcontrol-position:left; }"
  cScrollDef += "QScrollBar::sub-line:horizontal{ subcontrol-origin:margin; }"
  cScrollDef += "QScrollBar:vertical{ background-image:url(rpo:fw_scroll_vertical_bg.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar:vertical{ margin: 16px 0 16px 0; }"
  cScrollDef += "QScrollBar:vertical{ max-width: 16px }"
  cScrollDef += "QScrollBar:vertical{ min-width: 16px }"
  cScrollDef += "QScrollBar::handle:vertical{ image:url(rpo:fw_scroll_vertical.png); }"
  cScrollDef += "QScrollBar::handle:vertical{ border-image:url(rpo:fw_scroll_vertical_btn_center_normal.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar::handle:vertical:pressed{ border-image:url(rpo:fw_scroll_vertical_btn_center_pressed.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar::handle:vertical{ border-top-width:2px; }"
  cScrollDef += "QScrollBar::handle:vertical{ border-right-width:2px; }"
  cScrollDef += "QScrollBar::handle:vertical{ border-bottom-width:2px; }"
  cScrollDef += "QScrollBar::handle:vertical{ border-left-width:2px; }"
  cScrollDef += "QScrollBar::add-line:vertical{ border-image:url(rpo:fw_scroll_vertical_btn_bottom_normal.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar::add-line:vertical:pressed{ border-image:url(rpo:fw_scroll_vertical_btn_bottom_pressed.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar::add-line:vertical{ border-top-width:2px; }"
  cScrollDef += "QScrollBar::add-line:vertical{ border-right-width:2px; }"
  cScrollDef += "QScrollBar::add-line:vertical{ border-bottom-width:2px; }"
  cScrollDef += "QScrollBar::add-line:vertical{ border-left-width:2px; }"
  cScrollDef += "QScrollBar::add-line:vertical{ height: 13px; }"
  cScrollDef += "QScrollBar::add-line:vertical{ subcontrol-position:bottom; }"
  cScrollDef += "QScrollBar::add-line:vertical{ subcontrol-origin:margin; }"
  cScrollDef += "QScrollBar::sub-line:vertical{ border-image:url(rpo:fw_scroll_vertical_btn_top_normal.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar::sub-line:vertical:pressed{ border-image:url(rpo:fw_scroll_vertical_btn_top_pressed.png) 2 2 2 2 stretch; }"
  cScrollDef += "QScrollBar::sub-line:vertical{ border-top-width:2px; }"
  cScrollDef += "QScrollBar::sub-line:vertical{ border-right-width:2px; }"
  cScrollDef += "QScrollBar::sub-line:vertical{ border-bottom-width:2px; }"
  cScrollDef += "QScrollBar::sub-line:vertical{ border-left-width:2px; }"
  cScrollDef += "QScrollBar::sub-line:vertical{ height: 13px; }"
  cScrollDef += "QScrollBar::sub-line:vertical{ subcontrol-position:top; }"
  cScrollDef += "QScrollBar::sub-line:vertical{ subcontrol-origin:margin; }"
  
//  cListBox  := "Q3ListBox{ font: 'Verdana' }" // Fonte usada
//  cListBox  += "Q3ListBox{ font-size: 11px }" // Tamanho da fonte
//  cListBox  += "Q3ListBox{ color: #2462a6; }
  cListBox  += "Q3ListBox{ border: 1px solid #DFDFDF; }
  
//  cTree     := "Q3ListView{ font: 'Verdana' }" // Fonte usada
//  cTree     += "Q3ListView{ font-size: 11px }" // Tamanho da fonte
//  cTree     += "Q3ListView{ color: #2462a6; }
  cTree     += "Q3ListView{ border: 1px solid #DFDFDF; }
  
  cScroll   := "Q3ScrollView { border: 1px solid #DFDFDF; }"
  //            cScroll   += "QAbstractScrollAreaWidget { background-color: #fff; }"
  
//  cMultiget  := "Q3TextEdit{ font: 'Verdana' }" // Fonte usada
//  cMultiget  += "Q3TextEdit{ font-size: 11px }" // Tamanho da fonte
//  cMultiget  += "Q3TextEdit{ color: #2462a6; }
  cMultiget  += "Q3TextEdit{ border: 1px solid #DFDFDF; }
  
  cMeter := "QProgressBar { border-image: url(rpo:fw_meter_bg.png) 2 2 2 2 round stretch; }"
  cMeter += "QProgressBar { border-width: 2px; }"
  cMeter += "QProgressBar::chunk { background-image: url(rpo:fw_meter.png); }"
  
//  cTBrowse := "Q3Table{ font: 'Verdana' }" // Fonte usada
//  cTBrowse += "Q3Table{ font-size: 11px }" // Tamanho da fonte
//  cTBrowse += "Q3Table{ color: #2462A6; }
  cTBrowse += "Q3Table{ border: 1px solid #DFDFDF; }"
  cTBrowse += "Q3Header::section { font: 'Verdana' }"
  cTBrowse += "Q3Header::section { font-size: 11px }"
  cTBrowse += "Q3Header::section { color: #2462A6; }"
  cTBrowse += "Q3Header::section { padding-left: 4px; }"
  cTBrowse += "Q3Header::section { border-image:url(rpo:fw_browse_header_normal.png) 2 2 2 2 stretch; border-width: 2px; }"
  cTBrowse += "Q3Header::section:pressed { border-image:url(rpo:fw_browse_header_pressed.png) 2 2 2 2 stretch; border-width: 2px; }"
  
  cSpinBox  := "QSpinBox { border: 1px solid #DFDFDF;  }"
  cSpinBox  += "QSpinBox::up-button { padding-top: -2px }"
  cSpinBox  += "QSpinBox::up-button { image: url(rpo:fw_spinbox_btn_top_normal.png); width: 18px; height: 18px; }"
  cSpinBox  += "QSpinBox::up-button:hover { image: url(rpo:fw_spinbox_btn_top_hover.png); width: 18px; height: 18px; }"
  cSpinBox  += "QSpinBox::up-button:pressed { image: url(rpo:fw_spinbox_btn_top_pressed.png); width: 18px; height: 18px; }"
  cSpinBox  += "QSpinBox::down-button { padding-bottom: -2px }"
  cSpinBox  += "QSpinBox::down-button { image: url(rpo:fw_spinbox_btn_bottom_normal.png); width: 18px; height: 18px; }"
  cSpinBox  += "QSpinBox::down-button:hover { image: url(rpo:fw_spinbox_btn_bottom_hover.png); width: 18px; height: 18px; }"
  cSpinBox  += "QSpinBox::down-button:pressed { image: url(rpo:fw_spinbox_btn_bottom_pressed.png); width: 18px; height: 18px; }"
  
  cToolBox := "QToolBox::tab { font: 'Verdana' }"
  cToolBox += "QToolBox::tab { font-size: 11px }"
  cToolBox += "QToolBox::tab { color: #2462A6; }"
  cToolBox += "QToolBox::tab { border: 1px solid #DFDFDF; }"
  cToolBox += "QToolBox::tab { border-image:url(rpo:fw_toolbox_btn_normal.png) 2 2 2 2 stretch; border-width: 2px; }"
  cToolBox += "QToolBox::tab:pressed { border-image:url(rpo:fw_toolbox_btn_pressed.png) 2 2 2 2 stretch; border-width: 2px; }"

  cGroup := "Q3GroupBox { font: 'Verdana' }"
  cGroup += "Q3GroupBox { font-size: 11px }"
  cGroup += "Q3GroupBox { color: #2462A6; }"
  cGroup += "Q3GroupBox { border: 1px solid #DFDFDF; }"
  cGroup += "Q3GroupBox { padding-top: 10px }"

  cBar     := 'QFrame{ border: 1px solid '+clBorder+'; background-color: '+clBackGround+'; }'
  
  cPanel   := 'QLabel { border: 1px solid #DFDFDF; }'
  
  cMenuBar := "QMenuBar{background-color:"+clMenuBar+";}"
  
  cMenu    := "QMenu{border: 1px solid "+clBorder+"; background-color: #fff;}"+;
              "QMenu::item:selected {background-color: "+clMnItBack+"; border:1px solid "+clMnItBorda+"; padding: 2px 25px 2px 20px;}"+;
              "QMenu::item {background-color: transparent; border:1px solid transparent; padding: 2px 25px 2px 20px;}"

  cMsgBar   := "QStatusBar{background-color:"+clBackGround+"}"

/*

                cFolder   := "Q3Frame{background-color: #fff; }"+;

                                                                "Q3WidgetStack{border: 1px solid "+clBorder+"; }"+;

                 "QTabBar::tab{padding-left:2px; padding-right:2px; min-height: 18px; background: #fff; border: 1px solid "+clBorder+"; margin-left: 1px;} "+;

                             "QTabBar::tab:selected{margin-top: 2px; border: 1px solid "+clBorder+"; border-bottom: 1px solid #fff}"+;

                             "QTabBar::tab:!selected {margin-top: 4px;}"


  cFolder := "Q3Frame{ background-color: #FFFFFF; }"
  cFolder += "QTabBar::tab{
              "QTabBar::tab{padding-left:2px; padding-right:2px; background: #fff; border: 1px solid "+clBorder+"; margin-left: 1px;} "+;
              "QTabBar::tab:selected{margin-top: 2px; border: 1px solid "+clBorder+"; border-bottom: 1px solid #fff}"+;
              "QTabBar::tab:!selected {margin-top: 4px;}"+;
              "Q3WidgetStack{border: 1px solid "+clBorder+"; }"
*/

  CSSDictAdd("TButtonFocal", cButtonFocal)
  addCssRule("TButtonFocal", "#TButtonFocal")
  CSSDictAdd("TButton", cButton)
  addCssRule("TButton", "#TButton")
  CSSDictAdd("TComboBox", cCombo)
  addCssRule("TComboBox", "#TComboBox")
  CSSDictAdd("TGet", cGet)
  addCssRule("TGet", "#TGet")
  CSSDictAdd("TRadio", cRadio)
  addCssRule("TRadio", "#TRadio")
  CSSDictAdd("TCheck", cCheck)
  addCssRule("TCheck", "#TCheck")
  CSSDictAdd("TScrollDef", cScrollDef)
  addCssRule("TScrollDef", "#TScrollDef")
  CSSDictAdd("TListBox", cListBox)
  addCssRule("TListBox", "#TListBox")
  CSSDictAdd("TTree", cTree)
  addCssRule("TTree", "#TTree")
  CSSDictAdd("TScroll", cScroll)
  addCssRule("TScroll", "#TScroll")
  CSSDictAdd("TMultiget", cMultiget)
  addCssRule("TMultiget", "#TMultiget")
  CSSDictAdd("TMeter", cMeter)
  addCssRule("TMeter", "#TMeter")
  CSSDictAdd("TTBrowse", cTBrowse)
  addCssRule("TTBrowse", "#TTBrowse")
  CSSDictAdd("TSpinBox", cSpinBox)
  addCssRule("TSpinBox", "#TSpinBox")
  CSSDictAdd("TToolBox", cToolBox)
  addCssRule("TToolBox", "#TToolBox")
  CSSDictAdd("TBar", cBar)
  addCssRule("TBar", "#TBar")
  CSSDictAdd("TPanel", cPanel)
  addCssRule("TPanel", "#TPanel")
  CSSDictAdd("TMenuBar", cMenuBar)
  addCssRule("TMenuBar", "#TMenuBar")
  CSSDictAdd("TMenu", cMenu)
  addCssRule("TMenu", "#TMenu")
  CSSDictAdd("TMsgBar", cMsgBar)
  addCssRule("TMsgBar", "#TMsgBar")
  
return 