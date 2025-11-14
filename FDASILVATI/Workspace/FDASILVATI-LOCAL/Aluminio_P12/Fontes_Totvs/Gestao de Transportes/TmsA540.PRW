#INCLUDE "TMSA540.ch"
#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"

Static lTM540FIL   := ExistBlock("TM540FIL") // Ponto de Entrada executado na Opcao de Encerrar Pendencia para Validar Filial da Pendencia
Static cEventEAI := "" //-- Define o Evento De Atualização Da Integração EAI

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TmsA540  ³ Autor ³ Alex Egydio           ³ Data ³09.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Registro de Pendencias                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsA540()
//-- Define variaveis
Local aCores		:= {}
Local aSetKey     := {}
Local lNFEntr 		  := DTC->(FieldPos("DTC_NFENTR")) > 0
Private cCadastro	:= STR0001 //'Registro de Pendencias'

Private aRotina	:= MenuDef()

Aadd(aCores,{"DUU_STATUS=='1'",'BR_VERDE'		})		// Em Aberto
Aadd(aCores,{"DUU_STATUS=='2'",'BR_AMARELO'	})		// Indenização Solicitada
Aadd(aCores,{"DUU_STATUS=='3'",'BR_VERMELHO'	})		// Indenizada
Aadd(aCores,{"DUU_STATUS=='4'",'BR_AZUL'		})		// Encerrada

If lNFEntr
	AjustaSx1()
	Aadd(aSetKey, { VK_F12 , { || Pergunte("TMA540",.T.) } } )
	TmsKeyOn(aSetKey)
EndIf
//-- Endereca a funcao de BROWSE
mBrowse( 6,1,22,75,'DUU',,,,,,aCores )
//-- Devolve os indices padroes do SIGA
RetIndex('DUU')
If lNfEntr
	TmsKeyOff(aSetKey)
EndIf

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA540Mnt³ Autor ³ Alex Egydio           ³ Data ³09.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao de registro de pendencias                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsA540Mnt(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TmsA540Mnt( cAlias, nReg, nOpcx )

Local aAreaAnt	    := GetArea()
//-- Controle de dimensoes de objetos
Local aSize		    := {}
Local aObjects	    := {}
Local aInfo		    := {}
Local aPosObj	    := {}
//-- MSDialog
Local oDlgEsp
//-- EnchoiceBar
Local nOpca		    := 0
//-- Enchoice
Local nOpcxMnt     := nOpcx
Local aVisual	    := {}
Local aButtons     := {}
Local bSavKeyF4    := SetKey(VK_F4,Nil)
Local bSavKeyF5    := SetKey(VK_F5,Nil)
Local bSavKeyF6    := SetKey(VK_F6,Nil)
Local aNoFields    := {}

Local lRet       := .T.
Local lRetPE     := .F.
Local lTm540Vld  := ExistBlock('TM540VLD')
Local lTm540BUT  := ExistBlock('TM540BUT')
Local aButTmp    := {}
Local nCntFor    := 0
Local cAliasQry  := ""
Local cQuery     := ""
Local lTabDYM    := AliasIndic("DYM") .And. DYM->(FieldPos("DYM_NUMNFC")) > 0
Local lFldCodMtc := DUU->(FieldPos("DUU_CODMTC")) > 0
Local lFldDesMtc	:= T540VerSX3("DUU_DESMTC")

//-- Enchoice
Private aAltera	 := {}
Private aMemos	    := {}
//-- Variaveis criadas para utilizar as funcoes do Registro de Ocorrencias
Private aCols  	 := {}
Private aHeader    := {}
Private aNFAvaria  := {}
Private aHeaderDV4 := {}
Private n          := 1
Private aTela[0][0]
Private aGets[0]
Private oEnch
Private aIdProduto := {}
Private aHeaderDYM := {}

AjustaHlp()
AjustaSX3()

nOpcx := aRotina[nOpcx][4]
If IsInCallStack ("TMSA500PEN")
	nOpcx := aRotina[2][4]
EndIf

Aadd( aMemos, { 'DUU_CODMTV', 'DUU_MOTIVO' } )
Aadd( aMemos, { 'DUU_CODENC', 'DUU_OBSENC' } )

//-- Configura variaveis da Enchoice.
RegToMemory(cAlias,.F.)

If M->DUU_STATUS == StrZero( 4, Len( DUU->DUU_STATUS ) ) .And. nOpcx != 2 .And. nOpcx != 7
	Help(' ', 1, 'TMSA54001')	//-- Pendencia ja encerrada !
	Return( nOpca )
EndIf

If M->DUU_STATUS == StrZero( 2, Len( DUU->DUU_STATUS ) ) .And. nOpcx == 5
	Help(' ', 1, 'TMSA54002')	//-- Indenização ja Solicitada !
	Return( nOpca )
EndIf


If nOpcx == 4 .Or. nOpcx == 6    
	If M->DUU_STATUS == StrZero( 2, Len( DUU->DUU_STATUS ) )
		Help(' ', 1, 'TMSA54016')	//-- Documento com indenizacao Solicitada.
		Return( nOpca )
	EndIf

	If M->DUU_STATUS == StrZero( 3, Len( DUU->DUU_STATUS ) )
		Help(' ', 1, 'TMSA54017')	//-- Documento com pendencia indenizada.
		Return( nOpca )
	EndIf
EndIf

If (M->DUU_STATUS == StrZero( 3, Len( DUU->DUU_STATUS ) ) .And. nOpcx == 5) .Or. ;
   ( nOpcx == 5 .And. Empty(M->DUU_FILDOC) .And. Empty(M->DUU_DOC) .And. Empty(M->DUU_SERIE))
	Help(' ', 1, 'TMSA54012')	//-- A Indenização não podera ser efetuada para este documento ...
	Return( nOpca )
EndIf

// Carrega aCols e aHeader para que possa ser utilizada a Funcao de Notas Fiscais com Avaria utilizada
// pelo programa de Registro de Ocorrencias
DUA->(dbSetOrder(6))
DUA->(MsSeek(xFilial('DUA')+M->DUU_FILPND+M->DUU_NUMPND))
cFilOco := DUA->DUA_FILOCO
cNumOco := DUA->DUA_NUMOCO
cFilOri := DUA->DUA_FILORI
cViagem := DUA->DUA_VIAGEM
cFilDoc := DUA->DUA_FILDOC
cDoc    := DUA->DUA_DOC
cSerie  := DUA->DUA_SERIE
cCodOco := DUA->DUA_CODOCO

AAdd( aNoFields, 'DUA_ESTOCO' )
Aadd( aNoFields, 'DUA_FILORI' )
Aadd( aNoFields, 'DUA_VIAGEM' )
Aadd( aNoFields, 'DUA_FILOCO' )
Aadd( aNoFields, 'DUA_NUMOCO' )

//-- Configura variaveis da GetDados
TMSFillGetDados( 3, 'DUA', 1, xFilial( 'DUA' ) + cFilOco + cNumOco + cFilOri + cViagem, { ||  DUA->(DUA_FILIAL + DUA->DUA_FILOCO + DUA->DUA_NUMOCO +DUA_FILORI + DUA_VIAGEM) },;
{ || .T. }, aNoFields )

GdFieldPut('DUA_FILDOC', cFilDoc, 1)
GdFieldPut('DUA_DOC'   , cDoc   , 1)
GdFieldPut('DUA_SERIE' , cSerie , 1)
GdFieldPut('DUA_CODOCO', cCodOco, 1)

// Carregar o Array contendo as Notas Fiscais com Avaria
TMSA360CarNF(cFilOco, cNumOco,,M->DUU_FILPND, M->DUU_NUMPND)

bSavKeyF4   := SetKey( VK_F4 , { || TMSA360NF(cFilOco, cNumOco, 2) } )
Aadd(aButtons	, {'S4WB005N',{||TMSA360NF(cFilOco, cNumOco, 2)}, STR0009 , STR0010 })  //"Notas Fiscais com Avaria"

If lTabDYM
	bSavKeyF5:= SetKey( VK_F5 , { || Iif(Len(aNFAvaria)> 0,,TMSA360SF(cFilOco, cNumOco, 2, M->DUU_FILPND, M->DUU_NUMPND, Iif(Len(aNFAvaria)>0,.T.,.F.)) ) } )
	Aadd(aButtons	, {'S4WB005N',{||Iif(Len(aNFAvaria)> 0,,TMSA360SF(cFilOco, cNumOco, 2, M->DUU_FILPND, M->DUU_NUMPND, Iif(Len(aNFAvaria)>0,.T.,.F.)) )}, STR0016 , STR0017 })  //"Identificacao do Produto - Sobras e Faltas"

	bSavKeyF6:= SetKey( VK_F6 , { || TMSA540CON()  })
	Aadd(aButtons	, {'S4WB005N',{|| TMSA540CON()  }, STR0018 , STR0018 })  //"Vis.Conciliacao"
EndIf

SX3->( DbSetOrder( 1 ) )
SX3->( MsSeek( cAlias ) )
While SX3->( ! Eof() .And. SX3->X3_ARQUIVO == cAlias )
	If	X3USO( SX3->X3_USADO ) .And. cNivel >= SX3->X3_NIVEL

      //-- Permitir manipular os campos de Usuario
      If ( nOpcx == 3 .Or. nOpcx == 4 .Or. nOpcx == 5 ) .And. SX3->X3_PROPRI == 'U'
			AAdd( aAltera, SX3->X3_CAMPO )
      EndIf

		//-- Nao apresenta os campos do folder encerramento.
		If	SX3->X3_FOLDER != StrZero( 2, Len( SX3->X3_FOLDER ) )
			AAdd( aVisual, SX3->X3_CAMPO )
		EndIf

		//-- Apresenta os campos do folder encerramento.
		If	nOpcx == 2 .Or. nOpcx == 6
			If	SX3->X3_FOLDER == StrZero( 2, Len( SX3->X3_FOLDER ) )
				AAdd( aVisual, SX3->X3_CAMPO )
				AAdd( aAltera, SX3->X3_CAMPO )
			EndIf
		EndIf

	EndIf
	SX3->( DbSkip() )
EndDo

AAdd( aAltera, 'DUU_MOTIVO' )

If	nOpcx == 4 //-- Alterar
	AAdd( aAltera, 'DUU_CODCLI' )
	AAdd( aAltera, 'DUU_LOJCLI' )
	AAdd( aAltera, 'DUU_VALPRE' )
	nOpcxMnt := 3
ElseIf nOpcx == 5 //-- Indenizar
	If M->DUU_TIPPND == "04"
		Help('',1, 'TMSA54018')
		Return(nOpca)
	EndIf
	AAdd( aAltera, 'DUU_VALPRE' )
	nOpcxMnt := 3
ElseIf nOpcx == 6 //-- Encerrar

	If lFldCodMtc .and. lFldDesMtc
		AAdd( aAltera, 'DUU_CODMTC' )
		AAdd( aAltera, 'DUU_DESMTC' )
	Endif

	If	dDataBase < M->DUU_DATPND
		Help(' ', 1, 'TMSA54003')	//-- Data / Hora do encerramento menor que Data / Hora da pendencia.
		Return( nOpca )
	EndIf

	// Ponto de Entrada executado na Opcao de Encerrar Pendencia para Validar Filial da Pendencia
	If lTM540FIL
		lRetPE := .F.
		lRetPE := ExecBlock("TM540FIL",.F.,.F.,{ M->DUU_FILPND, M->DUU_FILDOC, M->DUU_DOC, M->DUU_SERIE })

		If ValType(lRetPE) != "L"
			lRetPE := .F.
		EndIf
	EndIf

	If !lRetPE .And. M->DUU_FILPND <> cFilAnt
		MsgAlert("A pendência "+M->DUU_NUMPND+" só pode ser encerrada pela filial "+M->DUU_FILPND)
		Return(nOpca)
	EndIf

	cAliasQry := GetNextAlias()
	cQuery := " SELECT MAX(R_E_C_N_O_) REC"
	cQuery += " FROM " + RetSqlName("DUD")
	cQuery += " WHERE DUD_FILIAL='" + xFilial("DUD") + "'"
	cQuery += "   AND DUD_FILDOC='" + M->DUU_FILDOC + "'"
	cQuery += "   AND DUD_DOC='" + M->DUU_DOC + "'"
	cQuery += "   AND DUD_SERIE='" + M->DUU_SERIE + "'"
	
	If lTM540FIL
		cQuery += " AND DUD_FILORI='" + M->DUU_FILPND + "'"
	Else
		cQuery += "   AND DUD_FILORI='" + cFilant + "'"
	EndIf

	cQuery += "   AND D_E_L_E_T_<>'*'"

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	If (cAliasQry)->(!Eof()) .And. (cAliasQry)->REC > 0
		DUD->( DbGoto( (cAliasQry)->REC ) )
		(cAliasQry)->( dbCloseArea() )
		If !DUD->DUD_STATUS $ "1/4/9"
			DTQ->(DbSetOrder(2))
			If DTQ->(MsSeek(xFilial("DTQ")+ DUD->DUD_FILORI + DUD->DUD_VIAGEM ))
				If !DTQ->DTQ_STATUS $ "1/3/4/9"
					MsgAlert("A Pendência não pode ser encerrada. Parte do documento esta em viagem. A pendencia so podera ser encerrada "+;
								"quando a viagem for finalizada.")
					Return(nOpca)
				EndIf
			EndIf
		EndIf
	EndIf

	M->DUU_DATENC := dDataBase
	M->DUU_HORENC := StrTran(Left(Time(),5),':','')
	nOpcxMnt := 3
ElseIf nOpcx == 7 //-- Estornar
	If M->DUU_TIPPND == '04'
		cAliasQry := GetNextAlias()
		cQuery := " SELECT MAX(R_E_C_N_O_) REC"
		cQuery += " FROM " + RetSqlName("DUD")
		cQuery += " WHERE DUD_FILIAL='" + xFilial("DUD") + "'"
		cQuery += "   AND DUD_FILDOC='" + M->DUU_FILDOC + "'"
		cQuery += "   AND DUD_DOC='" + M->DUU_DOC + "'"
		cQuery += "   AND DUD_SERIE='" + M->DUU_SERIE + "'"
		cQuery += "   AND DUD_FILORI='" + cFilant + "'"
		cQuery += "   AND DUD_VIAGEM<>''"
		cQuery += "   AND D_E_L_E_T_<>'*'"

		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

		If (cAliasQry)->(!Eof()) .And. (cAliasQry)->REC > 0
			DUD->( DbGoto( (cAliasQry)->REC ) )
			If DUD->DUD_VIAGEM <> M->DUU_VIAGEM
				Help(' ', 1, 'TMSA54020') //-- Existem viagens mais recentes para este documento
				(cAliasQry)->( dbCloseArea() )
				Return( nOpca )
			EndIf
		EndIf
 		(cAliasQry)->( dbCloseArea() )
	EndIf

	If DUU->DUU_STATUS == StrZero( 1, Len( DUU->DUU_STATUS ) )
		Help(' ', 1, 'TMSA54005')	//-- Pendência está em aberto
		Return( nOpca )
	ElseIf DUU->DUU_STATUS == StrZero( 2, Len( DUU->DUU_STATUS ) ) //-- Indenização Solicitada
		DUB->( DbSetOrder( 2 ) )
		If DUB->( !MsSeek( xFilial('DUB')+DUU->(DUU_FILRID+DUU_NUMRID) ) )
			Help(' ', 1, 'TMSA54006')	//-- Erro ao localizar Registro de Indenização
			Return( nOpca )
		EndIf
		If DUB->DUB_STATUS != StrZero( 1, Len( DUB->DUB_STATUS ) ) //-- Em Aberto
			Help(' ', 1, 'TMSA54007')	//-- Registro de Indenização já está em andamento
			Return( nOpca )
		EndIf
	ElseIf DUU->DUU_STATUS == StrZero( 3, Len( DUU->DUU_STATUS ) ) //-- Indenizada
		Help(' ', 1, 'TMSA54008')	//-- Pendência já indenizada.
		Return( nOpca )
	ElseIf DUU->DUU_STATUS == StrZero( 4, Len( DUU->DUU_STATUS ) ) //-- Encerrada
		If !Empty( DUU->(DUU_FILDOC+DUU_DOC+DUU_SERIE) )
			DT6->( DbSetOrder( 1 ) )
			If DT6->( !MsSeek( xFilial('DT6')+DUU->(DUU_FILDOC+DUU_DOC+DUU_SERIE) ) )
				Help(' ', 1, 'TMSA54009',,DUU->(DUU_FILDOC+DUU_DOC+DUU_SERIE),2,15)	//-- Erro ao localizar documento que originou a pendência
				Return( nOpca )
			EndIf
		EndIf
	EndIf

	nOpcxMnt := 2
EndIf

If lTm540Vld
	lRet := ExecBlock("TM540VLD",.F.,.F.,{nOpcx})
	If ValType(lRet) # "L"
		lRet := .T.
	EndIf

	If !lRet
		Return(nOpca)
	EndIf
EndIf

//-- Ponto de Entrada para adicionar botoes
If lTm540BUT
	aButTmp := ExecBlock("TM540BUT",.F.,.F.,{nOpcx})
	If ValType(aButTmp) == "A" .And. Len(aButTmp) > 0
		For nCntFor := 1  To Len(aButTmp)
			AAdd(aButtons,aButTmp[nCntFor])
		Next
	EndIf
EndIf

//-- Calcula as dimensoes dos objetos.
aSize  := MsAdvSize( .T. )

AAdd( aObjects, { 100,100,.T.,.T. } )

aInfo  := { aSize[1],aSize[2],aSize[3],aSize[4], 0, 0 }
aPosObj:= MsObjSize( aInfo, aObjects, .T. )

DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
	//-- Monta a Enchoice.
	oEnch := MsMGet():New( cAlias, nReg, nOpcxMnt,,,, aVisual, aPosObj[1], aAltera, , , , , , ,.T. )

ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{|| Iif( TmsA540TOk( nOpcx ), ( nOpca:= 1, oDlgEsp:End() ), nOpca:=0 ) }, {|| oDlgEsp:End() },, aButtons )
//-- Apos confirmar.
If	nOpca == 1 .And. nOpcx != 2
	TmsA540Grv( nOpcx )
Else
	If	__lSX8
		RollBackSX8()
	EndIf
EndIf

SetKey(VK_F4,bSavKeyF4)
SetKey(VK_F5,bSavKeyF5)
SetKey(VK_F6,bSavKeyF6)
RestArea(aAreaAnt)

//--- Retorna posição no vetor aRotina, para posicionar o cursor no registro selecionado.
If nOpcx > 4
	If (nPos1 := Ascan( aRotina, { |x| x[4] == nOpcx } ) ) > 0
		aRotina[nPos1][4]:= 2
	EndIf
EndIf

Return ( nOpca )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA540Leg³ Autor ³ Alex Egydio           ³ Data ³09.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda.                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± */
Function TmsA540Leg()

BrwLegenda( cCadastro, STR0011  ,; 		//"Status"
{ { 'BR_VERDE'	   	, STR0012 },; 		//"Em Aberto"
  { 'BR_AMARELO'  	, STR0013 },; 		//"Indenização Solicitada"
  { 'BR_VERMELHO'	   , STR0014 },; 		//"Indenizada"
  { 'BR_AZUL'	      , STR0015 } } ) 	//"Encerrada"

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA540TOk³ Autor ³ Alex Egydio           ³ Data ³12.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tudo Ok                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TmsA540TOk( nOpcx )

Local lRet  	 := .T.
Local lRet2		:= .T.
Local lTM540TOK := ExistBlock('TM540TOK')
Local lTM540TEN := ExistBlock('TM540TEN')
Local cSeek     := ''
Local lHelp     := .T.
Local cQuery    := ''
Local cAliasQry := GetNextAlias()
Local nTotalPre := 0
Local cFDocDUU	:= DUU->DUU_FILDOC
Local cDocDUU	:= DUU->DUU_DOC
Local cSDocDUU	:= DUU->DUU_SERIE
Local cNumDUU	:= DUU->DUU_NUMPND
Local nHorBloq	:= Val(DUU->DUU_HORPND)
Local dDatBloq  := DUU->DUU_DATPND
Local nTMSDIND  := SuperGetMv('MV_TMSDIND',.F.,0) // Dias permitidos para indenizacao apos o documento entregue
Local lDocEntre := .F.
Local aArea   	:= {}
Local cTMSCOSB	:= SuperGetMV('MV_TMSCOSB',,'0')
Local lFldCodMtc := DUU->(FieldPos("DUU_CODMTC")) > 0
Local lFldDesMtc	:= T540VerSX3("DUU_DESMTC")

//-- Analisa se os campos obrigatorios da Enchoice foram informados.
If nOpcx <> 2 //Visualizar
	lRet := Obrigatorio( aGets, aTela )
EndIf

If lRet .And. nOpcx == 5
	//-- Indenizar
	If Empty( M->DUU_VALPRE )
		Help('',1,'OBRIGAT',,RetTitle('DUU_VALPRE'),4) //Um ou alguns campos obrigatorios nao foram preenchidos.xxxxxxxxxxxxxxxxxx -> xxxxxxxxxx Pasta
		lRet := .F.
	EndIf

	If lRet
		cQuery := " SELECT DUB_VALPRE FROM "+RetSqlName("DUB")+" WHERE DUB_FILDOC = '"+cFDocDUU+"' AND DUB_DOC = '"+cDocDUU+"' AND DUB_SERIE = '"+cSDocDUU+"' AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		While (cAliasQry)->( !Eof() )
			nTotalPre += (cAliasQry)->DUB_VALPRE
			(cAliasQry)->(dbSkip())
		EndDo
		(cAliasQry)->( dbCloseArea() )

		If nTotalPre + M->DUU_VALPRE > M->DUU_VALMER
			Help(' ', 1, 'TMSA54015')
			lRet := .F.
		EndIf
	EndIf
EndIf

//estorno
If lRet .and. nOpcx == 7
	If (lTM540TEN) //-- Ponto de entrada para validar o encerramento de uma pendência
		lRet2 := ExecBlock('TM540TEN',.F.,.F.,{nOpcx})
		If( ValType(lRet2) == "L")
			lRet := lRet2
		EndIf
	Else
	lParcial := Posicione("DT6",1,xFilial("DT6") + M->DUU_FILDOC+M->DUU_DOC+M->DUU_SERIE,"DT6_VOLORI") <> M->DUU_QTDOCO
	If lParcial .And. M->DUU_STATUS == StrZero( 4, Len( DUU->DUU_STATUS ) )//se for pendencia encerrada
        lDocEntre:= .F.
		//-- Verifica se a ultima ocorrencia apontada para o documento Entregue, e' de Gera Pendencia/Indenizacao
		//-- Se sim, permite estornar o encerramento da pendencia.
		If nTMSDIND > 0 .And. DT6->DT6_STATUS ==  StrZero(7,Len(DT6->DT6_STATUS))
			aArea  := GetArea()
			cQuery :=" SELECT MAX(DUA.DUA_NUMOCO) NUMOCO "
			cQuery += "     FROM " + RetSqlName('DUA') + " DUA, " + RetSqlName("DT2") + " DT2"
			cQuery +=" 		WHERE DUA.DUA_FILIAL = '" + xFilial('DUA') + "' "
			cQuery +=" 		  AND DUA.DUA_FILDOC = '" + M->DUU_FILDOC + "' "
			cQuery +=" 		  AND DUA.DUA_DOC	   = '" + M->DUU_DOC + "' "
			cQuery +=" 		  AND DUA.DUA_SERIE  = '" + M->DUU_SERIE + "' "
			cQuery +=" 		  AND DT2.DT2_FILIAL = '" + xFilial('DT2') + "' "
			cQuery +=" 		  AND DT2.DT2_CODOCO = DUA.DUA_CODOCO "
			cQuery +=" 		  AND DT2.DT2_TIPOCO <>'05'"	// Tem que ser diferente de informativa.
			cQuery +=" 		  AND DT2.D_E_L_E_T_ = ' '"
			cQuery +=" 		  AND DUA.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)
			If (cAliasQry)->(!Eof())
				cNumOco := (cAliasQry)->NUMOCO
			EndIf
			(cAliasQry)->(DbCloseArea())

			DUA->(DbSetOrder( 5 ))
			If DUA->( dBSeek( xFilial( "DUA" ) + cNumOco ) ) .And. Posicione("DT2",1,xFilial("DT2")+DUA->DUA_CODOCO,"DT2_TIPOCO") $ "06/09" //Gera Pendencia ou Indenizacao
				lDocEntre:= .T.
			EndIf
			RestArea(aArea)
		EndIf

		aArea  := GetArea()
		DUU->(DbSetOrder(3))       //-- Validacao p/ bloqueios
		If DUU->(MsSeek(cSeek := xFilial('DUU')+M->DUU_FILDOC+M->DUU_DOC+M->DUU_SERIE))
			Do While DUU->(!EoF()) .And. DUU->(cSeek == DUU_FILIAL+DUU_FILDOC+DUU_DOC+DUU_SERIE)
			    If DUU->DUU_NUMPND <> cNumDUU  .And. DUU->DUU_TIPPND == '99'  //-- verifica a pendencia de bloqueio selecionada
                          //-- Confere com os registros de bloquios anteriores
		    	     If DUU->DUU_DATPND >  dDatBloq .OR. (Val(DUU->DUU_HORPND) > nHorBloq .AND. DUU->DUU_DATPND == dDatBloq)
					    Help("",1,"TMSA54021")  //-- Existem pendências de bloqueio mais recentes
						lRet := .F.
						Exit
		    	     EndIf
			    EndIf
			DUU->(dbSkip())
			Enddo
		EndIf
		RestArea(aArea)

  		//Se houve um apontamento de entrega parcial para este documento, gera DUD para entrega da quantidade que falta ser entregue
		//se este DUD estiver em transito nao e possivel estornar.
		DUA->( DbSetOrder(4) )
		If DUA->( MsSeek( cSeek := xFilial("DUA") + M->DUU_FILDOC+M->DUU_DOC+M->DUU_SERIE + M->DUU_FILORI+M->DUU_VIAGEM ) ) ;
			.And. DUA->DUA_SERTMS <> StrZero(1,Len(DUA->DUA_SERTMS))
			Do While DUA->( cSeek == DUA_FILIAL + DUA_FILDOC + DUA_DOC + DUA_SERIE + DUA_FILORI + DUA_VIAGEM)
				//verifica se existe alguma viagem de ou transporte entrega em aberto para o documento
				cQuery := " SELECT DUD_FILORI,DUD_VIAGEM FROM " + RetSqlName("DUD") + " DUD "
				cQuery += " WHERE DUD_FILIAL = '" + xFilial("DUD") + "' "
				cQuery += " AND DUD_FILDOC   = '" + M->DUU_FILDOC  + "' "
				cQuery += " AND DUD_DOC      = '" + M->DUU_DOC     + "' "
				cQuery += " AND DUD_SERIE    = '" + M->DUU_SERIE   + "' "
				//se a viagem a qual gerou a pendencia esta na filial de destino (final) entao verifica se a uma viagem de entrega se ela for de transporte gerada para o documento
				cQuery += " AND DUD_VIAGEM   <> '" + Space(Len(DUD->DUD_VIAGEM)) + "' "
				cQuery += " AND DUD_FILVGE     = '" + M->DUU_FILORI + "' "
				cQuery += " AND DUD_NUMVGE     = '" + M->DUU_VIAGEM + "' "
				cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
				If (cAliasQry)->( !Eof() ) .Or. ( DT6->DT6_STATUS ==  StrZero(7,Len(DT6->DT6_STATUS)) .And. !lDocEntre)
					Help("",1,"TMSA54013",,(cAliasQry)->DUD_FILORI+"/"+(cAliasQry)->DUD_VIAGEM) //O estorno nao pode ser efetuado pois existe uma viagem para este documento
					lRet := .F.
					Exit
				EndIf
				(cAliasQry)->( dbCloseArea() )

				DUA->( DbSkip() )
			EndDo
		EndIf
	EndIf
EndIf
EndIf

//-- Encerrar
If lRet .And. nOpcx == 6
	If (lTM540TEN) //-- Ponto de entrada para validar o encerramento de uma pendência
		lRet2 := ExecBlock('TM540TEN',.F.,.F.,{nOpcx})
		If( ValType(lRet2) == "L")
			lRet := lRet2
		EndIf
	Else
		DT6->(dbSetOrder(1))
		If DT6->(MsSeek(xFilial('DT6')+M->DUU_FILDOC+M->DUU_DOC+M->DUU_SERIE))	.And. ;
			DT6->DT6_STATUS == StrZero(7, Len(DT6->DT6_STATUS)) //Entregue
			//Antes de considerar que nao pode encerrar devido o status do ctrc estar como entregue,
			//verifica se a entrega esta apontada juntamente com a ocorrencia que gera pendencia.
			DUA->( DbSetOrder(4) )
			If DUA->( MsSeek( cSeek := xFilial("DUA") + M->DUU_FILDOC + M->DUU_DOC + M->DUU_SERIE + M->DUU_FILORI + M->DUU_VIAGEM ) )
				Do While DUA->( cSeek == DUA_FILIAL+DUA_FILDOC+DUA_DOC+DUA_SERIE+DUA_FILORI+DUA_VIAGEM )
					If DUA->DUA_CODOCO == M->DUU_CODOCO
						DUA->( DbSkip() )
						Loop
					EndIf
					If Posicione('DT2',1,xFilial('DT2') + DUA->DUA_CODOCO,'DT2_TIPOCO')	== StrZero( 1, Len( DT2->DT2_TIPOCO ) )
						lHelp := .F.
					EndIf
					DUA->( DbSkip() )
				EndDo
			EndIf
			If lHelp
				Help("",1,"TMSA54004") //O Encerramento Nao podera ser efetuado, pois este Documento ja foi Entregue ...
				lRet := .F.
			EndIf
		EndIf
		//verificar se ja existe um movimento de viagem ja carregado, se houver nao permite encerrar essa pendencia ate se desfazer esse carregamento, ou encerrar essa viagem
		If lRet
			cQuery := " SELECT DUD_FILORI,DUD_VIAGEM FROM " + RetSqlName("DUD") + " DUD "
			cQuery += " WHERE DUD_FILIAL = '" + xFilial("DUD") + "' "
			cQuery += " AND DUD_FILDOC   = '" + M->DUU_FILDOC  + "' "
			cQuery += " AND DUD_DOC      = '" + M->DUU_DOC     + "' "
			cQuery += " AND DUD_SERIE    = '" + M->DUU_SERIE   + "' "
			If DUA->DUA_SERTMS == StrZero(2,Len(DUA->DUA_SERTMS)) .And. ;
				Posicione("DTQ",2,xFilial("DTQ") + M->DUU_FILORI + M->DUU_VIAGEM,"DTQ_FILATU") == DT6->DT6_FILDES
				cQuery += " AND DUD_SERTMS   = '" + StrZero(3,Len(DUA->DUA_SERTMS)) + "' "
			Else
				cQuery += " AND DUD_SERTMS   = '" + DUA->DUA_SERTMS+ "' "
			EndIf
			cQuery += " AND DUD_FILVGE     = '" + M->DUU_FILORI + "' "
			cQuery += " AND DUD_NUMVGE     = '" + M->DUU_VIAGEM + "' "
			cQuery += " AND DUD_STATUS     IN ('" + StrZero(2,Len(DUD->DUD_STATUS)) + "','" + StrZero(3,Len(DUD->DUD_STATUS)) + "')"
			cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
			If (cAliasQry)->( !Eof() )
				Help("",1,"TMSA54014",,(cAliasQry)->DUD_FILORI+"/"+(cAliasQry)->DUD_VIAGEM) //Esta pendencia nao podera ser encerrada ate a viagem atual ter seu carregamento estornado ou ser encerrada
				lRet := .F.
			EndIf
			(cAliasQry)->( dbCloseArea() )
		EndIf
	EndIf
EndIf

If lRet .And. (nOpcx == 6)
	If DUU->DUU_TIPPND $ ("01/03") .And. cTMSCOSB <> '0'
		lRet:= TMS540DYZ()
		If !lRet .Or. (DUU->DUU_QTDCON > 0)   //Nao encontrou Pendente ou Existe conciliacao efetuada
		 	If lFldCodMtc .And. lFldDesMtc
				If Empty(M->DUU_CODMTC)
					Help(' ', 1, 'TMSA54024')	//Informe o Codigo do Motivo da Conciliação
					lRet:= .F.
				EndIf
			EndIf
		EndIf
		If lFldCodMtc
			If !lRet .And. !Empty(M->DUU_CODMTC)
				If MsgYesNo( STR0019 ) //Existem Conciliacoes pendentes e serão encerradas automaticamente. Confirma?
					lRet:= .T.
				EndIf
			EndIf
		Endif
	EndIf
EndIf

If	lRet .And. lTM540TOK
	lRet := ExecBlock('TM540TOK',.F.,.F.,{nOpcx})
EndIf

DbSelectArea("DUU")

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA540Grv³ Autor ³ Alex Egydio           ³ Data ³12.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravacao                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TmsA540Grv( nOpcx )

Local bCampo		:= { |nCpo| Field(nCpo) }
Local cMemo			:= ''
Local nCntFor		:= 0
Local aNoFields		:= {}
Local aYesFields	:= {}
Local nQuant		:= 0
Local lTM540GRV		:= ExistBlock('TM540GRV')
Local lRet			:= .T.
Local lParcial		:= .F.
Local aCampos		:= {}
Local aAreaDUD		:= {}
Local cQuery		:= ''
Local cAliasQry		:= GetNextAlias()
Local lGeraDud		:= .T.
Local nRecnoDUU		:= DUU->( Recno() )
Local nRadio		:= 1
Local lDTCNNEntr	:= DTC->(FieldPos('DTC_NFENTR')) > 0
Local nOpca			:= 0
Local oRadio		:= Nil
Local oBut1			:= Nil
Local oDlgRet		:= Nil
Local lManut_Doc	:= .F.
Local lDesbloDoc	:= .T.
Local lVigVazia		:= .F.
Local aAreaBlq		:= {}
Local nTMSDIND      := SuperGetMv('MV_TMSDIND',.F.,0) // Dias permitidos para indenizacao apos o documento entregue
Local lDocEntre     := .F.
Local lMv_TmsPNDB   := SuperGetMv("MV_TMSPNDB",.F.,.F.) //-- Permite informar a ocorrencia de Pendencia para um Docto Bloqueado
Local lBloqueado    := .F.
Local lDocRee	 	:= SuperGetMV('MV_DOCREE',,.F.) .And. TMSChkVer('11','R7')
Local cTMSCOSB	    := SuperGetMV('MV_TMSCOSB',,'0')
Local lFldCodMtc		 := DUU->(FieldPos("DUU_CODMTC")) > 0
Local lDTX_SERMAN		 := DTX->(FieldPos("DTX_SERMAN")) > 0
Local cFilDco		:= ""
Local cDocDco		:= ""
Local cSerDco		:= ""
Local lCpoCpl	:= DUD->(FieldPos("DUD_SITCPL")) > 0
Local lIntEAI			:= FindFunction("GetRotInteg") .And. FindFunction("FwHasEAI") .And. FWHasEAI("TMSA540",.T.,,.T.)

Private aHeader		:= {}
Private aCols		:= {}
// Variaveis utilizadas no TMSA500
Private cLoteAut	:= ""
Private lTmsCFec	:= .F.	//-- Desabilita nas funcoes do tmsa200 o tratamento de carga fechada
Private nDiaArm		:= 0
Private lPenArm		:= .F.

If lDTCNNEntr
	Pergunte("TMA540",.F.)

	lManut_Doc:= Iif(mv_par01 == 1,.T.,.F.)
EndIf

If lMv_TmsPNDB
	lMv_TmsPNDB:= FindFunction('TM360BLOQ')
EndIf
If nOpcx == 6 //-- Encerrar
	M->DUU_STATUS := StrZero( 4, Len( DUU->DUU_STATUS ) ) //-- Encerrada
ElseIf nOpcx == 7 //-- Estornar
	M->DUU_STATUS := StrZero( 1, Len( DUU->DUU_STATUS ) ) //-- Em Aberto
	M->DUU_FILRID := Space( Len( DUU->DUU_FILRID ) )
	M->DUU_NUMRID := Space( Len( DUU->DUU_NUMRID ) )
	M->DUU_DATENC := Ctod( '' )
	M->DUU_HORENC := Space( Len( DUU->DUU_HORENC ) )
	If lFldCodMtc
		M->DUU_CODMTC := ""
	Endif
EndIf

If nTMSDIND > 0
	DT6->( DbSetOrder( 1 ) )
	If DT6->( DbSeek( xFilial('DT6')+M->DUU_FILDOC+M->DUU_DOC+M->DUU_SERIE ) ) .And. DT6->DT6_STATUS == StrZero( 7, Len( DUU->DUU_STATUS ) ) .And.;
		DT6->DT6_BLQDOC == StrZero( 2, Len( DT6->DT6_BLQDOC ) )
			lDocEntre:= .T.
	EndIf
EndIf
If lMv_TmsPNDB
	lBloqueado:= TM360BLOQ(M->DUU_FILDOC, M->DUU_DOC, M->DUU_SERIE)
EndIf
Begin Transaction
	If nOpcx == 5 //indenizar
		M->DUU_NUMRID := TmsA360DUB( M->DUU_FILORI, M->DUU_VIAGEM, M->DUU_FILDOC, M->DUU_DOC, M->DUU_SERIE, M->DUU_CODCLI, M->DUU_LOJCLI, M->DUU_CODOCO, M->DUU_MOTIVO, M->DUU_QTDOCO, M->DUU_VALPRE, 3 )

		If !Empty(M->DUU_NUMRID)
			M->DUU_FILRID := cFilAnt
			M->DUU_STATUS := StrZero( 2, Len( DUU->DUU_STATUS ) ) //-- Indenização Solicitada
			//chama a rotina de atualizacao de saldo apenas para indicar a entrega se encerrou o saldo do documento
			nQuant        := 0
			If !lDocEntre
				lRet          := TM360AtuSal(M->DUU_FILDOC,M->DUU_DOC,M->DUU_SERIE,@nQuant, '01',Iif(Empty(M->DUU_DATENC),dDataBase,M->DUU_DATENC),.F. , M->DUU_FILORI, M->DUU_VIAGEM, .T. , nRecnoDUU )
			EndIf
			If lDTCNNEntr .And. DT6->DT6_DOCTMS != "6"  .And. !lDocEntre//--Documento de devolução não possui DTC logo help não pode ser apresentado para devolução.
		  		If !Tms540ASts(M->DUU_FILPND,M->DUU_NUMPND,nOpcx)
		  			lRet := .F.
		  			Help('',1, 'TMSA54019' ) // Nota Fiscal não encontrada
		   		EndIf
	 		EndIf
			//---- Encerra as conciliacoes
			If cTMSCOSB <> '0' .And. DUU->DUU_TIPPND $ ("01/03")
				TMS540DYZ(nOpcx)
			EndIf
		Else
			lRet := .F.
		EndIf
	ElseIf nOpcx == 6 	//-- Encerrar
		If M->DUU_TIPPND == "04"

			If lManut_Doc // MsgYesNo("Deseja gerar o Documento de Re-entrega ou Devoulução?","Atenção") // "Deseja gerar o Documento de Re-entrega ou Devoulução?","Atenção"
				While nOpca == 0
					DEFINE MSDIALOG oDlgRet TITLE 'Opção' FROM 09,0 TO 18,37 OF oMainWnd // "Tela"
					DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD

					@ 03, 14 SAY 'Selecione a opção desejada:' FONT oBold PIXEL //Pergunta
					@ 14, 00 TO 16 ,400 LABEL '' OF oDlgRet   PIXEL // Linha
					@ 20, 40 RADIO oRadio VAR nRadio 3D SIZE 70, 11 PROMPT 'Somente Encerrar','Re-Entregar','Devolver' of oDlgRet PIXEL // Opcoes

					oRadio:SetEnable( .T. )

					DEFINE SBUTTON oBut1 FROM 055, 061 TYPE 1 ACTION ( nOpca := 1, oDlgRet:End() )  ENABLE of oDlgRet

					oBut1:SetFocus()

			  		ACTIVATE MSDIALOG oDlgRet CENTERED

			  		If nOpca == 1
			  		 	Exit
			  		EndIf
			 EndDo
			EndIf
		EndIf
		DT6->( DbSetOrder( 1 ) )
		If DT6->( DbSeek( xFilial('DT6')+M->DUU_FILDOC+M->DUU_DOC+M->DUU_SERIE ) ) .And. !lDocEntre

			cQuery := " SELECT COUNT(*) AS PNDABERTA "
			cQuery += " FROM " + RetSqlName("DUU") + " DUU "
			cQuery += " WHERE DUU_FILIAL = '"+xFilial("DUU")+"' "
			cQuery += " AND DUU_FILDOC   = '"+M->DUU_FILDOC+"' "
			cQuery += " AND DUU_DOC      = '"+M->DUU_DOC+"' "
			cQuery += " AND DUU_SERIE    = '"+M->DUU_SERIE+"' "
			cQuery += " AND DUU_STATUS   = '1' "
			//-- Incluido este trecho pois o tipo 02 de pendências de AVARIA não
			//-- precisa ser considerado pois pode ficar em aberto eaconteçer
			//-- encerramento do bloqueio liberando o documento para entrega
			cQuery += " AND DUU_TIPPND NOT IN ('02')"
			cQuery += " AND D_E_L_E_T_   = '' "
			cQuery := ChangeQuery(cQuery)

 			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
			If (cAliasQry)->( !Eof() ) .And. (cAliasQry)->(PNDABERTA) > 1
				lDesbloDoc := .F.
			EndIf
			(cAliasQry)->( dbCloseArea() )

			//volta saldo para o documento no encerramento
 			nQuant   := M->DUU_QTDOCO
 			DT6->( DbSetOrder( 1 ) )
			If DT6->( MsSeek( xFilial('DT6')+M->DUU_FILDOC+M->DUU_DOC+M->DUU_SERIE ) )
				//Chamado TUUVTX - No caso de CTRC de Devolução, não é necessário utilizar os dados do CTRC Original.
				If DT6->DT6_DOCTMS != '6'
					cFilDco := DT6->DT6_FILDCO
					cDocDco := DT6->DT6_DOCDCO
					cSerDco := DT6->DT6_SERDCO
				EndIf
				If !Empty(cFilDco) .And. !Empty(cDocDco) .And. !Empty(cSerDco)
					lRet  := TM360AtuSal(cFilDco,cDocDco,cSerDco,-nQuant, '01',M->DUU_DATENC,.F. , M->DUU_FILORI, M->DUU_VIAGEM, .T. , nRecnoDUU )			
				Else
					lRet  := TM360AtuSal(M->DUU_FILDOC,M->DUU_DOC,M->DUU_SERIE,-nQuant, '01',M->DUU_DATENC,.F. , M->DUU_FILORI, M->DUU_VIAGEM, .T. , nRecnoDUU )
				Endif	
			Endif		
			If lDesbloDoc
				If !lBloqueado
					RecLock("DT6",.F.)
					DT6->DT6_BLQDOC := StrZero( 2, Len( DT6->DT6_BLQDOC ) ) //-- Nao bloqueado
					DT6->( MsUnLock() )
				EndIf

				If lDTCNNEntr .And. DT6->DT6_DOCTMS != "6"
					If !Tms540ASts(M->DUU_FILPND,M->DUU_NUMPND,nOpcx)
						Help('',1, 'TMSA54019' ) // Nota Fiscal não encontrada
						lRet := .F.
					EndIf
				EndIf
				If lRet
					//verifica se existe alguma viagem de entrega em aberto para o documento
					cQuery := " SELECT DUD_FILORI,DUD_VIAGEM FROM " + RetSqlName("DUD") + " DUD "
					cQuery += " WHERE DUD_FILIAL = '" + xFilial("DUD") + "' "
					cQuery += " AND DUD_FILDOC   = '" + M->DUU_FILDOC  + "' "
					cQuery += " AND DUD_DOC      = '" + M->DUU_DOC     + "' "
					cQuery += " AND DUD_SERIE    = '" + M->DUU_SERIE   + "' "
					cQuery += " AND DUD_SERTMS   = '" + StrZero(3,Len(DUD->DUD_SERTMS)) + "' "
					cQuery += " AND DUD_STATUS   < '" + StrZero(4,Len(DUD->DUD_STATUS)) + "' "
					cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
					cQuery := ChangeQuery(cQuery)
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
					If (cAliasQry)->( !Eof() )
						lGeraDud := .F.
					EndIf
					(cAliasQry)->( dbCloseArea() )

					If lGeraDud
						dbSelectArea("DUD")
						aAreaDUD := DUD->(GetArea())
						DUD->(DbSetOrder(1))

						lVigVazia := DUD->(MsSeek(xFilial('DUD') + M->DUU_FILDOC + M->DUU_DOC + M->DUU_SERIE + M->DUU_FILORI + Space(TamSx3("DUU_VIAGEM")[1]) ))

						If DUA->DUA_QTDOCO == DT6->DT6_VOLORI
							If DUD->(MsSeek(xFilial('DUD') + M->DUU_FILDOC + M->DUU_DOC + M->DUU_SERIE + M->DUU_FILORI + M->DUU_VIAGEM ))
								RecLock("DUD",.F.)
								DUD->DUD_STATUS := StrZero(9, Len(DUD->DUD_STATUS)) //Cancelado
								DUD->(MsUnLock())
							EndIf
						Else
							If DUD->(MsSeek(xFilial('DUD') + M->DUU_FILDOC + M->DUU_DOC + M->DUU_SERIE + M->DUU_FILORI + M->DUU_VIAGEM ))
								RecLock("DUD",.F.)
								DUD->DUD_STATUS := StrZero(4, Len(DUD->DUD_STATUS)) //Encerrado
								DUD->(MsUnLock())
							EndIf
						Endif	
						If !lVigVazia
							aCampos  := {}
							If DUD->DUD_SERTMS == StrZero(2,Len(DUD->DUD_SERTMS)) .And. DT6->DT6_FILDES == cFilAnt
								Aadd( aCampos, { 'DUD_SERTMS', StrZero( 3, Len( DUD->DUD_SERTMS ) ) } )
							ElseIf DUD->DUD_SERTMS == StrZero(3,Len(DUD->DUD_SERTMS))
								Aadd( aCampos, { 'DUD_FILORI', cFilAnt } )
							EndIf
							Aadd( aCampos, { 'DUD_FILATU', cFilAnt } )
							Aadd( aCampos, { 'DUD_STATUS', StrZero( 1, Len( DUD->DUD_SERTMS ) ) } )
							Aadd( aCampos, { 'DUD_MANIFE', CriaVar('DUD_MANIFE', .F.) } )
							If lDTX_SERMAN
								Aadd( aCampos, { 'DUD_SERMAN', CriaVar('DUD_SERMAN', .F.) } )
							EndIf
							Aadd( aCampos, { 'DUD_FILMAN', CriaVar('DUD_FILMAN', .F.) } )
							Aadd( aCampos, { 'DUD_VIAGEM', CriaVar('DUD_VIAGEM', .F.) } )
							Aadd( aCampos, { 'DUD_SEQUEN', CriaVar('DUD_SEQUEN', .F.) } )
							Aadd( aCampos, { 'DUD_SEQUEN', M->DUU_VIAGEM } )

					   	//-- Se a entrega do aereo for feita no rodoviario
							If	GetMv( 'MV_ENTAER',, '2' ) == '1'
								Aadd( aCampos, { 'DUD_TIPTRA', StrZero( 1, Len( DUD->DUD_TIPTRA ) ) } )
							EndIf
							
							If lCpoCpl
								Aadd( aCampos, { 'DUD_SITCPL', '1'           } )
								Aadd( aCampos, { 'DUD_MSGCPL', ''            } )
								Aadd( aCampos, { 'DUD_DATCPL', STOD(Space(8))} )
								Aadd( aCampos, { 'DUD_HORCPL', ''            } )
							EndIf
							
						If !lDocRee .And. ALLTRIM(aCampos[1][1]) == 'DUD_FILORI' .And. ALLTRIM(aCampos[1][2]) != '' .And. ALLTRIM(aCampos[1][2]) != Nil
							TmsCopyReg( aCampos )
						EndIf
							RestArea(aAreaDUD)
	         		EndIf
	         	EndIf
				EndIf
			EndIf
			//-- Incluido tratamento para que ao encerrar uma pendência de BLOQUEIO gerado por uma ocorrência
			//-- de GERA PENDÊNCIA parcial o campo o seu DT6 seja liberado no campo BLQDOC, alteração feita
			//-- de acordo com alinhamento entre analista especialista em TMS e IP, mais informações no chamado: SDMQII.
			If(M->DUU_TIPPND == "01" .Or. M->DUU_TIPPND == "02" .Or. M->DUU_TIPPND == "03" .Or. M->DUU_TIPPND == "99") .And. !lDocEntre
				aAreaBlq	:= (GetArea())
				If !lBloqueado
					If(DT6->DT6_VOLORI > DUA->DUA_QTDOCO)
						RecLock("DT6",.F.)
							DT6->DT6_BLQDOC := StrZero( 2, Len( DT6->DT6_BLQDOC ) ) //--Nao bloqueado
						DT6->(MsUnLock())
					EndIf
				EndIf
				RestArea(aAreaBlq)
			EndIf
		EndIf
		//---- Encerra as conciliacoes
		If cTMSCOSB <> '0' .And. DUU->DUU_TIPPND $ ("01/03")
			TMS540DYZ(nOpcx)
		EndIf
	ElseIf nOpcx == 7 	//-- Estornar

		If lDocRee .And. DUU->DUU_STATUS == StrZero( 4, Len( DUU->DUU_STATUS ) )
			cAliasQry := GetNextAlias()
			cQuery:= " SELECT DT6_FILDOC, DT6_DOC, DT6_SERIE "
			cQuery+= " FROM " +RetSqlName("DY4")+ " DY4, " +RetSqlName("DTC")+ " DTC, " +RetSqlName("DT6")+ " DT6, " +RetSqlName("DUU")+ " DUU "
			cQuery+= " WHERE DT6_FILIAL = '"+xFilial("DT6")+"' "
			cQuery+= " AND DUU_FILDOC   = '"+DUU->DUU_FILDOC+"' "      //-- Busca pelo documento de reentrega
			cQuery+= " AND DUU_DOC      = '"+DUU->DUU_DOC+"' "         //-- com base no fildoc, doc e serie do original
			cQuery+= " AND DUU_SERIE    = '"+DUU->DUU_SERIE+"' "       //-- comparando o loteNFC e NumNFC, para trazer o registro exato
			cQuery+= " AND DT6_FILDCO   = DUU_FILDOC "				//-- gerado pela pendência de retorna documento tipo reentrega
			cQuery+= " AND DT6_DOCDCO   = DUU_DOC    "
			cQuery+= " AND DT6_SERDCO   = DUU_SERIE  "
			cQuery+= " AND DY4_FILDOC   = DT6_FILDOC "
			cQuery+= " AND DY4_DOC      = DT6_DOC    "
			cQuery+= " AND DY4_SERIE    = DT6_SERIE  "
			cQuery+= " AND DTC_FILORI   = DY4_FILORI "
			cQuery+= " AND DTC_LOTNFC   = DY4_LOTNFC "
			cQuery+= " AND DTC_NUMNFC   = DY4_NUMNFC "
			cQuery+= " AND DY4.D_E_L_E_T_ = '' AND DT6.D_E_L_E_T_ = ''  "
			cQuery+= " AND DTC.D_E_L_E_T_ = '' AND DUU.D_E_L_E_T_ = '' "

			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

			If (cAliasQry)->(!Eof())     //-- Caso exista, o documento precisa ser estornado pelo usuário.
				Help("",1,"TMSA54022")   //-- É necessário estornar o documento de reentrega gerado por essa ocorrência
	   			lRet := .F.
			EndIf
	    EndIf
	    If !lRet
	    	DisarmTransaction()
		ElseIf DUU->DUU_STATUS == StrZero( 2, Len( DUU->DUU_STATUS ) ) //-- Indenização Solicitada
			nQuant := 0
			If !lDocEntre
				lRet   := TM360AtuSal(M->DUU_FILDOC,M->DUU_DOC,M->DUU_SERIE,nQuant, 'ES',, .F.,M->DUU_FILORI ,M->DUU_VIAGEM ,.T., nRecnoDUU )
			EndIf
			DUB->( DbSetOrder( 2 ) )
			If DUB->( MsSeek( xFilial('DUB')+DUU->(DUU_FILRID+DUU_NUMRID) ) )
				//-- Exclui motivo
				MSMM(DUB->DUB_CODMTV,,,,2)
				//-- Exclui registro de indenizacao
				RecLock( 'DUB', .F. )
				DbDelete()
				MsUnLock()
			EndIf

		ElseIf DUU->DUU_STATUS == StrZero( 4, Len( DUU->DUU_STATUS ) ) //-- Encerrada
			DT6->( DbSetOrder( 1 ) )
			If DT6->( MsSeek( xFilial('DT6')+M->DUU_FILDOC+M->DUU_DOC+M->DUU_SERIE ) ) .And. !lDocEntre
				nQuant:= DUU->DUU_QTDOCO
				
				If !Empty(DT6->DT6_FILDCO) .And. !Empty(DT6->DT6_DOCDCO) .And. !Empty(DT6->DT6_SERDCO)
					lRet  := TM360AtuSal(DT6->DT6_FILDCO,DT6->DT6_DOCDCO,DT6->DT6_SERDCO,@nQuant, StrZero(6,Len(DT2->DT2_TIPOCO)) ,, .F.,M->DUU_FILORI ,M->DUU_VIAGEM , .T., nRecnoDUU,,nOpcx )
				Else
					lRet  := TM360AtuSal(M->DUU_FILDOC,M->DUU_DOC,M->DUU_SERIE,@nQuant, StrZero(6,Len(DT2->DT2_TIPOCO)) ,, .F.,M->DUU_FILORI ,M->DUU_VIAGEM , .T., nRecnoDUU,,nOpcx )
				EndIf	
				If lRet .And. nQuant == 0
					If !lBloqueado
						RecLock("DT6",.F.)
						DT6->DT6_BLQDOC := StrZero( 1, Len( DT6->DT6_BLQDOC ) ) //-- Sim
						DT6->( MsUnLock()	)
					EndIf
				EndIf
				//apaga DUD gerado no encerramento da pendencia.
				If lRet .And. !Empty(DUU->DUU_VIAGEM) //-- Não apaga o DUD quando não tem viagem.
					DUA->( DbSetOrder(4) )
					If DUA->( MsSeek( cSeek := xFilial("DUA") + M->DUU_FILDOC+M->DUU_DOC+M->DUU_SERIE + M->DUU_FILORI + M->DUU_VIAGEM ) )
						dbSelectArea("DUD")
						DUD->( dbSetOrder(1))
						If DUD->( MsSeek(xFilial("DUD") + M->DUU_FILDOC + M->DUU_DOC + M->DUU_SERIE + M->DUU_FILPND + Space(Len(DUD->DUD_VIAGEM)) ) )
						Reclock("DUD",.F.)
							//Valida se a quantidade da ocorrencia eh o mesmo da nota de saida.
							If (Posicione("DT6",1,xFilial("DT6") + M->DUU_FILDOC+M->DUU_DOC+M->DUU_SERIE,"DT6_VOLORI") <> M->DUU_QTDOCO)
								DUD->DUD_STATUS := StrZero( 9, Len(DUD->DUD_STATUS) ) //-- 9=Cancelado
								DUD->( MsUnlock() )
							Else
								DUD->DUD_STATUS := StrZero( 2, Len(DUD->DUD_STATUS) ) //-- 2=Em Transito
								DUD->( MsUnlock() )
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
		If lDTCNNEntr
		   If !Tms540ASts(M->DUU_FILPND,M->DUU_NUMPND,nOpcx)
		   	lRet := .F.
		   	Help('',1, 'TMSA54019' ) // Nota Fiscal não encontrada
			EndIf
		EndIf

		//---- Encerra as conciliacoes
		If cTMSCOSB <> '0' .And. DUU->DUU_TIPPND $ ("01/03")
			TMS540DYZ(nOpcx)
		EndIf
	EndIf
	If lRet
		RecLock('DUU',.F.)
		For nCntFor := 1 To FCount()
			If FieldName( nCntFor ) == 'DUU_FILIAL'
				FieldPut( nCntFor, xFilial('DUU') )
			ElseIf FieldGet( nCntFor ) != M->&( Eval( bCampo, nCntFor ) )
				FieldPut( nCntFor, M->&( Eval( bCampo, nCntFor ) ) )
			EndIf
		Next

		//-- Grava campos memo.
		If Type('aMemos') == 'A'
			For nCntFor := 1 To Len( aMemos )
				cMemo := aMemos[ nCntFor, 2 ]
				MSMM( &( aMemos[ nCntFor, 1 ] ), TamSx3( aMemos[ nCntFor, 2 ] )[ 1 ],, &cMemo, 1,,, 'DUU', aMemos[ nCntFor, 1 ] )
			Next
		EndIf
		MsUnLock()

		//Integração EAI
		If lIntEAI
			If IsInCallStack("FWUMessage") .OR. IsInCallStack("FWFormEai")
				StartJob( "A540JbIntg" , GetEnvServer() , .T. , cEmpAnt, cFilAnt,.T.,'upsert',DUU->DUU_FILPND,DUU->DUU_NUMPND)
			Else
				//-- Define o Evento De Atualização Da Integração EAI
				cEventEAI := 'upsert' // Atualização
	
				FwIntegDef("TMSA540",,,,"TMSA540")
			EndIf
		Endif

		If	lTM540GRV
			ExecBlock('TM540GRV',.F.,.F.,{nOpcx})
		EndIf
	Else
		DisarmTransaction()
	EndIf
	If lRet
		If nOpca == 1 .and. nOpcx == 6
			If nRadio == 1
				lRet := .T.
			ElseIf nRadio == 2 //Re-entrega
				SaveInter()
				cCadastro   := 'Manutencao de Documentos'
				lRet:= TMSA500Mnt( "DT6", DT6->(Recno()) , 5 ) <> 0

				If lDocRee  .And. lRet  //-- pendencia de reentrega encerra movimento de viagem
					DbSelectArea("DUD")
					DbSetOrder(1)
					If DUD->(MsSeek(xFilial("DUD")+DUU->(DUU_FILDOC+DUU_DOC+DUU_SERIE)))
						RecLock("DUD",.F.)
						DUD->DUD_STATUS := StrZero(4,Len(DUD->DUD_STATUS)) //--Encerrado
						DUD->(MsUnLock())
					EndIf
				EndIf
				RestInter()
			ElseIf nRadio == 3 // Devolucao
				SaveInter()
				cCadastro   := 'Manutencao de Documentos'
				lRet:= TMSA500Mnt( "DT6", DT6->(Recno()) , 4 ) <> 0
				RestInter()
			EndIf
		EndIf
	EndIf
	If !lRet
		DisarmTransaction()
	EndIf
End Transaction

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()

Private aRotina	:= {	{ STR0002,'AxPesqui'  ,0,1,0,.F.},; 	//"Pesquisar"
								{ STR0003,'TmsA540Mnt',0,2,0,NIL},; 		//"Visualizar"
								{ STR0004,'TmsA540Mnt',0,4,0,NIL},; 		//"Alterar"
								{ STR0005,'TmsA540Mnt',0,5,0,NIL},; 		//"Indenizar"
								{ STR0006,'TmsA540Mnt',0,6,0,NIL},; 		//"Encerrar"
								{ STR0007,'TmsA540Mnt',0,7,0,NIL},; 		//"Estornar"
								{ STR0018,'TmsA540Con',0,8,0,NIL},; 		//"Vis. Conciliacao"
								{ STR0008,'TmsA540Leg',0,9,0,.F.} } 		//"Legenda"


If ExistBlock("TM540MNU")
	ExecBlock("TM540MNU",.F.,.F.)
EndIf

Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaHlp  ³ Autor ³ Katia                ³ Data ³ 20/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta Helps de campos                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaHlp()

Local aHlpPor1     :=  {"Indenização não podera ser efetuada ","para este documento ..."}
Local aHlpIng1     :=  {"Indemnity cannot be ","accomplished for this Document"}
Local aHlpEsp1     :=  {"No se puede efectuar la ","indemnizacion de este documento ..."}
Local aHlpPor2     :=  {"Nao podera ser efetuado o estorno","pois existe uma viagem ","para este documento."}
Local aHlpIng2     :=  {"It is not possible to be effected ","the reversal therefore exists an"," trip in for this document."}
Local aHlpEsp2     :=  {"No es posible ser efectuado la ","revocación por lo tanto existe un viaje","adentro para este documento"}
Local aHlpPor3     :=  {"Esta pendencia nao podera ser ","encerrada ate a viagem atual ter seu","carregamento estornado ou ser encerrada."}
Local aHlpIng3     :=  {"This pendency could not be locked ","up until the current trip to have its"," reversed shipment or to be locked up."}
Local aHlpEsp3     :=  {"Este pendency no se podía trabar"," encima hasta del viaje actual para tener","su envío invertido o trabar para arriba"}
Local aHlpPor4     :=  {"A soma do valor de prejuízo para este","documento ultrapassou o valor","da mercadoria."}
Local aHlpIng4     :=  {}
Local aHlpEsp4     :=  {}
Local aHlpPor5     :=  {"Verifique o valor das outras","indenizações existentes para","este documento."}
Local aHlpIng5     :=  {}
Local aHlpEsp5     :=  {}

Local aHlpPor6   :=  {"Documento com indenizacao Solicitada."}
Local aHlpIng6   :=  {}
Local aHlpEsp6   :=  {}

Local aHlpPor7   :=  {"Estorne a Solicitacao de indenizacao."}
Local aHlpIng7   :=  {}
Local aHlpEsp7   :=  {}

Local aHlpPor8   :=  {"Documento com pendencia indenizada."}
Local aHlpIng8   :=  {}
Local aHlpEsp8   :=  {}

Local aHlpPor9   :=  {"Existem pendências de bloqueio ","mais recentes."}
Local aHlpIng9   :=  {}
Local aHlpEsp9   :=  {}

Local aHlpPor10   :=  {"Estornar pendências de bloqueio ","mais recentes."}
Local aHlpIng10   :=  {}
Local aHlpEsp10   :=  {}

Local aHlpPor11   :=  {"É necessário estornar o documento de reentrega", " gerado por essa ocorrência."}
Local aHlpIng11   :=  {"Es necesario invertir la nueva entrega,", "  documento generado por esta ocurrencia."}
Local aHlpEsp11   :=  {"It is necessary to reverse the document redelivery", " generated by this occurrence."}

Local aHlpPor12   :=  {"Opção não disponível para esta versão."}
Local aHlpIng12   :=  {"Option not available for this version."}
Local aHlpEsp12   :=  {"Opción no disponible para esta versión."}

Local aSolPor12   :=  {"Versão do sistema atual é inferior","a 11.8.  Atualize o sistema."}
Local aSolIng12   :=  {"Current version of system is older","than 11.8.  Update the system."}
Local aSolEsp12   :=  {"La version del sistema actual es inferior", "a 11.8.  Actualice el sistema."}

Local aHlpPor13   :=  {"Informe o Codigo do Motivo da","Conciliação."}
Local aHlpIng13   :=  {""}
Local aHlpEsp13   :=  {""}

PutHelp("PTMSA54012",aHlpPor1,aHlpIng1,aHlpEsp1,.F.)
PutHelp("PTMSA54013",aHlpPor2,aHlpIng2,aHlpEsp2,.F.)
PutHelp("PTMSA54014",aHlpPor3,aHlpIng3,aHlpEsp3,.F.)
PutHelp("PTMSA54015",aHlpPor4,aHlpIng4,aHlpEsp4,.F.)
PutHelp("STMSA54015",aHlpPor5,aHlpIng5,aHlpEsp5,.F.)
PutHelp("PTMSA54016",aHlpPor6,aHlpIng6,aHlpEsp6,.F.)
PutHelp("STMSA54016",aHlpPor7,aHlpIng7,aHlpEsp7,.F.)
PutHelp("PTMSA54017",aHlpPor8,aHlpIng8,aHlpEsp8,.F.)
PutHelp("PTMSA54021",aHlpPor9,aHlpIng9,aHlpEsp9,.F.)
PutHelp("STMSA54021",aHlpPor10,aHlpIng10,aHlpEsp10,.F.)
PutHelp("PTMSA54022",aHlpPor11,aHlpIng11,aHlpEsp11,.F.)
PutHelp("PTMSA54023",aHlpPor12,aHlpIng12,aHlpEsp12,.F.)
PutHelp("STMSA54023",aSolPor12,aSolIng12,aSolEsp12,.F.)
PutHelp("PTMSA54024",aHlpPor13,aHlpIng13,aHlpEsp13,.T.)

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Tms540ASts³ Autor ³ TOTVS S.A             ³Data ³29.OUT.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera Status da NF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function Tms540ASts(cFilPnd,cNumPnd,nOpcx)

Local aArea			:= GetArea()
Local aAreaDUU		:= DUU->(GetArea())
Local lRet      := .F.
Local cQuery	  := ""
Local cAliasQry  := ""
Local lDocRee	 := SuperGetMV('MV_DOCREE',,.F.) .And. TMSChkVer('11','R7')
Local lDTCRee		:= DTC->(FieldPos("DTC_DOCREE")) > 0
Local lReent		:= .F. 
Local cFilDoc		:= ""
Local cDoc			:= ""
Local cSerie		:= ""
Local lDocDev		:= .F.   

Default cFilPnd := ''
Default cNumPnd := ''
Default nOpcx   := 0

//-- A tela de Notas fiscais pendentes não é exibida para tipos de pendência diferentes de 01, 02 e 04
//-- com isso a validação abaixo é feita apenas para pendências tipo 01,02,04 e 06.
If ( DT2->DT2_TIPOCO == "01" .Or. DT2->DT2_TIPOCO == "02" .Or. DT2->DT2_TIPOCO == "04" .Or. DT2->DT2_TIPOCO == "06" )
	cAliasQry := GetNextAlias()

	cQuery:= " SELECT DTC.R_E_C_N_O_ RECDTC "
	cQuery+= " FROM " +RetSqlName("DV4")+ " DV4 "
	cQuery+= " INNER JOIN " +RetSqlName("DTC")+ " DTC ON "
	cQuery+= " DTC_FILIAL = '"+xFilial("DTC")+"' "
	cQuery+= " AND DTC_DOC = DV4_DOC "
	cQuery+= " AND DTC_SERIE = DV4_SERIE "
	cQuery+= " AND DTC_FILDOC = DV4_FILDOC "
	cQuery+= " AND DTC_NUMNFC = DV4_NUMNFC "
	cQuery+= " AND DTC_SERNFC = DV4_SERNFC "
	cQuery+= " WHERE DV4_FILIAL = '"+xFilial("DV4")+"' "
	cQuery+= " AND DV4_FILPND = '"+cFilPnd+"' "
	cQuery+= " AND DV4_NUMPND = '"+cNumPnd+"' "
	cQuery+= " AND DV4.D_E_L_E_T_ = '' "
	cQuery+= " AND DTC.D_E_L_E_T_ = '' "


	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	//Assim como na reentrega, para devolucao tambem deve buscar o registros na DY4
	DUU->(DbSetOrder(1)) //Fil.Orig.Pnd + No.Pendencia
	If DUU->(MsSeek(xFilial("DUU")+cFilPnd+cNumPnd))
		DT6->(dbSetOrder(1))
		IF DT6->(MsSeek(xFilial('DT6')+DUU->DUU_FILDOC+DUU->DUU_DOC+DUU->DUU_SERIE))
			If DT6->DT6_DOCTMS == StrZero(6, Len(DT6->DT6_DOCTMS))
				lDocDev := .T.
			EndIF  
		EndIF
	EndIF
	
	If (cAliasQry)->(Eof()) .And. (lDocRee .Or. lDocDev) .And. (DT2->DT2_TIPOCO == "04" .Or. DT2->DT2_TIPOCO == "06")
		DbSelectArea("DUU")
		DUU->(DbSetOrder(1)) //Fil.Orig.Pnd + No.Pendencia
		If DUU->(MsSeek(xFilial("DUU")+cFilPnd+cNumPnd))
			If FindFunction("TmsPsqDY4") .And. TmsPsqDY4(DUU->DUU_FILDOC,DUU->DUU_DOC,DUU->DUU_SERIE)
				lReent := .T.
				cFilDoc := DUU->DUU_FILDOC
				cDoc	:= DUU->DUU_DOC
				cSerie	:= DUU->DUU_SERIE
			Endif			
		Endif
		
		If lReent			
			//-- Caso a query padrao nao localize registros, eh chamada uma segunda exclusiva para casos de reentrega
			cAliasQry := GetNextAlias()

			cQuery:= " SELECT DY4_NUMNFC, DY4_SERNFC,DY4_CLIREM,DY4_LOJREM,DY4_CODPRO,DY4_FILORI,DY4_LOTNFC "
			cQuery+= " FROM " +RetSqlName("DUU")+ " DUU,  "+RetSqlName("DY4")+ " DY4"
			cQuery+= " WHERE DY4_FILIAL = '"+xFilial("DY4")+"' "
			cQuery+= " AND DUU_FILPND = '"+cFilPnd+"' "
			cQuery+= " AND DUU_NUMPND = '"+cNumPnd+"' "
			cQuery+= " AND DY4_FILIAL	= DUU_FILIAL "
			cQuery+= " AND DY4_FILDOC	= '"+cFilDoc+"' "  
			cQuery+= " AND DY4_DOC		= '"+cDoc+"' "  
			cQuery+= " AND DY4_SERIE	= '"+cSerie+"' "  
			cQuery+= " AND DUU.D_E_L_E_T_ = '' "
			cQuery+= " AND DY4.D_E_L_E_T_ = '' "

			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		Endif	

	EndIf
	While (cAliasQry)->(!Eof())

		DbSelectArea("DTC")
		DbSetOrder(2) //Filial + Doc.Cliente + Serie Dc.Cli + Remetente + Loja Remet. + Cod. Produto				
	   	If lReent
	   		DTC->(MsSeek(xFilial("DTC")+(cAliasQry)->DY4_NUMNFC+(cAliasQry)->DY4_SERNFC+(cAliasQry)->DY4_CLIREM+(cAliasQry)->DY4_LOJREM+(cAliasQry)->DY4_CODPRO+DY4->DY4_FILORI+DY4->DY4_LOTNFC))		   		   		
	   	Else 
			DTC->(DbGoTo((cAliasQry)->(RECDTC)))
	   	Endif	   	

		RecLock("DTC",.F.)
		If nOpcx == 5
			DTC->DTC_NFENTR := "1"
		ElseIf (nOpcx == 6) .And. DTC->DTC_NFENTR <> "1"
			DTC->DTC_NFENTR := "2"
			If lDTCRee
				DTC->DTC_DOCREE := "2"
			Endif	
		ElseIf nOpcx == 7
			DTC->DTC_NFENTR := "3"
		EndIf
		DTC->(MsUnlock())
		lRet := .T.

		(cAliasQry)->(DbSkip())
			
	EndDo

	(cAliasQry)->(DbCloseArea())

Else
	lRet := .T.
EndIf

If !lRet
	If DT2->DT2_TIPOCO == "06" .And. DT2->DT2_TIPPND $ '03/02'  //Pendencia Sobra ou Avaria
		lRet:= .T.
	EndIf
EndIf

RestArea(aAreaDUU)
RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Jefferson Tomaz     º Data ³  14/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMSA540                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1()

Local cPerg   := "TMA540"
Local aHelpPor:= {"Ativa integracao com a rotina Manutencao ", "de Documentos"}
Local aHelpEng:= {"Enables integration with routine ", "maintenance of documents"}
Local aHelpSpa:= {"Permite la integración con el " ,"mantenimiento de rutina de los documentos"}

PutSx1(cPerg,"01","Integracao C/ Manutencao Doc?","Integracao C/ Manutencao Doc?",;
       "Integracao C/ Manutencao Doc?"           ,"mv_ch1","N",01,0,2,"C","","","","","mv_par01",;
       "Sim","Si","Yes","","Nao","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA540Con³ Autor ³ Katia                 ³ Data ³21.02.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualiza Conciliacao de Sobras e Faltas                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TmsA540Con(cAlias, nReg, nOpcx,cNumNfc,cSerNfc)

Local aArea   := GetArea()
Local lTabDYM := AliasIndic("DYM") .And. DYM->(FieldPos("DYM_NUMNFC")) > 0
Local cQuery  := ""
Local cFilCon := ""
Local cNumCon := "" 
Local cAliasQry:= ""
Local lRet     := .F.

Default cNumNfc:= ""
Default cSerNfc:= ""

//--- Para visualizar a conciliação, busca sempre a ultima Conciliação efetuada da Pendencia,
//--- No caso de Notas, deve-se utilizar a opção Visualizar Conciliação dentro da opção NF Avaria.   
If  lTabDYM
	cAliasQry := GetNextAlias()
	cQuery := " SELECT R_E_C_N_O_ REC, DYZ_DATCON"
	cQuery += " FROM " + RetSqlName("DYZ") 
	cQuery += " WHERE DYZ_FILIAL ='" + xFilial("DYZ") + "'"
	cQuery += "   AND DYZ_FILPND ='" + DUU->DUU_FILPND + "'"
	cQuery += "   AND DYZ_NUMPND ='" + DUU->DUU_NUMPND + "'"
	If !Empty(cNumNfc)
		cQuery += "   AND DYZ_NUMNFC ='" + cNumNfc + "'"
		cQuery += "   AND DYZ_SERNFC ='" + cSerNfc + "'"
	EndIf	
	cQuery += "   AND D_E_L_E_T_=' '"
	cQuery += "   ORDER BY DYZ_DATCON DESC "		
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
			
	If (cAliasQry)->(!Eof()) .And. (cAliasQry)->REC > 0
		DYZ->( DbGoto( (cAliasQry)->REC ) )
		lRet:= .T.     
	EndIf          
	(cAliasQry)->( dbCloseArea() )
	          
	If lRet     
		If DYZ->DYZ_STACON == '4'              //Conciliado Item
			cStaCon:= '3'                      //Conciliado
		Else
			cStaCon:= DYZ->DYZ_STACON
		EndIf    
		cFilCon:= DYZ->DYZ_FILCON
		cNumCon:= DYZ->DYZ_NUMCON
	
		If cStaCon == '3'    ////Posiciona no registro principal 
			DYZ->(DbSetOrder(2))  
			DYZ->(DbSeek(xFilial("DYZ")+ cFilCon + cNumCon + cStaCon ))
		EndIf	
		
		//Enviar Recno para que nao haja problema na visualizacao da ID. Produto da rotina. 
		TMSA541Mnt('DYZ',DYZ->(RECNO()),2)    
	EndIf
EndIf

RestArea(aArea)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA540DYZ³ Autor ³ Katia                 ³ Data ³14.07.2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualizacao dos registros de Conciliacao                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function Tms540DYZ(nOpcSel)

Local aArea    := GetArea()
Local lTabDYM  := AliasIndic("DYM") .And. DYM->(FieldPos("DYM_NUMNFC")) > 0
Local lTabDYZ  := AliasIndic("DYZ")
Local lRet     := .T.
Local cQuery   := ""
Local lFldCodMtc := DUU->(FieldPos("DUU_CODMTC")) > 0

Default nOpcSel:= 0

If  lTabDYM .AND. lTabDYZ
	cAliasQry := GetNextAlias()

	If nOpcSel == 5 .Or. nOpcSel == 6  //Indenizar ou Encerrar
		cQuery := " UPDATE " + RetSqlName("DYZ")
		cQuery += " SET DYZ_STACON = '5', DYZ_CODMTC ='" + If(lFldCodMtc, M->DUU_CODMTC, "") + "'" + ", DYZ_DATCON = " + Dtos(dDataBase) + ""
		cQuery += " WHERE DYZ_FILIAL ='" + xFilial("DYZ") + "'"
		cQuery += "   AND DYZ_FILPND ='" + M->DUU_FILPND + "'"
		cQuery += "   AND DYZ_NUMPND ='" + M->DUU_NUMPND + "'"
		cQuery += "   AND DYZ_STACON = '1' "  //Pendente
		cQuery += "   AND D_E_L_E_T_ = ' ' "
		TCSqlExec( cQuery )
	ElseIf nOpcSel == 7 //Estornar
		cQuery := " UPDATE " + RetSqlName("DYZ")
		cQuery += " SET DYZ_STACON = '1', DYZ_CODMTC = ' ', DYZ_DATCON = ' ' "
		cQuery += " WHERE DYZ_FILIAL ='" + xFilial("DYZ") + "'"
		cQuery += "   AND DYZ_FILPND ='" + M->DUU_FILPND + "'"
		cQuery += "   AND DYZ_NUMPND ='" + M->DUU_NUMPND + "'"
		cQuery += "   AND DYZ_STACON = '5' "  //Encerrado
		cQuery += "   AND D_E_L_E_T_ = ' ' "
		TCSqlExec( cQuery )
	Else
		cQuery := " SELECT COUNT(*) NTOTREG"
		cQuery += " FROM " + RetSqlName("DYZ")
		cQuery += " WHERE DYZ_FILIAL ='" + xFilial("DYZ") + "'"
		cQuery += "   AND DYZ_FILPND ='" + M->DUU_FILPND + "'"
		cQuery += "   AND DYZ_NUMPND ='" + M->DUU_NUMPND + "'"
		cQuery += "   AND DYZ_STACON = '1' "  //Pendente
		cQuery += "   AND D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		If (cAliasQry)->(!Eof()) .And. (cAliasQry)->NTOTREG > 0
			lRet:= .F.
		EndIf
		(cAliasQry)->( dbCloseArea() )
	EndIf
EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} T540VerSX3
Função para procurar se o campo existe no SX3 - dicionário de campos
Usado para campos virtuais já que não é possível nesse caso usar o comando
fieldPos
@author ramon.prado
@since 20/11/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function T540VerSX3(cCampo)
Local aArea := getArea()
Local lRet := .F.

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If(SX3->(DbSeek(cCampo)),lRet:=.T., lRet:=.F.)   //se achar campo retorna .T., Senão retorna .F.

RestArea(aArea)
Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³aJustaSx3 ºAutor  ³Marcelo Nunes       º Data ³  20/07/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajuste da tabela SX3                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX3()
Local aArea        := GetArea()

DbSelectArea('SX3')
DbSetOrder(2)

If	MsSeek("DUU_MOTIVO")
	RecLock('SX3', .F.)	
	X3_VISUAL   := 'A'
	MsUnlock()
EndIf

SX3->(DbSetOrder(1))
RestArea(aArea)

Return( Nil )
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} A540GrvPnd
@autor		: Eduardo Alberti
@descricao	: Grava Pendencia Na Tabela DUU Em Substituição à Função A340GrvPnd
@since		: Jun./2015
@using		: TMSA360, Integração TMS X Venture
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function a540GrvPnd(aFldDUU,cEvent)

Local nB      := 0
Local bCampo  := { |nCpo| Field(nCpo) }
Local lIntEAI := SuperGetMv( "MV_INTVENT" , .F. , .F.,  ) .AND. AliasIndic("DDR") //FindFunction("GetRotInteg") .And. FindFunction("FwHasEAI") .And. FWHasEAI("TMSA540",.T.,,.T.)

Default aFldDUU := {}
Default cEvent  := ""

If Len(aFldDUU) > 0

	//-- Gera registro de pendencia
	RegToMemory('DUU',.T.)

	For nB := 1 To Len(aFldDUU)
		&("M->" + aFldDUU[nB,01]) := aFldDUU[nB,02]
	Next nB

	//-- Inicializa Controle Transacional (TTS)
	Begin Transaction

		RecLock('DUU',.T.)
		For nB := 1 To FCount()
			If FieldName( nB ) == 'DUU_FILIAL'
				FieldPut( nB, xFilial('DUU') )
			Else
				FieldPut( nB, M->&( Eval( bCampo, nB ) ) )
			EndIf
		Next

		// Tratamento Para Campos Memo
		For nB := 1 To Len(aFldDUU)

			// Se For Campo Memo
			If ValType(aFldDUU[nB,03]) == "L" .And. aFldDUU[nB,03]
				MSMM(&("DUU->" + aFldDUU[nB,04]),,, &("M->" + aFldDUU[nB,01]), 1,,,'DUU',aFldDUU[nB,04])
			EndIf
		Next nB

		DUU->(MsUnLock())

		If __lSX8
			ConfirmSX8()
		EndIf

		//-- Carrega Em Memória o Registro Gravado Para Manter Legado Dos Programas Relacionados a Rotina
		RegToMemory('DUU',.F.)

		//Integração EAI
		If lIntEAI
			conout(ProcName() + iif(lIntEAI,"TRUE","FALSE") )
			
			If IsInCallStack("FWUMessage") .OR. IsInCallStack("FWFormEai")
				StartJob( "A540JbIntg" , GetEnvServer() , .T. , cEmpAnt, cFilAnt,.T.,'upsert',DUU->DUU_FILPND,DUU->DUU_NUMPND)
			Else
				//-- Define o Evento De Atualização Da Integração EAI
				cEventEAI := 'upsert' // Atualização
	
				FwIntegDef("TMSA540",,,,"TMSA540")
			EndIf
		Endif

	//-- Finaliza Controle Transacional (TTS)
	End Transaction
ElseIf !Empty(cEvent)

		//Integração EAI
		If lIntEAI
			If IsInCallStack("FWUMessage") .OR. IsInCallStack("FWFormEai")
				//-- Dentro De Transação Chama Adapter + função IntegDef abaixo para envio de mensagem unica
				StartJob( "A540JbIntg" , GetEnvServer() , .T. , cEmpAnt, cFilAnt,.T.,cEvent,DUU->DUU_FILPND,DUU->DUU_NUMPND)
			Else
				//-- Define o Evento De Atualização Da Integração EAI
				cEventEAI := cEvent
	
				FwIntegDef("TMSA540",,,,"TMSA540")
			EndIf
		Endif
		
		
EndIf

Return( .T. )
//-----------------------------------------------------------
/*/{Protheus.doc} IntegDef()
@author	: Eduardo Alberti
@descricao	: Função de Chamada do EAI
@since		: 19/Jun/2015
@using		: TMSA540
@sample	: IntegDef( cXml, nType, cTypeMsg )
@version	: 1.0
/*/
//-----------------------------------------------------------
Static Function IntegDef( cXml, nType, cTypeMsg )

Local aRet := {}		// Recebe o Retorno

conout(ProcName())

aRet:= TMSI540( cXml, nType, cTypeMsg )

Return aRet
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} a540EaiSta
@autor		: Eduardo Alberti
@descricao	: Retorna Status Da Pendencia Para Atualização EAI
@since		: Jun./2015
@using		: TMSA360, Integração TMS X Venture
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function a540EaiSta()

Default cEventEAI := ''

Return(cEventEAI)

//==========================================================================================
/*/{Protheus.doc} A540JbIntg(cEmp,cFil,lRpc,cEvent,cFilPnd,cNumPnd)
Executa a IntegDef via StartJob
@class
@author Paulo Henrique Corrêa Cardoso	
@version    1.0
@since      08/02/16
@Param  	cEmp 
@Param		cFil
@Param      lRpc
@Param      cEvent
@Param      cFilPnd
@Param      cNumPnd
@sample
/*/
//==========================================================================================
Function A540JbIntg(cEmp,cFil,lRpc,cEvent,cFilPnd,cNumPnd)

Default lRPC 		:= .F.

cEventEAI := cEvent

If lRPC
	RpcSetType(3)
	RpcSetEnv(cEmp,cFil,,,"TMS",, , /*lShowFinal*/, /*lAbend*/, .T. /*lOpenSX*/, /*lConnect*/)
Endif

dbSelectArea("DUU")
DUU->(dbSetOrder(1))
If DUU->( DbSeek( FwxFilial("DUU")+ cFilPnd + cNumPnd ) )
	FwIntegDef("TMSA540",,,,"TMSA540")
EndIf

Return Nil