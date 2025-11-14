#include "protheus.ch"  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ WMSPGOn01 ³ Autor ³ Flavio Luiz Vicco    ³ Data ³ 30/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta array para Painel de Gestao On-line Tipo 5:          ³±±
±±³          ³ Servicos com Execucao Pendente                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³WMSPGOn01()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array = {bClick,aCabec,aValores}                           ³±±
±±³          ³ bClick     = Bloco de codigo executado no click do browse  ³±±
±±³          ³ aCabec     = Tipo do grafico                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAWMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function WMSPGOn01()
Local aAreaSX3	:= SX3->(GetArea())
Local cAliasQry	:= "DCF"
Local aCampos	:= {"DCF_SERVIC","DCF_DESSER","DCF_DOCTO","DCF_SERIE","DCF_CARGA","DCF_DATA","DCF_CODPRO","DCF_QUANT","DCF_LOCAL","DCF_ENDER","DCF_LOTECT","DCF_NUMLOT","DCF_CLIFOR","DCF_LOJA"}
Local aCabec	:= {}
Local aPicDCF	:= {}
Local aServic	:= {}
Local aRet		:= {}
Local cPerg		:= "WMSP01"
Local cCampos	:= ""
Local cQuery	:= ""
Local lQuery	:= .F.
Local nCont1	:= 0

//- Variaveis utilizadas como parametros p/filtrar as ordens de servico
//- mv_par01   // Tipo do Servico ? (Range)
//- mv_par02   // Documento       ? (Range)
//- mv_par03   // Data de         ?
//- mv_par04   // Data ate        ?
//- mv_par05   // Produto         ? (Range)
//- mv_par06   // Cliente/Forn    ? (Range)
//- mv_par07   // Loja            ? (Range)
//- mv_par08   // Carga           ? (Range)
//- mv_par09   // Tipo de Servico ? 1-Entradas
//-                                 2-Saidas
//-                                 3-Cargas
//-                                 4-Ordem de Servico
//-                                 5-Todos
Pergunte(cPerg,.F.)
//- Converte os parametros do tipo range, para um range cheio,
//- caso o conteudo do parametro esteja vazio
FullRange(cPerg)
//- Array contendo Cabecalho
SX3->(dbSetOrder(2))
For nCont1 := 1 To Len(aCampos)
	SX3->(dbSeek(aCampos[nCont1]))
	aAdd(aCabec, SX3->(X3Titulo()))
	aAdd(aPicDCF,SX3->X3_PICTURE)
Next nCont1
RestArea(aAreaSX3)
#IFDEF TOP
	lQuery := .T.
	cAliasQry := GetNextAlias()	
	//- Transforma parametros Range em expressao SQL
	MakeSqlExpr(cPerg)
	mv_par01 := '%'+mv_par01+'%' //-> Servico
	mv_par02 := '%'+mv_par02+'%' //-> Documento
	mv_par05 := '%'+mv_par05+'%' //-> Produto
	mv_par06 := '%'+mv_par06+'%' //-> Cliente/Forn
	mv_par07 := '%'+mv_par07+'%' //-> Loja
	mv_par08 := '%'+mv_par08+'%' //-> Carga
	If	mv_par09 == 1    //-- Entradas
		cQuery := "AND DCF_ORIGEM IN ('SD1','SD2','SDA','SCM')"
	ElseIf mv_par09 == 2 //-- Saidas
		cQuery := "AND DCF_ORIGEM IN ('SC9','SCN')"
	ElseIf mv_par09 == 3 //-- Cargas Unitizadas
		cQuery := "AND DCF_ORIGEM = 'DBN'"
	ElseIf mv_par09 == 4 //-- Internos
		cQuery := "AND DCF_ORIGEM IN ('DCF','SD3')"
	EndIf
	cQuery := "%"+cQuery+"%"
	BeginSql Alias cAliasQry
	//-->
	SELECT	DCF_FILIAL,DCF_SERVIC,DCF_DOCTO,DCF_SERIE,DCF_CARGA,DCF_DATA,DCF_CODPRO,
			DCF_QUANT,DCF_LOCAL,DCF_ENDER,DCF_LOTECT,DCF_NUMLOT,DCF_CLIFOR,DCF_LOJA,DCF_ORIGEM
	FROM	%Table:DCF% DCF
	WHERE	DCF_FILIAL = %xFilial:DCF%
	AND		DCF_STSERV IN (' ','1')
	AND		DCF_DATA   >= %Exp:DtoS(mv_par03)%
	AND		DCF_DATA   <= %Exp:DtoS(mv_par04)%
	AND		%Exp:mv_par01%
	AND		%Exp:mv_par02%
	AND		%Exp:mv_par05%
	AND		%Exp:mv_par06%
	AND		%Exp:mv_par07%
	AND		%Exp:mv_par08%
	AND   	DCF.%NotDel%
			%Exp:cQuery%
	//-->
	EndSql

#ELSE
	//- Transforma parametros Range em expressao ADVPL
	MakeAdvplExpr(cPerg)
	cQuery := 'DCF_FILIAL == "'+xFilial('DCF')+'".And.'
	cQuery += 'DCF_STSERV $ (" ","1").And.'
	cQuery += mv_par01+'.And.'
	cQuery += mv_par02+'.And.'
	cQuery += 'Dtos(DCF_DATA)>="'+DtoS(mv_par03)+'".And.'
	cQuery += 'Dtos(DCF_DATA)<="'+DtoS(mv_par04)+'".And.'
	cQuery += mv_par05+'.And.'
	cQuery += mv_par06+'.And.'
	cQuery += mv_par07+'.And.'
	cQuery += mv_par08
	If	mv_par09 == 1    //-- Entradas
		cQuery += ".And. DCF_ORIGEM $ 'SD1úSD2úSDAúSCM'"
	ElseIf mv_par09 == 2 //-- Saidas
		cQuery += ".And. DCF_ORIGEM $ 'SC9úSCN'"
	ElseIf mv_par09 == 3 //-- Cargas Unitizadas
		cQuery += ".And. DCF_ORIGEM == 'DBN'"
	ElseIf mv_par09 == 4 //-- Internos
		cQuery += ".And. DCF_ORIGEM $ 'DCFúSD3'"
	EndIf
	dbSelectArea(cAliasQry)
	(cAliasQry)->(dbSetOrder(2))
	(cAliasQry)->(dbGoTop())
#ENDIF

Do While (cAliasQry)->(!Eof())
	If	lQuery .Or. (cAliasQry)->(&cQuery)
		aAdd(aServic,Array(Len(aCampos)))
		For nCont1 := 1 To Len(aCampos)
			If	aCampos[nCont1] == "DCF_DESSER"
				aServic[Len(aServic),nCont1] := Tabela("L4",(cAliasQry)->DCF_SERVIC,.F.)
			Else
				aServic[Len(aServic),nCont1] := Transf((cAliasQry)->&(aCampos[nCont1]),aPicDCF[nCont1])
			EndIf
		Next nCont1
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

//- Array Vazio (sem dados)
If Len(aServic)=0
	aAdd(aServic, Array(Len(aCampos)))
EndIf
//- Preenche array do Painel de Gestao
aRet := { /*bClick*/, aCabec, aServic }
Return aRet
