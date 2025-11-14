#include "TOTVS.CH"
Class AltMedida Of AvObject
   
   Data nQtdTam
   Data nQtdDec
   Data nPrUnitTam
   Data nPrUnitDec
   Data nVlrTotTam
   Data nVlrTotDec
   Data nPsUnitTam
   Data nPsUnitDec
   Data nPsTotTam
   Data nPsTotDec
   Data aQtd 
   Data aVlrTot
   Data aPrUnit
   Data aPsTot
   Data aPsUnit
   Data lChkQtd
   Data lChkPrU
   Data lChkVT
   Data lChkPsU
   Data lChkPsT
   
   Method New()
   Method SetAtributos(cQtdTam,cQtdDec,cPrUnitTam,cPrUnitDec,cVlrTotTam,cVlrTotDec,cPsUnitTam,cPsUnitDec,cPsTotTam,cPsTotDec)
   Method GetQtdTam()
   Method GetQtdDec()
   Method GetPrUnitTam()
   Method GetPrUnitDec()
   Method GetVlrTotTam()
   Method GetVlrTotDec()
   Method GetPsUnitTam()
   Method GetPsUnitDec()
   Method GetPsTotTam()
   Method GetPsTotDec()
   Method GetChkQtd()
   Method GetChkPru()
   Method GetChkVT()
   Method GetChkPsu()
   Method GetChkQPst()
   
end class

Method New() Class AltMedida

   Self:nQtdTam := 0
   Self:nQtdDec := 0
   Self:nPrUnitTam := 0
   Self:nPrUnitDec := 0
   Self:nVlrTotTam := 0
   Self:nVlrTotDec := 0
   Self:nPsUnitTam := 0
   Self:nPsUnitDec := 0
   Self:nPsTotTam  := 0
   Self:nPsTotDec  := 0
   Self:aQtd       := 0
   Self:aVlrTot    := 0
   Self:aPrUnit    := 0
   Self:aPsTot     := 0
   Self:aPsUnit    := 0
   Self:lChkQtd    :=.F.
   Self:lChkPrU    :=.F.
   Self:lChkVT     :=.F.
   Self:lChkPsU    :=.F.
   Self:lChkPsT    :=.F.
   

Return Self

Method SetAtributos(cQtdTam,cQtdDec,cPrUnitTam,cPrUnitDec,cVlrTotTam,cVlrTotDec,cPsUnitTam,cPsUnitDec,cPsTotTam,cPsTotDec,lChkQtd,lChkPrU,lChkVT,lChkPsU,lChkPsT) Class AltMedida

   Self:nQtdTam    := val(cQtdTam)
   Self:nQtdDec    := val(cQtdDec)
   Self:nPrUnitTam := val(cPrUnitTam)
   Self:nPrUnitDec := val(cPrUnitDec)
   Self:nVlrTotTam := val(cVlrTotTam)
   Self:nVlrTotDec := val(cVlrTotDec)
   Self:nPsUnitTam := val(cPsUnitTam)
   Self:nPsUnitDec := val(cPsUnitDec)
   Self:nPsTotTam  := val(cPsTotTam)
   Self:nPsTotDec  := val(cPsTotDec)
   Self:lChkQtd    := lChkQtd
   Self:lChkPrU    := lChkPrU
   Self:lChkVT     := lChkVT
   Self:lChkPsU    := lChkPsU
   Self:lChkPsT    := lChkPsT
   

Return .T.

Method GetQtdTam() Class AltMedida
Return Self:nQtdTam

Method GetQtdDec() Class AltMedida
Return Self:nQtdDec

Method GetPrUnitTam() Class AltMedida
Return Self:nPrUnitTam

Method GetPrUnitDec() Class AltMedida
Return Self:nPrUnitDec

Method GetVlrTotTam() Class AltMedida
Return Self:nVlrTotTam

Method GetVlrTotDec() Class AltMedida
Return Self:nVlrTotDec

Method GetPsUnitTam() Class AltMedida
Return Self:nPsUnitTam          

Method GetPsUnitDec() Class AltMedida
Return Self:nPsUnitDec

Method GetPsTotTam() Class AltMedida
Return Self:nPsTotTam

Method GetPsTotDec() Class AltMedida
Return Self:nPsTotDec 

Method GetChkQtd()  Class AltMedida
Return Self:lChkQtd

Method GetChkPru()  Class AltMedida
Return Self:lChkPru

Method GetChkVT()   Class AltMedida
Return Self:lChkVT

Method GetChkPsu()  Class AltMedida
Return Self:lChkPsu

Method GetChkQPst() Class AltMedida
Return Self:lChkPst


/*
Funcao      : UTTESWHG
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Alterar os campos "Tamanho" e "Decimal" para todos os campos de quantidade, preço e peso
Autor       : Bruno Colisse de Oliveira
Data/Hora   : 20/04/2012
Revisao     : 
Obs.        : 
*/
//*----------------------*
User Function UTTESWHG(o)
//*----------------------*


Private nOpc := 0
Private oMedida := AltMedida():New()



/*If Select("SM0") > 0 .OR. ( lOpen := MyOpenSm0Ex() )
   RpcSetType(3) 
   RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)  //Abre ambiente em rotinas automáticas
EndIf

dbSelectArea("SM0")

dbGotop() */

   If FindFunction("AVUpdate01")
      oUpd            := AVUpdate01():New()
      oUpd:aChamados  := { {EIC,{|o|UTTESWHG(o)}} }
	  oUpd:cTitulo    := "Configuraçäo dos campos peso x preco x quantidade, ajustados via programa."
	  oUpd:cDescricao := "Este Update implementa uma funcionalidade que permite que o administrador do sistema defina o tamanho e decimal dos campos de peso, preço e quantidade através da inserção de valores em uma tela apresentada pelo sistema ao se executar o update, tendo em vista a padronização do formato desses campos durante o processo de implantação do sistema."
      If Valtype(o) == "O" .And. Valtype(o:aFiliais) == "A" .And. !Empty(o:aFiliais)
        oUpd:aFiliais := aClone(o:aFiliais)
      Else
          oUpd:GetFiliais()   
      EndIf

      AcertaMedida(oMedida) 
      //RpcClearEnv() // Fechar o ambiente antes de chamado o AVUPDATE01.

      if nOpc == 1
         oUpd:Init(o)
      endif
   Else
       MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
   EndIf

Return .T.


Function AcertaMedida(oMedida)




local cQtdTam
local cQtdDec
local cPrUnitTam
local cPrUnitDec
local cVlrTotTam
local cVlrTotDec
local cPsUnitTam
local cPsUnitDec
local cPsTotTam
local cPsTotDec
local lvalid := .T.
Local oSay1
Local lChkQtd := .F.
Local lChkPrU := .F.
Local lChkVT  := .F.
Local lChkPsU := .F.
Local lChkPsT := .F.


DEFINE MSDIALOG oDlg TITLE "Alteração de medidas" FROM 000,000 TO 300,800 PIXEL
   
  oPanel:= tPanel():Create(oDlg,00,00,,,,,,,800,300) 
 
  oSay1:= TSay():New(25,100,{||'Selecione os tipos de campos desejados e digite abaixo as medidas respectivas'},oPanel,,,,;
                 ,,.T.,,,200,20) 


//************************** Campos referentes á quantidade
 
 TCheckBox():New(50,25,'Campos de Quantidade: ',{|| lChkQtd},oPanel,100,210,,;
            { || if (lChkqtd, lChkQtd := .F., lChkQtd := .T.)} ,,,,,,.T.,,,)                  
 
 //oSayQtd1:= TSay():New(050,25,{||'Campos de Quantidade: '},oDlg,,,,; // BCO - 02/10/12 - Incluída combo box p/ atender nova requisição
 //                 ,,.T.,,,200,20)
 
 oSayQtd2:= TSay():New(65,25,{||'Tamanho: '},oPanel,,,,;
                  ,,.T.,,,200,20)
 cQtdTam := "00"
 oTGetQtdTam := TGet():New(65,50,{|u|if( Pcount( )>0, cQtdTam:= u,cQtdTam)},oPanel,1,1,;
          "99",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cQtdTam,,,,)

          
 oSayqtd3:= TSay():New(090,25,{||'Decimal : '},oPanel,,,,;
                  ,,.T.,,,200,20)                 
 cQtdDec := "0"
 oTGetQtdDec := TGet():New(090,50,{|u| if( Pcount( )>0, cQtdDec:= u,cQtdDec)},oPanel,1,1,;
          "9",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cQtdDec,,,,) 
          
//************************** Campos referentes á quantidade   
          
//************************** Campos referentes á Preço Unitário

 TCheckBox():New(50,100,'Campos de Preço Unitário: ',{|| lChkPru},oPanel,100,210,,;
            { || if (lChkPru, lChkPru := .F., lChkPru := .T.)} ,,,,,,.T.,,,) 
 
 //oSayPrUnit1:= TSay():New(050,100,{||'Campos de Preço Unitário: '},oDlg,,,,;    BCO - 02/10/12 - Incluída combo box p/ atender nova requisição
 //                 ,,.T.,,,200,20)
 
 oSayPrUnit2:= TSay():New(65,100,{||'Tamanho: '},oPanel,,,,;
                  ,,.T.,,,200,20)
 cPrUnitTam := "00"
 oPrUnitTam := TGet():New(65,125,{|u| if( Pcount( )>0, cPrUnitTam:= u,cPrUnitTam)},oPanel,1,1,;
          "99",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cPrUnitTam,,,, )
                  
 oSayPrUnit3:= TSay():New(90,100,{||'Decimal : '},oPanel,,,,;
                  ,,.T.,,,200,20)                 
 cPrUnitDec := "0"
 oTGetPrUnitDec := TGet():New(90,125,{|u| if( Pcount( )>0, cPrUnitDec:= u,cPrUnitDec)},oPanel,1,1,;
          "9",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cPrUnitDec,,,, )

//************************Campos referentes á Preço Unitário

//************************Campos referentes á Valor Total
 
 TCheckBox():New(50,175,'Campos de Valor Total: ',{|| lChkVT},oPanel,100,210,,;
            { || if (lChkVT, lChkVT := .F., lChkVT := .T.)} ,,,,,,.T.,,,) 


// oSayVlrTot1:= TSay():New(050,175,{||'Campos de Valor Total: '},oDlg,,,,;
  //                ,,.T.,,,200,20)
 
 oSayVlrTot2:= TSay():New(65,175,{||'Tamanho: '},oPanel,,,,;
                  ,,.T.,,,200,20)
 cVlrTotTam := "00"
 oTGetVlrTotTam := TGet():New(65,200,{|u| if( Pcount( )>0, cVlrTotTam:= u,cVlrTotTam)},oPanel,1,1,;
          "99",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cVlrTotTam,,,, )
                              
 oSayVlrTot3:= TSay():New(90,175,{||'Decimal : '},oPanel,,,,;
                  ,,.T.,,,200,20)                 
 cVlrTotDec := "2"
 oTGetVlrTotDec := TGet():New(90,200,{|u| if( Pcount( )>0, cVlrTotDec:= u,cVlrTotDec)},oPanel,1,1,;
          "9",,0,,,.F.,,.T.,,.F.,{||.F.},.F.,.F.,,.F.,.F.,,cVlrTotDec,,,, )

//************************Campos referentes á Valor Total


//************************Campos referentes á Peso Unitário

 TCheckBox():New(50,250,'Campos de Peso Unitário: ',{|| lChkPsU},oPanel,100,210,,;
            { || if (lChkPsU, lChkPsU := .F., lChkPsU := .T.)} ,,,,,,.T.,,,)
 
 
 //oSayPsUnit1:= TSay():New(050,250,{||'Campos de Peso Unitário: '},oDlg,,,,; BCO - 02/10/12 - Incluída combo box p/ atender nova requisição
 //                 ,,.T.,,,200,20)
 
 oSayPsUnit2:= TSay():New(65,250,{||'Tamanho: '},oPanel,,,,;
                  ,,.T.,,,200,20)
 cPsUnitTam := "00"
 oTGetPsUnitTam := TGet():New(65,275,{|u| if( Pcount( )>0, cPsUnitTam:= u,cPsUnitTam)},oPanel,1,1,;
          "99",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cPsUnitTam,,,, )
                  
 oSayPsUnit3:= TSay():New(90,250,{||'Decimal : '},oPanel,,,,;
                  ,,.T.,,,200,20)                 
 cPsUnitDec := "0"
 oTGetPsUnitDec := TGet():New(90,275,{|u| if( Pcount( )>0, cPsUnitDec:= u,cPsUnitDec)},oPanel,1,1,;
          "9",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cPsUnitDec,,,, )

//************************Campos referentes á Peso Unitário



//************************Campos referentes á Peso Total

 
 TCheckBox():New(50,325,'Campos de Peso Total: ',{|| lChkPsT},oPanel,100,210,,;
             { || if (lChkPsT, lChkPsT := .F., lChkPsT := .T.)} ,,,,,,.T.,,,) 
 
 //oSayPsTot1:= TSay():New(050,325,{||'Campos de Peso Total: '},oDlg,,,,;
 //                 ,,.T.,,,200,20)
 
 oSayPsTot2:= TSay():New(65,325,{||'Tamanho: '},oPanel,,,,;
                  ,,.T.,,,200,20)
 cPsTotTam := "00"
 oTGetPsTotTam := TGet():New(65,350,{|u| if( Pcount( )>0, cPsTotTam:= u,cPsTotTam)},oPanel,1,1,;
          "99",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cPsTotTam,,,, )
                  
 oSayPsTot3:= TSay():New(90,325,{||'Decimal : '},oPanel,,,,;
                  ,,.T.,,,200,20)                 
 cPsTotDec := "0"
 oTGetPsTotDec := TGet():New(90,350,{|u| if( Pcount( )>0, cPsTotDec:= u,cPsTotDec)},oPanel,1,1,;
          "9",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cPsTotDec,,,, )

//************************Campos referentes á Peso Total


//***********************Botões

// Botão OK 
oButton:=tButton():New(125,200,'OK',oPanel,{|| If( oMedida:SetAtributos(cQtdTam,cQtdDec,cPrUnitTam,cPrUnitDec,cVlrTotTam,cVlrTotDec,cPsUnitTam,cPsUnitDec,cPsTotTam,cPsTotDec,lChkQtd,lChkPrU,lChkVT,lChkPsU,lChkPsT) .And. VldCpos(),(oDlg:End()),Nil)},40,20,,,,.T.) 

// Botão para Cancelar
oButton2:=tButton():New(125,280,'Cancelar',oPanel,{|| nopc := 0,oDlg:End(),msgstop("Procedimento cancelado", "Aviso")},40,20,,,,.T.) 

//***********************Botões 




Activate MSDialog oDlg Centered


Return .T.

Static Function VldCpos()
Local lValid1 := .F.
Local lValid2    := .F.
Local lValidx3   := .F.
Local lqtdTam    := .F.
Local lQtdDec    := .F.
Local lPrUnitTam := .F.
Local lPrUnitDec := .F.
Local lVlrTotTam := .F.
Local lVlrTotDec := .F.
Local lPsUnitTam := .F.
Local lPsUnitDec := .F.
Local lPsTotTam  := .F.
Local lPsTotDec  := .F.
Local nQtdTam
Local nQtdDec
Local nPrUnitTam
Local nPrUnitDec
Local nVlrTotTam
Local nVlrTotDec
Local nPsUnitTam
Local nPsUnitDec
Local nPsTotTam
Local nPsTotDec
Local aQtd := {}
Local aVlrTot:= {}
Local aPrUnit:= {}
Local aPsTot:= {}
Local aPsUnit:= {}
Local i
Local nI 
Local lOpen := .F.
Local cMsg := ""
Local lRet := .T.
Local lRetNoYes
Local lChkQtd
Local lChkPrU
Local lChkVT
Local lChkPsU
Local lChkPsT
Local aFil := {}

cMsg += ("Atenção: Você forneceu valores menores do que os atuais no sistema para os campos abaixo: " + char(13) + char(10))



//**************Campos quantidade

aAdd(aQtd,{"ED1","ED1_QTD"})
aAdd(aQtd,{"ED1","ED1_QTDNCM"})
aAdd(aQtd,{"ED1","ED1_QTDORI"})
aAdd(aQtd,{"ED2","ED2_QTDORI"})
aAdd(aQtd,{"ED2","ED2_QTD"})
aAdd(aQtd,{"ED2","ED2_QTDCAL"})
aAdd(aQtd,{"ED2","ED2_QTDNCM"})
aAdd(aQtd,{"ED3","ED3_QTD"})
aAdd(aQtd,{"ED3","ED3_SALDO"})
aAdd(aQtd,{"ED3","ED3_QTDNCM"})
aAdd(aQtd,{"ED3","ED3_SALNCM"})
aAdd(aQtd,{"ED4","ED4_QTD"})
aAdd(aQtd,{"ED4","ED4_QTDCAL"})
aAdd(aQtd,{"ED4","ED4_QT_LI"})
aAdd(aQtd,{"ED4","ED4_QT_DI"})
aAdd(aQtd,{"ED4","ED4_QTDNCM"})
aAdd(aQtd,{"ED8","ED8_QTD"})
aAdd(aQtd,{"ED8","ED8_QTDNCM"})
aAdd(aQtd,{"ED9","ED9_QTD"})
aAdd(aQtd,{"ED9","ED9_QT_AC"})
aAdd(aQtd,{"EDA","EDA_QTD"})
aAdd(aQtd,{"EDA","EDA_QTDEST"})
aAdd(aQtd,{"EDC","EDC_QTD"})
aAdd(aQtd,{"EDC","EDC_QTDEST"})
aAdd(aQtd,{"EDC","EDC_QTDPRO"})
aAdd(aQtd,{"EYH","EYH_SALDO"})
aAdd(aQtd,{"EDD","EDD_QTD"})
aAdd(aQtd,{"EDD","EDD_QTD_OR"})
aAdd(aQtd,{"EDD","EDD_QTD_EX"})
aAdd(aQtd,{"EDE","EDE_QTD"})
aAdd(aQtd,{"EDG","EDG_QTD"})
aAdd(aQtd,{"EE8","EE8_SLDINI"})
aAdd(aQtd,{"EE8","EE8_QE"})
aAdd(aQtd,{"EE8","EE8_SLDATU"})
aAdd(aQtd,{"EE8","EE8_QTDFIX"})
aAdd(aQtd,{"EE8","EE8_QTDLOT"})
aAdd(aQtd,{"EE9","EE9_SLDINI"})
aAdd(aQtd,{"EE9","EE9_QE"})
aAdd(aQtd,{"EE9","EE9_QT_AC"})
aAdd(aQtd,{"EEK","EEK_QTDE"})
aAdd(aQtd,{"EEO","EEO_QTDE"})
aAdd(aQtd,{"EES","EES_QTDE"})
aAdd(aQtd,{"EEW","EEW_QTDE"})
aAdd(aQtd,{"EG0","EG0_CARGO"})
aAdd(aQtd,{"EG0","EG0_PARC_C"})
aAdd(aQtd,{"EG1","EG1_QTDUC"})
aAdd(aQtd,{"EG1","EG1_QTDMT"})
aAdd(aQtd,{"EI2","EI2_QUANT"})
aAdd(aQtd,{"EI5","EI5_QTDE"})
aAdd(aQtd,{"EI5","EI5_SALDO"})
aAdd(aQtd,{"EI6","EI6_QTD_EM"})
aAdd(aQtd,{"EIJ","EIJ_QT_EST"})
aAdd(aQtd,{"EIJ","EIJ_QTUIPI"})
aAdd(aQtd,{"ED4","ED4_SNCMLI"})
aAdd(aQtd,{"EIJ","EIJ_QTUPIS"})
aAdd(aQtd,{"ED4","ED4_SNCMDI"})
aAdd(aQtd,{"EIJ","EIJ_QTUCOF"})
aAdd(aQtd,{"ED8","ED8_SALISE"})
aAdd(aQtd,{"EIJ","EIJ_QTDCER"})
aAdd(aQtd,{"EIS","EIS_QTDE"})
aAdd(aQtd,{"EIS","EIS_QT_AC"})
aAdd(aQtd,{"EIW","EIW_QTDE"})
aAdd(aQtd,{"EW0","EW0_QTDE"})
aAdd(aQtd,{"EW5","EW5_QTDE"})
aAdd(aQtd,{"EE9","EE9_SALISE"})
aAdd(aQtd,{"EXI","EXI_QTDE"})
aAdd(aQtd,{"EXR","EXR_SLDINI"})
aAdd(aQtd,{"EXR","EXR_QE"})
aAdd(aQtd,{"EXS","EXS_QTD"})
aAdd(aQtd,{"EXS","EXS_QTDVNC"})
aAdd(aQtd,{"EXS","EXS_QTDEMB"})
aAdd(aQtd,{"EXT","EXT_QTD"})
aAdd(aQtd,{"EXU","EXU_QTD"})
aAdd(aQtd,{"EXV","EXV_QTD"})
aAdd(aQtd,{"EXZ","EXZ_QTDE"})
aAdd(aQtd,{"EY2","EY2_QTDE"})
aAdd(aQtd,{"EY5","EY5_SLDINI"})
aAdd(aQtd,{"EY6","EY6_SLDINI"})
aAdd(aQtd,{"EY7","EY7_SLDINI"})
aAdd(aQtd,{"EY8","EY8_SLDINI"})
aAdd(aQtd,{"EY8","EY8_SLDATU"})
aAdd(aQtd,{"EY9","EY9_QTD"})
aAdd(aQtd,{"EYU","EYU_QTD"})
aAdd(aQtd,{"EYU","EYU_QTDPRO"})
aAdd(aQtd,{"SW0","W0_QTDE"})
aAdd(aQtd,{"SW1","W1_QTDE"})
aAdd(aQtd,{"SW1","W1_SALDO_Q"})
aAdd(aQtd,{"SW1","W1_QTSEGUM"})
aAdd(aQtd,{"SW3","W3_QTDE"})
aAdd(aQtd,{"SW3","W3_SALDO_Q"})
aAdd(aQtd,{"SW5","W5_QTDE"})
aAdd(aQtd,{"SW5","W5_SALDO_Q"})
aAdd(aQtd,{"SW5","W5_QT_AC"})
aAdd(aQtd,{"SW5","W5_QT_AC2"})
aAdd(aQtd,{"SW7","W7_QTDE"})
aAdd(aQtd,{"SW7","W7_SALDO_Q"})
aAdd(aQtd,{"SW8","W8_QTDE"})
aAdd(aQtd,{"SW8","W8_QT_AC"})
aAdd(aQtd,{"SW8","W8_QT_AC2"})
aAdd(aQtd,{"SW8","W8_QTDE_UM"})
aAdd(aQtd,{"SWE","WE_QTDE"})
aAdd(aQtd,{"SWJ","WJ_QTD_01"})
aAdd(aQtd,{"SWJ","WJ_QTD_02"})
aAdd(aQtd,{"SWJ","WJ_QTD_03"})
aAdd(aQtd,{"SWJ","WJ_QTD_04"})
aAdd(aQtd,{"SWJ","WJ_QTD_05"})
aAdd(aQtd,{"SWJ","WJ_QTD_06"})
aAdd(aQtd,{"SWJ","WJ_QTD_07"})
aAdd(aQtd,{"SWJ","WJ_QTD_08"})
aAdd(aQtd,{"SWJ","WJ_QTD_09"})
aAdd(aQtd,{"SWJ","WJ_QTD_10"})
aAdd(aQtd,{"SWJ","WJ_QTD_11"})
aAdd(aQtd,{"SWJ","WJ_QTD_12"})
aAdd(aQtd,{"SWK","WK_QT_PO01"})
aAdd(aQtd,{"SWK","WK_QT_PO02"})
aAdd(aQtd,{"SWK","WK_QT_PO03"})
aAdd(aQtd,{"SWK","WK_QT_PO04"})
aAdd(aQtd,{"SWK","WK_QT_PO05"})
aAdd(aQtd,{"SWK","WK_QT_PO06"})
aAdd(aQtd,{"SWK","WK_QT_PO07"})
aAdd(aQtd,{"SWK","WK_QT_PO08"})
aAdd(aQtd,{"SWK","WK_QT_PO09"})
aAdd(aQtd,{"SWK","WK_QT_PO10"})
aAdd(aQtd,{"SWK","WK_QT_PO11"})
aAdd(aQtd,{"SWK","WK_QT_PO12"})
aAdd(aQtd,{"SWN","WN_QUANT"})
aAdd(aQtd,{"SWN","WN_QTSEGUM"})
aAdd(aQtd,{"SWN","WN_QTUIPI"})
aAdd(aQtd,{"SWN","WN_QTUPIS"})
aAdd(aQtd,{"SWN","WN_QTUCOF"})
aAdd(aQtd,{"SWP","WP_QT_EST"})
aAdd(aQtd,{"SWS","WS_QTDE"})
aAdd(aQtd,{"SWV","WV_QTDE"})

//**************Campos quantidade								
								
//**************Campos Valor total                                           								

aAdd(aVlrTot,{"ED1","ED1_VL_MOE"})
aAdd(aVlrTot,{"ED2","ED2_VL_MOE"})
aAdd(aVlrTot,{"EE9","EE9_VLSCOB"})
aAdd(aVlrTot,{"EEB","EEB_TXCOMI"})
aAdd(aVlrTot,{"EEC","EEC_VALCOM"})
aAdd(aVlrTot,{"EEM","EEM_VLNF"})
aAdd(aVlrTot,{"EEM","EEM_VLMERC"})
aAdd(aVlrTot,{"EEM","EEM_VLFRET"})
aAdd(aVlrTot,{"EEM","EEM_VLSEGU"})
aAdd(aVlrTot,{"EEM","EEM_VLNFM"})
aAdd(aVlrTot,{"EEM","EEM_VLMERM"})
aAdd(aVlrTot,{"EEM","EEM_VLFREM"})
aAdd(aVlrTot,{"EEM","EEM_VLSEGM"})
aAdd(aVlrTot,{"EEM","EEM_OUTROM"})
aAdd(aVlrTot,{"EES","EES_VLNF"})
aAdd(aVlrTot,{"EES","EES_VLFRET"})
aAdd(aVlrTot,{"EES","EES_VLSEGU"})
aAdd(aVlrTot,{"EES","EES_VLMERC"})
aAdd(aVlrTot,{"EES","EES_VLOUTR"})
aAdd(aVlrTot,{"EES","EES_VLNFM"})
aAdd(aVlrTot,{"EES","EES_VLFREM"})
aAdd(aVlrTot,{"EES","EES_VLSEGM"})
aAdd(aVlrTot,{"EES","EES_VLMERM"})
aAdd(aVlrTot,{"EES","EES_VLOUTM"})
aAdd(aVlrTot,{"EEY","EEY_PREMI1"})
aAdd(aVlrTot,{"EEY","EEY_PREMI2"})
aAdd(aVlrTot,{"EF8","EF8_VL_PCT"})
aAdd(aVlrTot,{"EI2","EI2_PACKIN"})
aAdd(aVlrTot,{"EI2","EI2_DESCON"})
aAdd(aVlrTot,{"EI2","EI2_OUT_DE"})
aAdd(aVlrTot,{"EI2","EI2_INLAND"})
aAdd(aVlrTot,{"EI4","EI4_FOB_TO"})
aAdd(aVlrTot,{"EI4","EI4_FOB_GE"})
aAdd(aVlrTot,{"EI4","EI4_ENCARG"})
aAdd(aVlrTot,{"EI4","EI4_VAL_CO"})
aAdd(aVlrTot,{"EI6","EI6_TOTAL"})
aAdd(aVlrTot,{"EI6","EI6_IPIUNI"})
aAdd(aVlrTot,{"EIA","EIA_VALOR"})
aAdd(aVlrTot,{"EID","EID_DESP"})
aAdd(aVlrTot,{"EID","EID_VLCORR"})
aAdd(aVlrTot,{"EW1","EW1_VLRUNR"})
aAdd(aVlrTot,{"EW1","EW1_LIQMER"})
aAdd(aVlrTot,{"EW1","EW1_MER_US"})
aAdd(aVlrTot,{"EW2","EW2_VLRUN"})
aAdd(aVlrTot,{"EW2","EW2_VLLIQ"})
aAdd(aVlrTot,{"EW2","EW2_VLMER"})
aAdd(aVlrTot,{"EW2","EW2_VLMOED"})
aAdd(aVlrTot,{"EX3","EX3_VL_MIN"})
aAdd(aVlrTot,{"EX7","EX7_VLMIN"})
aAdd(aVlrTot,{"EX7","EX7_VLMAX"})
aAdd(aVlrTot,{"EX7","EX7_NYS01"})
aAdd(aVlrTot,{"EX7","EX7_NYL01"})
aAdd(aVlrTot,{"EX7","EX7_NYH01"})
aAdd(aVlrTot,{"EX7","EX7_NYS02"})
aAdd(aVlrTot,{"EX7","EX7_NYL02"})
aAdd(aVlrTot,{"EX7","EX7_NYH02"})
aAdd(aVlrTot,{"EX7","EX7_NYS03"})
aAdd(aVlrTot,{"EX7","EX7_NYL03"})
aAdd(aVlrTot,{"EX7","EX7_NYH03"})
aAdd(aVlrTot,{"EX7","EX7_NYS04"})
aAdd(aVlrTot,{"EX7","EX7_NYL04"})
aAdd(aVlrTot,{"EX7","EX7_NYH04"})
aAdd(aVlrTot,{"EX7","EX7_NYS05"})
aAdd(aVlrTot,{"EX7","EX7_NYL05"})
aAdd(aVlrTot,{"EX7","EX7_NYH05"})
aAdd(aVlrTot,{"EX7","EX7_NYS06"})
aAdd(aVlrTot,{"EX7","EX7_NYL06"})
aAdd(aVlrTot,{"EX7","EX7_NYH06"})
aAdd(aVlrTot,{"EX7","EX7_NYS07"})
aAdd(aVlrTot,{"EX7","EX7_NYL07"})
aAdd(aVlrTot,{"EX7","EX7_NYH07"})
aAdd(aVlrTot,{"EX7","EX7_NYS08"})
aAdd(aVlrTot,{"EX7","EX7_NYL08"})
aAdd(aVlrTot,{"EX7","EX7_NYH08"})
aAdd(aVlrTot,{"EX7","EX7_NYS09"})
aAdd(aVlrTot,{"EX7","EX7_NYL09"})
aAdd(aVlrTot,{"EX7","EX7_NYH09"})
aAdd(aVlrTot,{"EX7","EX7_NYS10"})
aAdd(aVlrTot,{"EX7","EX7_NYL10"})
aAdd(aVlrTot,{"EX7","EX7_NYH10"})
aAdd(aVlrTot,{"EXR","EXR_SALDO"})
aAdd(aVlrTot,{"EY5","EY5_SLDATU"})
aAdd(aVlrTot,{"EY6","EY6_SLDATU"})
aAdd(aVlrTot,{"SW2","W2_FOB_TOT"})
aAdd(aVlrTot,{"SW2","W2_PARID_U"})
aAdd(aVlrTot,{"SW2","W2_ENCARGO"})
aAdd(aVlrTot,{"SW2","W2_VAL_COM"})
aAdd(aVlrTot,{"SW2","W2_VLMIDIA"})
aAdd(aVlrTot,{"SW4","W4_FOB_TOT"})
aAdd(aVlrTot,{"SW4","W4_OUT_DES"})
aAdd(aVlrTot,{"SW7","W7_VLR_IPI"})
aAdd(aVlrTot,{"SW8","W8_SALISEN"})
aAdd(aVlrTot,{"SW8","W8_PRECO_F"})
aAdd(aVlrTot,{"SWA","WA_PGTANT"})
aAdd(aVlrTot,{"SWA","WA_SLDANT"})
aAdd(aVlrTot,{"SWD","WD_VAL_PRE"})
aAdd(aVlrTot,{"SWE","WE_SALDO_Q"})
aAdd(aVlrTot,{"SWH","WH_VALOR"})
aAdd(aVlrTot,{"SWH","WH_VALOR_R"})
aAdd(aVlrTot,{"SWN","WN_INLAND"})
aAdd(aVlrTot,{"SWN","WN_PACKING"})
aAdd(aVlrTot,{"SWN","WN_OUT_DES"})
aAdd(aVlrTot,{"SWN","WN_DESCONT"})
aAdd(aVlrTot,{"SWT","WT_FOB_TOT"})
aAdd(aVlrTot,{"SYW","YW_VLR_MIN"})
aAdd(aVlrTot,{"SYW","YW_VLR_02"})
aAdd(aVlrTot,{"SYW","YW_VLR_03"})
aAdd(aVlrTot,{"SYW","YW_VLR_04"})
aAdd(aVlrTot,{"SYW","YW_VLR_05"})

//**************Campos Valor total    								
					
//**************Campos Preço Unitário								

aAdd(aPrUnit,{"ED1","ED1_PRCUNI"})
aAdd(aPrUnit,{"ED2","ED2_PRCUNI"})
aAdd(aPrUnit,{"EDG","EDG_PRCUNI"})
aAdd(aPrUnit,{"EE8","EE8_PRECO3"})
aAdd(aPrUnit,{"EE8","EE8_PRECO"})
aAdd(aPrUnit,{"EE8","EE8_PRECO2"})
aAdd(aPrUnit,{"EE8","EE8_PRECO5"})
aAdd(aPrUnit,{"EE8","EE8_PRECO4"})
aAdd(aPrUnit,{"EE8","EE8_PRENEG"})
aAdd(aPrUnit,{"EE8","EE8_PRECOI"})
aAdd(aPrUnit,{"EE8","EE8_PRCFIX"})
aAdd(aPrUnit,{"EE8","EE8_PRCUN"})
aAdd(aPrUnit,{"EE8","EE8_VLPAG"})
aAdd(aPrUnit,{"EE9","EE9_PRECO"})
aAdd(aPrUnit,{"EE9","EE9_PRECO2"})
aAdd(aPrUnit,{"EE9","EE9_PRECO3"})
aAdd(aPrUnit,{"EE9","EE9_PRECO4"})
aAdd(aPrUnit,{"EE9","EE9_PRECOI"})
aAdd(aPrUnit,{"EE9","EE9_PRECO5"})
aAdd(aPrUnit,{"EE9","EE9_VLPAG"})
aAdd(aPrUnit,{"EE9","EE9_PRCUN"})
aAdd(aPrUnit,{"EEY","EEY_PRCUNI"})
aAdd(aPrUnit,{"EI2","EI2_PRUNI"})
aAdd(aPrUnit,{"EI5","EI5_PRECO"})
aAdd(aPrUnit,{"EI9","EI9_VALOR1"})
aAdd(aPrUnit,{"EI9","EI9_VALOR2"})
aAdd(aPrUnit,{"EI9","EI9_VALOR3"})
aAdd(aPrUnit,{"EI9","EI9_VALOR4"})
aAdd(aPrUnit,{"EI9","EI9_VALOR5"})
aAdd(aPrUnit,{"EI9","EI9_VALOR6"})
aAdd(aPrUnit,{"EIS","EIS_PRECO"})
aAdd(aPrUnit,{"EW5","EW5_PRECO"})
aAdd(aPrUnit,{"EX3","EX3_VALOR1"})
aAdd(aPrUnit,{"EX3","EX3_VALOR2"})
aAdd(aPrUnit,{"EX3","EX3_VALOR3"})
aAdd(aPrUnit,{"EX3","EX3_VALOR4"})
aAdd(aPrUnit,{"EX3","EX3_VALOR5"})
aAdd(aPrUnit,{"EX3","EX3_VALOR6"})
aAdd(aPrUnit,{"EX5","EX5_PRECO"})
aAdd(aPrUnit,{"EX6","EX6_PRECO"})
aAdd(aPrUnit,{"EXR","EXR_PRECO"})
aAdd(aPrUnit,{"EXR","EXR_PRCTOT"})
aAdd(aPrUnit,{"EXR","EXR_PRCINC"})
aAdd(aPrUnit,{"EXS","EXS_PRECO"})
aAdd(aPrUnit,{"SW1","W1_PRECO"})
aAdd(aPrUnit,{"SW3","W3_PRECO"})
aAdd(aPrUnit,{"SW3","W3_PRECOVE"})
aAdd(aPrUnit,{"SW5","W5_PRECO"})
aAdd(aPrUnit,{"SW7","W7_PRECO"})
aAdd(aPrUnit,{"SW8","W8_PRECO"})
aAdd(aPrUnit,{"SWE","WE_PRECO"})
aAdd(aPrUnit,{"SWI","WI_VALOR1"})
aAdd(aPrUnit,{"SWI","WI_VALOR2"})
aAdd(aPrUnit,{"SWI","WI_VALOR3"})
aAdd(aPrUnit,{"SWI","WI_VALOR4"})
aAdd(aPrUnit,{"SWI","WI_VALOR5"})
aAdd(aPrUnit,{"SWI","WI_VALOR6"})
aAdd(aPrUnit,{"SWN","WN_PRUNI"})
aAdd(aPrUnit,{"SWT","WT_VL_UNIT"})
aAdd(aPrUnit,{"SWT","WT_FOB_UNI"})
aAdd(aPrUnit,{"SYB","YB_VALOR1"})
aAdd(aPrUnit,{"SYB","YB_VALOR2"})
aAdd(aPrUnit,{"SYB","YB_VALOR3"})
aAdd(aPrUnit,{"SYB","YB_VALOR4"})
aAdd(aPrUnit,{"SYB","YB_VALOR5"})
aAdd(aPrUnit,{"SYB","YB_VALOR6"})
aAdd(aPrUnit,{"SYR","YR_VALOR_K"})
aAdd(aPrUnit,{"SYR","YR_VL_MIN"})
aAdd(aPrUnit,{"SYR","YR_VALOR1"})
aAdd(aPrUnit,{"SYR","YR_VALOR2"})
aAdd(aPrUnit,{"SYR","YR_VALOR3"})
aAdd(aPrUnit,{"SYR","YR_VALOR4"})
aAdd(aPrUnit,{"SYR","YR_VALOR5"})
aAdd(aPrUnit,{"SYR","YR_VALOR6"})
aAdd(aPrUnit,{"SYW","YW_MINIMO"})
aAdd(aPrUnit,{"SYW","YW_MAXIMO"})

//**************Campos Preço Unitário								
		
//**************Campos Peso Total								

aAdd(aPsTot,{"ED1","ED1_PESO"})
aAdd(aPsTot,{"ED2","ED2_PESO"})
aAdd(aPsTot,{"ED3","ED3_PESO"})
aAdd(aPsTot,{"ED4","ED4_PESO"})
aAdd(aPsTot,{"EE5","EE5_PESO"})
aAdd(aPsTot,{"EE7","EE7_PESLIQ"})
aAdd(aPsTot,{"EE8","EE8_PSLQTO"})
aAdd(aPsTot,{"EE8","EE8_PSBRTO"})
aAdd(aPsTot,{"EE9","EE9_PSBRTO"})
aAdd(aPsTot,{"EE9","EE9_PSLQTO"})
aAdd(aPsTot,{"EEC","EEC_PESLIQ"})
aAdd(aPsTot,{"EEC","EEC_PESBRU"})
aAdd(aPsTot,{"EEV","EEV_PESBRU"})
aAdd(aPsTot,{"EEX","EEX_PESLIQ"})
aAdd(aPsTot,{"EEX","EEX_PESBRU"})
aAdd(aPsTot,{"EEY","EEY_PESLIQ"})
aAdd(aPsTot,{"EEY","EEY_PESBRU"})
aAdd(aPsTot,{"EI1","EI1_PESOL"})
aAdd(aPsTot,{"EI2","EI2_PESOL"})
aAdd(aPsTot,{"EI3","EI3_PESOL"})
aAdd(aPsTot,{"EI4","EI4_PESO_B"})
aAdd(aPsTot,{"EI9","EI9_KILO1"})
aAdd(aPsTot,{"EI9","EI9_KILO2"})
aAdd(aPsTot,{"EI9","EI9_KILO3"})
aAdd(aPsTot,{"EI9","EI9_KILO4"})
aAdd(aPsTot,{"EI9","EI9_KILO5"})
aAdd(aPsTot,{"EI9","EI9_KILO6"})
aAdd(aPsTot,{"EIB","EIB_PESO"})
aAdd(aPsTot,{"EIJ","EIJ_PESOL"})
aAdd(aPsTot,{"EIS","EIS_PESO"})
aAdd(aPsTot,{"EW2","EW2_PESBRU"})
aAdd(aPsTot,{"EW2","EW2_PESLIQ"})
aAdd(aPsTot,{"EX3","EX3_KILO1"})
aAdd(aPsTot,{"EX3","EX3_KILO2"})
aAdd(aPsTot,{"EX3","EX3_KILO3"})
aAdd(aPsTot,{"EX3","EX3_KILO4"})
aAdd(aPsTot,{"EX3","EX3_KILO5"})
aAdd(aPsTot,{"EX3","EX3_KILO6"})
aAdd(aPsTot,{"EXP","EXP_PESLIQ"})
aAdd(aPsTot,{"EXP","EXP_PESBRU"})
aAdd(aPsTot,{"EXR","EXR_PSLQTO"})
aAdd(aPsTot,{"EXR","EXR_PSBRTO"})
aAdd(aPsTot,{"EXU","EXU_PESOBR"})
aAdd(aPsTot,{"EYH","EYH_PSLQTO"})
aAdd(aPsTot,{"EYH","EYH_PSBRTO"})
aAdd(aPsTot,{"SW2","W2_PESO_B"})
aAdd(aPsTot,{"SW5","W5_PESO"})
aAdd(aPsTot,{"SW6","W6_PESO_BR"})
aAdd(aPsTot,{"SW6","W6_PESO_TX"})
aAdd(aPsTot,{"SW6","W6_PESO_TO"})
aAdd(aPsTot,{"SW6","W6_PESOTOT"})
aAdd(aPsTot,{"SW6","W6_PESOL"})
aAdd(aPsTot,{"SWN","WN_PESOL"})
aAdd(aPsTot,{"SWS","WS_PESO"})

//**************Campos Peso Total								
								
//**************Campos Peso Unitário								

aAdd(aPsUnit,{"ED8","ED8_PESO"})
aAdd(aPsUnit,{"ED9","ED9_PESO"})
aAdd(aPsUnit,{"EE8","EE8_PSLQUN"})
aAdd(aPsUnit,{"EE8","EE8_PSBRUN"})
aAdd(aPsUnit,{"EE9","EE9_PSLQUN"})
aAdd(aPsUnit,{"EE9","EE9_PSBRUN"})
aAdd(aPsUnit,{"EW5","EW5_PESOL"})
aAdd(aPsUnit,{"EW5","EW5_PESOB"})
aAdd(aPsUnit,{"EXR","EXR_PSLQUN"})
aAdd(aPsUnit,{"EXR","EXR_PSBRUN"})
aAdd(aPsUnit,{"EYH","EYH_PSLQUN"})
aAdd(aPsUnit,{"EYH","EYH_PSBRUN"})
aAdd(aPsUnit,{"SW3","W3_PESOL"})
aAdd(aPsUnit,{"SW7","W7_PESO"})
aAdd(aPsUnit,{"SYB","YB_KILO1"})
aAdd(aPsUnit,{"SYB","YB_KILO2"})
aAdd(aPsUnit,{"SYB","YB_KILO3"})
aAdd(aPsUnit,{"SYB","YB_KILO4"})
aAdd(aPsUnit,{"SYB","YB_KILO5"})
aAdd(aPsUnit,{"SYB","YB_KILO6"})
aAdd(aPsUnit,{"SWI","WI_KILO1"})
aAdd(aPsUnit,{"SWI","WI_KILO2"})
aAdd(aPsUnit,{"SWI","WI_KILO3"})
aAdd(aPsUnit,{"SWI","WI_KILO4"})
aAdd(aPsUnit,{"SWI","WI_KILO5"})
aAdd(aPsUnit,{"SWI","WI_KILO6"})
aAdd(aPsUnit,{"SYR","YR_KILO1"})
aAdd(aPsUnit,{"SYR","YR_KILO2"})
aAdd(aPsUnit,{"SYR","YR_KILO3"})
aAdd(aPsUnit,{"SYR","YR_KILO4"})
aAdd(aPsUnit,{"SYR","YR_KILO5"})
aAdd(aPsUnit,{"SYR","YR_KILO6"})
aAdd(aPsUnit,{"EE7","EE7_PESBRU"})

oMedida:aQtd := aQtd
oMedida:aVlrTot := aVlrTot
oMedida:aPrUnit := aPrUnit
oMedida:aPsTot := aPsTot
oMedida:aPsUnit := aPsUnit


If Type("oMedida") == "O"
      lValidx3 := .T.
      nQtdTam    := oMedida:GetQtdTam()
      nQtdDec    := oMedida:GetQtdDec()
	  nPrUnitTam := oMedida:GetPrUnitTam()
	  nPrUnitDec := oMedida:GetPrUnitDec()
	  nVlrTotTam := oMedida:GetVlrTotTam()
	  nVlrTotDec := oMedida:GetVlrTotDec()
	  nPsUnitTam := oMedida:GetPsUnitTam()
	  nPsUnitDec := oMedida:GetPsUnitDec()
	  nPsTotTam  := oMedida:GetPsTotTam()
	  nPsTotDec  := oMedida:GetPsTotDec()
	  lChkQtd    := oMedida:GetChkQtd() 
      lChkPrU    := oMedida:GetChkPru()
      lChkVT     := oMedida:GetChkVT()
      lChkPsU    := oMedida:GetChkPsu()
      lChkPsT    := oMedida:GetChkQPst()
   
   If lChkQtd
      If nQtdTam > 18
      	 MsgInfo("Campos do tipo numérico não podem ter tamanho maior que 18.","Aviso")
      	 Return .F.
      ElseIf nQtdDec > 8
         MsgInfo("Campos do tipo numérico não podem ter mais que 8 decimais", "Aviso")
         Return .F.
      EndIf
   EndIf
   
   If lChkPrU
      If nPrUnitTam > 18
      	 MsgInfo("Campos do tipo numérico não podem ter tamanho maior que 18.","Aviso")
      	 Return .F.
      ElseIf nPrUnitDec > 8
         MsgInfo("Campos do tipo numérico não podem ter mais que 8 decimais", "Aviso")
         Return .F.
      EndIf
   EndIf
   
   If lChkVT
      If nVlrTotTam > 18
      	 MsgInfo("Campos do tipo numérico não podem ter tamanho maior que 18.","Aviso")
      	 Return .F.
      ElseIf nVlrTotDec > 8
         MsgInfo("Campos do tipo numérico não podem ter mais que 8 decimais", "Aviso")
         Return .F.
      EndIf
   EndIf
   
   If lChkPsU
      If nPsUnitTam > 18
      	 MsgInfo("Campos do tipo numérico não podem ter tamanho maior que 18.","Aviso")
      	 Return .F.
      ElseIf nPsUnitDec > 8
         MsgInfo("Campos do tipo numérico não podem ter mais que 8 decimais", "Aviso")
         Return .F.
      EndIf
   EndIf
   
   If lChkPsT
      If nPsTotTam > 18
      	 MsgInfo("Campos do tipo numérico não podem ter tamanho maior que 18.","Aviso")
      	 Return .F.
      ElseIf nPsTotDec > 8
         MsgInfo("Campos do tipo numérico não podem ter mais que 8 decimais", "Aviso")
         Return .F.
      EndIf
   EndIf
 
   For nI := 1 To Len(oUpd:aFiliais)
      If aScan(aFil,oUpd:aFiliais[nI,1]) == 0
         aAdd(aFil,oUpd:aFiliais[nI,1])
      EndIf
   Next
   
   For nI := 1 To Len(aFil)

       If Select("SM0") > 0 .Or. OpenSm0Ex()
          dbSelectArea("SM0")
          SM0->(dbGoto(aFil[nI]))
          If Select("SX2") == 0
             RpcSetType(3) 
             RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL) 
          EndIf      
          
          cMsg += Char(13) + char(10) + Char(13) + char(10) + "************************ Empresa " +  ALLTRIM(STR(aFil[nI])) + " ****************************" +Char(13) + char(10) + Char(13) + char(10)
          SX3->(DbSetOrder(2))
          for i := 1 to len(aQtd)
	         lqtdTam := .F.
	         lQtdDec := .F.
	         if SX3->(dbSeek(aQtd[i][2]))
	            
	            if SX3->X3_TAMANHO <= nQtdTam
			       lQtdTam := .T.	       
			    endif
			          
			    if SX3->X3_DECIMAL <= nQtdDec 
			       lQtdDec := .T.
	            endif 
	            
	            if !lQtdTam .AND. lChkQtd
	                lValidx3 := .F.
	                cMsg += ("Campo: " + alltrim(aQtd[i][2]) + " Tamanho corrente: " + ALLTRIM(STR(SX3->X3_TAMANHO)) + " Tamanho fornecido: " + ALLTRIM(STR(nQtdTam)) + char(13) + char(10))
	             endif
	            if !lQtdDec .AND. lChkQtd
	                lValidx3 := .F.
	                cMsg += ("Campo: " + alltrim(aQtd[i][2]) + " Decimal corrente: " + ALLTRIM(STR(SX3->X3_DECIMAL)) + " Decimal fornecido: " + ALLTRIM(STR(nQtdDec)) + char(13) + char(10))  
	            endif
	         endif
	      next
  
	      for i := 1 to len(aPrUnit)
	         lPrUnitTam  := .F.
	         lPrUnitDec  := .F.
	         if SX3->(dbSeek(aPrUnit[i][2]))
	            
	            if SX3->X3_TAMANHO <= nPrUnitTam 
			       lPrUnitTam := .T.	       
			    endif
			          
			    if SX3->X3_DECIMAL <= nPrUnitDec  
			       lPrUnitDec := .T.
	            endif 
	            
	            if !lPrUnitTam .AND. lChkPrU 
	                lValidx3 := .F.
	                cMsg += ("Campo: " + alltrim(aPrUnit[i][2]) + " Tamanho corrente: " + ALLTRIM(STR(SX3->X3_TAMANHO)) + " Tamanho fornecido: " + ALLTRIM(STR(nPrUnitTam)) + char(13) + char(10))
	             endif
	            if !lPrUnitDec .AND. lChkPrU
	                lValidx3 := .F.
	                cMsg += ("Campo: " + alltrim(aPrUnit[i][2]) + " Decimal corrente: " + ALLTRIM(STR(SX3->X3_DECIMAL)) + " Decimal fornecido: " + ALLTRIM(STR(nPrUnitDec)) + char(13) + char(10))  
	            endif
	         endif
	      next
	      
	      for i := 1 to len(aVlrTot)
	         lVlrTotTam   := .F.
	         lVlrTotDec   := .F.
	         if SX3->(dbSeek(aVlrTot[i][2]))
	            
	            if SX3->X3_TAMANHO <= nVlrTotTam  
			       lVlrTotTam  := .T.	       
			    endif
			          
			    if SX3->X3_DECIMAL <= nVlrTotDec   
			       lVlrTotDec  := .T.
	            endif 
	            
	            if !lVlrTotTam .AND. lChkVT
	                lValidx3 := .F.
	                cMsg += ("Campo: " + alltrim(aVlrTot[i][2]) + " Tamanho corrente: " + ALLTRIM(STR(SX3->X3_TAMANHO)) + " Tamanho fornecido: " + ALLTRIM(STR(nVlrTotTam )) + char(13) + char(10))
	             endif
	            if !lVlrTotDec .AND. lChkVT  
	                lValidx3 := .F.
	                cMsg += ("Campo: " + alltrim(aVlrTot[i][2]) + " Decimal corrente: " + ALLTRIM(STR(SX3->X3_DECIMAL)) + " Decimal fornecido: " + ALLTRIM(STR(nVlrTotDec )) + char(13) + char(10))  
	            endif
	         endif
	      next
	      
	      for i := 1 to len(aPsUnit)
	         lPsUnitTam    := .F.
	         lPsUnitDec    := .F.
	         if SX3->(dbSeek(aPsUnit[i][2]))
	            
	            if SX3->X3_TAMANHO <= nPsUnitTam   
			       lPsUnitTam   := .T.	       
			    endif
			          
			    if SX3->X3_DECIMAL <= nPsUnitDec    
			       lPsUnitDec   := .T.
	            endif 
	            
	            if !lPsUnitTam .AND. lChkPsU 
	                lValidx3 := .F.
	                cMsg += ("Campo: " + alltrim(aPsUnit[i][2]) + " Tamanho corrente: " + ALLTRIM(STR(SX3->X3_TAMANHO)) + " Tamanho fornecido: " + ALLTRIM(STR(nPsUnitTam)) + char(13) + char(10))
	             endif
	            if !lPsUnitDec .AND. lChkPsU  
	                lValidx3 := .F.
	                cMsg += ("Campo: " + alltrim(aPsUnit[i][2]) + " Decimal corrente: " + ALLTRIM(STR(SX3->X3_DECIMAL)) + " Decimal fornecido: " + ALLTRIM(STR(nPsUnitDec)) + char(13) + char(10))  
	            endif
	         endif
	      next
	      
	      for i := 1 to len(aPsTot)
	         lPsTotTam    := .F.
	         lPsTotDec    := .F.
	         if SX3->(dbSeek(aPsTot[i][2]))
	            
	            if SX3->X3_TAMANHO <= nPsTotTam   
			       lPsTotTam   := .T.	       
			    endif
			          
			    if SX3->X3_DECIMAL <= nPsTotDec    
			       lPsTotDec   := .T.
	            endif 
	            
	            if !lPsTotTam .AND. lChkPsT
	                lValidx3 := .F.
	                cMsg += ("Campo: " + alltrim(aPsTot[i][2]) + " Tamanho corrente: " + ALLTRIM(STR(SX3->X3_TAMANHO)) + " Tamanho fornecido: " + ALLTRIM(STR(nPsTotTam)) + char(13) + char(10))
	             endif
	            if !lPsTotDec .AND. lChkPsT 
	                lValidx3 := .F.
	                cMsg += ("Campo: " + alltrim(aPsTot[i][2]) + " Decimal corrente: " + ALLTRIM(STR(SX3->X3_DECIMAL)) + " Decimal fornecido: " + ALLTRIM(STR(nPsTotDec)) + char(13) + char(10))  
	            endif
	         endif
	      next

	      RpcClearEnv()
       EndIf
   next
            
   if !lValidx3  .Or. !Empty(cMsg)
      //eecview(cMsg)
      Define FONT oFont NAME "Mono AS" Size 6,15
      Define MsDialog oDlg2 Title "Atenção! Risco de perda de dados." From 0,0 to 550,550 Pixel
      
	  

	  @ 5,5 Get oMemo  Var cMsg MEMO Size 250,250 Of oDlg2 Pixel READONLY
      oMemo:bRClicked := {||AllwaysTrue()}
	  oMemo:oFont:=oFont
      //,
      Define SButton  From 260,20 Type 1 Action {|| if( (MsgNoYes("Atenção, Você forneceu valores menores do que os atuais no sistema e, portanto, os campos poderão ter uma possivel perca de dados. Deseja continuar? ", "Atenção. Possivel perda de dados")),(nopc := 1, lRet := .T.,oDlg2:End()),(nopc := 0,oDlg2:End(), lRet := .F., msgstop("Atualização  não efetuada", "Aviso"),oDlg2:End()))} Enable Of oDlg2 Pixel 
	  Define SButton  From 260,50 Type 2 Action {||nopc := 0,oDlg2:End(), lRet := .F., msgstop("Atualização  não efetuada", "Aviso")} ENABLE OF oDlg2 PIXEL 
	  Activate MsDialog oDlg2 Center
	  
    else    
    
       nopc := 1
       lRet := .T.
      
   endif 

EndIf 



If (oMedida:nQtdTam == 0 .AND. lChkQtd) .OR. (oMedida:nPrUnitTam == 0 .AND. lChkPrU) .OR.;
   (oMedida:nVlrTotTam == 0 .AND. lChkVT) .OR. (oMedida:nPsUnitTam == 0 .AND. lChkPsU) .OR.;
   (oMedida:nPsTotTam == 0 .AND. lChkPsT)
   msginfo("Preencha todos os campos de tamanho selecionados")
   lValid1 := .F.
else
   lValid1 := .T.
endif
	
if (oMedida:nQtdTam    < (oMedida:nQtdDec + 2) .AND. lChkQtd) .OR. (oMedida:nPrUnitTam < (oMedida:nPrUnitDec + 2) .AND. lChkPrU) .OR.;
   (oMedida:nVlrTotTam < (oMedida:nVlrTotDec + 2) .AND. lChkVT) .OR. (oMedida:nPsUnitTam < (oMedida:nPsUnitDec + 2) .AND. lChkPsU) .OR.;
   (oMedida:nPsTotTam  < (oMedida:nPsTotDec + 2) .AND. lChkPsT)
   Msginfo ("O tamanho dos campos selecionados deve ser duas unidades maior do que os seus decimais")
   lValid2 := .F.
elseif ((oMedida:nQtdTam    > 18 .OR. oMedida:nQtdDec    > 8)  .AND. lChkQtd) .OR. ((oMedida:nPrUnitTam >18 .OR. oMedida:nPrUnitDec > 8) .AND. lChkPrU ) .OR.;
       ((oMedida:nVlrTotTam > 18 .OR. oMedida:nVlrTotDec > 8 ) .AND. lChkVT)  .OR. ((oMedida:nPsUnitTam >18 .OR. oMedida:nPsUnitDec > 8) .AND.lChkPsU)   .OR.;
       ((oMedida:nPsTotTam  > 18 .OR. oMedida:nPsTotDec  > 8 ) .AND. lChkPsT)
    msginfo ("Valor máximo permitido para tamanho: 18" +char(13) + char(10) + "Valor maximo permitido para decimal: 8" + char(13) + char(10) + "Acerte os valores errados dos campos selecionados")
   lValid2 := .F. 
else   
   lValid2 := .T.
endif	

If !lValid1 .OR. !lValid2 .OR. !lRet 
   nOpc := 0
   return .F.
else
   return .T.
endif

return lRet

//*-------------------------*
Static Function UTTESWHG(o)
//*-------------------------*
Local nQtdTam    := oMedida:nQtdTam
Local nQtdDec    := oMedida:nQtdDec
Local nPrUnitTam := oMedida:nPrUnitTam
Local nPrUnitDec := oMedida:nPrUnitDec
Local nVlrTotTam := oMedida:nVlrTotTam
Local nVlrTotDec := oMedida:nVlrTotDec
Local nPsUnitTam := oMedida:nPsUnitTam
Local nPsUnitDec := oMedida:nPsUnitDec
Local nPsTotTam  := oMedida:nPsTotTam
Local nPsTotDec  := oMedida:nPsTotDec
Local aQtd       := oMedida:aQtd
Local aVlrTot    := oMedida:aVlrTot
Local aPrUnit    := oMedida:aPrUnit
Local aPsTot     := oMedida:aPsTot 
Local aPsUnit    := oMedida:aPsUnit
Local lChkQtd    := oMedida:lChkQtd
Local lChkPrU    := oMedida:lChkPrU
Local lChkVT     := oMedida:lChkVT
Local lChkPsU    := oMedida:lChkPsU
Local lChkPsT    := oMedida:lChkPsT

Local cPict := ""
Local aOrd := SaveOrd("SX3")
Local i 


SX3->(DbSetOrder(2))
o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO","X3_TAMANHO","X3_DECIMAL","X3_PICTURE"},2)  

//*******Campos Quantidade
if lChkQtd
   For i := 1 to len(aQtd)
       If SX3->(dbseek(aQtd[i][2]))
          if !empty(SX3->(X3_PICTURE))
             cPict:= Calcpict(nQtdTam,nQtdDec)
          endif
          o:TableData("SX3",{SX3->(X3_ARQUIVO),SX3->(X3_CAMPO),nQtdTam,nQtdDec,cPict})
       endif
    next                                           	
endif
//*******Campos Quantidade

                     

//*******Campos Valor Total
if lChkVT
   For i := 1 to len(aVlrTot)
       If SX3->(dbseek(aVlrTot[i][2]))
          if !empty(SX3->(X3_PICTURE))
             cPict:= Calcpict(nVlrTotTam,nVlrTotDec)
          endif
          o:TableData("SX3",{SX3->(X3_ARQUIVO),SX3->(X3_CAMPO),nVlrTotTam,nVlrTotDec,cPict})  
       endif
    next                                           	
endif
//*******Campos Valor Total


//*******Campos Preço Unitário
if lChkPrU
   For i := 1 to len(aPrUnit)
       If SX3->(dbseek(aPrUnit[i][2]))
          if !empty(SX3->(X3_PICTURE))
             cPict:= Calcpict(nPrUnitTam,nPrUnitDec)
          endif
          o:TableData("SX3",{SX3->(X3_ARQUIVO),SX3->(X3_CAMPO),nPrUnitTam,nPrUnitDec,cPict})  
       endif
    next                                           	
endif
//*******Campos Preço Unitário



//*******Campos Peso Total
if lChkPsT
   For i := 1 to len(aPsTot) // MCF - 10/09/2014
   	   If SX3->(dbseek(aPsTot[i][2]))
         if SX3->X3_TIPO == "N" .And. !Empty(SX3->X3_GRPSXG) 
         	o:TableStruct("SX3",{"X3_ARQUIVO"   ,"X3_CAMPO"      ,"X3_GRPSXG"},2)  
            o:TableData("SX3",{SX3->(X3_ARQUIVO),SX3->(X3_CAMPO),""})
         endif
       EndIf
   Next
   
   For i := 1 to len(aPsTot)
       If SX3->(dbseek(aPsTot[i][2]))
          if !empty(SX3->(X3_PICTURE))
             cPict:= Calcpict(nPsTotTam,nPsTotDec)
          endif
          o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO","X3_TAMANHO","X3_DECIMAL","X3_PICTURE"},2)  
          o:TableData("SX3",{SX3->(X3_ARQUIVO),SX3->(X3_CAMPO),nPsTotTam,nPsTotDec,cPict})
       endif
    next                                           	
endif
//*******Campos Peso Total

//*******Peso Unitário
if lChkPsU
   For i := 1 to len(aPsUnit)
       If SX3->(dbseek(aPsUnit[i][2]))
          if !empty(SX3->(X3_PICTURE))
             cPict:= Calcpict(nPsUnitTam,nPsUnitDec)
          endif
          o:TableData("SX3",{SX3->(X3_ARQUIVO),SX3->(X3_CAMPO),nPsUnitTam,nPsUnitDec,cPict})  
       endif
    next                                           	
endif
//*******Peso Unitário

RestOrd(aOrd)

Return 


//*----------------------*
Static Function CalcPict(nTam,nDec)
//*----------------------*

Local nTam
Local nDec
Local nInt := 0
Local i
Local cPict := "@E " 
Local cPictInt := ""
Local cPictDec := ""
Local nDiv := 0                                          

if nDec == 0
   nInt := nTam
else

   nInt := nTam - (nDec+1) 

   For i := 1 to (nDec + 1)
      cPictDec += "9"
   next
   
   cPictDec := Stuff(cPictDec,1,1,".")
                                                              
   
endif

   nDiv := Int((nInt)/3)
   if (nInt % 3) == 0
      nDiv := nDiv -1
   endif

For i := 1 to nInt
   cPictInt += "9"
next


 
For i := 1 to nDiv
   cPictInt := Stuff(cPictInt,nInt -((i * 3)-1),0,",")   
next

  
cPict += cPictInt + cPictDec

return cPict   

Static Function OpenSM0Ex()
Local lOpen := .F.
Local nLoop := 0 
   
   If !(lOpen := Select("SM0") > 0)
      For nLoop := 1 To 20
          DbUseArea(.T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	     If Select("SM0") > 0
            lOpen := .T.
            DbSetIndex("SIGAMAT.IND")
		    DbSelectArea("SM0")
		    Exit
         EndIf
         Sleep(500)
      Next nLoop
      If !lOpen
         Aviso("Atenção", "Não foi possível a abertura da tabela de empresas de forma exclusiva.", {"Sair"}, 2)
         Final("A atualização não foi executada.")
      EndIf
   EndIf

Return lOpen