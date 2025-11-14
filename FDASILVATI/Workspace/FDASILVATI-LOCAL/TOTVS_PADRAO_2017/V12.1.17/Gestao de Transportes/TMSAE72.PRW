#INCLUDE "Tmsae72.ch"
#INCLUDE "Protheus.ch"

#DEFINE CTMARCA  1
#DEFINE CTCORBRW 2
#DEFINE CTFILORI 3
#DEFINE CTVIAGEM 4
#DEFINE CTTIPVIA 5
#DEFINE CTROTA   6
#DEFINE CTDESROT 7
#DEFINE CTDATGER 8
#DEFINE CTHORGER 9
#DEFINE CTSERTMS 10
#DEFINE CTDESSVT 11
#DEFINE CTDTQREC 12
#DEFINE CTCODVEI 13
#DEFINE CTCODRB1 14
#DEFINE CTCODRB2 15
#DEFINE CTCDSERT 16
#DEFINE CTCODRB3 17
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSAE72   ³ Autor ³Katia                  ³ Data ³24.09.2012|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de monitoramento do CL-e                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSAE72(cFilIni,CFilFim,cVSerTms,cViagemIni,cViagemFim,cStatus)

Local cIdEnt    := ""
Local aSize     := {}
Local aObjects  := {}
Local aListBox  := {}
Local aInfo     := {}
Local aPosObj   := {}
Local aArea     := GetArea()

Local oAmarelo  := LoadBitmap(GetResources(),'BR_AMARELO' )
Local oVermelho := LoadBitmap(GetResources(),'BR_VERMELHO')
Local oAzul     := LoadBitmap(GetResources(),'BR_AZUL'    )
Local oPreto    := LoadBitmap(GetResources(),'BR_PRETO'   )
Local oVerde    := LoadBitmap(GetResources(),'BR_VERDE'   )
Local oOk       := LoadBitMap(GetResources(),"LBOK"       )
Local oNo       := LoadBitMap(GetResources(),"LBNO"       )
Local oDlg      := Nil
Local oSay
Local oWS
Local oBtn01
Local oBtn02
Local oBtn03
Local oBtn04
Local oBtn05
Local oBtn06
Local oBtn07
Local oBtn08
Local bLineBkp


Private oListBox  := Nil
Private oQtdDoc   := Nil
Private oQtdMrk   := Nil
Private nQtdDoc   := 0
Private nQtdMrk   := 0
Private lExecAuto := .F.
Private aPergCLE  := {}

//-- Checkbox
Private lAllMark := .F.	//-- Usado para o controle da marca de todos os documentos
Private aDocMark := {}	//-- Doctos Marcados

Aadd(aPergCLE,{cFilIni,cFilFim,cVSerTms,cViagemIni,cViagemFim,cStatus})

CursorWait()
TMS72LIST(@aListBox, aPergCLE)
CursorArrow()

	aSize    := MsAdvSize(.F. )
	aObjects := {}

	AAdd( aObjects, { 100, 020, .T., .F., .T.  } )
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, { 100, 020, .F., .F. } )

	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3, .T.  }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )

	DEFINE MSDIALOG oDlg TITLE STR0001 From aSize[7],0 to aSize[6],aSize[5] OF oMainWnd PIXEL	//-- "Monitor - (CT-e) Conhecimento de Transporte Eletrônico"

		oPanel := TPanel():New(aPosObj[1,1],aPosObj[1,2],"",oDlg,,,,,CLR_WHITE,(aPosObj[1,3]), (aPosObj[1,4]), .T.,.T.)

		If !Empty(aListBox[1,CTVIAGEM])
			nQtdDoc := Len(aListBox)
		EndIf

		@ 007,080 SAY "Quantidade Total de Viagens:" OF oPanel PIXEL
		@ 005,157 MSGET oQtdDoc VAR nQtdDoc WHEN .F. OF oPanel PIXEL PICTURE '@E 999,999,999'
		@ 007,230 SAY "Quantidade Viagens Marcadas:" OF oPanel PIXEL
		@ 005,311 MSGET oQtdMrk VAR nQtdMrk WHEN .F. OF oPanel PIXEL PICTURE '@E 999,999,999'

		//-- Cabecalho dos campos do Monitor.
		@ aPosObj[2,1],aPosObj[2,2] LISTBOX oListBox Fields HEADER;
			"","",STR0002,STR0003,STR0004,STR0005,STR0019,STR0006,;
			STR0007,STR0020,STR0021,STR0034 SIZE aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1] PIXEL 

		oListBox:SetArray( aListBox )
		oListBox:bLDblClick := { || TMS72Mrk(aListBox) }

		oListBox:bLine      := { || { Iif(	aListBox[ oListBox:nAT,CTMARCA ] == '1',oOk,oNo),;
											aListBox[ oListBox:nAT,CTCORBRW],;
											aListBox[ oListBox:nAT,CTFILORI],;
											aListBox[ oListBox:nAT,CTVIAGEM],;
											aListBox[ oListBox:nAT,CTTIPVIA],;
											aListBox[ oListBox:nAT,CTROTA  ],;
											aListBox[ oListBox:nAT,CTDESROT],;
											aListBox[ oListBox:nAT,CTDATGER],;
											aListBox[ oListBox:nAT,CTHORGER],;
											aListBox[ oListBox:nAT,CTSERTMS],;
											aListBox[ oListBox:nAT,CTDESSVT],;
											aListBox[ oListBox:nAT,CTCODVEI]}}

		@ aPosObj[3,1],aPosObj[3,4] - 100 BUTTON oBtn01 PROMPT STR0011 ACTION TMS72Psq(aListBox)	 	  		OF oDlg PIXEL SIZE 035,011	//-- "Pesquisar"
		@ aPosObj[3,1],aPosObj[3,4] - 060 BUTTON oBtn02 PROMPT STR0012 ACTION SpedNFeCfg()			 			OF oDlg PIXEL SIZE 035,011	//-- "Wiz.Config"
		@ aPosObj[3,1],aPosObj[3,4] - 020 BUTTON oBtn03 PROMPT STR0014 ACTION SpedCLePar()			   			OF oDlg PIXEL SIZE 035,011	//-- "Parametros"
		@ aPosObj[3,1],aPosObj[3,4] + 020 BUTTON oBtn04 PROMPT STR0013 ACTION TMS72ENV(aListBox, aPergCLE)	OF oDlg PIXEL SIZE 035,011	//-- "Gerar Cl-e"
		@ aPosObj[3,1],aPosObj[3,4] + 060 BUTTON oBtn05 PROMPT STR0010	ACTION SpedCLeMnt() 						OF oDlg PIXEL SIZE 035,011	//-- "Monitor"
		@ aPosObj[3,1],aPosObj[3,4] + 100 BUTTON oBtn06 PROMPT STR0015 ACTION TMS72Vis(aListBox)	 			OF oDlg PIXEL SIZE 035,011	//-- "Visualizar"
		@ aPosObj[3,1],aPosObj[3,4] + 140 BUTTON oBtn07 PROMPT STR0044	ACTION Iif(aListBox[oListBox:nAT,CTCORBRW]:CNAME=='BR_VERDE',TMS72VsCLE(aListBox[ oListBox:nAT,CTFILORI],	aListBox[ oListBox:nAT,CTVIAGEM],aListBox[ oListBox:nAT,CTCDSERT]),'.F.') OF oDlg PIXEL SIZE 035,011	//-- "Consulta CLE"
		@ aPosObj[3,1],aPosObj[3,4] + 180 BUTTON oBtn07 PROMPT STR0009	ACTION TMSE72LEG()						OF oDlg PIXEL SIZE 035,011	//-- "Legenda"
		@ aPosObj[3,1],aPosObj[3,4] + 220 BUTTON oBtn08 PROMPT STR0016 ACTION oDlg:End() 						OF oDlg PIXEL SIZE 035,011	//-- "Sair"

	ACTIVATE MSDIALOG oDlg

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMS72LIST ³ Autor ³Katia                  ³ Data ³25.09.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina responsavel por selecionar as Viagens                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS72LIST(aListBox, aPergCLE)
Local cQuery    := ''
Local lRetorno  := .T.
Local oVermelho := LoadBitmap( GetResources(),'BR_VERMELHO'	)
Local oAzul     := LoadBitmap( GetResources(),'BR_AZUL'		)
Local oVerde    := LoadBitmap( GetResources(),'BR_VERDE'	)
Local cTipDoc   := ''
Local oCor      := {}
Local nPosMrk   := 0
Local cTME70QRY := ''
Local cAliasQry := ''
Local cTipVia   := ''
Local cFilSF2	:= ''
Local lCapeada  := .F.
Local cSeekDUD  := ''
Local lRet      := .T.
Local aArea     := GetArea()

Private ccSerTms := ''
Private ccTipTra := ''

nQtdMrk := 0

dbSelectArea('DTQ')

cAliasQry := GetNextAlias()
cQuery := " SELECT DTQ.DTQ_FILORI, DTQ.DTQ_VIAGEM, DTQ.DTQ_TIPVIA, DTQ.DTQ_ROTA, DTQ.DTQ_DATGER, DTQ.DTQ_HORGER, "
cQuery += "   DTQ.DTQ_OK, DTQ.DTQ_SERTMS, DTQ.DTQ_TIPTRA, DTQ.DTQ_TIPVIA, DTQ.R_E_C_N_O_ DTQRECNO, DTR.DTR_CODVEI, DTR.DTR_CODRB1, DTR.DTR_CODRB2 " 
cQuery += " , DTR.DTR_CODRB3 "
cQuery += "   FROM " + RetSqlName('DTQ') + " DTQ " 
cQuery += "   JOIN " + RetSqlName("DTR") + " DTR "
cQuery += "    ON DTR.DTR_FILIAL = '" + xFilial("DTR") + "' "
cQuery += "   AND DTR.DTR_FILORI = DTQ.DTQ_FILORI "
cQuery += "   AND DTR.DTR_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "   AND DTR.D_E_L_E_T_ = ' ' "
cQuery += "   WHERE DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "' "
cQuery += "   AND DTQ.DTQ_FILORI BETWEEN '" + aPergCLE[1,1] + "' AND '" + aPergCLE[1,2] + "' "
cQuery += "	  AND DTQ.DTQ_SERTMS  = '" + aPergCLE[1,3] + "'"
cQuery += "   AND DTQ.DTQ_VIAGEM BETWEEN '" + aPergCLE[1,4] + "' AND '" + aPergCLE[1,5] + "' "
cQuery += "   AND DTQ.DTQ_STATUS = '" +  StrZero(5,Len(DTQ->DTQ_STATUS)) + "' "   //Fechada
cQuery += "   AND DTQ.D_E_L_E_T_ = ' ' "
cQuery += "   ORDER BY DTQ.DTQ_FILORI, DTQ.DTQ_VIAGEM"
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)

TcSetField(cAliasQry,"DTQ_DATGER", "D", 8, 0)

If !(cAliasQry)->(Eof())
	While (cAliasQry)->(!Eof())
		lRet    := .T.
		ccSerTms:= (cAliasQry)->DTQ_SERTMS
		ccTipTra:= (cAliasQry)->DTQ_TIPTRA
		cTipVia := ''

		If (cAliasQry)->DTQ_TIPVIA == '1'
			cTipVia := 'Normal'
		ElseIf (cAliasQry)->DTQ_TIPVIA == '2'
			cTipVia := 'Vazia'
		ElseIf (cAliasQry)->DTQ_TIPVIA == '3'
			cTipVia := 'Planejada'
		ElseIf (cAliasQry)->DTQ_TIPVIA == '4'
			cTipVia := 'Socorro'
		ElseIf (cAliasQry)->DTQ_TIPVIA == '5'
			cTipVia := 'Redespacho'
		EndIf

		lCapeada:= .F.
		DUD->(DbSetOrder(2)) //DUD_FILIAL+DUD_FILORI+DUD_VIAGEM+DUD_SEQUEN+DUD_FILDOC+DUD_DOC+DUD_SERIE
		DUD->(MsSeek(cSeekDUD := xFilial('DUD')+(cAliasQry)->DTQ_FILORI+(cAliasQry)->DTQ_VIAGEM))
		While DUD->(!Eof() .And. DUD_FILIAL+DUD_FILORI+DUD_VIAGEM == cSeekDUD)
			If DUD->DUD_STATUS <> StrZero(9, Len(DUD->DUD_STATUS))  //Cancelado
				cFilSF2	:= Iif(Empty(xFilial('SF2')), xFilial('SF2'), DUD->DUD_FILDOC)
				SF2->(DbSetOrder(1)) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
				If	SF2->(dBSeek(cFilSF2 + DUD->DUD_DOC + DUD->DUD_SERIE))
					If !Empty(SF2->F2_CHVCLE) .Or. !Empty(SF2->F2_IDCLE)
						lCapeada:= .T.
					EndIf
				EndIf
			EndIf
			DUD->(dbSkip())
		EndDo

		If Left(aPergCLE[1,6],1) == '1' .And. !lCapeada 	//Capeada
			lRet:= .F.
		ElseIf Left(aPergCLE[1,6],1) == '2' .And. lCapeada //Não Capeada
			lRet:= .F.
		EndIf

		If lRet
			//-- De acordo com a situacao, seleciona uma determinada cor p/ o Objeto.
			If lCapeada
				oCor := oVerde
			Else
				oCor := oVermelho
			EndIf

			Aadd(aListBox,Array(16))
			nPosMrk := Ascan(aDocMark,{ | e | e[1]+e[2] == (cAliasQry)->DTQ_FILORI+(cAliasQry)->DTQ_VIAGEM })  
			If nPosMrk > 0 //.and. AllTrim((cAliasQry)->DT6_SITCTE) <> "2"
				If AllTrim(aDocMark[nPosMrk,3]) == "1"
					nQtdMrk++
				EndIf
			EndIf
			aListBox[Len(aListBox),CTMARCA ] := Iif(nPosMrk == 0 .Or. AllTrim((cAliasQry)->DTQ_OK) == "2" ,'2',aDocMark[nPosMrk,3])         
			aListBox[Len(aListBox),CTCORBRW] := oCor
			aListBox[Len(aListBox),CTFILORI] := (cAliasQry)->DTQ_FILORI
			aListBox[Len(aListBox),CTVIAGEM] := (cAliasQry)->DTQ_VIAGEM
			aListBox[Len(aListBox),CTTIPVIA] := cTipVia
			aListBox[Len(aListBox),CTROTA  ] := (cAliasQry)->DTQ_ROTA
			aListBox[Len(aListBox),CTDESROT] := Posicione('DA8',1,xFilial('DA8')+(cAliasQry)->DTQ_ROTA,'DA8_DESC')
			aListBox[Len(aListBox),CTDATGER] := (cAliasQry)->DTQ_DATGER
			aListBox[Len(aListBox),CTHORGER] := Transform((cAliasQry)->DTQ_HORGER,X3Picture("DTQ_HORGER")) 
			aListBox[Len(aListBox),CTSERTMS] := AllTrim(TmsValField('ccSerTms',.F.))
			aListBox[Len(aListBox),CTDESSVT] := AllTrim(TmsValField('ccTipTra',.F.))
			aListBox[Len(aListBox),CTDTQREC] := (cAliasQry)->DTQRECNO
			aListBox[Len(aListBox),CTCODVEI] := (cAliasQry)->DTR_CODVEI
			aListBox[Len(aListBox),CTCODRB1] := (cAliasQry)->DTR_CODRB1
			aListBox[Len(aListBox),CTCODRB2] := (cAliasQry)->DTR_CODRB2
			aListBox[Len(aListBox),CTCDSERT] := ccSerTms
			aListBox[Len(aListBox),CTCODRB3] := (cAliasQry)->DTR_CODRB3
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
EndIf

If Empty(aListBox)
	Aadd(aListBox,Array(17))
	aListBox[Len(aListBox),CTMARCA ] := '2'
	aListBox[Len(aListBox),CTCORBRW] := ''
	aListBox[Len(aListBox),CTFILORI] := ''
	aListBox[Len(aListBox),CTVIAGEM] := ''
	aListBox[Len(aListBox),CTTIPVIA] := ''
	aListBox[Len(aListBox),CTROTA  ] := ''
	aListBox[Len(aListBox),CTDESROT] := ''
	aListBox[Len(aListBox),CTDATGER] := ''
	aListBox[Len(aListBox),CTHORGER] := ''
	aListBox[Len(aListBox),CTSERTMS] := ''
	aListBox[Len(aListBox),CTDESSVT] := ''
	aListBox[Len(aListBox),CTDTQREC] := 0
	aListBox[Len(aListBox),CTCODVEI] := 0
	aListBox[Len(aListBox),CTCODRB1] := 0
	aListBox[Len(aListBox),CTCODRB2] := 0
	aListBox[Len(aListBox),CTCDSERT] := 0
	aListBox[Len(aListBox),CTCODRB3] := 0
EndIf

(cAliasQry)->(dbCloseArea())

RestArea(aArea)
Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMS72ENV  ³ Autor ³Katia                  ³ Data ³25.09.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina responsavel por montar a capa de lote                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Param[1] - Array contendo os doc. da tela.                  ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TMS72ENV(aListBox,aPergCLE,lRefresh)
Local   aVgeTra := {}
Local   lEnd    := .F.
Local   aArea   := GetArea()

Default aListBox   := {}
Default aPergCLE   := {}
Default lRefresh   := .T.

If !lExecAuto
	If Ascan( aListBox, { | e | e[CTMARCA] == '1' } ) == 0
		MsgAlert(STR0024)	// -- "Não existem viagens marcadas para gerar a capa de lote!" 
		Return
	Else
		If !MsgYesNo(STR0025)	// -- "Confirma geração das viagens marcadas?"
			Return
		EndIf
	EndIf
EndIf

//--- Monta vetor com as viagens selecionadas
aVgeTra := TMS72Doc( aListBox, '1' )

Processa( { |lEnd| TMS72PrEnv(aVgeTra,@lEnd,aPergCLE[1][3]) }, , 'Preparando a capa de lote...', .T. ) 

If lRefresh
	//-- Retira marca dos documentos autorizados
	TMS72Ret(aListBox)
	//-- Realiza refresh no BROWSE
	TMS72Rfs(@aListBox, aPergCLE)
EndIf

RestArea(aArea)

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMS72PrEnv³ Autor ³ Katia                 ³ Data ³25.09.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Processamento da geracao de capa de lote          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Param[1] - Array contendo os doc. da tela.                  ³±±
±±³          ³lExp1    - Controle para interromper o processamento        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TMS72PrEnv(aVgeTra,lEnd,ccSerTMS)

Local lRetorno  := .T.
Local cVgeIni   := ''
Local cVgeFim   := ''
Local cFilOri   := ''
Local nI        := 0
Local cDesc     := ''
Local cMensagem := ""
Local lRet      :=.F.
Local oDestino
Local aOpcDestino:={}
Local oDocs
Local nOpca     := 0
Local aCapa     := {}
Local aDocs     := {}
Local cAliasQry := ''
Local cQuery    := ''
Local cChave    := ''
Local nx        := 0
Local aArea     := GetArea()
Local aOpcDest  := {}
Local nN        := 0
Local nY        := 0
Local aRetDoc   := {}
Local aVeiculo  := {}
Local oRadio
Local nRadio    := 0
Local nZ        := 0
Local cCodRB3	  := ""

Private cPChvCtg := ""  //-- private para resgatar a chave de contingencia
Private cIdent   := ""  //-- utilizado no SPEDNFE

Default aVgeTra  := {}
Default ccSerTms := ''

ProcRegua(Len(aVgeTra))

For nI := 1 To Len(aVgeTra)
	IncProc()
	If lEnd
		If MsgYesNo('Deseja interromper o processamento?')
			Exit
		EndIf
		lEnd := .F.
	EndIf
	cFilOri := aVgeTra[nI,1]
	cVgeIni := aVgeTra[nI,2]
	cVgeFim := aVgeTra[nI,3]

	cAliasQry := GetNextAlias()
	cQuery := " SELECT DUD_FILDOC, DUD_DOC, DUD_SERIE, DUD_FILORI, DUD_VIAGEM, DTC_NUMNFC, DTC_SERNFC, DTC_EMINFC, DTC_NFEID, DTC.R_E_C_N_O_ DTCRECNO,"
	cQuery += "  DT6_CDRCAL, DT6_CLIDEV, DT6_LOJDEV, DT6_SERIE, DTR_CODVEI, DTR_CODRB1, DTR_CODRB2, SF2.R_E_C_N_O_ SF2RECNO, SF2.F2_EST "
	cQuery += " ,DTR_CODRB3 "
	cQuery += "        FROM " + RetSqlName('DUD') + " DUD "
	cQuery += "  INNER JOIN " + RetSqlName("DT6") + " DT6 "	
	cQuery += "      ON DT6.DT6_FILIAL  = '"+xFilial("DT6")+"'"
	cQuery += "     AND DT6.DT6_FILDOC  = DUD.DUD_FILDOC "
	cQuery += "     AND DT6.DT6_DOC     = DUD.DUD_DOC "
	cQuery += "     AND DT6.DT6_SERIE   = DUD.DUD_SERIE"
	cQuery += "     AND DT6.D_E_L_E_T_  = ' ' "
	cQuery += "  INNER JOIN " + RetSqlName("DTC") + " DTC "	
	cQuery += "      ON DTC.DTC_FILIAL  = '"+xFilial("DTC")+"'"
	cQuery += "     AND DTC.DTC_FILDOC  = DT6.DT6_FILDOC "
	cQuery += "     AND DTC.DTC_DOC     = DT6.DT6_DOC"
	cQuery += "     AND DTC.DTC_SERIE   = DT6.DT6_SERIE"
	cQuery += "     AND DTC.D_E_L_E_T_  = ' ' "
	cQuery += "  INNER JOIN " + RetSqlName("SF2") + " SF2 "
	If !Empty(xFilial('SF2'))
		cQuery += "     ON  SF2.F2_FILIAL  = DT6.DT6_FILDOC"
	Else
		cQuery += "     ON  SF2.F2_FILIAL  = '"+xFilial("SF2")+"'"
	EndIf
	cQuery += "     AND SF2.F2_DOC      = DT6.DT6_DOC"
	cQuery += "     AND SF2.F2_SERIE    = DT6.DT6_SERIE"
	cQuery += "     AND SF2.F2_TIPO <> 'I'"
	cQuery += "     AND SF2.D_E_L_E_T_  = ' '"
	cQuery += "  INNER JOIN " + RetSqlName("DTR") + " DTR "	
	cQuery += "      ON DTR.DTR_FILIAL  = '"+xFilial("DTR")+"'"
	cQuery += "     AND DTR.DTR_FILORI  = DUD.DUD_FILORI "
	cQuery += "     AND DTR.DTR_VIAGEM   = DUD.DUD_VIAGEM "
	cQuery += "     AND DTR.D_E_L_E_T_  = ' ' "
	cQuery += " WHERE DUD.DUD_FILIAL  = '"+xFilial("DUD")+"'"
	cQuery += "     AND DUD.DUD_FILORI = '"+cFilOri+"'"
	cQuery += "     AND DUD.DUD_SERTMS = '"+ccSerTms+"'"
	cQuery += "     AND DUD.DUD_VIAGEM BETWEEN '" + cVgeIni + "' AND '" + cVgeFim + "'"
	cQuery += "     AND DUD.DUD_STATUS <> '"+ StrZero(9, Len(DUD->DUD_STATUS)) +"'"
	cQuery += "     AND DUD.D_E_L_E_T_  = ' '"
	cQuery += "	ORDER BY DUD.DUD_FILORI, DUD.DUD_VIAGEM"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)

	TcSetField(cAliasQry,"DTC_EMINFC", "D", 8, 0)

	If !(cAliasQry)->(Eof())
		While (cAliasQry)->(!Eof())

			DUY->(DbSetOrder(1))
			If DUY->(MsSeek(xFilial("DUY")+(cAliasQry)->DT6_CDRCAL))
				If (AScan(aOpcDestino,{|x|x[2] == DUY->DUY_EST})) == 0
					nX++
					aadd(aDocs,{})
						cCodRB3 := (cAliasQry)->DTR_CODRB3
					Aadd(aOpcDestino,{	(cAliasQry)->DT6_CDRCAL,DUY->DUY_EST,DUY->DUY_DESCRI,;
										(cAliasQry)->DTR_CODVEI,(cAliasQry)->DTR_CODRB1,(cAliasQry)->DTR_CODRB2,cCodRB3})
				EndIf

				If Len(aDocs[nX]) == 0 .Or. ((AScan(aDocs[nX],{|x| X[1]+X[2]==(cAliasQry)->DTC_NUMNFC+(cAliasQry)->DTC_SERNFC .And. x[4] == (cAliasQry)->SF2RECNO})) == 0)
					Aadd(aDocs[nX],{(cAliasQry)->DTC_NUMNFC,(cAliasQry)->DTC_SERNFC,(cAliasQry)->DTC_EMINFC,(cAliasQry)->SF2RECNO,DUY->DUY_EST,(cAliasQry)->DTC_NFEID,(cAliasQry)->DT6_CDRCAL})		    				
				EndIf
			EndIf

			(cAliasQry)->(dbSkip())
		EndDo
	EndIf
	(cAliasQry)->(dbCloseArea())

	//-------------------- MONTAGEM DA TELA COM AS NOTAS
	DEFINE FONT oBold BOLD
	DEFINE MSDIALOG oDlg  TITLE STR0026 FROM 000,000 TO 398,850 PIXEL	//"Definir Capa de Lote"
	@005,015 SAY STR0003 PIXEL OF oDlg FONT oBold//Numero
	@005,045 SAY cVgeIni PIXEL OF oDlg

	@020,010 GROUP oGrpVeic TO 145,210 PROMPT STR0027 OF oDlg PIXEL		//"Regiao Destino"
	@020,215 GROUP oGrpDocs TO 145,415 PROMPT STR0028 OF oDlg PIXEL		//"Documentos"

	@028,015 LISTBOX oDestino FIELDS HEADER STR0035,STR0033,STR0032,STR0034 SIZE 190,110;//"Regiao Destino, Descricao"
	ON CHANGE {||	oDocs:SetArraY(aDocs[oDestino:nAt]),;
					oDocs:bLine:={||{	aDocs[oDestino:nAt][oDocs:nAt][1],;  
										aDocs[oDestino:nAt][oDocs:nAt][2],;
										aDocs[oDestino:nAt][oDocs:nAt][3]}},;
					oDocs:Refresh()} OF oDlg PIXEL
					
					oDestino:SetArraY(aOpcDestino)
					oDestino:bLine:=	{||{aOpcDestino[oDestino:nAt][1],;
											aOpcDestino[oDestino:nAt][3],;
											aOpcDestino[oDestino:nAt][2],;
											aOpcDestino[oDestino:nAt][4]}}

	@028,0220 LISTBOX oDocs FIELDS HEADER STR0029,STR0030,STR0031 SIZE 190,110 OF oDlg PIXEL//Nota fiscal,Serie,Emissão
	oDocs:SetArraY(aDocs[1])
	oDocs:bLine:=	{||{	aDocs[oDocs:nAt][1][1],;
							aDocs[oDocs:nAt][1][2],;
							aDocs[oDocs:nAt][1][3]}}

	@155,010 RADIO oRadio	VAR nRadio WHEN ITEMS	STR0036,STR0037 SIZE 220,008 ON CHANGE {||} PIXEL OF oDlg

	DEFINE SBUTTON FROM 180,020 TYPE 1 ENABLE OF oDlg ACTION (nOpca:= 1, (If(nRadio==1,aCapa:=TMS72Mon(aOpcDestino[oDestino:nAt],{aDocs[oDestino:nAt]},nRadio),'')),oDlg:End())
	DEFINE SBUTTON FROM 180,065 TYPE 2 ENABLE OF oDlg ACTION (nOpca :=0,oDlg:End())
	ACTIVATE MSDIALOG oDlg CENTERED

	If nOpca== 1
		If nRadio== 1
			SpedCLeRemessa(,,,,,,.T.,aCapa[1],aCapa[2])
		Else
			If Len(aOpcDestino) > 1
				For nZ:=1 To Len(aOpcDestino)
					aCapa   := TMS72Mon(aOpcDestino[nZ])
					aCapa[2]:= aDocs[nZ]
					SpedCLeRemessa(,,,,,,.T.,aCapa[1],aCapa[2])
				Next
			Else
				If Len(aOpcDestino[1]) > 0
					aCapa   := TMS72Mon(aOpcDestino[1])
					aCapa[2]:= aDocs[1]
					SpedCLeRemessa(,,,,,,.T.,aCapa[1],aCapa[2])
				EndIf
			EndIf
		EndIf

		lRet:= .T.
	EndIf
Next nI

RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMS72Doc  ³ Autor ³ Katia                 ³ Data ³25.09.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preparar Viagens para transmissao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array dos documentos                                       ³±±
±±³          ³ [1] - Serie                                                ³±±
±±³          ³ [2] - Documento Inicial                                    ³±±
±±³          ³ [3] - Documento Final                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TMS72Doc(aListBox,cAcao)

Local nI      := 0
Local aDoctos := {}
Local aVgeTra := {}
Local aDoctosCnt := {}
Local nQtdDoc1   := 1
Default cAcao    := '1'

//-- Fil.Docto + Docto + Serie
aDoctos := AClone(aListBox)
ASort( aDoctos,,,{|x,y| x[ CTMARCA ] + x[ CTFILORI ] + x[ CTVIAGEM ] < y[ CTMARCA] + y[ CTFILORI ] + y[ CTVIAGEM ] })
For nI := 1 To Len(aDoctos)
	If aDoctos[nI,CTMARCA] == '2'
		Exit
	EndIf
//	If cAcao == '2' .And. aDoctos[nI,CTSITCTE] == '0' //-- Tentativa de Solicitar Status para Documentos ainda não transmitidos
//		Loop
//	EndIf	
	If !Empty(aDoctosCnt)
		If aDoctos[nI,CTFILORI]+AllTrim(aDoctos[nI,CTVIAGEM]) <> aDoctosCnt[1]+Soma1(AllTrim(aDoctosCnt[2])) .Or. nQtdDoc1 > 50
			aVgeTra[Len(aVgeTra),3] := Padr(aDoctosCnt[2],Len(DTQ->DTQ_VIAGEM))
			aDoctosCnt := {}
			nQtdDoc1 := 1
		Else
			aDoctosCnt[2] := Soma1(AllTrim(aDoctosCnt[2]))
			nQtdDoc1 += 1
		EndIf
	EndIf
	If Empty(aDoctosCnt)
		Aadd(aVgeTra,Array(3))
		aVgeTra[Len(aVgeTra),1] := aDoctos[nI,CTFILORI ]
		aVgeTra[Len(aVgeTra),2] := aDoctos[nI,CTVIAGEM ]
		aVgeTra[Len(aVgeTra),3] := ''
		aDoctosCnt := Array(2)
		aDoctosCnt[1] := aDoctos[nI,CTFILORI ]
		aDoctosCnt[2] := aDoctos[nI,CTVIAGEM ]
		nQtdDoc1 += 1
	EndIf
Next nI
If Len(aVgeTra) > 0 .And. Empty(aVgeTra[Len(aVgeTra),3])
	aVgeTra[Len(aVgeTra),3] := Padr(aDoctosCnt[2],Len(DTQ->DTQ_VIAGEM))
EndIf
Return aVgeTra


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSE72EG  ³ Autor ³Andre Godoi            ³ Data ³23.03.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina das Legendas dos Status dos Documentos, no monitor   ³±±
±±³          ³do Cte                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TMSE72Leg()

Local aLegenda := {}

Aadd(aLegenda, {"ENABLE"	,STR0022}) //"Capeada"
Aadd(aLegenda, {"DISABLE"	,STR0023}) //"Não capeada"

BrwLegenda(cCadastro,STR0009,aLegenda) //"Legenda"

Return NIL


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMS72Psq ³  Autor³ Katia                 ³ Data ³25.09.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa documentos no monitor                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMS72Psq()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAE72                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMS72Psq(aListBox)

Local aCbx   := {}
Local cCampo := ''
Local cOrd   := ''
Local cData  := ''
Local lSeek  := .F.
Local nOrdem := 1
Local nSeek  := 0
Local oCbx
Local oDlg
Local oPsqGet

cCampo := AllTrim(Posicione('SX3', 2, 'DTQ_FILORI', 'X3Titulo()')) + ' + ' + AllTrim(Posicione('SX3', 2, 'DTQ_VIAGEM', 'X3Titulo()')) 
Aadd( aCbx, cCampo )

cCampo := Space( 40 )

DEFINE MSDIALOG oDlg FROM 00,00 TO 100,490 PIXEL TITLE STR0011	// -- "Pesquisa"

@ 05,05 COMBOBOX oCbx VAR cOrd ITEMS aCbx SIZE 206,36 PIXEL OF oDlg ON CHANGE nOrdem := oCbx:nAt

@ 22,05 MSGET oPsqGet VAR cCampo SIZE 206,10 PIXEL 

DEFINE SBUTTON FROM 05,215 TYPE 1 OF oDlg ENABLE ACTION (lSeek := .T.,oDlg:End())
DEFINE SBUTTON FROM 20,215 TYPE 2 OF oDlg ENABLE ACTION oDlg:End()

ACTIVATE MSDIALOG oDlg CENTERED

If lSeek
	cCampo := AllTrim( cCampo )
	If nOrdem == 1
		//-- Fil.Origem + Viagem
		ASort( aListBox,,,{|x,y| x[ CTFILORI ] + x[ CTVIAGEM ] })
		nSeek := Ascan( aListBox,{ | x | PadR( x[ CTFILORI ] + x[ CTVIAGEM ], Len( cCampo ) ) == cCampo } )
	EndIf
EndIf

If nSeek > 0
	oListBox:nAT := nSeek
	oListBox:Refresh()
EndIf
oListBox:SetFocus()

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMS72Vis ³  Autor³ Katia                 ³ Data ³25.09.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualiza documentos no monitor                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMS72Vis()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAE72                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMS72Vis(aListBox)

Local aArea := {}

Private cSerTms:= ''
Private cTipTra:= ''

//-- limpa o filtro do arquivo de viagens
DTQ->(dbClearFilter())
Inclui := .F.

If aListBox[oListBox:nAt,CTDTQREC] > 0
	aArea := GetArea()
	dbSelectArea('DTQ')
	dbGoTo(aListBox[oListBox:nAt,CTDTQREC])

	cSerTms := DTQ->DTQ_SERTMS
	cTipTra := DTQ->DTQ_TIPTRA
	If DTQ->DTQ_SERTMS == StrZero(2,Len(DTQ->DTQ_SERTMS)) //-- Transporte
		TmsA140Mnt("DTQ",DTQ->(Recno()), 2)
	Else
		TmsA141Mnt("DTQ",DTQ->(Recno()), 2)
	EndIf

	RestArea(aArea)
	oListBox:SetFocus()
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMS72Mrk ³ Autor ³ Katia                 ³ Data ³25.09.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca documentos no listbox                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMS72Mrk()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAE72                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMS72Mrk(aListBox,nItem,lRefresh,lUmItem,lRetMark)

Local nPosMrk := 0
Local nDocMrk := 0
Local nPosMrk2:= 0

Default nItem   := oListBox:nAt
Default lRefresh:= .T.
Default lUmItem := .T.
Default lRetMark:= .F.

If aListBox[nItem,CTDTQREC] > 0 .And. AllTrim(aListBox[nItem,2]:CNAME)<>'BR_VERDE'  //Capeada
	If lUmItem 
		lMarca:= .T.
		//--- Permite selecionar apenas um item!
		If !Empty(aDocMark) .And. (Ascan(aDocMark,{ | e | e[3] == '1' }) > 0)
			nPosMrk := Ascan(aDocMark,{ | e | e[1]+e[2] == aListBox[nItem,CTFILORI]+aListBox[nItem,CTVIAGEM] })
			If nPosMrk == 0 .Or. aListBox[nItem,CTMARCA] <> '1'
				lMarca := .F.
			EndIf
		EndIf
		If lMarca
			aListBox[nItem,CTMARCA] := Iif(aListBox[nItem,CTMARCA] == '1','2','1')
			If(aListBox[nItem,CTMARCA]) == '1'
				nQtdMrk += 1
			ElseIf(aListBox[nItem,CTMARCA]) == '2'
				nQtdMrk -= 1
			EndIf
		Else
			Return NIL
		EndIf
	EndIf
	//Else
	//	If lAllMark
	//		aListBox[nItem,CTMARCA] := '1'
	//		nQtdMrk += 1
	//	Else
	//		aListBox[nItem,CTMARCA] := '2'
	//		nQtdMrk := 0
	//	EndIf
	//EndIf 
	nPosMrk := Ascan(aDocMark,{ | e | e[1]+e[2] == aListBox[nItem,CTFILORI]+aListBox[nItem,CTVIAGEM] })
	If nPosMrk == 0
		Aadd(aDocMark,{ aListBox[nItem,CTFILORI], aListBox[nItem,CTVIAGEM], '' })
		nPosMrk := Len(aDocMark)
	EndIf
	aDocMark[nPosMrk,3] := aListBox[nItem,CTMARCA]
	If lRefresh
		oListBox:Refresh()
		oQtdMrk:Refresh()
	EndIf
EndIf

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMS72Rfs ³ Autor ³ Richard Anderson      ³ Data ³25.09.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza refresh do BROWSE independente do TIMER            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMS72Rfs()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAE72                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMS72Rfs(aListBox, aPergCLE)

Local bLineBkp := oListBox:bLine

aListBox := {}

TMS72LIST(@aListBox, aPergCLE)

oListBox:SetArray( aListBox )
oListBox:bLine := bLineBkp
oListBox:Refresh()

	If !Empty(aListBox[1,CTFILORI])
		nQtdDoc := Len(aListBox)
	Else
		nQtdDoc := 0
	EndIf
oQtdDoc :Refresh()
oListBox:SetFocus()

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMS72Ret ³  Autor³ Katia                 ³ Data ³25.09.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retira marca dos documentos                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMS72Ret()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAE72                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMS72Ret(aListBox)

Local nI      := 0
Local aDoctos := {}
Local lRefresh:= .T.

//-- Retira a marca dos doctos autorizados
aDoctos:= ASort( aListBox,,,{|x,y| x[ CTMARCA ] + x[ CTFILORI ] + x[ CTVIAGEM ] < y[ CTMARCA] + y[ CTFILORI ] + y[ CTVIAGEM ] })
For nI := 1 To Len(aDoctos)
	If aDoctos[nI,CTMARCA] == '2'
		Exit
	EndIf
Next nI

//--  Limpa vetor dos documentos marcados.
aDocMark := {}

oListBox:Refresh()
oQtdDoc:Refresh()
oQtdMrk:Refresh()

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMS72Mon  ³ Autor ³Katia                  ³ Data ³27.09.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Montagem dos Estados/Doctos que irao compor a capa do lote  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMS72Mon(aOpcDestino,aDocs,nOpRadio)

Local nN := 0
Local nY := 0
Local aRetDoc :={}
Local aVeiculo:={}

If nOpRadio ==  1
	For nN:=1 To Len(aDocs)
		For nY:=1 To Len(aDocs[nN])
			aadd(aRetDoc,aDocs[nN][nY])
		Next
	Next
EndIf

aadd(aVeiculo,aOpcDestino[4])  //Veiculo
aadd(aVeiculo,aOpcDestino[5])  //Reboque 1
aadd(aVeiculo,aOpcDestino[6])  //Reboque 2

Return {aVeiculo,aRetDoc}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MontaCLETMS³ Autor ³Katia                 ³ Data ³08.10.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta array para o ReTransmissão da capa de lote            ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MontaCLETMS(cDoc,cSerie,cRecnoSF2,cEst,cCliente,cLoja,aOpcVeic,aDocsTms)

Local cAliasDTC:= {}
Local aArea    := GetArea()
Local nZ       := 0

Default cDoc     := ""
Default cSerie   := ""
Default cRecnoSF2:= ""
Default cEst     := ""
Default cCliente := ""
Default cLoja    := ""
Default aOpcVeic := {}
Default aDocsTms := {}

cAliasDTC := GetNextAlias()
cQuery := " SELECT DUD_FILDOC, DUD_DOC, DUD_SERIE, DUD_FILORI, DUD_VIAGEM, DTC_NUMNFC, DTC_SERNFC, DTC_EMINFC, DTC_NFEID, DTC.R_E_C_N_O_ DTCRecno,"
cQuery += "  DT6_CDRCAL, DT6_CLIDEV, DT6_LOJDEV, DT6_SERIE, DTR_CODVEI, DTR_CODRB1, DTR_CODRB2 "
cQuery += " , DTR_CODRB3 "
cQuery += "        FROM " + RetSqlName('DT6') + " DT6 "
cQuery += "  INNER JOIN " + RetSqlName("DTC") + " DTC "	
cQuery += "      ON DTC.DTC_FILIAL  = '"+xFilial("DTC")+"'"
cQuery += "      AND DTC.DTC_FILDOC  = DT6.DT6_FILDOC "
cQuery += "      AND DTC.DTC_DOC     = DT6.DT6_DOC"
cQuery += "      AND DTC.DTC_SERIE   = DT6.DT6_SERIE"
cQuery += "      AND DTC.D_E_L_E_T_  = ' ' "
cQuery += "  INNER JOIN " + RetSqlName("DUD") + " DUD "
cQuery += "      ON DUD.DUD_FILIAL  = '"+xFilial("DT6")+"'"
cQuery += "     AND DUD.DUD_FILDOC  = DT6.DT6_FILDOC "
cQuery += "     AND DUD.DUD_DOC     = DT6.DT6_DOC"
cQuery += "     AND DUD.DUD_SERIE   = DT6.DT6_SERIE"
cQuery += "     AND DUD.DUD_STATUS <> '"+ StrZero(9, Len(DUD->DUD_STATUS)) +"'"
cQuery += "     AND DUD.D_E_L_E_T_  = ' ' "
cQuery += "  INNER JOIN " + RetSqlName("DTR") + " DTR "	
cQuery += "     ON DTR.DTR_FILIAL  = '"+xFilial("DTR")+"'"
cQuery += "     AND DTR.DTR_FILORI = DUD.DUD_FILORI "
cQuery += "     AND DTR.DTR_VIAGEM = DUD.DUD_VIAGEM "
cQuery += "     AND DTR.D_E_L_E_T_ = ' ' "
cQuery += "  WHERE DT6.DT6_FILIAL  = '"+ xFilial("DT6") +"'"
cQuery += "     AND DT6.DT6_FILDOC = '"+ xFilial("SF2") +"'"
cQuery += "     AND DT6.DT6_DOC    = '"+ cDoc +"'"
cQuery += "     AND DT6.DT6_SERIE  = '"+ cSerie +"'"
cQuery += "     AND DT6.DT6_CLIDEV = '"+ cCliente +"'"
cQuery += "     AND DT6.DT6_LOJDEV = '"+ cLoja +"'"
cQuery += "     AND DT6.D_E_L_E_T_ = ' '"
cQuery += "	ORDER BY DT6.DT6_FILDOC, DT6.DT6_DOC, DT6.DT6_SERIE"
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDTC,.T.,.T.)

TcSetField(cAliasDTC,"DTC_EMINFC", "D", 8, 0)

If !(cAliasDTC)->(Eof())
	While (cAliasDTC)->(!Eof())
		DUY->(DbSetOrder(1))
		If DUY->(MsSeek(xFilial("DUY")+(cAliasDTC)->DT6_CDRCAL))
			If Empty(aOpcVeic)
				Aadd(aOpcVeic,(cAliasDTC)->DTR_CODVEI)   //Veiculo
				Aadd(aOpcVeic,(cAliasDTC)->DTR_CODRB1)   //Carreta 1
				Aadd(aOpcVeic,(cAliasDTC)->DTR_CODRB2)	  //Carreta 2
				Aadd(aOpcVeic,(cAliasDTC)->DTR_CODRB3)	  //Carreta 3
			Else
				nZ:= 1
			EndIf
			If Len(aDocsTms) == 0 .Or. ((AScan(aDocsTms,{|x| x[8] == DTCRecno})) == 0)
				Aadd(aDocsTms,{(cAliasDTC)->DTC_NUMNFC,(cAliasDTC)->DTC_SERNFC,(cAliasDTC)->DTC_EMINFC,cRecnoSF2,DUY->DUY_EST,(cAliasDTC)->DTC_NFEID,(cAliasDTC)->DT6_CDRCAL,DTCRecno})
			EndIf
		EndIf
		(cAliasDTC)->(dbSkip())
	EndDo
EndIf

RestArea(aArea)

Return (aOpcVeic,aDocsTms)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMS72VsCLEºKatia                        º Data ³  09/10/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mostra as Capas de Lotes da Viagem                          º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMS72VsCLE(cFilOri, cViagem,ccSerTms)

Local aArea     := GetArea()
Local cAliasSF2 := {}
Local aArraySF2 := {}
Local cQrySF2   := ""
Local cListArr  := ""
Local oListArr
Local oDlg

cAliasSF2 := GetNextAlias()
cQuery := " SELECT DT6_FILDOC, DT6_DOC, DT6_SERIE, DUD_FILORI, DUD_VIAGEM, DTC_NUMNFC, DTC_SERNFC, DTC_EMINFC, DTC_NFEID, "
cQuery += "  F2_IDCLE, F2_CHVCLE "
cQuery += "        FROM " + RetSqlName('DUD') + " DUD "
cQuery += "  INNER JOIN " + RetSqlName("DT6") + " DT6 "	
cQuery += "      ON DT6.DT6_FILIAL = '"+xFilial("DT6")+"'"
cQuery += "     AND DT6.DT6_FILDOC = DUD.DUD_FILDOC "
cQuery += "     AND DT6.DT6_DOC    = DUD.DUD_DOC "
cQuery += "     AND DT6.DT6_SERIE  = DUD.DUD_SERIE"
cQuery += "     AND DT6.D_E_L_E_T_ = ' ' "
cQuery += "  INNER JOIN " + RetSqlName("DTC") + " DTC "	
cQuery += "      ON DTC.DTC_FILIAL = '"+xFilial("DTC")+"'"
cQuery += "     AND DTC.DTC_FILDOC = DT6.DT6_FILDOC "
cQuery += "     AND DTC.DTC_DOC    = DT6.DT6_DOC"
cQuery += "     AND DTC.DTC_SERIE  = DT6.DT6_SERIE"
cQuery += "     AND DTC.D_E_L_E_T_ = ' ' "
cQuery += "  INNER JOIN " + RetSqlName("SF2") + " SF2 "
If !Empty(xFilial('SF2'))
	cQuery += "     ON  SF2.F2_FILIAL  = DT6.DT6_FILDOC"
Else
	cQuery += "     ON  SF2.F2_FILIAL  = '"+xFilial("SF2")+"'"
EndIf
cQuery += "     AND SF2.F2_DOC     = DT6.DT6_DOC"
cQuery += "     AND SF2.F2_SERIE   = DT6.DT6_SERIE"
cQuery += "     AND SF2.F2_TIPO <> 'I'"
cQuery += "     AND SF2.D_E_L_E_T_ = ' '"
cQuery += "  WHERE DUD.DUD_FILIAL  = '"+xFilial("DUD")+"'"
cQuery += "     AND DUD.DUD_FILORI = '"+cFilOri+"'"
cQuery += "     AND DUD.DUD_SERTMS = '"+ccSerTms+"'"
cQuery += "     AND DUD.DUD_VIAGEM = '" + cViagem + "'"
cQuery += "     AND DUD.DUD_STATUS <> '"+ StrZero(9, Len(DUD->DUD_STATUS)) +"'"
cQuery += "     AND DUD.D_E_L_E_T_ = ' '"
cQuery += "	ORDER BY DUD.DUD_FILORI, DUD.DUD_VIAGEM"
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSF2,.T.,.T.)

TcSetField(cAliasSF2,"DTC_EMINFC", "D", 8, 0)

If !(cAliasSF2)->(Eof())
	While (cAliasSF2)->(!Eof())
		Aadd(aArraySF2,{(cAliasSF2)->F2_IDCLE,(cAliasSF2)->F2_CHVCLE,(cAliasSF2)->DT6_FILDOC,(cAliasSF2)->DT6_DOC,(cAliasSF2)->DT6_SERIE, (cAliasSF2)->DTC_NUMNFC,(cAliasSF2)->DTC_SERNFC,(cAliasSF2)->DTC_EMINFC,(cAliasSF2)->DTC_NFEID})
		(cAliasSF2)->(dbSkip())
	EndDo
EndIf
(cAliasSF2)->(dbCloseArea())

If	Len(aArraySF2) == 0
	AAdd(aArraySF2,{,,,,,,,,})
EndIf

DEFINE FONT oFont NAME "Arial" SIZE 0, -11

DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0044) FROM 280,250 TO 580,1040 OF oMainWnd PIXEL

@ 20,10 LISTBOX oListArr FIELDS HEADER;
	OemToAnsi(STR0038),;
	OemToAnsi(STR0039),;
	OemtoAnsi(STR0040),;
	OemtoAnsi(STR0041),;
	OemtoAnsi(STR0042),;
	OemtoAnsi(STR0029),;
	OemtoAnsi(STR0030),;
	OemtoAnsi(STR0031),;
	OemToAnsi(STR0043) SIZE 380,100  OF oDlg PIXEL

	oListArr:SetArray(aArraySF2)
	oListArr:bLine:={ ||{aArraySF2[oListArr:nAT,1],;
	aArraySF2[oListArr:nAT,2],;
	aArraySF2[oListArr:nAT,3],;
	aArraySF2[oListArr:nAT,4],;
	aArraySF2[oListArr:nAT,5],;
	aArraySF2[oListArr:nAT,6],;
	aArraySF2[oListArr:nAT,7],;
	aArraySF2[oListArr:nAT,8],;	
	aArraySF2[oListArr:nAT,9]}}

DEFINE SBUTTON oBut2 FROM 130, 020 TYPE 1 ENABLE OF oDlg PIXEL ACTION (oDlg:End())

ACTIVATE MSDIALOG oDlg

Restarea( aArea )
Return Nil
