#INCLUDE "rwmake.ch"

//getdados
#define GD_INSERT	1
#define GD_UPDATE	2
#define GD_DELETE	4

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TIWA05    º Autor ³ Carlos A. Gomes Jr.º Data ³  22/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Tela principal de Aceleradores                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TIW                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TIWA05()

Local	aGetAlias	:= TiwGetArea({},.T.)
Local	aIndices	:= {}
Local	cCondicao 	:= ""

Private cCadastro	:= "Aceleradores"
Private aRotina		:= {}
Private cDelFunc	:= ".T."
Private aMemos		:= { { "LDP_CODMEM","LDP_OBSMEM"} }
Private cString		:= "LDP"
Private aCores		:= {}
Private	_nFuncao	:= 0

If FunName() == "TIWMENU"
	_nFuncao := 10
ElseIf FunName() == "TIWTRAT"
	_nFuncao := 20
ElseIf FunName() == "TIWANA"
	_nFuncao := 30
EndIf

AAdd(aCores,{	'LDP_STATUS == "1"', 'BR_AZUL'		}	)	// Incluido
AAdd(aCores,{	'LDP_STATUS == "2"', 'BR_LARANJA'	}	)	// Em analise
AAdd(aCores,{	'LDP_STATUS == "3"', 'BR_AMARELO'	}	)	// Analisado
AAdd(aCores,{	'LDP_STATUS == "4"', 'ENABLE' 		}	)	// Descartado
AAdd(aCores,{	'LDP_STATUS == "5"', 'DISABLE'		}	)	// Descartado

aAdd(aRotina,{	"Pesquisar"		,	"AxPesqui"		,0,1	}	)
aAdd(aRotina,{	"Visualizar"	,	"U_TIWConteud"	,0,2	}	)

Do Case

	Case _nFuncao == 10

		cCondicao	:= 'Trim(LDP_MATENV) == "' + Trim(Substr(cUsuario,7,15)) + '"'
		aAdd(aRotina,{	"Incluir"		,"U_TIWConteud"	,0,3	}	)		
		aAdd(aRotina,{	"Excluir"		,"U_TIWConteud"	,0,5	}	)
		aAdd(aRotina,{	"Legenda"		,"U_LegFun"		,0,0	}	)
	
	Case _nFuncao == 20
	
		aAdd(aRotina,{	"Tratar"		,"U_TIWConteud"	,0,4	}	)
		aAdd(aRotina,{	"Excluir"		,"U_TIWConteud"	,0,5	}	)
		aAdd(aRotina,{	"Legenda"		,"U_LegFun"		,0,0	}	)
		
	Case _nFuncao == 30
	
		cCondicao	:= 'LDP_STATUS == "2" .And. Trim(LDP_MATALO) == "' + Trim(Substr(cUsuario,7,15)) + '"'
		aAdd(aRotina,{	"Iniciar"		,"U_TIWConteud"	,0,2	}	)
		aAdd(aRotina,{	"Finalizar"		,"U_TIWConteud"	,0,4	}	)
		aAdd(aRotina,{	"Excluir"		,"U_TIWConteud"	,0,5	}	)
		aAdd(aRotina,{	"Legenda"		,"U_LegFun"		,0,0	}	)
		
EndCase

dbSelectArea(cString)
dbSetOrder(1)

bFilBrw	:=	{|| FilBrowse(cString,@aIndices,cCondicao)}
Eval( bFilBrw )
mBrowse( 6,1,22,75,cString,,,,,,aCores)
EndFilBrw(cString,@aIndices)

TiwGetArea(aGetAlias,.F.)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TIWConteudºAutor  ³Carlos A. Gomes Jr. º Data ³  10/23/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta tela de conteudo.                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function TIWConteud(cAlias,nReg,nOpc,_xxx,_aInfo,oDlgrec)

Local aPosEnch  := {}
Local cCadastro := FunDesc()
Local lVar01

Local	aEncBtn		:= {}
Local	oFldItens
Local	aFldPrompt	:= {}
Local	aHeadLDQ	:= {}
Local	nLDQ		:= 1
Local	nBottom		:= 0
Local	nTop		:= 0
Local	nLeft		:= 0
Local	nRight		:= 0
Local	_nPosx1		:= 0
Local	_nPosx2		:= 0
Local	_nPosx3		:= 0
Local   _lExtDlg    := ( ValType(oDlgrec) == "O" )
Local   lOk         := .F.

Private	aRet        := {}
Private	aColsLDQ	:= {}	,;
		aProp		:= {}	,;
		aResp		:= {}

Private	lOkProp		:= .F.
Private	lOkResp		:= .F.
Private	lOkResp2	:= .F.
Private aNoCampos	:= {}
Private aDadoUser	:= {}

If Type("aRotina") == "U"
	aRotina := {}
	aAdd(aRotina,{	"Pesquisar"		,"AxPesqui"		,0,1	}	)
	aAdd(aRotina,{	"Visualizar"	,"U_TIWConteud"	,0,2	}	)
	aAdd(aRotina,{	"Incluir"		,"U_TIWConteud"	,0,3	}	)		
	aAdd(aRotina,{	"Excluir"		,"U_TIWConteud"	,0,5	}	)
	aAdd(aRotina,{	"Legenda"		,"U_LegFun"		,0,0	}	)
EndIf
If Type("Inclui") == "U"
	Inclui := .T.
EndIf
If ValType(_aInfo) != "A"
    _nFuncao += nOpc                                 
	aDadosUser	:= { Substr(cUsuario,7,15) , PswRet()[1,4], PswRet()[1,14] }
Else
    _nFuncao    := 10+nOpc
    If Empty(_aInfo[1]) .Or. Empty(_aInfo[2]) .Or. Empty(_aInfo[3])
		aDadosUser	:= { Substr(cUsuario,7,15) , PswRet()[1,4], PswRet()[1,14] }    
    Else
		aDadosUser	:= aClone(_aInfo)
	EndIf
EndIf

If aRotina[nOpc,4] == 5
	LDP->(DbGoTo(nReg))
	If LDP->LDP_STATUS != "1" .And. LDP->LDP_STATUS != "5"
		MsgAlert("Só é possível excluir um aceleradorer com Status de Incluido ou Descartado!")
		Return .F.
	EndIf
EndIf

If Int(_nFuncao/10) == 1 .Or. _nFuncao == 33
	aNoCampos	:=	LocxHead(cAlias,,,{"LDP_ACAO","LDP_MATALO","LDP_RESPON","LDP_DTALOC","LDP_INICIO","LDP_TERMIN","LDP_MATRES","LDP_HOMOLO","LDP_DTHOMO","LDP_HISTOR"},,,)
ElseIf Int(_nFuncao/10) == 3
	aNoCampos	:=	LocxHead(cAlias,,,{"LDP_ACAO","LDP_MATALO","LDP_RESPON","LDP_DTALOC","LDP_DTHOMO"},,,)
Else
	aNoCampos	:=	LocxHead(cAlias,,,,,,)
EndIf

aAdd(aEncBtn,{ "BMPTRG" ,{|| U_TIWBtProp(nOpc) },"Propriedades"})
aAdd(aEncBtn,{ "BMPPERG",{|| U_TIWBtPerg(nOpc) },"Respostas"})
aAdd(aEncBtn,{ "HISTORIC",{|| U_IoDMen(nOpc) },"Histórico"})

If !_lExtDlg
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO TranslateBottom(.F.,28),80
	RegToMemory(cAlias,IIf(aRotina[nOpc,4] == 3,.T.,.F.))
Else
	oDlg := oDlgRec
EndIf
aPosEnch:= {,,(oDlg:nClientHeight - 4)/4,(oDlg:nClientWidth-2)/2}
oGeten:=MSMGet():New(cAlias, nReg, nOpc,,,,aNoCampos[2],aPosEnch,,,,,,,,.F.)

aHeadLDQ:= MntaHeadLDQ(aHeadLDQ)
AADD(aColsLDQ,Array(Len(aHeadLDQ)+1))
If Inclui
	For nLDQ:= 1 To Len(aHeadLDQ)
		aColsLDQ[Len(aColsLDQ),nLDQ] := CriaVar(aHeadLDQ[nLDQ,2])
	Next
	aColsLDQ[Len(aColsLDQ),Len(aHeadLDQ)+1] := .F.
	aColsLDQ[1,1]	:= "01"
Else
	LDQ->(DbSeek(xFilial("LDQ")+LDP->LDP_CODIGO))
	Do While !LDQ->(Eof()) .And. LDP->LDP_CODIGO == LDQ->LDQ_CODIGO
		For nLDQ:= 1 To Len(aHeadLDQ)
			If aHeadLDQ[nLDQ,10] != "V"
				aColsLDQ[Len(aColsLDQ),nLDQ] := &("LDQ->"+aHeadLDQ[nLDQ,2])
			Else
				aColsLDQ[Len(aColsLDQ),nLDQ] := CriaVar(aHeadLDQ[nLDQ,2])
			EndIf
		Next
		aColsLDQ[Len(aColsLDQ),Len(aHeadLDQ)+1] := .F.
		LDQ->(DbSkip())
		If !LDQ->(Eof()) .And. LDP->LDP_CODIGO == LDQ->LDQ_CODIGO
			AADD(aColsLDQ,Array(Len(aHeadLDQ)+1))
		EndIf
	EndDo
EndIf

nTop	:= (__DlgHeight(oDlg) / 2) + 2
nLeft	:= 1
nBottom	:= __DlgHeight(oDlg)
nRight	:= __DlgWidth(oDlg)

If _nFuncao == 13 .Or. _nFuncao == 34
	nGetd	:= GD_UPDATE+GD_INSERT+GD_DELETE
Else
	nGetd	:= 0
EndIf

oGDLDQ	:= MsNewGetDados():New(nTop,nLeft,nBottom,nRight,nGetd,"U_VLDLin()",,"+LDQ_SEQUEN",,,9999,,,,oDlg,aHeadLDQ,aColsLDQ)

//If !_lExtDlg
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| lOk := BotOk(nOpc,nReg,GeraCampos(cAlias),AClone(oGDLDQ:aHeader),AClone(oGDLDQ:aCols))},{|| RollBackSX8(),lOk := .F.,oDlg:End()},,aEncBtn)
//EndIf

_nFuncao -= nOpc

Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TIWArq    ºAutor  ³ Carlos A. Gomes Jr.º Data ³  10/23/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratamento de gravacao de arquivo                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function TIWGrava(nOpc,nReg,aCampos,aHeadTela,aColsTela)

Local	nI			:= 0
Local	aHeadResp	:= {}
Local	aColsResp	:= {}
Local	npropri		:= Iif(Len(aProp)>0,Len(aProp[1])*Len(aProp[2])*Len(aProp[3])*Len(aProp[4]),0)
Local	_nTamRegua	:= Len(aCampos)+Len(aColsTela)+Len(aResp)+npropri
Local	_nPosCont	:= aScan(aHeadTela,{ |x| UPPER(AllTrim(x[2])) == "LDQ_CONTEU"})
Local	_lComp		:= .F.
Local	aArquivos	:= {}
Local	_Diretorio	:= ""
Local	cHistor		:= ""
Local	cAcao		:= ""

ProcRegua(_nTamRegua)

If Len(aResp) > 0
	aHeadResp	:= aClone(aResp[1])
	aColsResp	:= aClone(aResp[2])
EndIf

Begin Transaction

Do Case
	
	Case _nFuncao == 13
		
		For _nn := 1 To Len(aColsTela)
			If !aColsTela[_nn,Len(aHeadTela)+1]
				aAdd(aArquivos,aColsTela[_nn,_nPosCont])
				aColsTela[_nn,_nPosCont] := Substr(aColsTela[_nn,_nPosCont],RAT("\",aColsTela[_nn,_nPosCont])+1)
			EndIf
		Next
		MsgRun("Gerando arquivo Compactado...","Aguarde",{|| _lComp:=U_TiwZip(aArquivos,M->LDP_CODIGO,) })
		If !_lComp
			MsgAlert("Houve um erro na criacao do arquivo Compactado")
		Else
			DbSelectArea("LDP")
			If RecLock("LDP",.T.)
				AEval(aCampos,{|x,y| FieldPut(FieldPos(x[1]),x[2]) })
				LDP->LDP_FILIAL := xFilial("LDP")
				LDP->LDP_STATUS	:= "1"
				LDP->LDP_MATENV	:= Trim(Substr(cUsuario,7,15))
				LDP->LDP_ENVIAD	:= Trim(PswRet()[1,4])
				MsUnlock()
				IncProc("Cabecalho")
			EndIf
			
			DbSelectArea("LDQ")
			For nI := 1 To Len(aColsTela)
				If!(aColsTela[nI][Len(aColsTela[nI])]) .And. RecLock("LDQ",.T.)
					LDQ->LDQ_CODIGO := LDP->LDP_CODIGO
					AEval(aHeadTela,{|x,y| If(FieldPos(x[2])> 0 ,FieldPut(FieldPos(x[2]),aColsTela[nI][y]),) })
					LDQ->LDQ_FILIAL := xFilial("LDQ")
					MsUnlock()
				EndIf
				IncProc("Itens")
			Next nI

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava os campos Memos Virtuais					 				  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Type("aMemos") == "A"
				For i := 1 to Len(aMemos)
					cVar := aMemos[i,2]
					MSMM(,TamSx3(aMemos[i,2])[1],,&cVar,1,,,"LDP",aMemos[i,1])
					IncProc("Campos Memo")
				Next i
			EndIf

			MSMM(,TamSx3("LDP_HISTOR")[1],,Trim(aDadosUser[1])+"-"+Trim(aDadosUser[2])+"-"+Dtoc(dDatabase)+"-"+Time(),1,,,"LDP","LDP_CODHIS")
			IncProc("Campos Memo")
		
			If Len(aColsResp) > 0
				DbSelectArea("LDX")
				For nI := 1 To Len(aColsResp)
					If!(aColsResp[nI][Len(aColsResp[nI])]) .And. RecLock("LDX",.T.)
						LDX->LDX_CODIGO := LDP->LDP_CODIGO
						AEval(aHeadResp,{|x,y| If(FieldPos(x[2])> 0 ,FieldPut(FieldPos(x[2]),aColsResp[nI][y]),) })
						LDX->LDX_FILIAL := xFilial("LDQ")
						MsUnlock()
						IncProc("Respostas")
					EndIf
				Next nI
			EndIf

			If Len(aProp) > 0
				DbSelectArea("LDR")
				aProp	:= RefazaProp(aProp)
				For na1	:= 1 To Len(aProp[1])
					For na2	:=	1 To Len(aProp[2])
						For na3	:=	1 To Len(aProp[3])
							For na4	:=	1 To Len(aProp[4])
								If aProp[1,na1,1] == 1 .And. aProp[2,na2,1] == 1 .And. aProp[3,na3,1] == 1 .And. aProp[4,na4,1] == 1
									If RecLock("LDR",.T.)
										LDR->LDR_FILIAL	:= xFilial("LDR")
										LDR->LDR_CODIGO	:= M->LDP_CODIGO
										LDR->LDR_CLASSE	:= M->LDP_CLASSE
										LDR->LDR_VERSAO	:= aProp[1,na1,2]
										LDR->LDR_MODULO	:= aProp[2,na2,2]
										LDR->LDR_PAIS	:= aProp[3,na3,2]
										LDR->LDR_SEGMEN	:= aProp[4,na4,2]
										MsUnLock()
										IncProc("propriedades")
									EndIf
								EndIf
							Next
						Next
					Next
				Next
			EndIf
			ConfirmSX8()

		EndIf
		
	Case aRotina[nOpc,4] == 5
	
		MsgRun("Excluindo arquivo compactado...","Aguarde",{|| U_TiwExc("TW"+M->LDP_CODIGO+".MZP") })
		
		DbSelectArea("LDP")
		If DbSeek(xFilial("LDP")+M->LDP_CODIGO)
			If RecLock("LDP",.F.)
				DbDelete()
				MsUnlock()
				IncProc("Cabecalho")
			EndIf
		EndIf
		
		DbSelectArea("LDQ")
		If DbSeek(xFilial("LDQ")+M->LDP_CODIGO)
			Do While M->LDP_CODIGO == LDQ->LDQ_CODIGO .And. !LDQ->(EOF())
				If RecLock("LDQ",.F.)
					DbDelete()
					MsUnlock()
				EndIf
				IncProc("Itens")
				DbSeek(xFilial("LDQ")+M->LDP_CODIGO)
			EndDo
		EndIf
		
		DbSelectArea("LDX")
		If DbSeek(xFilial("LDX")+M->LDP_CODIGO)
			Do While M->LDP_CODIGO == LDX->LDX_CODIGO .And. !LDX->(EOF())
				If RecLock("LDX",.F.)
					DbDelete()
					MsUnlock()
				EndIf
				DbSeek(xFilial("LDX")+M->LDP_CODIGO)
				IncProc("Respostas")
			EndDo
		EndIf
		
		DbSelectArea("LDR")
		If DbSeek(xFilial("LDR")+M->LDP_CODIGO)
			Do While M->LDP_CODIGO == LDR->LDR_CODIGO .And. !LDR->(Eof())
				If RecLock("LDR",.F.)
					DbDelete()
					MsUnlock()
				EndIf
				IncProc("propriedades")
				DbSeek(xFilial("LDR")+M->LDP_CODIGO)
			EndDo
		EndIf

	Case _nFuncao == 33
		
		Do While .T.
			_Diretorio := cGetFile("","Diretorio destino.",0,"C:\",.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD+GETF_RETDIRECTORY)
			If !(":\"$_Diretorio) .And. !Empty(Trim(_Diretorio))
				MsgAlert("Diretorio Invalido.")
			Else
				Exit
			EndIf
		EndDo
		
		If !U_TiwUnZIP(_Diretorio,M->LDP_CODIGO)
			MsgAlert("Processo Cancelado!")
			Return .F.
		Else
			DbSelectArea("LDP")
			If RecLock("LDP",.F.)
				LDP->LDP_INICIO	:= dDataBase
				MsUnlock()
				IncProc("Cabecalho")
			EndIf

			cHistor	:= MSMM(LDP->LDP_CODHIS)+Chr(10)+Chr(13)
			cHistor	+= Trim(aDadosUser[1])+"-"+Trim(aDadosUser[2])+"-"+DtoC(dDataBase)+"-"+Time()+Chr(10)+Chr(13)
			cHistor	+= "Iniciada a analise"+Chr(13)+Chr(10)+M->LDP_HISTOR
			MSMM(LDP->LDP_CODHIS,TamSx3("LDP_HISTOR")[1],,cHistor,1,,,"LDP","LDP_CODHIS")
			IncProc("Campos Memo")

		EndIf
	
	Case _nFuncao == 23

		DbSelectArea("LDP")
		If RecLock("LDP",.F.)
			AEval(aCampos,{|x,y| &(x[1]) := x[2] })
			If M->LDP_ACAO == "1"

				LDP->LDP_STATUS	:= "2"
				LDP->LDP_DTALOC	:= dDataBase
				LDP->LDP_MATRES	:= Trim(Substr(cUsuario,7,15))
				cAcao			:= "Alocado " + M->LDP_MATALO + " " + M->LDP_RESPON
			
			ElseIf M->LDP_ACAO == "2"
				
				LDP->LDP_STATUS	:= "4"
				LDP->LDP_DTHOMO	:= dDataBase
				LDP->LDP_MATRES	:= Trim(Substr(cUsuario,7,15))
				cAcao			:= "Homologado"
				
			ElseIf M->LDP_ACAO == "3"

				LDP->LDP_STATUS	:= "5"
				LDP->LDP_DTHOMO	:= dDataBase
				LDP->LDP_MATRES	:= Trim(Substr(cUsuario,7,15))
				cAcao			:= "Descartado"
				
			EndIf
			
			MsUnlock()
			IncProc("Cabecalho")

		EndIf
		
		If Type("aMemos") == "A"
			For i := 1 to Len(aMemos)
				cVar := aMemos[i,2]
				cVar2:= Substr(aMemos[i,1],1,3)+"->"+aMemos[i,1]
				MSMM(&cVar2,TamSx3(aMemos[i,2])[1],,&cVar,1,,,"LDP",aMemos[i,1])
				IncProc("Campos Memo")
			Next i
		EndIf

		cHistor	:= MSMM(LDP->LDP_CODHIS)+Chr(10)+Chr(13)
		cHistor	+= Trim(aDadosUser[1])+"-"+Trim(aDadosUser[2])+"-"+DtoC(dDataBase)+"-"+Time()+Chr(10)+Chr(13)
		cHistor	+= cAcao+Chr(10)+Chr(13)+M->LDP_HISTOR
		MSMM(LDP->LDP_CODHIS,TamSx3("LDP_HISTOR")[1],,cHistor,1,,,"LDP","LDP_CODHIS")
		IncProc("Campos Memo")

		If Len(aColsResp) > 0
			DbSelectArea("LDX")
			For nI := 1 To Len(aColsResp)
			If DbSeek(xFilial("LDX")+M->LDP_CODIGO+aColsResp[ni,1])
				If RecLock("LDX",.F.)
					If (aColsResp[nI][Len(aColsResp[nI])])
						DbDelete()
					Else
						LDX->LDX_CODIGO := LDP->LDP_CODIGO
						AEval(aHeadResp,{|x,y| &(x[2]) := aColsResp[nI][y] })
					EndIf
					LDX->LDX_FILIAL := xFilial("LDQ")
					MsUnlock()
				EndIf
			Else
				If !(aColsResp[nI][Len(aColsResp[nI])])
					If RecLock("LDX",.T.)
						LDX->LDX_CODIGO := LDP->LDP_CODIGO
						AEval(aHeadResp,{|x,y| &(x[2]) := aColsResp[nI][y] })
					EndIf
					LDX->LDX_FILIAL := xFilial("LDQ")
					MsUnlock()
				EndIf
			EndIf
			IncProc("Respostas")
			Next nI
		EndIf

		If Len(aProp) > 0
			DbSelectArea("LDR")
			aProp	:= RefazaProp(aProp)
			For na1	:= 1 To Len(aProp[1])
				For na2	:=	1 To Len(aProp[2])
					For na3	:=	1 To Len(aProp[3])
						For na4	:=	1 To Len(aProp[4])
							If aProp[1,na1,1] == 1 .And. aProp[2,na2,1] == 1 .And. aProp[3,na3,1] == 1 .And. aProp[4,na4,1] == 1
								LDR->(DbSetOrder(2))
								If !LDR->(DbSeek(xFilial("LDR")+M->LDP_CODIGO+aProp[1,na1,2]+aProp[2,na2,2]+aProp[4,na4,2]+aProp[3,na3,2]))
									Do While !RecLock("LDR",.T.)
									EndDo
								Else
									Do While !RecLock("LDR",.F.)
									EndDo
								EndIf
								LDR->LDR_FILIAL	:= xFilial("LDR")
								LDR->LDR_CODIGO	:= M->LDP_CODIGO
								LDR->LDR_CLASSE	:= M->LDP_CLASSE
								LDR->LDR_VERSAO	:= aProp[1,na1,2]
								LDR->LDR_MODULO	:= aProp[2,na2,2]
								LDR->LDR_PAIS	:= aProp[3,na3,2]
								LDR->LDR_SEGMEN	:= aProp[4,na4,2]
								MsUnLock()
							Else
								LDR->(DbSetOrder(2))
								If LDR->(DbSeek(xFilial("LDR")+M->LDP_CODIGO+aProp[1,na1,2]+aProp[2,na2,2]+aProp[4,na4,2]+aProp[3,na3,2]))
									Do While !RecLock("LDR",.F.)
									EndDo
									DbDelete()
									MsUnLock()
								EndIf
							EndIf
							IncProc("Propiedades")
						Next
					Next
				Next
			Next
		EndIf

	Case _nFuncao == 34
	
		MsgRun("Renomeando arquivo compactado...","Aguarde",{|| U_TiwAlt("TW"+M->LDP_CODIGO,.T.) })
			
		For _nn := 1 To Len(aColsTela)
			If !aColsTela[_nn,Len(aHeadTela)+1]
				aAdd(aArquivos,aColsTela[_nn,_nPosCont])
				aColsTela[_nn,_nPosCont] := Substr(aColsTela[_nn,_nPosCont],RAT("\",aColsTela[_nn,_nPosCont])+1)
			EndIf
		Next
		
		MsgRun("Gerando arquivo Compactado...","Aguarde",{|| _lComp:=U_TiwZip(aArquivos,M->LDP_CODIGO,) })
		
		If !_lComp
			
			MsgAlert("Houve um erro na criacao do arquivo Compactado")
			MsgRun("Renomeando arquivo compactado...","Aguarde",{|| U_TiwAlt("TW"+M->LDP_CODIGO,.F.) })
			
		Else
			
			MsgRun("Excluindo arquivo compactado...","Aguarde",{|| U_TiwExc("TW"+M->LDP_CODIGO+".TMP") })
			
			DbSelectArea("LDP")
			If RecLock("LDP",.F.)
				AEval(aCampos,{|x,y| &(x[1]) := x[2] })
				LDP->LDP_STATUS	:= "3"
				LDP->LDP_TERMIN	:= dDataBase
				MsUnlock()
				IncProc("Cabecalho")
			EndIf
			
			If Type("aMemos") == "A"
				For i := 1 to Len(aMemos)
					cVar := aMemos[i,2]
					cVar2:= Substr(aMemos[i,1],1,3)+"->"+aMemos[i,1]
					MSMM(&cVar2,TamSx3(aMemos[i,2])[1],,&cVar,1,,,"ldp",aMemos[i,1])
					IncProc("Campos Memo")
				Next i
			EndIf
			
			cHistor	:= MSMM(LDP->LDP_CODHIS)+Chr(10)+Chr(13)
			cHistor	+= Trim(aDadosUser[1])+"-"+Trim(aDadosUser[2])+"-"+DtoC(dDataBase)+"-"+Time()+Chr(10)+Chr(13)
			cHistor	+= "Finalizada a analise"+Chr(13)+Chr(10)+M->LDP_HISTOR
			MSMM(LDP->LDP_CODHIS,TamSx3("LDP_HISTOR")[1],,cHistor,1,,,"LDP","LDP_CODHIS")
			IncProc("Campos Memo")
	
			DbSelectArea("LDQ")
			For nI := 1 To Len(aColsTela)
				If DbSeek(xFilial("LDQ")+M->LDP_CODIGO+aColsTela[ni,1]) //nI <= Len(aRecnos)
					//MsGoto(aRecnos[nI])
					If RecLock("LDQ",.F.)
						If (aColsTela[nI][Len(aColsTela[nI])])
							DbDelete()
						Else
							LDQ->LDQ_CODIGO := LDP->LDP_CODIGO
							AEval(aHeadTela,{|x,y| &(x[2]) := aColsTela[nI][y] })
						EndIf
						LDQ->LDQ_FILIAL := xFilial("LDQ")
						MsUnlock()
					EndIf
				Else
					If !(aColsTela[nI][Len(aColsTela[nI])])
						If RecLock("LDQ",.T.)
							LDQ->LDQ_CODIGO := LDP->LDP_CODIGO
							AEval(aHeadTela,{|x,y| &(x[2]) := aColsTela[nI][y] })
						EndIf
						LDQ->LDQ_FILIAL := xFilial("LDQ")
						MsUnlock()
					EndIf
				EndIf
				IncProc("Itens")
			Next nI
			
			If Len(aColsResp) > 0
				DbSelectArea("LDX")
				For nI := 1 To Len(aColsResp)
					If DbSeek(xFilial("LDX")+M->LDP_CODIGO+aColsResp[ni,1])
						If RecLock("LDX",.F.)
							If (aColsResp[nI][Len(aColsResp[nI])])
								DbDelete()
							Else
								LDX->LDX_CODIGO := LDP->LDP_CODIGO
								AEval(aHeadResp,{|x,y| &(x[2]) := aColsResp[nI][y] })
							EndIf
							LDX->LDX_FILIAL := xFilial("LDQ")
							MsUnlock()
						EndIf
					Else
						If !(aColsResp[nI][Len(aColsResp[nI])])
							If RecLock("LDX",.T.)
								LDX->LDX_CODIGO := LDP->LDP_CODIGO
								AEval(aHeadResp,{|x,y| &(x[2]) := aColsResp[nI][y] })
							EndIf
							LDX->LDX_FILIAL := xFilial("LDQ")
							MsUnlock()
						EndIf
					EndIf
					IncProc("Respostas")
				Next nI
			EndIf
			
			If Len(aProp) > 0
				DbSelectArea("LDR")
				aProp	:= RefazaProp(aProp)
				For na1	:= 1 To Len(aProp[1])
					For na2	:=	1 To Len(aProp[2])
						For na3	:=	1 To Len(aProp[3])
							For na4	:=	1 To Len(aProp[4])
								If aProp[1,na1,1] == 1 .And. aProp[2,na2,1] == 1 .And. aProp[3,na3,1] == 1 .And. aProp[4,na4,1] == 1
									LDR->(DbSetOrder(2))
									If !LDR->(DbSeek(xFilial("LDR")+M->LDP_CODIGO+aProp[1,na1,2]+aProp[2,na2,2]+aProp[4,na4,2]+aProp[3,na3,2]))
										Do While !RecLock("LDR",.T.)
										EndDo
									Else
										Do While !RecLock("LDR",.F.)
										EndDo
									EndIf
									LDR->LDR_FILIAL	:= xFilial("LDR")
									LDR->LDR_CODIGO	:= M->LDP_CODIGO
									LDR->LDR_CLASSE	:= M->LDP_CLASSE
									LDR->LDR_VERSAO	:= aProp[1,na1,2]
									LDR->LDR_MODULO	:= aProp[2,na2,2]
									LDR->LDR_PAIS	:= aProp[3,na3,2]
									LDR->LDR_SEGMEN	:= aProp[4,na4,2]
									MsUnLock()
								Else
									LDR->(DbSetOrder(2))
									If LDR->(DbSeek(xFilial("LDR")+M->LDP_CODIGO+aProp[1,na1,2]+aProp[2,na2,2]+aProp[4,na4,2]+aProp[3,na3,2]))
										Do While !RecLock("LDR",.F.)
										EndDo
										DbDelete()
										MsUnLock()
									EndIf
								EndIf
								IncProc("Propiedades")
							Next
						Next
					Next
				Next
			EndIf
		EndIf
		
	Otherwise
		Return .F.
		
EndCase

End Transaction

TiwMail(aDadosUser,.F.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          ºAutor  ³ Carlos A. Gomes Jr.º Data ³  10/23/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta aHeader do LDQ                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MntaHeadLDQ(aHeadLDQ)

Local xAreaSX3 := SX3->(GetArea())

SX3->(DbSetOrder(1))
SX3->(DbSeek("LDQ"))
Do While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == "LDQ"
	
	If !x3uso(SX3->X3_USADO)
		SX3->(DbSkip())
		Loop
	EndIf
	
	Aadd(aHeadLDQ,{Trim(SX3->X3_TITULO),SX3->X3_CAMPO,SX3->X3_PICTURE,			;
	SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,	;
	SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO,SX3->X3_WHEN,		;
	SX3->X3_VISUAL,SX3->X3_VLDUSER,SX3->X3_PICTVAR,SX3->X3_OBRIGAT				})
	
	SX3->(DbSkip())
	
EndDo

Return aHeadLDQ


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReFazaPropºAutor  ³Carlos A. Gomes Jr. º Data ³  11/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Esta função refaz o vetor aProp quando todos o registros   º±±
±±º          ³ estao selecionados, de-selecionando todos e adicionando um º±±
±±º          ³ um registro em branco.									  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReFazaProp(aProp)

Local	lAll01	:= .T.
Local	lAll02	:= .T.
Local	lAll03	:= .T.
Local	lAll04	:= .T.
Local	nUltimo	:= 0

aEval( aProp[1] , { |x,y| lAll01 := Iif(aProp[1,y,1]==-1,.F.,lAll01) } )
aEval( aProp[2] , { |x,y| lAll02 := Iif(aProp[2,y,1]==-1,.F.,lAll02) } )
aEval( aProp[3] , { |x,y| lAll03 := Iif(aProp[3,y,1]==-1,.F.,lAll03) } )
aEval( aProp[4] , { |x,y| lAll04 := Iif(aProp[4,y,1]==-1,.F.,lAll04) } )

nUltimo	:=	Len(aProp[1])
If lAll01
	aEval( aProp[1] , { |x,y| aProp[1,y,1] := -1 } )
	aAdd( aProp[1], aClone(aProp[1,nUltimo]) )
	aProp[1,nUltimo+1,1] := 1
	aProp[1,nUltimo+1,2] := "*"
Else
	aAdd( aProp[1], aClone(aProp[1,nUltimo]) )
	aProp[1,nUltimo+1,1] := -1
	aProp[1,nUltimo+1,2] := "*"
EndIf

nUltimo	:=	Len(aProp[2])
If lAll02
	aEval( aProp[2] , { |x,y| aProp[2,y,1] := -1 } )
	aAdd( aProp[2], aClone(aProp[2,nUltimo]) )
	aProp[2,nUltimo+1,1] := 1
	aProp[2,nUltimo+1,2] := "**"
Else
	aAdd( aProp[2], aClone(aProp[2,nUltimo]) )
	aProp[2,nUltimo+1,1] := -1
	aProp[2,nUltimo+1,2] := "**"
EndIf

nUltimo	:=	Len(aProp[3])
If lAll03
	aEval( aProp[3] , { |x,y| aProp[3,y,1] := -1 } )
	aAdd( aProp[3], aClone(aProp[3,nUltimo]) )
	aProp[3,nUltimo+1,1] := 1
	aProp[3,nUltimo+1,2] := "******"
Else
	aAdd( aProp[3], aClone(aProp[3,nUltimo]) )
	aProp[3,nUltimo+1,1] := -1
	aProp[3,nUltimo+1,2] := "******"
EndIf

nUltimo	:=	Len(aProp[4])
If lAll04
	aEval( aProp[4] , { |x,y| aProp[4,y,1] := -1 } )
	aAdd( aProp[4], aClone(aProp[4,nUltimo]) )
	aProp[4,nUltimo+1,1] := 1
	aProp[4,nUltimo+1,2] := "**"
Else
	aAdd( aProp[4], aClone(aProp[4,nUltimo]) )
	aProp[4,nUltimo+1,1] := -1
	aProp[4,nUltimo+1,2] := "**"
EndIf

Return aProp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BuscaArq()ºAutor³Carlos A.Gomes Jr. ºData ³ 11/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta browse de arquivos. F3 do Campo LDQ_CONTEUD - BRWº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function BuscArq(_cConteud)

Local	_cTipArq	:=	""
Local   _cTitJan	:= "Onde está o arquivo"
Local	cExtend		:= ""
Local	nn			:= 0
Local	cExtens		:= Trim(LDM->LDM_EXTENS)
Local	_Arquivo

_cConteud := Trim(_cConteud)

If Type(_cConteud) == "U"
	If Empty(_cConteud) .Or. !(":\"$_cConteud)
		_cConteud := "C:\"
	EndIf
Else
	_cConteud := "C:\"
EndIf

/*/
cExtens	:= "*."+cExtens
Do While .T.
	If "|" $ cExtens
		nn := AT("|",cExtens)
		cExtens	:= Substr(cExtens,1,nn-1)+",*."+Substr(cExtens,nn+1)
	Else
		Exit
	EndIf
EndDo
/*/

_cTipArq :=	"Todos Arquivos |*.*|" //LDM->LDM_DESCRI+" |"+cExtens+"|"	+;
_Arquivo := cGetFile(_cTipArq,_cTitJan,0,_cConteud,.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD)

Return _Arquivo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BotoK     ºAutor  ³Microsiga           º Data ³  11/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao do Botao Ok                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function BotOk(nOpc,nReg,aLDP,aLDQ1,aLDQ2)

Local	_lTemUm		:= .F.
Local	_lTodOk		:= .F.
Local	_nn			:= 0
Local	cCampo		:= ""
Local	_nPosUsado	:= aScan( aLDQ1,{ |x| UPPER(AllTrim(x[2])) == "LDQ_CONTEU"})

If !Obrigatorio(oGetEn:aGets,oGetEn:aTela)
	Return .F.
ENdIf

For	_nn	:= 1 To Len(aLDQ2)
	aEval( aLDQ1 , { |x,y| cCampo += Iif(SubStr(BIN2STR(aLDQ1[y,17]),1,1) == "x"	,Iif(Empty(aLDQ2[_nn,y]).And.!aLDQ2[_nn,Len(aLDQ1)+1],aLDQ1[y,1]+" ",""	)	,""	)	}	)
	If !Empty(cCampo)
		Aviso("Atenção!","Campos "+cCampo+"obrigatorio(s) não preenchido",{"Ok"})
		Return .F.
	EndIf
Next

aEval( aLDQ2 , { |x,y| _lTemUm := Iif(aLDQ2[y,Len(aLDQ1)+1],_lTemUm,.T.) } )

If !_lTemUm
	MsgAlert("É necessário no mínimo um item para gravar o conteúdo")
	Return .F.
EndIf

If LDT->(DbSeek(xFilial("LDT")+M->LDP_CLASSE)) .And. LDT->LDT_PERGUN == "1"
	lOkResp2 := .T.
Else
	lOkResp2 := .F.
EndIf

If _nFuncao == 34
	For _nn := 1 To Len(aLDQ2)
		If !aLDQ2[_nn,Len(aLDQ1)+1]
			If !(":\"$(aLDQ2[_nn,_nPosUsado]))
				MsgAlert("Atualize os arquivos anexos.")
				Return .F.
			EndIf
		EndIf
	Next
EndIf
	
If !lOkProp .And. _nFuncao == 13
	If MsgYesNo("Voce não preencheu as propriedades. Deseja preenche-las agora?")
		U_TIWBtProp(nOpc)
	EndIf
ElseIf !lOkResp .And. lOkResp2 .And. _nFuncao == 13
	If MsgYesNo("Voce não preencheu as Respostas. Deseja preenche-las agora?")
		U_TIWBtPerg(nOpc)
	EndIf
Else
	Processa({|| U_TIWGrava(nOpc,nReg,aLDP,aLDQ1,aLDQ2)},"Gravando")
	oDlg:End()
	Return .T.
EndIf

Return .F.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LegFun    ºAutor  ³Carlos A. Gomes Jr. º Data ³  11/29/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Legenda de Status de aceleradores.                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function LegFun
BrwLegenda("Aceleradores", "Status",{	{"BR_AZUL"		,"	Incluido"}		,;
								   		{"BR_LARANJA"	,"	Em Análise"}	,;
										{"BR_AMARELO"	,"	Analisado"}		,;
										{"ENABLE"		,"	Homologado"}	,;
										{"DISABLE"		,"	Descartado"}	} )
Return(.T.)


User Function IoDMen(nOpc)

Local	oDMen,oGera,oSBtn2
Local	cGera := ""

If aRotina[nOpc,4] == 3
	cGera := "Novo Acelerador"
ElseIf Empty(LDP->LDP_CODHIS)
	cGera := "Historico não existe"
Else
	cGera := MSMM(LDP->LDP_CODHIS)
EndIf

oDMen := MSDIALOG():Create()
oDMen:cName := "oDMen"
oDMen:cCaption := "Histórico do Acelerador"
oDMen:nLeft := 200
oDMen:nTop := 100
oDMen:nWidth := 485
oDMen:nHeight := 300
oDMen:lShowHint := .F.
oDMen:lCentered := .F.

oGera := TMultiGet():New( 003, 003, { | u | If( PCount() == 0, cGera, cGera := u ) },;
     oDMen, 200, 200, , .T.,;
     , , , .T.,;
     , , , ,;
     , .T., ,;
     , ,;
     , )
oGera:nHeight   := oDMen:nHeight - 60
oGera:nWidth    := oDMen:nWidth  - 20
oGera:lReadOnly := .T.
oGera:lWordWrap := .T.

oSBtn2 := SBUTTON():Create(oDMen)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := "oSBtn2"
oSBtn2:nLeft := 412
oSBtn2:nTop := 250
oSBtn2:nWidth := 55
oSBtn2:nHeight := 25
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 1
oSBtn2:bAction := {|| oDMen:End() }

oDMen:Activate()

Return
