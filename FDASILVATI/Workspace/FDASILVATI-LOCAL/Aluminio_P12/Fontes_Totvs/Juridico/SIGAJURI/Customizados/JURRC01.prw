#INCLUDE "TOTVS.CH"

#DEFINE DEFAULTSPACE 10

#DEFINE CSSLABEL "QLabel{" +;
  "font-size:12px;" +;
  "font-weight: bold;" +;
  "}"
  //Formatação da label palavra chave
  
#DEFINE CSSEDIT "QLineEdit {" +;
  "border-width: 2px;" +;
  "border: 1px solid #C0C0C0;" +;
  "border-radius: 3px;" +;
  "border-color: #C0C0C0;" +;
  "font: bold 12px Arial;" +;    
  "}"
//Formatação do campo de busca (oGetSearch)

#DEFINE CSSBUTTON "QPushButton {" +;
  "border-width: 2px;" +;
  "border: 1px solid #d8d8d8;" +;
  "border-radius: 3px;" +;
  "border-color: #d8d8d8;" +;
  "font: 12px Arial;" +;
  "color: #000000;" +;  
  "background-color: #e6e6e6;" +;  
  "}" +;
  "QPushButton:hover:!pressed {background-color: #BDBDBD;border-style: inset;}"
//Formatação dos botões Limpar, Pesquisar, Visualizar e Cancelar

#DEFINE CSSBUTTONSELECT "QPushButton {" +;
  "border-width: 2px;" +;
  "border: 1px solid #C0C0C0;" +;
  "border-radius: 3px;" +;
  "border-color: #369cb5;" +;
  "font: 12px Arial;" +;
  "color: #ffffff;" +;  
  "background-color: #3dafcc;" +;
  "}" +;
  "QPushButton:hover:!pressed {background-color: #149fC1;border-style: inset;}"
//Formatação do botão OK

// Relatório Participantes x Concessões
User Function JURRC01()
local aSize := {0, 0, 160, 420}
local oSxbDlg := Nil 
local oPanel := Nil
local cParticipant := ""
local cType := ""

If Type("oMainWnd") == "U"
  RPCSetType(3)
  RPCSetEnv("99","01")  
Endif

cParticipant := Space(150)
cType := Space(2)

oSxbDlg := MSDIALOG():Create()
oSxbDlg:cName := "oSxbDlg"
oSxbDlg:cCaption := "Relatório Participantes x Concessões"
oSxbDlg:nTop := aSize[1]
oSxbDlg:nLeft := aSize[2]
oSxbDlg:nHeight := aSize[3]
oSxbDlg:nWidth := aSize[4]
oSxbDlg:lCentered := .T. 	
oSxbDlg:lEscClose := .T.
oSxbDlg:nStyle := DS_MODALFRAME

oPTitle := TPanel():Create(oSxbDlg,02,,,,,,,/*CLR_RED*/,,15)
oPTitle:Align := CONTROL_ALIGN_TOP

oPanel:= TPanel():Create(oSxbDlg,02,,,,,,,/*CLR_BLUE*/)
oPanel:Align := CONTROL_ALIGN_ALLCLIENT

oPBottom := TPanel():Create(oSxbDlg,02,,,,,,,/*CLR_BLUE*/,,20)
oPBottom:Align := CONTROL_ALIGN_BOTTOM

oSayTitle := TSAY():Create(oPTitle)
oSayTitle:cName := "oSayTitle"
oSayTitle:cCaption:= "Filtros disponíveis no relatório"
oSayTitle:nTop := oPTitle:nTop + 02
oSayTitle:nLeft := oPTitle:nLeft + 15 
oSayTitle:nHeight := 20
oSayTitle:nWidth := 200
oSayTitle:SetCss(CSSLABEL)

oSayParticipant := TSAY():Create(oPanel)
oSayParticipant:cName := "oSayParticipant"
oSayParticipant:cCaption:= "Trecho do Nome: "
oSayParticipant:nTop := oPanel:nTop + 02
oSayParticipant:nLeft := oPanel:nLeft + 50 
oSayParticipant:nHeight := 20
oSayParticipant:nWidth := 200
oSayParticipant:SetCss(CSSLABEL)
 
oGetParticipant := TGET():Create(oPanel)
oGetParticipant:cName := "oGetParticipant"
oGetParticipant:bSetGet := {|u| if( pCount() > 0, cParticipant := u, cParticipant)}
oGetParticipant:nTop := oSayParticipant:nTop + 20
oGetParticipant:nLeft :=  oSayParticipant:nLeft
oGetParticipant:nHeight := oSayParticipant:nHeight
oGetParticipant:nWidth := oSayParticipant:nWidth
oGetParticipant:SetCss(CSSEDIT)

oSayType := TSAY():Create(oPanel)
oSayType:cName := "oSayType"
oSayType:cCaption:= "Participação: "
oSayType:nTop := oSayParticipant:nTop
oSayType:nLeft := oSayParticipant:nWidth + 100
oSayType:nHeight := oSayParticipant:nHeight
oSayType:nWidth := oSayParticipant:nWidth
oSayType:SetCss(CSSLABEL) 

oGetType := TGET():Create(oPanel)
oGetType:cName := "oGetParticipant"
oGetType:lHasButton := .T.
oGetType:cF3 := "NQA"
oGetType:bSetGet := {|u| if( pCount() > 0, cType := u, cType)}
oGetType:nTop := oGetParticipant:nTop
oGetType:nLeft := oSayType:nLeft
oGetType:nHeight := oSayParticipant:nHeight
oGetType:nWidth := 20	
oGetType:SetCss(CSSEDIT)						

oBtnCreate := TButton():Create(oPBottom)
oBtnCreate:cName := "oBtnCreate"	
oBtnCreate:cCaption := "&Relatório"				
oBtnCreate:blClicked := {|| jrpt001(cParticipant, cType) }	
oBtnCreate:nTop := oPBottom:nTop + 02	
oBtnCreate:nWidth := 55
oBtnCreate:nLeft := oSxbDlg:nWidth - oBtnCreate:nWidth - DEFAULTSPACE
oBtnCreate:nHeight := 32
oBtnCreate:SetCss(CSSBUTTONSELECT)
oBtnCreate:SetFocus()

oBtnClean := TButton():Create(oPBottom)
oBtnClean:cName := "oBtnClean"
oBtnClean:cCaption := "&Limpar"
oBtnClean:blClicked := {|| cParticipant := Space(150), cType := Space(2), oBtnCreate:SetFocus()  }
oBtnClean:nLeft := oBtnCreate:nLeft - oBtnCreate:nWidth - DEFAULTSPACE
oBtnClean:nTop := oPBottom:nTop + 02
oBtnClean:nWidth := oBtnCreate:nWidth
oBtnClean:nHeight := oBtnCreate:nHeight
oBtnClean:SetCss(CSSBUTTON)

oBtnClose := TButton():Create(oPBottom)
oBtnClose:cName := "oBtnClose"
oBtnClose:cCaption := "&Sair"
oBtnClose:blClicked := {|| oSxbDlg:end() }
oBtnClose:nLeft := oBtnClean:nLeft - oBtnCreate:nWidth - DEFAULTSPACE
oBtnClose:nTop := oPBottom:nTop + 02
oBtnClose:nWidth := oBtnCreate:nWidth
oBtnClose:nHeight := oBtnCreate:nHeight
oBtnClose:SetCss(CSSBUTTON)

oSxbDlg:Activate()

If Type("oMainWnd") == "U"
  RpcClearEnv()
Endif

Return Nil

static Function jrpt001(cParticipant, cType)
local cReport := "JURRC01"
local cParams := I18N("#1;#2",{setAll(cParticipant),setAll(cType)})
local cOptions := "1;0;1;Relatório de Participantes x Concessões"

JCallCrys(cReport,cParams,cOptions,.T.,.T.) 

Return Nil


static Function setAll(cParam)
local cResult := "**"

if !Empty(cParam)
  cResult := cParam
endif

return Alltrim(cResult)