#include "WMSPGOn02.ch"  
#include "protheus.ch"
#include "msgraphi.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ WMSPGOn02 ³ Autor ³ Flavio Luiz Vicco    ³ Data ³ 30/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta array para Painel de Gestao On-line Tipo/Padrao 2.2: ³±±
±±³          ³ Enderecos Ocupados                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³WMSPGOn02()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array = {cTypeGraf,{cTitleG,bClickG,aEixoX,aEixoY},        ³±±
±±³          ³ {cTitleT,bClickT,aTabela}}                                 ³±±
±±³          ³ cTypeGraph = Tipo do grafico                               ³±±
±±³          ³ cTitleG    = Titulo do grafico                             ³±±
±±³          ³ bClickG    = Bloco de codigo executado no click do grafico ³±±
±±³          ³ aEixoX     = Atributos do eixo X                           ³±±
±±³          ³ aEixoY     = Atributos do eixo Y                           ³±±
±±³          ³ cTitleT    = Titulo da tabela                              ³±±
±±³          ³ bClickT    = Bloco de codigo executado no click da tabela  ³±±
±±³          ³ aTabela    = Array multidimensional contendo os array por  ³±±
±±³          ³ filtro, no formato{"filtro",aCabec,aValores}               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAWMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function WMSPGOn02()
Local aAreaSX3	:= SX3->(GetArea())
Local cAliasQry	:= "SBE"
Local aCampos	:= {"BE_LOCAL","BE_LOCALIZ","BE_ESTFIS","DC8_DESEST","BE_CODZON","DC4_DESZON"}
Local aCabec	:= {}
Local aPicSBE	:= {}
Local aEnder	:= {}
Local aEndOc	:= {}
Local aEndBl	:= {}
Local aEndBE	:= {}
Local aEndBS	:= {}
Local aEndBI	:= {}
Local aEndbk	:= {}
Local aRet		:= {}
Local cPerg		:= "WMSP02"
Local cCampos	:= ""
Local cQuery	:= ".T."
Local lQuery	:= .F.
Local nCont1	:= 0
Local aTable	:= {}
Local aTipoEnd	:= {}
Local aQtdEnd	:= {}
//- Variaveis utilizadas como parametros p/filtrar as ordens de servico
//- mv_par01  //  Armazem   ?     (Range)
//- mv_par02  //  Zona Armz ?     (Range)
//- mv_par03  //  Estrutura ?     (Range)
//- mv_par04  //  Endereco  ?     (Range)
Pergunte(cPerg,.F.)
//- Converte os parametros do tipo range, para um range cheio,
//- caso o conteudo do parametro esteja vazio
FullRange(cPerg)
//- Array contendo Cabecalho
SX3->(dbSetOrder(2))
For nCont1 := 1 To Len(aCampos)
	SX3->(dbSeek(aCampos[nCont1]))
	aAdd(aCabec, SX3->(X3Titulo()))
	aAdd(aPicSBE,SX3->X3_PICTURE)
Next nCont1
RestArea(aAreaSX3)

#IFDEF TOP
	lQuery := .T.
	cAliasQry := GetNextAlias()	
	//- Transforma parametros Range em expressao SQL
	MakeSqlExpr(cPerg)
	mv_par01 := '%'+mv_par01+'%' //-> Armazen
	mv_par02 := '%'+mv_par02+'%' //-> Zona Armz
	mv_par03 := '%'+mv_par03+'%' //-> Estrutura
	mv_par04 := '%'+mv_par04+'%' //-> Endereco
	BeginSql Alias cAliasQry
	//-->
	SELECT	BE_FILIAL, BE_LOCAL, BE_LOCALIZ, BE_ESTFIS, DC8_DESEST, BE_CODZON,  DC4_DESZON, BE_STATUS, SBE.R_E_C_N_O_ SBERecNo
	FROM	%table:SBE% SBE
	LEFT JOIN %table:DC4%  DC4 ON DC4_FILIAL = %xFilial:DC4% AND DC4_CODZON = BE_CODZON AND DC4.%NotDel%
	LEFT JOIN %table:DC8%  DC8 ON DC8_FILIAL = %xFilial:DC8% AND DC8_CODEST = BE_ESTFIS AND DC8.%NotDel%
	WHERE	BE_FILIAL = %xFilial:SBE%
	AND		%Exp:mv_par01%
	AND		%Exp:mv_par02%
	AND		%Exp:mv_par03%
	AND		%Exp:mv_par04%
	AND		SBE.%NotDel%
	ORDER BY BE_FILIAL, BE_LOCAL, BE_CODZON, BE_ESTFIS, BE_LOCALIZ
	//-->
	EndSql

#ELSE
	//- Transforma parametros Range em expressao ADVPL
	MakeAdvplExpr(cPerg)
	cQuery := " BE_FILIAL  == '"+xFilial("SBE")+"' .And. "
	cQuery += mv_par01+'.And.'
	cQuery += mv_par02+'.And.'
	cQuery += mv_par03+'.And.'
	cQuery += mv_par04
	dbSelectArea(cAliasQry)
	(cAliasQry)->(dbSetOrder(1))
	(cAliasQry)->(dbGoTop())
#ENDIF

Do While (cAliasQry)->(!Eof())
	If	lQuery .Or. (cAliasQry)->(&cQuery)
		aEndbk := Array(Len(aCampos))
		For nCont1 := 1 To Len(aCampos)
			If	!lQuery .And. aCampos[nCont1] $ "DC8_DESEST"
				aEndBk[nCont1] := Posicione('DC8',1,xFilial('DC8')+(cAliasQry)->BE_ESTFIS,'DC8_DESEST')
			ElseIf	!lQuery .And. aCampos[nCont1] $ "DC4_DESZON"
				aEndBk[nCont1] := Posicione('DC4',1,xFilial('DC4')+(cAliasQry)->BE_CODZON,'DC4_DESZON')
			Else
				aEndBk[nCont1] := Transf((cAliasQry)->&(aCampos[nCont1]),aPicSBE[nCont1])
			EndIf
		Next nCont1
		If		(cAliasQry)->BE_STATUS == "1"
			aAdd(aEnder,aEndBk)
		ElseIf	(cAliasQry)->BE_STATUS == "2"
			aAdd(aEndOc,aEndBk)
		ElseIf	(cAliasQry)->BE_STATUS == "3"
			aAdd(aEndBl,aEndBk)
		ElseIf	(cAliasQry)->BE_STATUS == "4"
			aAdd(aEndBE,aEndBk)
		ElseIf	(cAliasQry)->BE_STATUS == "5"
			aAdd(aEndBS,aEndBk)
		ElseIf	(cAliasQry)->BE_STATUS == "6"
			aAdd(aEndBI,aEndBk)
		EndIf
		(cAliasQry)->(dbSkip())
	EndIf
EndDo
If	!Empty(aEnder)
	aAdd(aTipoEnd,STR0001) //"Enderecos Desocupados"
	aAdd(aTable, {STR0001, aCabec, aEnder}) //"Enderecos Desocupados"
	aAdd(aQtdEnd,Len(aEnder))
EndIf
If	!Empty(aEndOc)
	aAdd(aTipoEnd,STR0002) //"Enderecos Ocupados"
	aAdd(aTable, {STR0002, aCabec, aEndOc}) //"Enderecos Ocupados"
	aAdd(aQtdEnd,Len(aEndOc))
EndIf
If	!Empty(aEndBl)
	aAdd(aTipoEnd,STR0003) //"Enderecos Bloqueados"
	aAdd(aTable, {STR0003, aCabec, aEndBl}) //"Enderecos Bloqueados"
	aAdd(aQtdEnd,Len(aEndBl))
EndIf

If	!Empty(aEndBE)
	aAdd(aTipoEnd,STR0007) //"Enderecos com bloqueio de entrada"
	aAdd(aTable, {STR0007, aCabec, aEndBl}) //"Enderecos com bloqueio de entrada"
	aAdd(aQtdEnd,Len(aEndBE))
EndIf
If	!Empty(aEndBS)
	aAdd(aTipoEnd,STR0008) //"Enderecos com bloqueio de saida"
	aAdd(aTable, {STR0008, aCabec, aEndBl}) //"Enderecos com bloqueio de saida"
	aAdd(aQtdEnd,Len(aEndBS))
EndIf
If	!Empty(aEndBI)
	aAdd(aTipoEnd,STR0009) //"Enderecos com bloqueio de inventario"
	aAdd(aTable, {STR0009, aCabec, aEndBl}) //"Enderecos com bloqueio de inventario"
	aAdd(aQtdEnd,Len(aEndBI))
EndIf

If	Empty(aEnder) .And. Empty(aEndOc) .And. Empty(aEndBl) .And. Empty(aEndBE) .And. Empty(aEndBS) .And. Empty(aEndBI)
	aAdd(aTipoEnd, STR0004) //"Nao foram encotrados Enderecos cadastrados."
	aAdd(aTable, {aTipoEnd[Len(aTipoEnd)], aCabec, {{" "," "," "," "," "," "}} })
	aAdd(aQtdEnd,1)
EndIf
//- Preenche array do Painel de Gestao
aRet :=	{ GRP_PIE,	{ STR0005,/*bClickG*/,aTipoEnd,aQtdEnd },; //"Ocupacao Armazem"
					{ STR0006,/*bClickT*/,aTable } } //"Enderecos"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga os arquivos de trabalho, cancela os filtros e restabelece as ordens originais.|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQuery
	dbSelectArea(cAliasQry)
	dbCloseArea()
EndIf

Return aRet