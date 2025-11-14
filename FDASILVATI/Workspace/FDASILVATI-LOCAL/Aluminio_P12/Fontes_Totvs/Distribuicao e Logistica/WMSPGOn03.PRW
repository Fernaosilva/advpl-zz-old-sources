#INCLUDE "wmspgon03.ch"  
#INCLUDE "protheus.ch"

Static aCabec  := {}
Static aRecHum := {}
Static aRecHOc := {}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ WMSPGOn03 ³ Autor ³ Flavio Luiz Vicco    ³ Data ³ 30/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta array para Painel de Gestao On-line Tipo 1:          ³±±
±±³          ³ Recursos Humanos                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³WMSPGOn03()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array = {{cText1,cValor,nColorValor,bClick},...}           ³±±
±±³          ³ cTexto1     = Texto da Coluna                              ³±±
±±³          ³ cValor      = Valor a ser exibido (string)                 ³±±
±±³          ³ nColorValor = Cor do valor no formato RGB (opcional)       ³±±
±±³          ³ bClick      = Funcao executada no click do valor (opcional)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAWMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function WMSPGOn03()
Local aAreaSX3	:= SX3->(GetArea())
Local cAliasQry	:= "DCD"
Local aCampos	:= {"DCD_CODFUN","DCD_NOMFUN"}
Local aPicDCD	:= {}
Local aRet		:= {}
Local aPutVar   := {}
Local cPerg		:= "WMSP03"
Local cSeekDCI	:= ""
Local cCampos	:= ""
Local cQuery	:= ".T."
Local lQuery	:= .F.
Local lContinua	:= .T.
Local nCont1	:= 0
//- Variaveis utilizadas como parametros p/filtrar as ordens de servico
//- mv_par01   // Funcao ? (Range)
Pergunte(cPerg,.F.)
//- Converte os parametros do tipo range, para um range cheio,
//- caso o conteudo do parametro esteja vazio
FullRange(cPerg)
//- Array contendo Cabecalho
SX3->(dbSetOrder(2))
For nCont1 := 1 To Len(aCampos)
	SX3->(dbSeek(aCampos[nCont1]))
	aAdd(aCabec, SX3->(X3Titulo()))
	aAdd(aPicDCD,SX3->X3_PICTURE)
Next nCont1
RestArea(aAreaSX3)

lQuery := .T.
cAliasQry := GetNextAlias()	
//- Transforma parametros Range em expressao SQL
MakeSqlExpr(cPerg)
mv_par01 := '%'+mv_par01+'%' //-> Funcao
BeginSql Alias cAliasQry
//->
SELECT	DCD_FILIAL, DCD_CODFUN, DCD_NOMFUN, DCD_STATUS
FROM	%Table:DCD% DCD
WHERE	DCD_FILIAL = %xFilial:DCD%
AND		DCD_STATUS = '1'
AND		DCD.%NotDel%
AND		(SELECT COUNT(*) FROM %Table:DCI% DCI WHERE DCI.%NotDel%
AND		DCI_CODFUN=DCD_CODFUN
AND		%Exp:mv_par01%) > 0
//->
EndSql

Do While (cAliasQry)->(!Eof())
	If	lQuery .Or. (cAliasQry)->(&cQuery)
		lContinua := .T.
		//-- Pesquisa Funcoes cadastradas para este Recurso Humano
		If	!lQuery
			dbSelectArea("DCI")
			DCI->(dbSetOrder(1))
			If	DCI->(MSSeek(cSeekDCI:=xFilial("DCI")+(cAliasQry)->DCD_CODFUN,.F.))
				While DCI->(!EOF() .And. DCI_FILIAL+DCI_CODFUN==cSeekDCI)
                    If	(lContinua :=DCI->(&mv_par01))
						Exit
					EndIf
					DCI->(dbSkip())
				EndDo
			EndIf
		EndIf
		If	lContinua
			aAdd(aRecHum,Array(Len(aCampos)))
			For nCont1 := 1 To Len(aCampos)
				aRecHum[Len(aRecHum),nCont1] := Transf((cAliasQry)->&(aCampos[nCont1]),aPicDCD[nCont1])
			Next nCont1
			//- Pesquisa Recursos humanos em atividade RF
			If SuperGetMv("MV_WMSNEW",.F.,.F.)
				dbSelectArea("D12")
				D12->(dbSetOrder(1))
				While D12->(!EOF() .And. D12_FILIAL==xFilial("D12"))
					If	D12->(D12_RECHUM+D12_STATUS)==(cAliasQry)->DCD_CODFUN+"3"
						aAdd(aRecHOc,Array(Len(aCampos)))
						For nCont1 := 1 To Len(aCampos)
							aRecHOc[Len(aRecHOc),nCont1] := Transf((cAliasQry)->&(aCampos[nCont1]),aPicDCD[nCont1])
						Next nCont1
						Exit
					EndIf
					D12->(dbSkip())
				EndDo
			Else
				dbSelectArea("SDB")
				SDB->(dbSetOrder(1))
				While SDB->(!EOF() .And. DB_FILIAL==xFilial("SDB"))
					If	SDB->(DB_RECHUM+DB_ATUEST+DB_ESTORNO+DB_STATUS)==(cAliasQry)->DCD_CODFUN+"N 3"
						aAdd(aRecHOc,Array(Len(aCampos)))
						For nCont1 := 1 To Len(aCampos)
							aRecHOc[Len(aRecHOc),nCont1] := Transf((cAliasQry)->&(aCampos[nCont1]),aPicDCD[nCont1])
						Next nCont1
						Exit
					EndIf
					SDB->(dbSkip())
				EndDo
			EndIf
		EndIf
	EndIf
	(cAliasQry)->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga os arquivos de trabalho, cancela os filtros e restabelece as ordens originais.|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQuery
	dbSelectArea(cAliasQry)
	dbCloseArea()
EndIf

//-- Salva as variaveis no server de paineis
aPutVar := { aCabec,aRecHum, aRecHOc }
PutServerVar("WMSPGON03",aPutVar)

//- Preenche array do Painel de Gestao
aAdd(aRet,{STR0001,Transf(Len(aRecHum),"@E 999,999,999"),CLR_BLUE,"{||WMSPView03(1)}" }) //"Ativos"
aAdd(aRet,{STR0002,Transf(Len(aRecHOc),"@E 999,999,999"),CLR_RED, "{||WMSPView03(2)}" }) //"Ocupados"
Return aRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PanelView ³ Autor ³ Flavio Luiz Vicco     ³ Data ³ 12/02/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta os Recursos Humanos Ativos / Ocupados                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ComPanel01                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function WMSPView03(nTipo)
Local cTitle := STR0003+" " //"Recursos Humanos"
Local oDialog
Local oBrowse
Local aGetVar := {}

//-- Restaura as variaveis no server de paineis
aGetVar := GetServerVar("WMSPGON03")
If !Empty(aGetVar)
	aCabec  := aGetVar[1]
	aRecHum := aGetVar[2]
	aRecHOc := aGetVar[3]
EndIf

If nTipo == 1
	cTitle += STR0001
	aView := aRecHum
Else
	cTitle += STR0002
	aView := aRecHOc
EndIf

If Empty(aView) 
	aView := {{"",""}} 
EndIf

DEFINE MSDIALOG oDialog FROM 000,000 TO 245,392 TITLE cTitle OF oMainWnd PIXEL
oBrowse:= TWBrowse():New( 000,000,245,392,,aCabec,,oDialog,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
oBrowse:SetArray(aView)
oBrowse:bLine := {||aView[oBrowse:nAT]}
ACTIVATE MSDIALOG oDialog CENTERED
Return
