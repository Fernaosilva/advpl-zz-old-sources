#Include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RCOMW16  ºAutor  ³ Valdir Faria       º Data ³  DEZ/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Sava os parametros do tipo de produto e intervalo de horas º±±
±±º          ³ em que o Jobs do WF vao ser executados.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Crown - MR - Inntecnet                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³28/07/08³ Acrescimo TPPRO3                             ³±±
±±³Fernando Avelar³22/08/12³ Gravar parâmetros p/ filiais CHAMADO 249919  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function RCOMW16()

Local oSBtn1,oSBtn2,oGet3,oGet4,oGet5,oGet6,oSay7,oSay8,oSay9,oSay10

DbSelectArea("SX6")

_nTam:=Len(SX6->X6_DESCRIC)
_cPar01:=SubsTr(GetMV("CE_TPPROD")+Space(_nTam),1,_nTam)
_nPar01:=GetMV("CE_HORASSC")
_cPar02:=SubsTr(GetMV("CE_TPPRO2")+Space(_nTam),1,_nTam)
_nPar02:=GetMV("CE_HORASPD")
_cPar03:=GetMV("CE_CERECWF")
_nPar03:=GetMV("CE_DIASPD")
_nPar04:=GetMV("MV_X_DCOT")
_nPar05:=GetMV("CE_DIASSC")
*--------------------------------------------------------------* 
* Luiz Cesar - 28/07/2008 - Acrescimo de parametro *
*--------------------------------------------------------------*
_cPar06:=SubsTr(GetMV("CE_TPPRO3")+Space(_nTam),1,_nTam)
*--------------------------------------------------------------*

oDlg_1 := MSDIALOG():Create()
oDlg_1:cName := "oDlg_1"
oDlg_1:cCaption := "Parametros do WF"
oDlg_1:nLeft := 0
oDlg_1:nTop := 0
oDlg_1:nWidth := 767
oDlg_1:nHeight := 570 
oDlg_1:lShowHint := .F.
oDlg_1:lCentered := .T.

oGet3 := TGET():Create(oDlg_1)
oGet3:cName := "oGet3"
oGet3:cCaption := "oGet3"
oGet3:nLeft := 27
oGet3:nTop := 41
oGet3:nWidth := 697
oGet3:nHeight := 21
oGet3:lShowHint := .F.
oGet3:lReadOnly := .F.
oGet3:Align := 0
oGet3:cVariable := "_cPar01"
oGet3:bSetGet := {|u| If(PCount()>0,_cPar01:=u,_cPar01) }
oGet3:lVisibleControl := .T.
oGet3:lPassword := .F.
oGet3:lHasButton := .F.

oGet4 := TGET():Create(oDlg_1)
oGet4:cName := "oGet4"
oGet4:cCaption := "oGet4"
oGet4:nLeft := 27
oGet4:nTop := 96
oGet4:nWidth := 121
oGet4:nHeight := 21
oGet4:lShowHint := .F.
oGet4:lReadOnly := .F.
oGet4:Align := 0
oGet4:cVariable := "_nPar01"
oGet4:bSetGet := {|u| If(PCount()>0,_nPar01:=u,_nPar01) }
oGet4:lVisibleControl := .T.
oGet4:lPassword := .F.
oGet4:lHasButton := .F.
oGet4:Picture := "99"

oGet41:= TGET():Create(oDlg_1)
oGet41:cName := "oGet41"
oGet41:cCaption := "oGet41"
oGet41:nLeft := 321
oGet41:nTop := 096
oGet41:nWidth := 121
oGet41:nHeight := 21
oGet41:lShowHint := .F.
oGet41:lReadOnly := .F.
oGet41:Align := 0
oGet41:cVariable := "_nPar05"
oGet41:bSetGet := {|u| If(PCount()>0,_nPar05:=u,_nPar05) }
oGet41:lVisibleControl := .T.
oGet41:lPassword := .F.
oGet41:lHasButton := .F.
oGet41:Picture := "999"

oGet5 := TGET():Create(oDlg_1)
oGet5:cName := "oGet5"
oGet5:cCaption := "oGet5"
oGet5:nLeft := 27
oGet5:nTop := 181
oGet5:nWidth := 696
oGet5:nHeight := 21
oGet5:lShowHint := .F.
oGet5:lReadOnly := .F.
oGet5:Align := 0
oGet5:cVariable := "_cPar02"
oGet5:bSetGet := {|u| If(PCount()>0,_cPar02:=u,_cPar02) }
oGet5:lVisibleControl := .T.
oGet5:lPassword := .F.
oGet5:lHasButton := .F.

oGet6 := TGET():Create(oDlg_1)
oGet6:cName := "oGet6"
oGet6:cCaption := "oGet6"
oGet6:nLeft := 27
oGet6:nTop := 245
oGet6:nWidth := 121
oGet6:nHeight := 21
oGet6:lShowHint := .F.
oGet6:lReadOnly := .F.
oGet6:Align := 0
oGet6:cVariable := "_cPar06"
oGet6:bSetGet := {|u| If(PCount()>0,_cPar06:=u,_cPar06) }
oGet6:lVisibleControl := .T.
oGet6:lPassword := .F.
oGet6:lHasButton := .F.

oGetA := TGET():Create(oDlg_1)
oGetA:cName := "oGetA"
oGetA:cCaption := "oGetA"
oGetA:nLeft := 27
oGetA:nTop := 299
oGetA:nWidth := 121
oGetA:nHeight := 21
oGetA:lShowHint := .F.
oGetA:lReadOnly := .F.
oGetA:Align := 0
oGetA:cVariable := "_nPar02"
oGetA:bSetGet := {|u| If(PCount()>0,_nPar02:=u,_nPar02) }
oGetA:lVisibleControl := .T.
oGetA:lPassword := .F.
oGetA:lHasButton := .F.
oGetA:Picture := "99"

oGet7 := TGET():Create(oDlg_1)
oGet7:cName := "oGet7"
oGet7:cCaption := "oGet7"
oGet7:nLeft := 27
oGet7:nTop := 354   
oGet7:nWidth := 121
oGet7:nHeight := 21
oGet7:lShowHint := .F.
oGet7:lReadOnly := .F.
oGet7:Align := 0
oGet7:cVariable := "_cPar03"
oGet7:bSetGet := {|u| If(PCount()>0,_cPar03:=u,_cPar03) }
oGet7:lVisibleControl := .T.
oGet7:lPassword := .F.
oGet7:lHasButton := .F.
oGet7:Picture := "!"

oGet8 := TGET():Create(oDlg_1)
oGet8:cName := "oGet8"
oGet8:cCaption := "oGet8"
oGet8:nLeft := 321
oGet8:nTop := 354   
oGet8:nWidth := 121
oGet8:nHeight := 21
oGet8:lShowHint := .F.
oGet8:lReadOnly := .F.
oGet8:Align := 0
oGet8:cVariable := "_nPar03"
oGet8:bSetGet := {|u| If(PCount()>0,_nPar03:=u,_nPar03) }
oGet8:lVisibleControl := .T.
oGet8:lPassword := .F.
oGet8:lHasButton := .F.
oGet8:Picture := "999"

oGet9 := TGET():Create(oDlg_1)
oGet9:cName := "oGet9"
oGet9:cCaption := "oGet9"
oGet9:nLeft := 27
oGet9:nTop := 454  
oGet9:nWidth := 121
oGet9:nHeight := 21
oGet9:lShowHint := .F.
oGet9:lReadOnly := .F.
oGet9:Align := 0
oGet9:cVariable := "_nPar04"
oGet9:bSetGet := {|u| If(PCount()>0,_nPar04:=u,_nPar04) }
oGet9:lVisibleControl := .T.
oGet9:lPassword := .F.
oGet9:lHasButton := .F.
oGet9:Picture := "999"

*--------------------------------------------------------------* 
* Botoes: executa ou sai sem alterar *
*--------------------------------------------------------------*

oSBtn1 := SBUTTON():Create(oDlg_1)
oSBtn1:cName := "oSBtn1"
oSBtn1:cCaption := "OK"
oSBtn1:nLeft := 599
oSBtn1:nTop := 500   
oSBtn1:nWidth := 52
oSBtn1:nHeight := 22
oSBtn1:lShowHint := .F.
oSBtn1:lReadOnly := .F.
oSBtn1:Align := 0
oSBtn1:lVisibleControl := .T.
oSBtn1:nType := 1
oSBtn1:bLClicked := {|| _fSavePar() }

oSBtn2 := SBUTTON():Create(oDlg_1)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := "Sair"
oSBtn2:nLeft := 670
oSBtn2:nTop := 500  
oSBtn2:nWidth := 52
oSBtn2:nHeight := 22
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 2
oSBtn2:bLClicked :=  {|| odlg_1:end() }

*--------------------------------------------------------------* 
* Inicio dos titulos dos Gets *
*--------------------------------------------------------------*

oSay4 := TSAY():Create(oDlg_1)
oSay4:cName := "oSay4"
oSay4:cCaption := 'SOLICITAÇÕES'
oSay4:nLeft := 24
oSay4:nTop := 05
oSay4:nWidth := 671
oSay4:nHeight := 17
oSay4:lShowHint := .F.
oSay4:lReadOnly := .F.
oSay4:Align := 0
oSay4:lVisibleControl := .T.
oSay4:lWordWrap := .F.
oSay4:lTransparent := .F.
oSay4:oFont:=TFont():New( ,,15,,.T.,,,,,.f. )

oSay5 := TSAY():Create(oDlg_1)
oSay5:cName := "oSay5"
oSay5:cCaption :='Formato para os códigos de produto para o envio das SCs em Aberto: {"A","aa","9510"}'
oSay5:nLeft := 26
oSay5:nTop := 21
oSay5:nWidth := 671
oSay5:nHeight := 17
oSay5:lShowHint := .F.
oSay5:lReadOnly := .F.
oSay5:Align := 0
oSay5:lVisibleControl := .T.
oSay5:lWordWrap := .F.
oSay5:lTransparent := .F.

oSay6 := TSAY():Create(oDlg_1)
oSay6:cName := "oSay6"
oSay6:cCaption := "Tempo em horas para executar a rotina: SC´s em Aberto"
oSay6:nLeft := 26                                                                                 
oSay6:nTop := 76
oSay6:nWidth := 462
oSay6:nHeight := 17
oSay6:lShowHint := .F.
oSay6:lReadOnly := .F.
oSay6:Align := 0
oSay6:lVisibleControl := .T.
oSay6:lWordWrap := .F.
oSay6:lTransparent := .F.

oSay7 := TSAY():Create(oDlg_1)
oSay7:cName := "oSay7"
oSay7:cCaption := "Quantos dias decorridos da emissao p/ envio das SC´s em atraso?"
oSay7:nLeft := 320
oSay7:nTop := 076
oSay7:nWidth := 462
oSay7:nHeight := 17
oSay7:lShowHint := .F.
oSay7:lReadOnly := .F.
oSay7:Align := 0
oSay7:lVisibleControl := .T.
oSay7:lWordWrap := .F.
oSay7:lTransparent := .F.

oSay8 := TSAY():Create(oDlg_1)
oSay8:cName := "oSay8"
oSay8:cCaption := 'PEDIDOS'
oSay8:nLeft := 24
oSay8:nTop := 145
oSay8:nWidth := 671
oSay8:nHeight := 17
oSay8:lShowHint := .F.
oSay8:lReadOnly := .F.
oSay8:Align := 0
oSay8:lVisibleControl := .T.
oSay8:lWordWrap := .F.
oSay8:lTransparent := .F.
oSay8:oFont:=TFont():New( ,,15,,.T.,,,,,.F. )

oSay9 := TSAY():Create(oDlg_1)
oSay9:cName := "oSay9"
oSay9:cCaption := 'Parametro de itens de folow-up. {"A","aa","9510"}'
oSay9:nLeft := 26
oSay9:nTop := 161
oSay9:nWidth := 671
oSay9:nHeight := 17
oSay9:lShowHint := .F.
oSay9:lReadOnly := .F.
oSay9:Align := 0
oSay9:lVisibleControl := .T.
oSay9:lWordWrap := .F.
oSay9:lTransparent := .F.

oSayA := TSAY():Create(oDlg_1)
oSayA:cName := "oSayA"
oSayA:cCaption := 'Param. itens de prz de entrega. {"A","aa","9510"}'
oSayA:nLeft := 26
oSayA:nTop := 225
oSayA:nWidth := 671
oSayA:nHeight := 17
oSayA:lShowHint := .F.
oSayA:lReadOnly := .F.
oSayA:Align := 0
oSayA:lVisibleControl := .T.
oSayA:lWordWrap := .F.
oSayA:lTransparent := .F.

oSay10 := TSAY():Create(oDlg_1)
oSay10:cName := "oSay10"
oSay10:cCaption := "Tempo em horas que deverá ser executado a rotina: e-maiis não respondidos pelo Fornecedor"
oSay10:nLeft := 26
oSay10:nTop := 279
oSay10:nWidth := 462
oSay10:nHeight := 17
oSay10:lShowHint := .F.
oSay10:lReadOnly := .F.
oSay10:Align := 0
oSay10:lVisibleControl := .T.
oSay10:lWordWrap := .F.
oSay10:lTransparent := .F.

oSay11 := TSAY():Create(oDlg_1)
oSay11:cName := "oSay11"
oSay11:cCaption := "Comprador Recebe e-mail enviado ao Fornecedor?"
oSay11:nLeft := 26
oSay11:nTop := 333
oSay11:nWidth := 462
oSay11:nHeight := 17
oSay11:lShowHint := .F.
oSay11:lReadOnly := .F.
oSay11:Align := 0
oSay11:lVisibleControl := .T.
oSay11:lWordWrap := .F.
oSay11:lTransparent := .F.

oSay12 := TSAY():Create(oDlg_1)
oSay12:cName := "oSay12"
oSay12:cCaption := "Quantos dias de antecedencia da entrega para o envio do WF ao Fornecedor?"
oSay12:nLeft := 320
oSay12:nTop := 333
oSay12:nWidth := 462
oSay12:nHeight := 17
oSay12:lShowHint := .F.
oSay12:lReadOnly := .F.
oSay12:Align := 0
oSay12:lVisibleControl := .T.
oSay12:lWordWrap := .F.
oSay12:lTransparent := .F.

oSay13 := TSAY():Create(oDlg_1)
oSay13:cName := "oSay13"
oSay13:cCaption := "COTAÇÕES"
oSay13:nLeft := 24
oSay13:nTop := 418 
oSay13:nWidth := 462
oSay13:nHeight := 17
oSay13:lShowHint := .F.
oSay13:lReadOnly := .F.
oSay13:Align := 0
oSay13:lVisibleControl := .T.
oSay13:lWordWrap := .F.
oSay13:lTransparent := .F.
oSay13:oFont:=TFont():New( ,,15,,.T.,,,,,.F. )

oSay14 := TSAY():Create(oDlg_1)                             
oSay14:cName := "oSay14"
oSay14:cCaption := "Quantos dias s/ resposta para reenviar a cotação ao fornecedor?"
oSay14:nLeft := 26
oSay14:nTop := 434 
oSay14:nWidth := 462
oSay14:nHeight := 17
oSay14:lShowHint := .F.
oSay14:lReadOnly := .F.
oSay14:Align := 0
oSay14:lVisibleControl := .T.
oSay14:lWordWrap := .F.
oSay14:lTransparent := .F.

oDlg_1:Activate()

Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FSAVEPAR  ºAutor  ³                   º Data ³  DEZ/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gravar novo conteudo do parametro                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MR CONSULTORIA                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _fSavePar()

DbSelectArea("SX6")

*--------------------------------------------------------------* 
* Fernando Avelar - 22/08/2012 - Gravar parâmetros por filial  *
*--------------------------------------------------------------*

PutMv("CE_TPPROD",_cPar01)

/*
If DbSeek(xFilial()+"CE_TPPROD")
   If RecLock("SX6",.f.)
      SX6->X6_CONTEUD:=_cPar01
      MsUnlock()
   Endif
Else
   If DbSeek("  CE_TPPROD")
      If RecLock("SX6",.f.)
         SX6->X6_CONTEUD:=_cPar01
         MsUnlock()
      Endif
   Endif
Endif
*/

PutMv("CE_TPPRO2",_cPar02)

/*
If DbSeek(xFilial()+"CE_TPPRO2")
   If RecLock("SX6",.f.)
      SX6->X6_CONTEUD:=_cPar02
      MsUnlock()
   Endif
Else
   If DbSeek("  CE_TPPRO2")
      If RecLock("SX6",.f.)
         SX6->X6_CONTEUD:=_cPar02
         MsUnlock()
      Endif
   Endif
Endif
*/

PutMv("CE_HORASSC",_nPar01)
                           
/*
If DbSeek(xFilial()+"CE_HORASSC")
   If RecLock("SX6",.f.)
      SX6->X6_CONTEUD:=Str(_nPar01)
      MsUnlock()
   Endif
Else
   If DbSeek("  CE_HORASSC")
      If RecLock("SX6",.f.)
         SX6->X6_CONTEUD:=Str(_nPar01)
         MsUnlock()
      Endif
   Endif
Endif
*/

PutMv("CE_HORASPD",_nPar02)

/*
If DbSeek(xFilial()+"CE_HORASPD")
   If RecLock("SX6",.f.)
      SX6->X6_CONTEUD:=Str(_nPar02)
      MsUnlock()
   Endif
Else
   If DbSeek("  CE_HORASPD")
      If RecLock("SX6",.f.)
         SX6->X6_CONTEUD:=Str(_nPar02)
         MsUnlock()
      Endif
   Endif
Endif
*/

PutMv("CE_DIASPD",_nPar03)

/*
If DbSeek(xFilial()+"CE_DIASPD")
   If RecLock("SX6",.f.)
      SX6->X6_CONTEUD:=Str(_nPar03)
      MsUnlock()
   Endif
Else
   If DbSeek("  CE_DIASPD")
      If RecLock("SX6",.f.)
         SX6->X6_CONTEUD:=Str(_nPar03)
         MsUnlock()
      Endif
   Endif
Endif
*/

PutMv("CE_DIASSC",_nPar05)

/*
If DbSeek(xFilial()+"CE_DIASSC")
   If RecLock("SX6",.f.)
      SX6->X6_CONTEUD:=Str(_nPar05)
      MsUnlock()
   Endif
Else
   If DbSeek("  CE_DIASSC")
      If RecLock("SX6",.f.)
         SX6->X6_CONTEUD:=Str(_nPar05)
         MsUnlock()
      Endif
   Endif
Endif
*/

PutMv("CE_CERECWF",_cPar03)

/*
If DbSeek(xFilial()+"CE_CERECWF")
   If RecLock("SX6",.f.)
      SX6->X6_CONTEUD:=(_cPar03)
      MsUnlock()
   Endif
Else
   If DbSeek("  CE_CERECWF")
      If RecLock("SX6",.f.)
         SX6->X6_CONTEUD:=(_cPar03)
         MsUnlock()
      Endif
   Endif
Endif
*/

PutMv("MV_X_DCOT",_nPar04)

/*
If DbSeek(xFilial()+"MV_X_DCOT")
   If RecLock("SX6",.f.)
      SX6->X6_CONTEUD:=STR(_nPar04)
      MsUnlock()
   Endif
Else
   If DbSeek("  MV_X_DCOT")
      If RecLock("SX6",.f.)
         SX6->X6_CONTEUD:=STR(_nPar04)
         MsUnlock()
      Endif
   Endif
Endif
*/

PutMv("CE_TPPRO3",_cPar06)

/*
If DbSeek(xFilial("SX6")+"CE_TPPRO3")
   If RecLock("SX6",.f.)
      SX6->X6_CONTEUD:=_cPar06
      MsUnlock()
   Endif
Endif
*/

*--------------------------------------------------------------*

oDlg_1:end()
Return
