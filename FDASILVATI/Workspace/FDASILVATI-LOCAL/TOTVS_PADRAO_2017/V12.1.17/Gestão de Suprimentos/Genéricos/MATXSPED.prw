#Include "Protheus.ch"
#Include "TbIconn.ch"
#Define 0210 1
#Define K001 2
#Define K100 3
#Define K200 4
#Define K210 5
#Define K215 6
#Define K220 7
#Define K230 8
#Define K235 9
#Define K250 10
#Define K255 11
#Define K260 12
#Define K265 13
#Define K270 14
#Define K275 15
#Define K280 16
#Define K990 17
#Define 0200 18

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SPDBlocoK     ³ Autor ³ Materiais         ³ Data ³ 06/09/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Esta funcao tem o objetivo de recupaderar informacoes de    ³±±
±±³          ³ Estoque para geracao do Bloco K para o SPED                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Versao EFD³                    ***** 2.0.19 *****                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dDataDe    = Data Inicial para geracao das informacoes      ³±±
±±³          ³ dDataAte   = Data Final para geracao das informacoes        ³±±
±±³          ³ aAlias     = Alias dos arquivos de trabalho                 ³±±
±±³          ³ lEstruMov  = Gera registro 0210 por movimento               ³±±
±±³          ³ lSum       = Aglutina produtos com lancamentos no mesmo dia ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPDBlocoK(dDataDe,dDataAte,aAlias,aAliProc,lEstruMov,lSum)

Local nX
Local lContinua		:= .T.
Local aRegistr		:= {"0210","K001","K100","K200","K210","K215","K220","K230","K235","K250","K255","K260","K265","K270","K275","K280","K990","0200"}
Private cTipo00		:= If(SuperGetMv("MV_BLKTP00",.F.,"'ME'")== " ","'ME'", SuperGetMv("MV_BLKTP00",.F.,"'ME'")) // 00: Mercadoria Revenda
Private cTipo01		:= If(SuperGetMv("MV_BLKTP01",.F.,"'MP'")== " ","'MP'", SuperGetMv("MV_BLKTP01",.F.,"'MP'")) // 01: Materia-Prima
Private cTipo02		:= If(SuperGetMv("MV_BLKTP02",.F.,"'EM'")== " ","'EM'", SuperGetMv("MV_BLKTP02",.F.,"'EM'")) // 02: Embalagem
Private cTipo03		:= If(SuperGetMv("MV_BLKTP03",.F.,"'PP'")== " ","'PP'", SuperGetMv("MV_BLKTP03",.F.,"'PP'")) // 03: Produto em Processo
Private cTipo04		:= If(SuperGetMv("MV_BLKTP04",.F.,"'PA'")== " ","'PA'", SuperGetMv("MV_BLKTP04",.F.,"'PA'")) // 04: Produto Acabado
Private cTipo05		:= If(SuperGetMv("MV_BLKTP05",.F.,"'SP'")== " ","'SP'", SuperGetMv("MV_BLKTP05",.F.,"'SP'")) // 05: SubProduto
Private cTipo06		:= If(SuperGetMv("MV_BLKTP06",.F.,"'PI'")== " ","'PI'", SuperGetMv("MV_BLKTP06",.F.,"'PI'")) // 06: Produto Intermediario
Private cTipo10		:= If(SuperGetMv("MV_BLKTP10",.F.,"'OI'")== " ","'OI'", SuperGetMv("MV_BLKTP10",.F.,"'OI'")) // 10: Outros Insumos
Private lEstMov		:= If(lEstruMov == Nil,.F., lEstruMov)
Private lNegEst		:= SuperGetMv("MV_NEGESTR",.F.,.F.)
Private nRegsto		:= 0	// Quantidade de Registros Gerados
Private aIndTRB		:= {}	// Indices das tabelas temporarias
Private lCpoBZTP	:= SBZ->(ColumnPos("BZ_TIPO")) > 0

Default lSum			:= .T.

If Valtype(aAlias) == "A" .And. Len(aAlias) == Len(aRegistr)
	Conout("### Bloco K - Inicio do processamento : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama o PE SPDFIS001 para realizar a troca dos Tipos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TrocaTipo()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem dos Arquivos de Trabalho                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Conout("### Bloco K - Preparando arquivos TEMP: " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
	For nX := 1 To Len(aAlias)
		Aadd(aIndTRB,SPDCriaTRB(aRegistr[nX],@aAlias[nX]))
	Next nX

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o campo Tipo de Producao existe no ambiente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SC2")
	If SC2->(ColumnPos("C2_TPPR")) == 0
		Aviso("Atenção","O campo de Tipo de Produção (C2_TPPR), não existe no ambiente. O processamento do Bloco K não será realizado.",{"Ok"})
		lContinua := .F.
	EndIf

	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravacao dos Arquivos de Trabalho - Nao alterar a ordem  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aAliProc[K200]
			Conout("### Bloco K - Inicio Registro K200    : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
			REGK200(aAlias[K200],dDataDe,dDataAte)
		EndIf
		If aAliProc[K210]
			Conout("### Bloco K - Inicio Registro K21X    : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
			REGK21X(aAlias[K210],aAlias[K215],dDataDe,dDataAte)
		EndIf
		If aAliProc[K220]
			Conout("### Bloco K - Inicio Registro K220    : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
			REGK220(aAlias[K220],dDataDe,dDataAte)
		EndIf
		If aAliProc[K230]
			Conout("### Bloco K - Inicio Registro K235    : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
			REGK235(aAlias[K235],dDataDe,dDataAte)
			Conout("### Bloco K - Inicio Registro K230    : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
			REGK230(aAlias[K230],aAlias[K235],aAlias[0210],dDataDe,dDataAte)
		EndIf
		If aAliProc[K250]
			Conout("### Bloco K - Inicio Registro K250    : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
			REGK250(aAlias[K250],aAlias[K255],aAlias[0210],dDataDe,dDataAte,lSum)
		EndIf
		If aAliProc[K260]
			Conout("### Bloco K - Inicio Registro K26X    : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
			REGK26X(aAlias[K260],aAlias[K265],dDataDe,dDataAte)
		EndIf
		If aAliProc[K270]
			Conout("### Bloco K - Inicio Registro K27X    : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
			REGK27X(aAlias[K270],aAlias[K275],dDataDe,dDataAte)
		EndIf
		If aAliProc[K280]
			Conout("### Bloco K - Inicio Registro K280    : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
			REGK280(aAlias[K280],dDataDe,dDataAte)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera o Registro 0210 pelas das movimentacoes do periodo  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aAliProc[K230] .And. lEstMov
			Conout("### Bloco K - Inicio Registro 0210 Mov: " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
			REG0210Mov(aAlias[K230],aAlias[K235],aAlias[0210],dDataDe,dDataAte)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento para producoes com estrutura negativa         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aAliProc[K230] .And. lNegEst .And. !lEstMov
			ProcNegEst(aAlias[0210],aAlias[K230],aAlias[K235],dDataDe,dDataAte)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Finaliza a Gravacao dos Registros - Nao alterar a ordem  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Conout("### Bloco K - Inicio K001/K100/K990   : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
		REGK001(aAlias[K001])
		REGK100(aAlias[K100],dDataDe,dDataAte)
		REGK990(aAlias[K990])

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os produtos utilizados nos Registros do Bloco K    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Conout("### Bloco K - Inicio 0200 Temporario  : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
		REG0200(aAlias,aRegistr)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona no Primeiro RECNO de cada Arquivo de Trabalho  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aAlias)
			(aAlias[nX])->(dbGoTop())
		Next nX
		Conout("### Bloco K - Final do processamento  : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
	EndIf
EndIf

Return aIndTRB

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SPDCriaTRB     ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Criacao do arquivo temporario para retorno de informacoes.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cBloco    = Nome do Bloco para geracao arquivo de trabalho  ³±±
±±³          ³ cAliasTRB = Nome do arquivo de trabalho                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPDCriaTRB(cBloco,cAliasTRB)

Local nX
Local aIndice		:= {}
Local aLayout		:= {}
Local cDirSPDK		:= GetSrvProfString("Startpath","")

Default cAliasTRB	:= ""
Default cBloco		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Protecao para evitar erros na abertura dos TEMP's        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Substr(cDirSPDK,Len(cDirSPDK),Len(cDirSPDK)+1) <> "\"
	cDirSPDK += "\"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicoes: [1]Campos / [2]Indices                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aLayout := SPDLayout(cBloco)

If !ExistDir(cDirSPDK)
	MakeDir(cDirSPDK)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao do Arquivo de Trabalho                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cBloco)
	cAliasTRB := UPPER(cBloco)+"_"+CriaTrab(,.F.)
	DbCreate('K_'+cAliasTRB,aLayout[1],'SQLITE_SYS')
	dbUseArea(.T.,'SQLITE_SYS','K_'+cAliasTRB,cAliasTRB,.T.)
	For nX := 1 to Len(aLayout[2])
		Aadd(aIndice,"k_"+CriaTrab(Nil,.F.))
		DBCreateIndex((cAliasTRB+Alltrim(STR(nX))),aLayout[2][nX])
	Next nX
	DbSetOrder(1)
EndIf
Return aIndice

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SPDLayout      ³ Autor ³ Materiais		 ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela montagem do layout do bloco         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cBloco = Nome do bloco para geracao do Layout               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPDLayout(cBloco)

Local aCampos		:= {}
Local aIndices		:= {}
Local nTamFil		:= TamSX3("D1_FILIAL" )[1]
Local nTamDt		:= TamSX3("D1_DTDIGIT")[1]
Local nTamOP		:= TamSX3("D3_OP"     )[1]
Local nTamCod		:= TamSX3("B1_COD"    )[1]
Local nTamNSeq		:= TamSX3("D3_NUMSEQ" )[1] + TamSX3("D3_DOC")[1]
Local nTamChave  	:= nTamCod + TamSX3("D1_SERIE")[1] + TamSX3("D1_FORNECE")[1] + TamSX3("D1_LOJA")[1]
// ------ Tamanhos conforme especificado no Guia EFD ------
Local nTamReg		:= 4
Local aTamQtd		:= {16,3}
Local aTamCmp		:= {16,6}
Local aTamPrd		:= {16,4}
// --------------------------------------------------------
Default cBloco		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                     *** ATENCAO!!! ***                     ³
//³ Antes de realizar alteracoes nos tamanhos dos campos para  ³
//³ montagem dos arquivos de trabalho, verificar especificacao ³
//³ deles no Guia Pratico EFD no site do SPED Fiscal(Receita)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Do Case
	Case cBloco == "0200"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO 0200              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0}) // Nao integra Bloco K
		// Indices
		AADD(aIndices,"COD_ITEM")
	Case cBloco == "0210"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO 0210              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0}) // Nao integra Bloco K
		AADD(aCampos,{"COD_I_COMP"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD_COMP"	,"N",aTamCmp[1],aTamCmp[2]})
		AADD(aCampos,{"QTD_PROD"	,"N",aTamCmp[1],aTamCmp[2]}) // Nao integra Bloco K
		AADD(aCampos,{"QTD_CONS"	,"N",aTamCmp[1],aTamCmp[2]}) // Nao integra Bloco K
		AADD(aCampos,{"PERDA"		,"N",aTamPrd[1],aTamPrd[2]})
		// Indices
		AADD(aIndices,"FILIAL+COD_ITEM+COD_I_COMP")
	Case cBloco == "K001"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K001              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	aCampos := {}
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"IND_MOV"		,"C",1					,0})
		// Indices
		AADD(aIndices,"FILIAL")
	Case cBloco == "K100"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K100              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	aCampos := {}
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"DT_INI"		,"D",nTamDt				,0})
		AADD(aCampos,{"DT_FIN"		,"D",nTamDt				,0})
		// Indices
		AADD(aIndices,"FILIAL+DTOS(DT_INI)")
	Case cBloco == "K200"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K200              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	aCampos := {}
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"DT_EST"		,"D",nTamDt				,0})
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD"			,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"IND_EST"		,"C",1					,0})
		AADD(aCampos,{"COD_PART"	,"C",60					,0})
		// Indices
		AADD(aIndices,"FILIAL+DTOS(DT_EST)+COD_ITEM+IND_EST+COD_PART")
	Case cBloco == "K210"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K210              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"DT_INI_OS"	,"D",nTamDt				,0})
		AADD(aCampos,{"DT_FIN_OS"	,"D",nTamDt				,0})
		AADD(aCampos,{"COD_DOC_OS"	,"C",nTamNSeq			,0})
		AADD(aCampos,{"COD_ITEM_O"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD_ORI"		,"N",aTamQtd[1],aTamQtd[2]})
		// Indices
		AADD(aIndices,"FILIAL+COD_DOC_OS+COD_ITEM_O")
	Case cBloco == "K215"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K215              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"COD_DOC_OS"	,"C",nTamNSeq			,0}) // Nao integra Bloco K
		AADD(aCampos,{"COD_ITEM_D"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD_DES"		,"N",aTamQtd[1],aTamQtd[2]})
		// Indices
		AADD(aIndices,"FILIAL+COD_DOC_OS+COD_ITEM_D")
	Case cBloco == "K220"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K220              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"DT_MOV"		,"D",nTamDt				,0})
		AADD(aCampos,{"COD_ITEM_O"	,"C",nTamCod			,0})
		AADD(aCampos,{"COD_ITEM_D"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD_ORI"			,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"QTD_DEST"			,"N",aTamQtd[1],aTamQtd[2]})
		// Indices
		AADD(aIndices,"FILIAL+DTOS(DT_MOV)+COD_ITEM_O+COD_ITEM_D")
	Case cBloco == "K230"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K230              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"DT_INI_OP"	,"D",nTamDt				,0})
		AADD(aCampos,{"DT_FIN_OP"	,"D",nTamDt				,0})
		AADD(aCampos,{"COD_DOC_OP"	,"C",nTamOP				,0})
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD_ENC"		,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"QTDORI"		,"N",aTamQtd[1],aTamQtd[2]}) // Nao integra Bloco K
		// Indices
		AADD(aIndices,"FILIAL+COD_DOC_OP+COD_ITEM")
	Case cBloco == "K235"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K235              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"DT_SAIDA"	,"D",nTamDt				,0})
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD"			,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"COD_INS_SU"	,"C",nTamCod			,0})
		AADD(aCampos,{"COD_DOC_OP"	,"C",nTamOP				,0}) // Nao integra Bloco K
		AADD(aCampos,{"EMPENHO"		,"C",1					,0}) // Nao integra Bloco K
		// Indices
		AADD(aIndices,"FILIAL+COD_DOC_OP+COD_ITEM")
	Case cBloco == "K250"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K250              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"CHAVE"       ,"C",nTamChave   		,0}) // Nao integra Bloco K
		AADD(aCampos,{"DT_PROD"		,"D",nTamDt				,0})
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD"			,"N",aTamQtd[1],aTamQtd[2]})
		// Indices
		AADD(aIndices,"FILIAL+CHAVE+COD_ITEM")
		AADD(aIndices,"FILIAL+DTOS(DT_PROD)+COD_ITEM")
	Case cBloco == "K255"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K255              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"CHAVE"       ,"C",nTamChave   		,0}) // Nao integra Bloco K
		AADD(aCampos,{"DT_CONS"		,"D",nTamDt				,0})
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD"			,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"COD_INS_SU"	,"C",nTamCod			,0})
		// Indices
		AADD(aIndices,"FILIAL+CHAVE+COD_ITEM")
		AADD(aIndices,"FILIAL+DTOS(DT_CONS)+COD_ITEM")
	Case cBloco == "K260"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K260              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"COD_OP_OS"	,"C",nTamOP				,0})
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0})
		AADD(aCampos,{"DT_SAIDA"	,"D",nTamDt				,0})
		AADD(aCampos,{"QTD_SAIDA"	,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"DT_RET"		,"D",nTamDt				,0})
		AADD(aCampos,{"QTD_RET"		,"N",aTamQtd[1],aTamQtd[2]})
		// Indices
		AADD(aIndices,"FILIAL+COD_OP_OS+COD_ITEM")
	Case cBloco == "K265"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K265              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"COD_OP_OS"	,"C",nTamOP				,0}) // Nao integra Bloco K
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD_CONS"	,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"QTD_RET"		,"N",aTamQtd[1],aTamQtd[2]})
		// Indices
		AADD(aIndices,"FILIAL+COD_OP_OS+COD_ITEM")
	Case cBloco == "K270"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K270              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"DT_INI_AP"	,"D",nTamDt				,0})
		AADD(aCampos,{"DT_FIN_AP"	,"D",nTamDt				,0})
		AADD(aCampos,{"COD_OP_OS"	,"C",nTamOP				,0})
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD_COR_P"	,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"QTD_COR_N"	,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"ORIGEM"		,"C",1					,0})
		// Indices
		AADD(aIndices,"FILIAL+DTOS(DT_INI_AP)+DTOS(DT_FIN_AP)+COD_OP_OS+COD_ITEM")
	Case cBloco == "K275"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K275              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"COD_OP_OS"	,"C",nTamOP				,0}) // Nao integra Bloco K
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD_COR_P"	,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"QTD_COR_N"	,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"COD_INS_SU"	,"C",nTamCod			,0})
		// Indices
		AADD(aIndices,"FILIAL+COD_OP_OS+COD_ITEM")
	Case cBloco == "K280"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K280              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"DT_EST"		,"D",nTamDt				,0})
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0})
		AADD(aCampos,{"QTD_COR_P"	,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"QTD_COR_N"	,"N",aTamQtd[1],aTamQtd[2]})
		AADD(aCampos,{"IND_EST"		,"C",1					,0})
		AADD(aCampos,{"COD_PART"	,"C",60					,0})
		// Indices
		AADD(aIndices,"FILIAL+DTOS(DT_EST)+COD_ITEM+IND_EST+COD_PART")
	Case cBloco == "K990"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO K990              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0}) // Nao integra Bloco K
		AADD(aCampos,{"REG"			,"C",nTamReg			,0})
		AADD(aCampos,{"QTD_LIN_K"	,"N",14					,0})
		// Indices
		AADD(aIndices,"FILIAL")
EndCase

Return {aCampos,aIndices}

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK001        ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K001           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTRB   = Alias do arquivo de trabalho do Bloco         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK001(cAliK001)

Reclock(cAliK001,.T.)
(cAliK001)->FILIAL	:= cFilAnt
(cAliK001)->REG		:= "K001"
If nRegsto > 0
	(cAliK001)->IND_MOV := "0"	// Existem informacoes no Bloco K
Else
	(cAliK001)->IND_MOV := "1"	// Nao existem informacoes no Bloco K
EndIf
(cAliK001)->(MsUnLock())
nRegsto++

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK100        ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K100           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTRB   = Alias do arquivo de trabalho do Bloco         ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK100(cAliK100,dDataDe,dDataAte)

Reclock(cAliK100,.T.)
(cAliK100)->FILIAL	:= cFilAnt
(cAliK100)->REG		:= "K100"
(cAliK100)->DT_INI	:= dDataDe
(cAliK100)->DT_FIN	:= dDataAte
(cAliK100)->(MsUnLock())
nRegsto++

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK200        ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K200           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTRB   = Alias do arquivo de trabalho do Bloco         ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK200(cAliK200,dDataDe,dDataAte)

Local cError		:= ""
Local aRecTHRs		:= {}
Local lRet			:= .T.
Local cAliProp		:= GetNextAlias()
Local cAliTerc		:= GetNextAlias()
Local nThread		:= If(SuperGetMV("MV_BLKMTHR",.F.,1) > 20, 20, SuperGetMV("MV_BLKMTHR",.F.,1))
Local nX

Private cName		:= "JobK200"
Private oIpc

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o arquivo com os produtos que serao processados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Conout("###### Bloco K - K200|00: Lista SLD Proprio : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
GetListPrd(@cAliProp,dDataAte,dDataDe)
Conout("###### Bloco K - K200|00: Lista SLD Terceiro: " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
GetListPrd(@cAliTerc,dDataAte,dDataDe,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula os melhores RECNOs para cada Thread           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRecTHRs := CalcThread(cAliProp,@nThread)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara o Multi-Thread                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oIPC := FWIPCWait():New(cName,10000)
oIPC:SetThreads(nThread)
oIPC:SetEnvironment(cEmpAnt,cFilAnt)
oIPC:Start("JobK200") 		// Funcao que vai rodar em Thread
oIPC:SetNoErrorStop(.T.)	//Se der erro em alguma thread sai imadiatamente

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre as Threads                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To nThread
	lRet := oIpc:Go(nX,cName,{cAliK200,1},cAliProp,cAliTerc,dDataAte,aRecTHRs[nX][1],aRecTHRs[nX][2])
	If !lRet
		Exit
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza o Multi-Thread                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oIPC:Stop()
cError := oIPC:GetError()
FreeObj(oIpc)

If !Empty(cError)
	Help(,,"ERROR",,cError,1,0)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza quantidade de registros na variavel nRegsto  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliK200)->(dbGoTop())
While !(cAliK200)->(Eof())
	nRegsto++
	(cAliK200)->(dbSkip())
EndDo

//----------------------------------------//
// Eliminar arquivos temporarios de banco//
//---------------------------------------//

(cAliProp)->(dbCloseArea())
DBSqlExec( "K", 'DROP TABLE ' + cAliProp , 'SQLITE_SYS')

(cAliTerc)->(dbCloseArea())
DBSqlExec( "K", 'DROP TABLE ' + cAliTerc , 'SQLITE_SYS')

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ JobK200        ³ Autor ³ Materiais        ³ Data ³ 30/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K200           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nThread     = Numero da Thread em Execucao                  ³±±
±±³          ³ cName       = Controle interno                              ³±±
±±³          ³ aAliK200    = Alias do arquivo K200 / Indice do K200        ³±±
±±³          ³ cAliasTmp   = Alias TRB de produtos a processar (Proprio)   ³±±
±±³          ³ cAliTerc    = Alias TRB de produtos a processar (Terceiros) ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±³          ³ nRecIni     = Recno inicial a processar                     ³±±
±±³          ³ nRecFin     = Recno final a processar                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function JobK200(nThread,cName,aAliK200,cAliasTmp,cAliTerc,dDataAte,nRecIni,nRecFin)

Local nSaldo		:= 0
Local nX			:= 0
Local cProdAnt		:= ""
Local cProdAtu		:= ""
Local aTerc			:= {}
Local aEmTerc		:= {}
Local aDeTerc		:= {}
Local lSldTesN3	    := SuperGetMV("MV_SDTESN3",.F.,0) <> 0
Local cAliK200		:= aAliK200[1]
Local cSB9Filial	:= xFilial("SB9")
Local cLocProc	:= GetMvNNR('MV_LOCPROC','99')

DbUseArea(.T.,'SQLITE_SYS',cAliasTmp,cAliasTmp,.T.,.T.)
DbUseArea(.T.,'SQLITE_SYS',cAliTerc,cAliTerc,.T.,.T.)
dbUseArea(.T.,'SQLITE_SYS','K_'+cAliK200,cAliK200,.T.)
DBSetorder(aAliK200[2])


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no RECNO Inicial ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliasTmp)->(dbGoto(nRecIni))

Conout("###### Bloco K - K200|01: Inicio SLD Proprio  : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()) + " - Thread: "+Alltrim(Str(nThread)))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa Saldo de Propriedade do Informante no Informante: IND_EST = 0   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cProdAtu := (cAliasTmp)->B9_COD
While !(cAliasTmp)->(Eof()) .And. !(cAliasTmp)->(Recno()) > nRecFin
	If cProdAtu == (cAliasTmp)->B9_COD
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Roda a CALCEST apenas quando o produto foi movimentado entre o ultimo  ³
		//³ fechamento de estoque e a data final de processamento do Bloco K       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cAliasTmp)->STATS == "S" .Or. (cAliasTmp)->B9_LOCAL == cLocProc
			nSaldo += CalcEst((cAliasTmp)->B9_COD,(cAliasTmp)->B9_LOCAL,dDataAte+1,Nil,lSldTesN3)[1]
		ElseIf (cAliasTmp)->STATS == "N"
			nSaldo += (cAliasTmp)->B9_QINI
		EndIf

		(cAliasTmp)->(dbSkip())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quando mudar o produto, grava o registro ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cProdAtu <> (cAliasTmp)->B9_COD
			cProdAnt := cProdAtu
			cProdAtu := (cAliasTmp)->B9_COD
			If !nSaldo == 0
				Reclock(cAliK200,.T.)
				(cAliK200)->FILIAL		:= cSB9Filial
				(cAliK200)->REG			:= "K200"
				(cAliK200)->DT_EST		:= dDataAte
				(cAliK200)->COD_ITEM	:= cProdAnt
				(cAliK200)->QTD			:= nSaldo
				(cAliK200)->IND_EST		:= "0"
				(cAliK200)->COD_PART	:= ""
				(cAliK200)->(MsUnLock())
			EndIf

			nSaldo := 0
		EndIf
	EndIf
EndDo

Conout("###### Bloco K - K200|02: Inicio SLD Terceiro : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()) + " - Thread: "+Alltrim(Str(nThread)))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa Saldo DE e EM Terceiros para gravacao de IND_EST 1 e 2         ³
//³ ----------------------------------------------------------------------- ³
//³ O processamento fica fora do loop principal pois depende da gravacao do ³
//³ IND_EST = 0, pois a CALCEST retorna a QTDE somando o saldo DE TERCEIROS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliTerc)->(dbGoto(nRecIni))
While !(cAliTerc)->(Eof()) .And. !(cAliTerc)->(Recno()) > nRecFin

	If (cAliTerc)->STATS == "S"
		aTerc 	:= GetTerc((cAliTerc)->B9_COD,(cAliTerc)->B9_LOCAL,dDataAte,lSldTesN3)
		aEmTerc	:= aTerc[1]
		aDeTerc	:= aTerc[2]
	Else
		aEmTerc	:= {}
		aDeTerc	:= {}
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Saldo EM TERCEIROS para gravacao de IND_EST 1 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aEmTerc)
		If !(cAliK200)->(MsSeek(cSB9Filial+DTOS(dDataAte)+(cAliTerc)->B9_COD+"1"+aEmTerc[nX][1]))
			Reclock(cAliK200,.T.)
			(cAliK200)->FILIAL		:= cSB9Filial
			(cAliK200)->REG			:= "K200"
			(cAliK200)->DT_EST		:= dDataAte
			(cAliK200)->COD_ITEM	:= (cAliTerc)->B9_COD
			(cAliK200)->QTD			:= aEmTerc[nX][2]
			(cAliK200)->IND_EST		:= "1"
			(cAliK200)->COD_PART	:= aEmTerc[nX][1]
			(cAliK200)->(MsUnLock())
		Else
			If ((cAliK200)->QTD + aEmTerc[nX][2]) <= 0
				Reclock(cAliK200,.F.)
				DbDelete()
				(cAliK200)->(MsUnLock())
			Else
				Reclock(cAliK200,.F.)
				(cAliK200)->QTD	+= aEmTerc[nX][2]
				(cAliK200)->(MsUnLock())
			EndIf
		EndIf
	Next nX

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Saldo DE TERCEIROS para gravacao de IND_EST 2 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aDeTerc)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento para atualizacao do IND_EST = 0                            ³
		//³ Como a CALCEST retorna o saldo considerando DE TERCEIROS              ³
		//³ E necessario subtrar o valor DE TERCEIROS do saldo DA EMPRESA         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cAliK200)->(MsSeek(cSB9Filial+DTOS(dDataAte)+(cAliTerc)->B9_COD+"0"))
			If (cAliK200)->QTD - aDeTerc[nX][2] <= 0
				Reclock(cAliK200,.F.)
				DbDelete()
				(cAliK200)->(MsUnLock())
			ElseIf aDeTerc[nX][4] == "S"
				Reclock(cAliK200,.F.)
				(cAliK200)->QTD -= aDeTerc[nX][2]
				(cAliK200)->(MsUnLock())
			EndIf
		EndIf

		If !(cAliK200)->(MsSeek(cSB9Filial+DTOS(dDataAte)+(cAliTerc)->B9_COD+"2"+aDeTerc[nX][1]))
			Reclock(cAliK200,.T.)
			(cAliK200)->FILIAL		:= cSB9Filial
			(cAliK200)->REG			:= "K200"
			(cAliK200)->DT_EST		:= dDataAte
			(cAliK200)->COD_ITEM	:= (cAliTerc)->B9_COD
			(cAliK200)->QTD			:= aDeTerc[nX][2]
			(cAliK200)->IND_EST		:= "2"
			(cAliK200)->COD_PART	:= aDeTerc[nX][1]
			(cAliK200)->(MsUnLock())
		Else
			If ((cAliK200)->QTD + aDeTerc[nX][2]) <= 0
				Reclock(cAliK200,.F.)
				DbDelete()
				(cAliK200)->(MsUnLock())
			Else
				Reclock(cAliK200,.F.)
				(cAliK200)->QTD	+= aDeTerc[nX][2]
				(cAliK200)->(MsUnLock())
			EndIf
		EndIf
	Next nX
	(cAliTerc)->(dbSkip())
EndDo

(cAliasTmp)->(dbCloseArea())
(cAliTerc)->(dbCloseArea())
(cAliK200)->(dbCloseArea())

Conout("###### Bloco K - K200|03: Final Processamento : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()) + " - Thread: "+Alltrim(Str(nThread)))

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK21X        ³ Autor ³ Materiais        ³ Data ³ 11/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao dos Registros K210 e K215  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliK210    = Alias do arquivo de trabalho do K210          ³±±
±±³          ³ cAliK215    = Alias do arquivo de trabalho do K215          ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK21X(cAliK210,cAliK215,dDataDe,dDataAte)

Local cQuery		:= ""
Local cNumSeq		:= ""
Local aDesmont		:= {}
Local cAliasTmp		:= GetNextAlias()
Local nX
Local cDadosProd :=SuperGetMV("MV_ARQPROD",.F.,"SB1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                        OBSERVACAO IMPORTANTE!!!                       ³
//³ --------------------------------------------------------------------- ³
//³ A ordenacao dos registros nao pode ser alterada, pois ao processar o  ³
//³ Reg. K21X espera-se que para cada NUMSEQ de uma desmontagem, primeiro ³
//³ seja processado o RE7 e posteiormente seus RE7.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Temporario com as Desmontagens do Periodo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT SD3.D3_FILIAL, SD3.D3_COD, SD3.D3_EMISSAO, SD3.D3_NUMSEQ, SD3.D3_DOC, SD3.D3_CF, Sum(SD3.D3_QUANT) D3_QUANT "
cQuery += "FROM "+RetSqlName("SD3")+" SD3 "
cQuery += "JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = '"+xFilial('SB1')+"' "
cQuery += "		AND SB1.B1_COD = SD3.D3_COD AND SB1.B1_COD NOT LIKE 'MOD%' "
cQuery += "		AND SB1.B1_CCCUSTO = ' ' "
cQuery += "		AND SB1.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ.BZ_COD = SB1.B1_COD AND SBZ.D_E_L_E_T_ = ' ' "
EndIf
cQuery += "WHERE SD3.D3_FILIAL = '"+xFilial('SD3')+"' "
cQuery += "		AND SD3.D3_ESTORNO = ' ' AND SD3.D3_CF IN ('DE7','RE7') "
cQuery += "		AND SD3.D3_EMISSAO BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' AND	SD3.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ'.And. lCpoBZTP
	cQuery += "		AND "+MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "
Else
	cQuery += "		AND SB1.B1_TIPO "
EndIf
cQuery += " IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","+cTipo04+","+cTipo05+","+cTipo10+") "
cQuery += "GROUP BY SD3.D3_FILIAL, SD3.D3_COD, SD3.D3_EMISSAO, SD3.D3_NUMSEQ, SD3.D3_DOC, SD3.D3_CF "
cQuery += "ORDER BY 4,6 DESC"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

While !(cAliasTmp)->(Eof())
	aDesmont	:= {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Armazena o RE7 na posicao 1 do aDesmont   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAliasTmp)->D3_CF == "RE7"
		aDesmont	:= {{},{}}
		aDesmont[1] := {	(cAliasTmp)->D3_FILIAL,;
							StoD((cAliasTmp)->D3_EMISSAO),;
							(cAliasTmp)->D3_NUMSEQ,;
							(cAliasTmp)->D3_DOC,;
							(cAliasTmp)->D3_COD,;
							(cAliasTmp)->D3_QUANT,;
							(cAliasTmp)->D3_CF}

		cNumSeq := (cAliasTmp)->D3_NUMSEQ
		(cAliasTmp)->(dbSkip())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Armazena os DE7 na posicao 2 do aDesmont  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !(cAliasTmp)->(Eof()) .And. cNumSeq == (cAliasTmp)->D3_NUMSEQ .And. (cAliasTmp)->D3_CF == "DE7"
			Aadd(aDesmont[2],	{(cAliasTmp)->D3_FILIAL,;
								(cAliasTmp)->D3_NUMSEQ,;
								(cAliasTmp)->D3_DOC,;
								(cAliasTmp)->D3_COD,;
								(cAliasTmp)->D3_QUANT,;
								(cAliasTmp)->D3_CF})
			(cAliasTmp)->(dbSkip())
		EndDo
	Else
		(cAliasTmp)->(dbSkip())
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava apenas quando existe RE7 e seus DE7's  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aDesmont) == 2 .And. Len(aDesmont[2]) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o Registro K210                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock(cAliK210,.T.)
		(cAliK210)->FILIAL			:= aDesmont[1][1]
		(cAliK210)->REG				:= "K210"
		(cAliK210)->DT_INI_OS		:= aDesmont[1][2]
		(cAliK210)->DT_FIN_OS		:= aDesmont[1][2]
		(cAliK210)->COD_DOC_OS		:= aDesmont[1][3] + aDesmont[1][4]
		(cAliK210)->COD_ITEM_O		:= aDesmont[1][5]
		(cAliK210)->QTD_ORI			:= aDesmont[1][6]
		(cAliK210)->(MsUnLock())
		nRegsto++

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o Registro K215                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aDesmont[2])
			Reclock(cAliK215,.T.)
			(cAliK215)->FILIAL			:= aDesmont[2][nX][1]
			(cAliK215)->REG				:= "K215"
			(cAliK215)->COD_DOC_OS		:= aDesmont[2][nX][2] + aDesmont[2][nX][3]
			(cAliK215)->COD_ITEM_D		:= aDesmont[2][nX][4]
			(cAliK215)->QTD_DES			:= aDesmont[2][nX][5]
			(cAliK215)->(MsUnLock())
			nRegsto++
		Next nX
	EndIf
EndDo
(cAliasTmp)->(dbCloseArea())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK220        ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K220           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTRB   = Alias do arquivo de trabalho do Bloco         ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK220(cAliK220,dDataDe,dDataAte)

Local cQuery		:= ""
Local cAliasTmp		:= GetNextAlias()
Local cDadosProd :=SuperGetMV("MV_ARQPROD",.F.,"SB1")

cQuery := "SELECT SUM(SD3ORI.D3_QUANT) AS QUANT, SD3ORI.D3_FILIAL, SD3ORI.D3_EMISSAO, "
cQuery += "SD3ORI.D3_COD AS CODORI, SD3DES.D3_COD AS CODDES, SUM(SD3DES.D3_QUANT)AS QTDDEST FROM "+RetSqlName("SD3")+" SD3ORI "
cQuery += "JOIN "+RetSqlName("SD3")+" SD3DES ON SD3ORI.D3_NUMSEQ = SD3DES.D3_NUMSEQ AND "
cQuery += "SD3DES.D_E_L_E_T_ = ' ' AND SD3DES.D3_ESTORNO = ' ' AND "
cQuery += "SD3ORI.D3_FILIAL = SD3DES.D3_FILIAL AND SD3DES.D3_CF = 'DE4' "
cQuery += "JOIN "+RetSqlName("SB1")+" SB1ORI ON SB1ORI.B1_COD = SD3ORI.D3_COD AND "
cQuery += "SB1ORI.B1_FILIAL = '"+xFilial('SB1')+"' AND SB1ORI.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZORI ON SBZORI.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZORI.BZ_COD = SB1ORI.B1_COD AND SBZORI.D_E_L_E_T_ = ' ' " 
EndIf
cQuery += "JOIN "+RetSqlName("SB1")+" SB1DES ON SB1DES.B1_COD = SD3DES.D3_COD AND "
cQuery += "SB1DES.B1_FILIAL = '"+xFilial('SB1')+"' AND SB1DES.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZDES ON SBZDES.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZDES.BZ_COD = SB1DES.B1_COD AND SBZDES.D_E_L_E_T_ = ' ' " 
EndIf
cQuery += "WHERE SD3ORI.D3_FILIAL = '"+xFilial('SD3')+"' AND SD3ORI.D3_COD <> SD3DES.D3_COD  AND "
cQuery += "SD3ORI.D3_CF = 'RE4' AND SD3ORI.D3_EMISSAO BETWEEN '"+DtoS(dDataDe)+"' "
cQuery += "AND '"+DtoS(dDataAte)+"' AND "
cQuery += "SB1ORI.B1_CCCUSTO = ' ' AND SB1ORI.B1_COD NOT LIKE 'MOD%' AND "
cQuery += "SB1DES.B1_CCCUSTO = ' ' AND SB1DES.B1_COD NOT LIKE 'MOD%' AND "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZORI.BZ_TIPO,SB1ORI.B1_TIPO) "
Else
	cQuery += "SB1ORI.B1_TIPO "
EndIF
cQuery += " IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","+cTipo04+","+cTipo05+","+cTipo10+") AND "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZDES.BZ_TIPO,SB1DES.B1_TIPO) "
Else
	cQuery += "SB1DES.B1_TIPO "
EndIF
cQuery += " IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","+cTipo04+","+cTipo05+","+cTipo10+") AND "
cQuery += "SD3ORI.D3_ESTORNO = ' ' AND SD3ORI.D_E_L_E_T_ = ' ' "
cQuery += "GROUP BY SD3ORI.D3_EMISSAO, SD3ORI.D3_COD, SD3DES.D3_COD, SD3ORI.D3_FILIAL "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

While !(cAliasTmp)->(Eof())
	Reclock(cAliK220,.T.)
	(cAliK220)->FILIAL			:= (cAliasTmp)->D3_FILIAL
	(cAliK220)->REG				:= "K220"
	(cAliK220)->DT_MOV			:= StoD((cAliasTmp)->D3_EMISSAO)
	(cAliK220)->COD_ITEM_O		:= (cAliasTmp)->CODORI
	(cAliK220)->COD_ITEM_D		:= (cAliasTmp)->CODDES
	(cAliK220)->QTD_ORI			:= (cAliasTmp)->QUANT
	(cAliK220)->QTD_DEST			:= (cAliasTmp)->QTDDEST
	(cAliK220)->(MsUnLock())
	(cAliasTmp)->(dbSkip())
	nRegsto++
EndDo

(cAliasTmp)->(dbCloseArea())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK230        ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K230           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTRB   = Alias do arquivo de trabalho do Bloco         ³±±
±±³          ³ cAliK235    = Alias do arquivo de trabalho do K235          ³±±
±±³          ³ cAli0210    = Alias do arquivo de trabalho do 0210          ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK230(cAliK230,cAliK235,cAli0210,dDataDe,dDataAte)

Local cQuery		:= ""
Local cFilSC2		:= xFilial("SC2")
Local cAliasTmp		:= GetNextAlias()
Local cDadosProd :=SuperGetMV("MV_ARQPROD",.F.,"SB1")

cQuery := "SELECT SUM(SD3.D3_QUANT) AS QUANT, SD3.D3_OP, SD3.D3_COD, SD3.D3_FILIAL, "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO), " 
Else
	cQuery += "SB1.B1_TIPO, "
EndIf
cQuery += "SC2.C2_DATPRI AS DTINI, SC2.C2_DATRF AS DTFIM, SC2.C2_QUANT AS QTDORI FROM "+RetSqlName("SD3")+" SD3 "
cQuery += "JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = '"+xFilial('SB1')+"' AND SB1.B1_COD = SD3.D3_COD AND SB1.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ.BZ_COD = SB1.B1_COD AND SBZ.D_E_L_E_T_ = ' ' "
EndIf
cQuery += "JOIN "+RetSqlName("SC2")+" SC2 ON SD3.D3_OP = SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD AND "
cQuery += "SC2.C2_FILIAL = '"+xFilial('SC2')+"' AND SC2.D_E_L_E_T_ = ' ' AND SC2.C2_ITEM <> 'OS' AND "
cQuery += "SC2.C2_PRODUTO = SD3.D3_COD AND SC2.C2_TPPR IN ('I',' ') "
cQuery += "WHERE SD3.D3_FILIAL = '"+xFilial('SD3')+"' AND SD3.D_E_L_E_T_ = ' ' AND SD3.D3_ESTORNO = ' ' AND "
cQuery += "SD3.D3_OP <> ' ' AND SD3.D3_CF IN ('PR0','PR1') AND SD3.D3_COD NOT LIKE 'MOD%' AND "
cQuery += "SD3.D3_EMISSAO BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' AND "
cQuery += "SB1.B1_CCCUSTO = ' ' AND " 
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) " 
Else
	cQuery += "SB1.B1_TIPO "
EndIf
cQuery += " IN ("+cTipo03+","+cTipo04+") AND SD3.D_E_L_E_T_ = ' ' "
cQuery += "GROUP BY SD3.D3_OP, SD3.D3_COD, SD3.D3_FILIAL, "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO), " 
Else
	cQuery += "SB1.B1_TIPO, "
EndIf
cQuery += "SC2.C2_DATPRI, SC2.C2_DATRF, SC2.C2_QUANT "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

While !(cAliasTmp)->(Eof())
	Reclock(cAliK230,.T.)
	(cAliK230)->FILIAL			:= (cAliasTmp)->D3_FILIAL
	(cAliK230)->REG				:= "K230"
	(cAliK230)->DT_INI_OP		:= GetIniProd((cAliasTmp)->D3_OP)
	(cAliK230)->DT_FIN_OP		:= If(StoD((cAliasTmp)->DTFIM) > dDataAte,StoD(""),StoD((cAliasTmp)->DTFIM))
	(cAliK230)->COD_DOC_OP		:= (cAliasTmp)->D3_OP
	(cAliK230)->COD_ITEM		:= (cAliasTmp)->D3_COD
	(cAliK230)->QTD_ENC			:= (cAliasTmp)->QUANT
	(cAliK230)->QTDORI			:= (cAliasTmp)->QTDORI
	(cAliK230)->(MsUnLock())
	nRegsto++
	(cAliasTmp)->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a Gravacao das Producoes Zeradas, nas situacoes    ³
//³ em que houveram apenas Requisicoes no Periodo de Apuracao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC2")
dbSetOrder(1)
(cAliK235)->(dbGoTop())
While !(cAliK235)->(Eof())
	If !(cAliK230)->(MsSeek((cAliK235)->FILIAL+(cAliK235)->COD_DOC_OP))
		If (SC2->(MsSeek(cFilSC2+(cAliK235)->COD_DOC_OP)))
			Reclock(cAliK230,.T.)
			(cAliK230)->FILIAL			:= (cAliK235)->FILIAL
			(cAliK230)->REG				:= "K230"
			(cAliK230)->DT_INI_OP		:= GetIniProd((cAliK235)->COD_DOC_OP)
			(cAliK230)->DT_FIN_OP		:= If(SC2->C2_DATRF > dDataAte,StoD(""),SC2->C2_DATRF)
			(cAliK230)->COD_DOC_OP		:= (cAliK235)->COD_DOC_OP
			(cAliK230)->COD_ITEM		:= SC2->C2_PRODUTO
			(cAliK230)->QTD_ENC			:= 0
			(cAliK230)->QTDORI			:= SC2->C2_QUANT
			(cAliK230)->(MsUnLock())
			nRegsto++
		EndIf
	EndIf
	(cAliK235)->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do Registro 0210 com base nas producoes do Registro K230        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lEstMov
	(cAliK230)->(dbGoTop())
	While !(cAliK230)->(Eof())
		REG0210(cAli0210,(cAliK230)->COD_ITEM,dDataDe,dDataAte,(cAliK230)->COD_DOC_OP)
		(cAliK230)->(dbSkip())
	EndDo
EndIf

(cAliasTmp)->(dbCloseArea())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK235        ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K235           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTRB   = Alias do arquivo de trabalho do Bloco         ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK235(cAliK235,dDataDe,dDataAte)

Local cQuery		:= ""
Local cAliasTmp		:= GetNextAlias()
Local cSD4Filial	:= ""
Local cDadosProd :=SuperGetMV("MV_ARQPROD",.F.,"SB1")

cQuery := "SELECT SUM(CASE WHEN SD3.D3_CF LIKE ('DE%') THEN (SD3.D3_QUANT*-1) "
cQuery += "WHEN SD3.D3_CF LIKE ('RE%') THEN (SD3.D3_QUANT) ELSE 0 END) AS QUANT, "
cQuery += "SD3.D3_COD, SD3.D3_OP, MAX(D3_EMISSAO) AS D3_EMISSAO, SD3.D3_FILIAL FROM "+RetSqlName("SD3")+" SD3 "
cQuery += "JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = '"+xFilial('SB1')+"' AND SB1.B1_COD = SD3.D3_COD AND SB1.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ.BZ_COD = SB1.B1_COD AND SBZ.D_E_L_E_T_ = ' ' "
EndIF
cQuery += "JOIN "+RetSqlName("SC2")+" SC2 ON SD3.D3_OP = SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD AND "
cQuery += "SC2.C2_FILIAL = '"+xFilial('SC2')+"' AND SC2.D_E_L_E_T_ = ' ' AND SC2.C2_ITEM <> 'OS' AND SC2.C2_TPPR IN ('I',' ') "
cQuery += "JOIN "+RetSqlName("SB1")+" SB1_OP ON SB1_OP.B1_FILIAL = '"+xFilial('SB1')+"' AND SB1_OP.B1_COD = SC2.C2_PRODUTO AND SB1_OP.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ_OP ON SBZ_OP.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ_OP.BZ_COD = SB1.B1_COD AND SBZ_OP.D_E_L_E_T_ = ' ' " 
EndIF
cQuery += "WHERE SD3.D3_FILIAL = '"+xFilial('SD3')+"' AND SD3.D_E_L_E_T_ = ' ' AND "
cQuery += "SD3.D3_ESTORNO = ' ' AND SD3.D3_OP <> ' ' AND "
cQuery += "(SD3.D3_CF LIKE ('RE%') OR SD3.D3_CF LIKE ('DE%')) AND SB1.B1_CCCUSTO = ' ' AND "
cQuery += "SB1.B1_COD NOT LIKE 'MOD%' AND D3_EMISSAO BETWEEN '"+DtoS(dDataDe)+"' AND "
cQuery += "'"+DtoS(dDataAte)+"' AND SD3.D_E_L_E_T_ = ' ' AND D3_CF <> 'DE1' AND "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "
Else
	cQuery += "SB1.B1_TIPO "
EndIf
cQuery += "	IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","+cTipo04+","+cTipo05+","+cTipo10+") AND "
cQuery += "SB1_OP.B1_CCCUSTO = ' ' AND SB1_OP.B1_COD NOT LIKE 'MOD%' AND "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ_OP.BZ_TIPO,SB1_OP.B1_TIPO)"
Else
	cQuery += "SB1_OP.B1_TIPO "
EndIf
cQuery += " IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","+cTipo04+","+cTipo05+","+cTipo10+") "
cQuery += "GROUP BY SD3.D3_OP, SD3.D3_COD, SD3.D3_FILIAL "
cQuery += "Having (Sum(CASE WHEN SD3.D3_CF LIKE ( 'DE%' ) THEN ( SD3.D3_QUANT * -1 ) "
cQuery += "WHEN SD3.D3_CF LIKE ('RE%') THEN (SD3.D3_QUANT) ELSE 0 END)) <> 0 "
cQuery += "ORDER BY 4,3,2"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

If lEstMov
	dbSelectArea("SD4")
	dbSetOrder(2) // D4_FILIAL+D4_OP+D4_COD+D4_LOCAL
EndIf

cSD4Filial := xFilial("SD4")
While !(cAliasTmp)->(Eof())
	Reclock(cAliK235,.T.)
	(cAliK235)->FILIAL          := (cAliasTmp)->D3_FILIAL
	(cAliK235)->REG             := "K235"
	(cAliK235)->DT_SAIDA        := StoD((cAliasTmp)->D3_EMISSAO)
	(cAliK235)->COD_ITEM        := (cAliasTmp)->D3_COD
	(cAliK235)->QTD             := (cAliasTmp)->QUANT
	(cAliK235)->COD_DOC_OP      := (cAliasTmp)->D3_OP
	(cAliK235)->COD_INS_SU      := GetSubst((cAliasTmp)->D3_COD,(cAliasTmp)->D3_OP,dDataDe,dDataAte)
	If lEstMov
		If SD4->(MsSeek(cSD4Filial+(cAliK235)->(COD_DOC_OP+COD_ITEM)))
			(cAliK235)->EMPENHO := "S"
		EndIf
	EndIf
	(cAliK235)->(MsUnLock())
	nRegsto++
	(cAliasTmp)->(dbSkip())
EndDo

(cAliasTmp)->(dbCloseArea())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK250        ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K250           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTRB   = Alias do arquivo de trabalho do Bloco         ³±±
±±³          ³ cAliK255    = Alias do arquivo de trabalho do K255          ³±±
±±³          ³ cAli0210    = Alias do arquivo de trabalho do 0210          ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±³          ³ lSum        = Data Final da Apuracao                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK250(cAliK250,cAliK255,cAli0210,dDataDe,dDataAte,lSum)

Local cAliasTmp	:= GetNextAlias()
Local cQuery	:= ""
Local cDadosProd :=SuperGetMV("MV_ARQPROD",.F.,"SB1")

cQuery := "SELECT SUM(SD3.D3_QUANT) AS QUANT,SD3.D3_OP,SD3.D3_COD,SD3.D3_FILIAL,SC2.C2_QUANT AS QTDORI,SD3.D3_EMISSAO "
cQuery += "FROM "+RetSqlName("SD3")+" SD3 "
cQuery += "JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = '"+xFilial('SB1')+"' AND SB1.B1_COD = SD3.D3_COD AND SB1.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ.BZ_COD = SB1.B1_COD AND SBZ.D_E_L_E_T_ = ' ' " 
EndIf
cQuery += "JOIN "+RetSqlName("SC2")+" SC2 ON SD3.D3_OP = SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD AND "
cQuery += "SC2.C2_FILIAL = '"+xFilial('SC2')+"' AND SC2.D_E_L_E_T_ = ' ' AND SC2.C2_ITEM <> 'OS' AND "
cQuery += "SC2.C2_PRODUTO = SD3.D3_COD AND SC2.C2_TPPR IN ('E') "
cQuery += "WHERE SD3.D3_FILIAL = '"+xFilial('SD3')+"' AND SD3.D_E_L_E_T_ = ' ' AND SD3.D3_ESTORNO = ' ' AND "
cQuery += "SD3.D3_OP <> ' ' AND SD3.D3_CF IN ('PR0','PR1') AND SD3.D3_COD NOT LIKE 'MOD%' AND "
cQuery += "SD3.D3_EMISSAO BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' AND "
cQuery += "SB1.B1_CCCUSTO = ' ' AND "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "
Else
	cQuery += "SB1.B1_TIPO "
EndIf
cQuery += "	IN ("+cTipo03+","+cTipo04+") AND SD3.D_E_L_E_T_ = ' ' "
cQuery += "GROUP BY SD3.D3_FILIAL, SD3.D3_OP, SD3.D3_COD, SC2.C2_QUANT, SD3.D3_EMISSAO ORDER BY 4,2 "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

While !(cAliasTmp)->(Eof())
	If REGK255(cAliK255,dDataDe,dDataAte,(cAliasTmp)->D3_OP)
		Reclock(cAliK250,.T.)
		(cAliK250)->FILIAL			:= (cAliasTmp)->D3_FILIAL
		(cAliK250)->REG				:= "K250"
		(cAliK250)->CHAVE          	:= (cAliasTmp)->D3_OP
		(cAliK250)->DT_PROD			:= StoD((cAliasTmp)->D3_EMISSAO)
		(cAliK250)->COD_ITEM		:= (cAliasTmp)->D3_COD
		(cAliK250)->QTD				:= (cAliasTmp)->QUANT
		(cAliK250)->(MsUnLock())
		nRegsto++
	EndIf
	(cAliasTmp)->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do Registro 0210 com base nas entradas das NF's ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(cAliK250)->(Eof())
	REG0210Ter(cAli0210,cAliK250,cAliK255)
EndIf

(cAliasTmp)->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Soma e aglutina produtos e insumos com lancamentos no mesmo dia ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSum
	SumK250(cAliK250,cAliK255)
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK255        ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K255           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTRB   = Alias do arquivo de trabalho do Bloco         ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±³          ³ cOP         = Numero da Ordem de Producao                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK255(cAliK255,dDataDe,dDataAte,cOP)

Local cAliasTmp	:= GetNextAlias()
Local cQuery	:= ""
Local lRet		:= .F.
Local cDadosProd :=SuperGetMV("MV_ARQPROD",.F.,"SB1")

cQuery := "SELECT SUM(CASE WHEN SD3.D3_CF LIKE ('DE%') THEN (SD3.D3_QUANT*-1) "
cQuery += "WHEN SD3.D3_CF LIKE ('RE%') THEN (SD3.D3_QUANT) ELSE 0 END) AS QUANT, "
cQuery += "SD3.D3_COD, SD3.D3_OP, SD3.D3_EMISSAO, SD3.D3_FILIAL FROM "+RetSqlName("SD3")+" SD3 "
cQuery += "JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = '"+xFilial('SB1')+"' AND SB1.B1_COD = SD3.D3_COD AND SB1.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ.BZ_COD = SB1.B1_COD AND SBZ.D_E_L_E_T_ = ' ' "
EndIf
cQuery += "JOIN "+RetSqlName("SC2")+" SC2 ON SD3.D3_OP = SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD AND "
cQuery += "SC2.C2_FILIAL = '"+xFilial('SC2')+"' AND SC2.D_E_L_E_T_ = ' ' AND SC2.C2_ITEM <> 'OS' AND SC2.C2_TPPR IN ('E') "
cQuery += "WHERE SD3.D3_FILIAL = '"+xFilial('SD3')+"' AND SD3.D_E_L_E_T_ = ' ' AND "
cQuery += "SD3.D3_ESTORNO = ' ' AND SD3.D3_OP = '"+ cOP +"' AND "
cQuery += "(SD3.D3_CF LIKE ('RE%') OR SD3.D3_CF LIKE ('DE%')) AND SB1.B1_CCCUSTO = ' ' AND "
cQuery += "SB1.B1_COD NOT LIKE 'MOD%' AND D3_EMISSAO BETWEEN '"+DtoS(dDataDe)+"' AND "
cQuery += "'"+DtoS(dDataAte)+"' AND SD3.D_E_L_E_T_ = ' ' AND D3_CF <> 'DE1' AND "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "	
Else
	cQuery += "SB1.B1_TIPO "
EndIf
cQuery += "	IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","
cQuery += cTipo04+","+cTipo05+","+cTipo10+") "
cQuery += "GROUP BY SD3.D3_EMISSAO, SD3.D3_OP, SD3.D3_COD, SD3.D3_FILIAL "
cQuery += "ORDER BY 4,3,2"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

If !(cAliasTmp)->(Eof())
	lRet := .T.
EndIf

While !(cAliasTmp)->(Eof())
	Reclock(cAliK255,.T.)
	(cAliK255)->FILIAL		:= (cAliasTmp)->D3_FILIAL
	(cAliK255)->REG			:= "K255"
	(cAliK255)->CHAVE		:= (cAliasTmp)->D3_OP
	(cAliK255)->DT_CONS		:= StoD((cAliasTmp)->D3_EMISSAO)
	(cAliK255)->COD_ITEM	:= (cAliasTmp)->D3_COD
	(cAliK255)->QTD			:= (cAliasTmp)->QUANT
	(cAliK255)->COD_INS_SU	:= GetSubst((cAliasTmp)->D3_COD,(cAliasTmp)->D3_OP,dDataDe,dDataAte)
	(cAliK255)->(MsUnLock())
	nRegsto++
	(cAliasTmp)->(dbSkip())
EndDo

(cAliasTmp)->(dbCloseArea())

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK26X        ³ Autor ³ Materiais        ³ Data ³ 11/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao dos Registros K260 e K265  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliK260    = Alias do arquivo de trabalho do K260          ³±±
±±³          ³ cAliK265    = Alias do arquivo de trabalho do K265          ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK26X(cAliK260,cAliK265,dDataDe,dDataAte)

If Existblock("REGK26X")
	Execblock("REGK26X",.F.,.F.,{cAliK260,cAliK265,dDataDe,dDataAte})
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK27X        ³ Autor ³ Materiais        ³ Data ³ 11/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao dos Registros K270 e K275  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliK270    = Alias do arquivo de trabalho do K270          ³±±
±±³          ³ cAliK275    = Alias do arquivo de trabalho do K275          ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK27X(cAliK270,cAliK275,dDataDe,dDataAte)

If Existblock("REGK27X")
	Execblock("REGK27X",.F.,.F.,{cAliK270,cAliK275,dDataDe,dDataAte})
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK280        ³ Autor ³ Materiais        ³ Data ³ 11/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K280           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliK280    = Alias do arquivo de trabalho do K280          ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK280(cAliK280,dDataDe,dDataAte)

If Existblock("REGK280")
	Execblock("REGK280",.F.,.F.,{cAliK280,dDataDe,dDataAte})
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SumK250        ³ Autor ³ Materiais        ³ Data ³ 23/12/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K255           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliK250    = Alias do arquivo de trabalho do K250          ³±±
±±³          ³ cAliK255    = Alias do arquivo de trabalho do K255          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SumK250(cAliK250,cAliK255)

Local aK250			:= {}
Local aDocs			:= {}
Local cChave		:= "000000"
Local cSeek			:= ""
Local nFound		:= 0
Local nX

DbSelectArea(cAliK250)
DbSetOrder(2) // FILIAL+DT_PROD+COD_ITEM
dbGoTop()

While !(cAliK250)->(Eof())
	cSeek := (cAliK250)->(FILIAL+DtoS(DT_PROD)+COD_ITEM)
	While (cAliK250)->(FILIAL+DtoS(DT_PROD)+COD_ITEM) == cSeek

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Aglutina os registros                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nFound := 0
		nFound := AScan(aK250,{|x| x[1] == (cAliK250)->FILIAL .And. x[3] ==(cAliK250)->DT_PROD .And. x[4] == (cAliK250)->COD_ITEM})
		If nFound == 0
			cChave := Soma1(cChave)
			Aadd(aK250,{(cAliK250)->FILIAL,cChave,(cAliK250)->DT_PROD,(cAliK250)->COD_ITEM,(cAliK250)->QTD})
		Else
			aK250[nFound,5] += (cAliK250)->QTD
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Guarda os documentos                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nFound := 0
		nFound := AScan(aDocs,{|x| x[1] == (cAliK250)->CHAVE})
		If nFound == 0
			Aadd(aDocs,{(cAliK250)->CHAVE,cChave,(cAliK250)->COD_ITEM})
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga o Registro                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock(cAliK250,.F.)
		dbDelete()
		nRegsto--
		(cAliK250)->(MsUnlock())
		(cAliK250)->(dbSkip())
	EndDo
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava K250 aglutinado                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aK250)
	Reclock(cAliK250,.T.)
	(cAliK250)->FILIAL				:= aK250[nX,1]
	(cAliK250)->REG					:= "K250"
	(cAliK250)->CHAVE            	:= aK250[nX,2]
	(cAliK250)->DT_PROD				:= aK250[nX,3]
	(cAliK250)->COD_ITEM			:= aK250[nX,4]
	(cAliK250)->QTD					:= aK250[nX,5]
	(cAliK250)->(MsUnLock())
	nRegsto++
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aglutina K255                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SumK255(aDocs,cAliK255)

(cAliK250)->(DbSetOrder(1))
(cAliK255)->(DbSetOrder(1))

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SumK255        ³ Autor ³ Materiais        ³ Data ³ 23/12/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K255           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aDocs       = Array com conversao da chave gerada           ³±±
±±³          ³ cAliK255    = Alias do arquivo de trabalho do K255          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SumK255(aDocs,cAliK255)

Local aK255			:= {}
Local cSeek			:= ""
Local cChave		:= ""
Local nFound		:= 0
Local nX
Local cPrdK250PA	:= ""

DbSelectArea(cAliK255)
DbSetOrder(2) // FILIAL+DT_CONS+COD_ITEM
dbGoTop()

While !(cAliK255)->(Eof())
	cSeek := (cAliK255)->(FILIAL+DtoS(DT_CONS)+COD_ITEM)
	While (cAliK255)->(FILIAL+DtoS(DT_CONS)+COD_ITEM) == cSeek

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Converte a chave                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nFound := 0
		nFound := AScan(aDocs, {|x| x[1] == (cAliK255)->CHAVE})
		cChave := aDocs[nFound,2]
		cPrdK250PA:= aDocs[nFound,3]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Aglutina os registros                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nFound := 0
		nFound := AScan(aK255,{|x| x[1] == (cAliK255)->FILIAL .And. x[3] ==(cAliK255)->DT_CONS .And. x[4] == COD_ITEM .And. x[6] == cPrdK250PA})
		If nFound == 0
			Aadd(aK255,{(cAliK255)->FILIAL,cChave,(cAliK255)->DT_CONS,(cAliK255)->COD_ITEM,(cAliK255)->QTD,cPrdK250PA})
		Else
			aK255[nFound,5] += (cAliK255)->QTD
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga o Registro                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock(cAliK255,.F.)
		dbDelete()
		nRegsto--
		(cAliK255)->(MsUnlock())
		(cAliK255)->(dbSkip())
	EndDo
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava K250 aglutinado                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aK255)
	Reclock(cAliK255,.T.)
	(cAliK255)->FILIAL				:= aK255[nX,1]
	(cAliK255)->REG					:= "K255"
	(cAliK255)->CHAVE            	:= aK255[nX,2]
	(cAliK255)->DT_CONS				:= aK255[nX,3]
	(cAliK255)->COD_ITEM			:= aK255[nX,4]
	(cAliK255)->QTD					:= aK255[nX,5]
	(cAliK255)->(MsUnLock())
	nRegsto++
Next nX

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGK990        ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro K990           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTRB   = Alias do arquivo de trabalho do Bloco         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REGK990(cAliK990)

Reclock(cAliK990,.T.)
(cAliK990)->FILIAL		:= cFilAnt
(cAliK990)->REG			:= "K990"
(cAliK990)->QTD_LIN_K	:= nRegsto+1
(cAliK990)->(MsUnLock())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REG0210        ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro 0210           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTRB   = Alias do arquivo de trabalho do Bloco         ³±±
±±³          ³ cProduto    = Codigo do Produto Produzido                   ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±³          ³ cOP         = Numero da OP                                  ³±±
±±³          ³ lNegEst     = Indica se trata estrutura negativa            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REG0210(cAli0210,cProduto,dDataDe,dDataAte,cOP,lNegEst)

Local cQuery		:= ""
Local cUlRevisao	:= ""
Local nQuantBase	:= 0
Local cAliasTmp		:= GetNextAlias()
Local aAreaSB1		:= SB1->(GetArea())
Local aComp			:= {}
Local aNegat		:= {}
Local aFantasma		:= {}
Local nCtrlRec		:= 0
Local nX
Local cSG1Local		:= ""
Local cDadosProd :=SuperGetMV("MV_ARQPROD",.F.,"SB1")

Default lNegEst		:= .F.

dbSelectArea("SB1")
dbSetOrder(1)
If (SB1->(MsSeek(xFilial("SB1")+cProduto)))
	cUlRevisao	:= SB1->B1_REVATU
	nQuantBase	:= If(SB1->B1_QB == 0, 1, SB1->B1_QB)
EndIf

If !Empty(cOP)
	dbSelectArea("SC2")
	dbSetOrder(1)
	If (SC2->(MsSeek(xFilial("SC2")+cOP)))
		cUlRevisao	:= IIF(Empty(SC2->C2_REVISAO),cUlRevisao, SC2->C2_REVISAO)
	EndIf
EndIf

cQuery := "SELECT SG1.G1_FILIAL, SG1.G1_COD, SG1.G1_COMP, SG1.G1_QUANT, SG1.G1_PERDA, "
cQuery += "SB1C.B1_FANTASM FROM "+RetSqlName("SG1")+" SG1 JOIN "+RetSqlName("SB1")+" SB1 ON "
cQuery += "SB1.B1_FILIAL = '"+xFilial('SB1')+"' AND SB1.B1_COD = SG1.G1_COD AND "
cQuery += "SB1.D_E_L_E_T_ = ' ' "
cQuery += "JOIN "+RetSqlName("SB1")+" SB1C ON SB1C.B1_FILIAL = '"+xFilial('SB1')+"' AND "
cQuery += "SB1C.B1_COD = SG1.G1_COMP AND SB1C.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ.BZ_COD = SB1C.B1_COD AND SBZ.D_E_L_E_T_ = ' ' "
EndIf
cQuery += "WHERE SG1.G1_FILIAL = '"+xFilial('SG1')+"' AND "
cQuery += "SG1.G1_COD = '"+cProduto+"' AND SG1.G1_REVINI <= '"+cUlRevisao+"' AND "
cQuery += "SG1.G1_REVFIM >= '"+cUlRevisao+"' AND SG1.D_E_L_E_T_ = ' ' AND "
cQuery += "SB1.B1_CCCUSTO = ' ' AND SB1.B1_COD NOT LIKE 'MOD%' AND "
cQuery += "SB1C.B1_CCCUSTO = ' ' AND SB1C.B1_COD NOT LIKE 'MOD%' AND "
cQuery += "SG1.G1_INI <= '"+DtoS(dDataDe)+"' AND SG1.G1_FIM >= '"+DtoS(dDataAte)+"' AND "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1C.B1_TIPO) "
Else
	cQuery += "SB1C.B1_TIPO "
EndIf
cQuery += " IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","+cTipo04+","
If !lNegEst
	cQuery += cTipo05+","
EndIf
cQuery += cTipo10+") "
If !lNegEst
	cQuery += "AND G1_QUANT > 0 "
EndIf
cQuery += "ORDER BY 1,2,3"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

If lNegEst
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento Estrutura Negativa                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !(cAliasTmp)->(Eof())
		If (cAliasTmp)->B1_FANTASM <> "S"
			If (cAliasTmp)->G1_QUANT < 0
				Aadd(aNegat,{(cAliasTmp)->G1_FILIAL,(cAliasTmp)->G1_COMP,(cAliasTmp)->G1_QUANT / nQuantBase,(cAliasTmp)->G1_PERDA,cProduto})
			Else
				Aadd(aComp ,{(cAliasTmp)->G1_FILIAL,(cAliasTmp)->G1_COMP,(cAliasTmp)->G1_QUANT / nQuantBase,(cAliasTmp)->G1_PERDA,cProduto})
			EndIf
		EndIf
		(cAliasTmp)->(dbSkip())
	EndDo
Else
	cSG1Local := xFilial("SG1")
	While !(cAliasTmp)->(Eof())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento Produto Fantasma                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cAliasTmp)->B1_FANTASM == "S"
			aFantasma := REG0210Fan((cAliasTmp)->G1_COMP,dDataDe,dDataAte,@nCtrlRec)

			For nX := 1 to Len(aFantasma)
				If !((cAli0210)->(MsSeek(cSG1Local+(cAliasTmp)->G1_COD+aFantasma[nX,2])))
					Reclock(cAli0210,.T.)
					(cAli0210)->FILIAL			:= aFantasma[nX,1]
					(cAli0210)->REG				:= "0210"
					(cAli0210)->COD_I_COMP		:= aFantasma[nX,2]
					(cAli0210)->QTD_COMP		:= aFantasma[nX,3] * (cAliasTmp)->G1_QUANT
					(cAli0210)->PERDA			:= aFantasma[nX,4]
					(cAli0210)->COD_ITEM		:= (cAliasTmp)->G1_COD
					(cAli0210)->(MsUnLock())
				EndIf
			Next nX
			nCtrlRec := 0
		Else
			If !((cAli0210)->(MsSeek(cSG1Local+(cAliasTmp)->G1_COD+(cAliasTmp)->G1_COMP)))
				Reclock(cAli0210,.T.)
				(cAli0210)->FILIAL			:= (cAliasTmp)->G1_FILIAL
				(cAli0210)->REG				:= "0210"
				(cAli0210)->COD_I_COMP		:= (cAliasTmp)->G1_COMP
				(cAli0210)->QTD_COMP		:= (((cAliasTmp)->G1_QUANT / nQuantBase)/(100 -(cAliasTmp)->G1_PERDA)) * 100
				(cAli0210)->PERDA			:= (cAliasTmp)->G1_PERDA
				(cAli0210)->COD_ITEM		:= (cAliasTmp)->G1_COD
				(cAli0210)->(MsUnLock())
			EndIf
		EndIf
		(cAliasTmp)->(dbSkip())
	EndDo
EndIf

(cAliasTmp)->(dbCloseArea())
RestArea(aAreaSB1)

Return {aNegat,aComp}

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REG0210Fan     ³ Autor ³ Materiais        ³ Data ³ 11/02/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os componentes de um produto fantasma               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cProduto    = Codigo do Produto Produzido                   ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±³          ³ nCtrlRec    = Controle de recursividade                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REG0210Fan(cProduto,dDataDe,dDataAte,nCtrlRec)

Local aAreaSB1		:= SB1->(GetArea())
Local aArea			:= GetArea()
Local cAliasFtm		:= GetNextAlias()
Local cUlRevisao	:= ""
Local aRet			:= {}
Local aFantasma		:= {}
Local nQuantBase	:= 0
Local nX
Local cDadosProd :=SuperGetMV("MV_ARQPROD",.F.,"SB1")

// Controle de Recursividade
nCtrlRec++
If nCtrlRec > 99
	Return aRet
EndIf

dbSelectArea("SB1")
dbSetOrder(1)
If (SB1->(MsSeek(xFilial("SB1")+cProduto)))
	cUlRevisao := SB1->B1_REVATU
	nQuantBase	:= If(SB1->B1_QB == 0, 1, SB1->B1_QB)
EndIf

cQuery := "SELECT SG1.G1_FILIAL, SG1.G1_COD, SG1.G1_COMP, SG1.G1_QUANT, SG1.G1_PERDA, "
cQuery += "SB1C.B1_FANTASM FROM "+RetSqlName("SG1")+" SG1 JOIN "+RetSqlName("SB1")+" SB1 ON "
cQuery += "SB1.B1_FILIAL = '"+xFilial('SB1')+"' AND SB1.B1_COD = SG1.G1_COD AND "
cQuery += "SB1.D_E_L_E_T_ = ' ' "
cQuery += "JOIN "+RetSqlName("SB1")+" SB1C ON SB1C.B1_FILIAL = '"+xFilial('SB1')+"' AND "
cQuery += "SB1C.B1_COD = SG1.G1_COMP AND SB1C.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ.BZ_COD = SB1C.B1_COD AND SBZ.D_E_L_E_T_ = ' ' "
EndIf
cQuery += "WHERE SG1.G1_FILIAL = '"+xFilial('SG1')+"' AND "
cQuery += "SG1.G1_COD = '"+cProduto+"' AND SG1.G1_REVINI <= '"+cUlRevisao+"' AND "
cQuery += "SG1.G1_REVFIM >= '"+cUlRevisao+"' AND SG1.D_E_L_E_T_ = ' ' AND "
cQuery += "SB1.B1_CCCUSTO = ' ' AND SB1.B1_COD NOT LIKE 'MOD%' AND "
cQuery += "SB1C.B1_CCCUSTO = ' ' AND SB1C.B1_COD NOT LIKE 'MOD%' AND "
cQuery += "SG1.G1_INI <= '"+DtoS(dDataDe)+"' AND SG1.G1_FIM >= '"+DtoS(dDataAte)+"' AND "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1C.B1_TIPO) "
Else
	cQuery += "SB1C.B1_TIPO "
EndIf
cQuery += " IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","+cTipo04+","
cQuery += cTipo05+","+cTipo06+","+cTipo10+") "
cQuery += "ORDER BY 1,2,3"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFtm,.T.,.T.)

While !(cAliasFtm)->(Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recursividade no Produto Fantasma                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAliasFtm)->B1_FANTASM == "S"
		aFantasma := REG0210Fan((cAliasFtm)->G1_COMP,dDataDe,dDataAte,@nCtrlRec)
		For nX := 1 to Len(aFantasma)
			Aadd(aRet ,{aFantasma[nX,1],aFantasma[nX,2],aFantasma[nX,3],aFantasma[nX,4],aFantasma[nX,5]})
		Next nX
	Else
		Aadd(aRet ,{(cAliasFtm)->G1_FILIAL,(cAliasFtm)->G1_COMP,(cAliasFtm)->G1_QUANT / nQuantBase,(cAliasFtm)->G1_PERDA,cProduto})
	EndIf
	(cAliasFtm)->(dbSkip())
EndDo

(cAliasFtm)->(dbCloseArea())
RestArea(aAreaSB1)
RestArea(aArea)

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GetSubst       ³ Autor ³ Materiais        ³ Data ³ 30/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o produto substituto (alternativo) utilizado no K235³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cBloco   = Codigo do Bloco                                  ³±±
±±³          ³ cProduto = Codigo do Produto Consumido                      ³±±
±±³          ³ cOP      = Numero da OP                                     ³±±
±±³          ³ dDataDe  = Data Inicial da Apuracao                         ³±±
±±³          ³ dDataAte = Data Final da Apuracao                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetSubst(cProduto,cOP,dDataDe,dDataAte)

Local cCodOri	:= Space(Len(SD3->D3_COD))
Local cAliasTmp	:= GetNextAlias()
Local aArea		:= GetArea()
Local cProdPai	:= ""
Local cUlRev	:= ""
Local cQuery	:= ""
Local cDadosProd :=SuperGetMV("MV_ARQPROD",.F.,"SB1")

dbSelectArea("SC2")
dbSetOrder(1)
If (SC2->(MsSeek(xFilial("SC2")+cOP)))
	cProdPai := SC2->C2_PRODUTO
	cUlRev	 := SC2->C2_REVISAO

	cQuery := "SELECT SG1.G1_FILIAL, SG1.G1_COD, SG1.G1_COMP,SGI.GI_PRODALT "
	cQuery += "FROM "+RetSqlName("SG1")+" SG1 JOIN "+RetSqlName("SGI")+" SGI ON "
	cQuery += "SGI.GI_FILIAL = '"+xFilial('SGI')+"' AND SGI.D_E_L_E_T_ = ' ' AND "
	cQuery += "SGI.GI_PRODORI = SG1.G1_COMP "
	cQuery += "JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = '"+xFilial('SB1')+"' AND "
	cQuery += "SB1.B1_COD = SG1.G1_COD AND SB1.D_E_L_E_T_ = ' ' "
	cQuery += "JOIN "+RetSqlName("SB1")+" SB1C ON SB1C.B1_FILIAL = '"+xFilial('SB1')+"' AND "
	cQuery += "SB1C.B1_COD = SGI.GI_PRODORI AND SB1C.D_E_L_E_T_ = ' ' "
	If cDadosProd == 'SBZ' .And. lCpoBZTP
		cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ.BZ_COD = SB1C.B1_COD AND SBZ.D_E_L_E_T_ = ' ' "
	EndIf	
	cQuery += "WHERE SG1.G1_FILIAL = '"+xFilial('SG1')+"' AND "
	cQuery += "SG1.G1_COD = '"+cProdPai+"' AND SGI.GI_PRODALT = '"+cProduto+"' AND "
	cQuery += "SG1.G1_REVINI <= '"+cUlRev+"' AND SG1.G1_REVFIM >= '"+cUlRev+"' AND "
	cQuery += "SG1.G1_INI <= '"+DtoS(dDataDe)+"' AND SG1.G1_FIM >= '"+DtoS(dDataAte)+"' AND "
	cQuery += "SB1.B1_CCCUSTO = ' ' AND SB1.B1_COD NOT LIKE 'MOD%' AND "
	cQuery += "SB1C.B1_CCCUSTO = ' ' AND SB1C.B1_COD NOT LIKE 'MOD%' AND "
	If cDadosProd == 'SBZ' .And. lCpoBZTP	
		cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1C.B1_TIPO) "
	Else
		cQuery += "SB1C.B1_TIPO "
	EndIf
	cQuery += " IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","
	cQuery += cTipo04+","+cTipo05+","+cTipo06+","+cTipo10+") AND SG1.D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

	If !(cAliasTmp)->(Eof())
		cCodOri := (cAliasTmp)->G1_COMP
	EndIf

	(cAliasTmp)->(dbCloseArea())
EndIf

RestArea(aArea)

Return cCodOri

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REG0200        ³ Autor ³ Materiais        ³ Data ³ 29/12/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava os produtos utilizados no processamento do Bloco K    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aAlias   = Alias dos arquivos temporarios do Bloco K        ³±±
±±³          ³ aRegistr = Lista dos arquivos temporarios do Blooc K        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REG0200(aAlias,aRegistr)

Local aArea		:= GetArea()
Local nX

dbSelectArea(aAlias[0200])
dbSetOrder(1)

For nX := 1 To Len(aRegistr)
	If !(aRegistr[nX] $ "K001|K100|K990|0200|")
		(aAlias[nX])->(dbGoTop())

		While !(aAlias[nX])->(Eof())

			Do Case
				Case aRegistr[nX] == "K210"
					If !(aAlias[0200])->((MsSeek((aAlias[nX])->COD_ITEM_O)))
						Reclock(aAlias[0200],.T.)
						(aAlias[0200])->COD_ITEM	:= (aAlias[nX])->COD_ITEM_O
						(aAlias[0200])->(MsUnlock())
					EndIf
				Case aRegistr[nX] == "K215"
					If !(aAlias[0200])->((MsSeek((aAlias[nX])->COD_ITEM_D)))
						Reclock(aAlias[0200],.T.)
						(aAlias[0200])->COD_ITEM	:= (aAlias[nX])->COD_ITEM_D
						(aAlias[0200])->(MsUnlock())
					EndIf
				Case aRegistr[nX] == "K220"
					If !(aAlias[0200])->((MsSeek((aAlias[nX])->COD_ITEM_O)))
						Reclock(aAlias[0200],.T.)
						(aAlias[0200])->COD_ITEM	:= (aAlias[nX])->COD_ITEM_O
						(aAlias[0200])->(MsUnlock())
					EndIf
					If !(aAlias[0200])->((MsSeek((aAlias[nX])->COD_ITEM_D)))
						Reclock(aAlias[0200],.T.)
						(aAlias[0200])->COD_ITEM	:= (aAlias[nX])->COD_ITEM_D
						(aAlias[0200])->(MsUnlock())
					EndIf
				Case aRegistr[nX] == "0210"
					If !(aAlias[0200])->((MsSeek((aAlias[nX])->COD_ITEM)))
						Reclock(aAlias[0200],.T.)
						(aAlias[0200])->COD_ITEM	:= (aAlias[nX])->COD_ITEM
						(aAlias[0200])->(MsUnlock())
					EndIf
					If !(aAlias[0200])->((MsSeek((aAlias[nX])->COD_I_COMP)))
						Reclock(aAlias[0200],.T.)
						(aAlias[0200])->COD_ITEM	:= (aAlias[nX])->COD_I_COMP
						(aAlias[0200])->(MsUnlock())
					EndIf
				Otherwise
					If !(aAlias[0200])->((MsSeek((aAlias[nX])->COD_ITEM)))
						Reclock(aAlias[0200],.T.)
						(aAlias[0200])->COD_ITEM	:= (aAlias[nX])->COD_ITEM
						(aAlias[0200])->(MsUnlock())
					EndIf
			EndCase

			(aAlias[nX])->(dbSkip())
		EndDo
	EndIf
Next nX

RestArea(aArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetIniProd ³Autor ³ TOTVS S/A            ³ Data ³06/10/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a data do inicio real do processo produtivo.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cOP    = Numero da OP                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetIniProd(cOP)

Local cQuery		:= ""
Local dRet 			:= StoD("")
Local aArea			:= GetArea()
Local cAliasTmp		:= GetNextAlias()

cQuery := "SELECT MIN(D3_EMISSAO) AS DTINICIO "
cQuery += "FROM " + RetSqlName("SD3") + " SD3 JOIN " + RetSqlName("SB1") + " SB1 ON "
cQuery += "SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND SB1.B1_COD = SD3.D3_COD AND "
cQuery += "SB1.D_E_L_E_T_ = ' ' WHERE SD3.D3_FILIAL = '" + xFilial("SD3") + "' AND "
cQuery += "SD3.D_E_L_E_T_ = ' ' AND SD3.D3_OP = '" + cOP + "' AND "
cQuery += "SD3.D3_ESTORNO = ' ' GROUP BY D3_OP"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

If !(cAliasTmp)->(Eof())
	dRet := StoD((cAliasTmp)->DTINICIO)
EndIf

(cAliasTmp)->(dbCloseArea())
RestArea(aArea)

Return dRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProcNegEst ³Autor ³ TOTVS S/A            ³ Data ³13/10/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a gravacao dos registros 0210, K230 e K235 quando  ³±±
±±³          ³ cliente trabalha com conceito de estrutura negativa        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAli0210   = Alias do arquivo de trabalho O210             ³±±
±±³          ³ cAliK230   = Alias do arquivo de trabalho K230             ³±±
±±³          ³ cAliK235   = Alias do arquivo de trabalho K235             ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                     ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcNegEst(cAli0210,cAliK230,cAliK235,dDataDe,dDataAte)

Local aEstrut	:= {}
Local nX
Local cFilAux	:= ""
Local cOP		:= ""
Local nQuant	:= 0
Local nQtdAux	:= 0
Local nRecno	:= 0
Local dDtIni, dDtFim

(cAliK230)->(dbGoTop())
While !(cAliK230)->(Eof())
	aEstrut := REG0210(cAli0210,(cAliK230)->COD_ITEM,dDataDe,dDataAte,(cAliK230)->COD_DOC_OP,.T.)

	If Len(aEstrut[1]) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava K230 do Co-Produto                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cFilAux := (cAliK230)->FILIAL
		cOP		:= (cAliK230)->COD_DOC_OP
		dDtIni	:= (cAliK230)->DT_INI_OP
		dDtFim	:= (cAliK230)->DT_FIN_OP
		nQuant	:= (cAliK230)->QTD_ENC

		nRecno	:= (cAliK230)->(Recno())

		For nX := 1 to Len(aEstrut[1])

			nQtdAux	:= GetCoProd(cOP,aEstrut[1][nX][2],dDataDe,dDataAte)
			If nQtdAux > 0 .And. !((cAliK230)->(MsSeek(cFilAux+cOP+aEstrut[1][nX][2])))
				Reclock(cAliK230,.T.)
				(cAliK230)->FILIAL			:= cFilAux
				(cAliK230)->REG				:= "K230"
				(cAliK230)->DT_INI_OP		:= dDtIni
				(cAliK230)->DT_FIN_OP		:= dDtFim
				(cAliK230)->COD_DOC_OP		:= cOP
				(cAliK230)->COD_ITEM		:= aEstrut[1][nX][2]
				(cAliK230)->QTD_ENC			:= nQtdAux
				(cAliK230)->(MsUnLock())
				nRegsto++
			EndIf

		Next nX

		(cAliK230)->(dbGoto(nRecno))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava 0210 do Co-Produto                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		NegEst0210(aEstrut,cAli0210)

	EndIf

	(cAliK230)->(dbSkip())
EndDo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetCoProd  ³Autor ³ TOTVS S/A            ³ Data ³13/10/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a quantidade da Co-producao realizada para a OP    ³±±
±±³          ³ dentro do periodo                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cOP         = Numero da OP                                 ³±±
±±³          ³ cProduto    = Codigo do Produto Produzido                  ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                     ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetCoProd(cOP,cProduto,dDataDe,dDataAte)

Local nQuant		:= 0
Local cQuery		:= ""
Local aArea			:= GetArea()
Local cAliasTmp		:= GetNextAlias()

cQuery := "SELECT SUM(D3_QUANT) AS QUANT, D3_COD, D3_OP "
cQuery += "FROM " + RetSqlName("SD3") + " SD3 JOIN " + RetSqlName("SB1") + " SB1 ON SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND "
cQuery += "SB1.B1_COD = SD3.D3_COD AND SB1.D_E_L_E_T_ = ' ' WHERE "
cQuery += "SD3.D3_FILIAL = '"+xFilial("SD3")+"' AND SD3.D_E_L_E_T_ = ' ' AND SD3.D3_OP = '" + cOP + "' AND "
cQuery += "SD3.D3_CF = 'DE1' AND SD3.D3_COD = '" + cProduto + "' AND SD3.D3_ESTORNO = ' ' AND "
cQuery += "SD3.D3_EMISSAO BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "GROUP BY D3_COD, D3_OP "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

If !(cAliasTmp)->(Eof())
	nQuant := (cAliasTmp)->QUANT
EndIf

(cAliasTmp)->(dbCloseArea())
RestArea(aArea)

Return nQuant

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NegEst0210 ³Autor ³ TOTVS S/A            ³ Data ³13/10/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava o Registro 0210 para os componentes que que sao      ³±±
±±³          ³ negativos na estrutura de um PA                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aEstrut    = Vetor com Comp. Negativos [1] e Comuns [2]    ³±±
±±³          ³ cAli0210   = Alias do arquivo de trabalho O210             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NegEst0210(aEstrut,cAli0210)

Local aArea			:= GetArea()
Local aArea0210		:= (cAli0210)->(GetArea())
Local nFator		:= 0
Local nQtd			:= 1
Local cProduto		:= ""
Local cFilAux		:= ""
Local cChave		:= ""
Local nX, nY

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Soma as "Producoes" e "Co-Producoes"                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aEstrut[1])
	nQtd += If(aEstrut[1][nX][3] < 0, aEstrut[1][nX][3] * -1, aEstrut[1][nX][3])
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o 0210 para "Co-Producoes"                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aEstrut[1])
	cFilAux		:= aEstrut[1][nX][1]
	cProduto	:= aEstrut[1][nX][2]
	cChave		:= cFilAux+aEstrut[1][1][5]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o Fator de Consumo Especifico                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nFator :=  (aEstrut[1][nX][3] * -1) / nQtd

	For nY := 1 to Len(aEstrut[2])
		If !((cAli0210)->(MsSeek(cFilAux+cProduto+aEstrut[2][nY][2])))
			Reclock(cAli0210,.T.)
			(cAli0210)->FILIAL			:= cFilAux
			(cAli0210)->REG				:= "0210"
			(cAli0210)->COD_I_COMP		:= aEstrut[2][nY][2]
			(cAli0210)->QTD_COMP		:= aEstrut[2][nY][3] * nFator
			(cAli0210)->PERDA			:= aEstrut[2][nY][4]
			(cAli0210)->COD_ITEM		:= cProduto
			(cAli0210)->(MsUnLock())
		EndIf
	Next nY
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta os componentes da estrutura da "Producao"         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY := 1 to Len(aEstrut[2])
	If ((cAli0210)->(MsSeek(aEstrut[2][nY][1]+aEstrut[2][nY][5]+aEstrut[2][nY][2])))
		Reclock(cAli0210,.F.)
		(cAli0210)->QTD_COMP := aEstrut[2][nY][3] * (1 / nQtd)
		(cAli0210)->(MsUnLock())
	EndIf
Next nY

RestArea(aArea0210)
RestArea(aArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TrocaTipo  ³Autor ³ TOTVS S/A            ³ Data ³05/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chama o ponto de entrada SPDFIS001 e realiza a troca dos   ³±±
±±³          ³ Tipos de Produto do Sistema X SPED.                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TrocaTipo()

Local aTipo			:= {}
Local cTipo			:= ""
Local nX

If ExistBlock("SPDFIS001")
	aTipo := ExecBlock("SPDFIS001", .F., .F., {aTipo})
EndIf

For nX := 1 to Len(aTipo)
	If !(aTipo[nX][2] $ "07|08|09")
		If "|" $ aTipo[nX][1]
			aTipo[nX][1] := StrTran(aTipo[nX][1],"|","','")
		EndIf
		cTipo		:= "cTipo" + aTipo[nX][2]
		&(cTipo)	:= "'" + aTipo[nX][1] + "'"
	EndIf
Next nX

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ REG0210Mov ³Autor ³ TOTVS S/A            ³ Data ³09/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a gravacao do Registro 0210 com base nos movimentos³±±
±±³          ³ realizados no perido.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliK230   = Alias do arquivo de trabalho K230             ³±±
±±³          ³ cAliK235   = Alias do arquivo de trabalho K235             ³±±
±±³          ³ cAli0210   = Alias do arquivo de trabalho O210             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REG0210Mov(cAliK230,cAliK235,cAli0210,dDataDe,dDataAte)

Local aArea			:= GetArea()
Local aQuant		:= {}
Local nPerda		:= 0
Local lPerdPadr	:= SuperGetMV("MV_BLKPERD",.F.,.F.)
Local cSD4Filial	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no inicio das tabelas                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliK230)->(dbGoTop())
(cAliK235)->(dbGoTop())

dbSelectArea("SD4")
dbSetOrder(2) // D4_FILIAL+D4_OP+D4_COD+D4_LOCAL

cSD4Filial := xFilial("SD4")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Percorre todas as OP's do Registro K230                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !(cAliK230)->(Eof())
	If (cAliK235)->(MsSeek((cAliK230)->(FILIAL+COD_DOC_OP))) // FILIAL+COD_DOC_OP+COD_ITEM

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Percorre o Registro K235 de cada OP do Registro K230     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While (cAliK235)->(FILIAL+COD_DOC_OP) == (cAliK230)->(FILIAL+COD_DOC_OP)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se ha empenho na SD4 para aumentar a precisao,  ³
			//³ caso contrario usa quantidade consumida no periodo.      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SD4->(MsSeek(cSD4Filial+(cAliK235)->(COD_DOC_OP+COD_ITEM)))
				aQuant := GetQtdComp(1,(cAliK235)->FILIAL,(cAliK235)->COD_DOC_OP,(cAliK235)->COD_ITEM,(cAliK230)->QTD_ENC)
			Else
				aQuant := GetQtdComp(2,(cAliK235)->FILIAL,(cAliK235)->COD_DOC_OP,(cAliK235)->COD_ITEM,(cAliK230)->QTD_ENC,(cAliK235)->QTD)
			EndIf
			nPerdMov:= GetPerdMov((cAliK235)->COD_DOC_OP,(cAliK235)->COD_ITEM,dDataDe,dDataAte)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Realiza a gravacao do Registro 0210                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !(cAli0210)->(MsSeek((cAliK230)->(FILIAL+COD_ITEM)+(cAliK235)->(COD_ITEM)))
				Reclock(cAli0210,.T.)
				(cAli0210)->FILIAL			:= (cAliK230)->FILIAL
				(cAli0210)->REG				:= "0210"
				(cAli0210)->COD_ITEM		:= (cAliK230)->COD_ITEM
				(cAli0210)->COD_I_COMP		:= (cAliK235)->COD_ITEM
				(cAli0210)->QTD_CONS		:= aQuant[1]			// Campo Auxiliar
				(cAli0210)->QTD_PROD		:= aQuant[2]			// Campo Auxiliar
				If lPerdPadr
					(cAli0210)->QTD_COMP	:= ((cAli0210)->QTD_CONS - nPerdMov) / (cAli0210)->QTD_PROD
					(cAli0210)->PERDA		:= (nPerdMov/(cAli0210)->QTD_CONS) * 100
				Else
					(cAli0210)->QTD_COMP	:= (cAli0210)->QTD_CONS / (cAli0210)->QTD_PROD
					(cAli0210)->PERDA		:= 0
				EndIf
				(cAli0210)->(MsUnLock())
				nRegsto++
			Else
				If lPerdPadr
					nPerda := ((cAli0210)->PERDA/100)  * (cAli0210)->QTD_COMP //-- Recupera perda em quantidade para não misturar percentuais de OPs distintas
     		   		nPerda += 	nPerdMov //-- Soma quantidade perdida
     		   	EndIf
				
				Reclock(cAli0210,.F.)
				(cAli0210)->QTD_CONS		+= aQuant[1]			// Campo Auxiliar
				(cAli0210)->QTD_PROD		+= aQuant[2]			// Campo Auxiliar
				If lPerdPadr
					(cAli0210)->QTD_COMP	:= ((cAli0210)->QTD_CONS - nPerdMov) / (cAli0210)->QTD_PROD
					(cAli0210)->PERDA		:= (nPerda/(cAli0210)->QTD_CONS) * 100 //-- Converte novamente para percentual
				Else
					(cAli0210)->QTD_COMP		:= (cAli0210)->QTD_CONS / (cAli0210)->QTD_PROD
				endif
				(cAli0210)->(MsUnLock())
			EndIf

			(cAliK235)->(dbSkip())
		EndDo
	EndIf
	(cAliK230)->(dbSkip())
EndDo

RestArea(aArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetQtdComp ³Autor ³ TOTVS S/A            ³ Data ³09/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula a quantidade do componente para a producao do Pai: ³±±
±±³          ³ nTipo = 1 : Baseado no empenho existente (SD4)             ³±±
±±³          ³ nTipo = 2 : Baseado nos movimentos do periodo              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetQtdComp(nTipo,cFilK235,cOP,cComp,nQtdProd,nQtdCons)

Local aArea			:= GetArea()
Local aQuant		:= {0,0} // {"Componente","Produzido"}
Local nQuantOP		:= 0
Local cSD4Filial	:= xFilial("SD4")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Guarda informacoes da Ordem de Producao                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC2")
dbSetOrder(1)
If (SC2->(MsSeek(xFilial("SC2")+cOP)))
	nQuantOP	:= SC2->C2_QUANT
EndIf

If nTipo == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ TIPO 1 - Calculo baseado no empenho existente (SD4)      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While SD4->(cSD4Filial+D4_OP+D4_COD) == cFilK235+cOP+cComp
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desconsidera empenho negativo de estruturas negativas    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD4->D4_QTDEORI > 0
			aQuant[1] += SD4->D4_QTDEORI
		EndIf
		SD4->(dbSkip())
	EndDo
	aQuant[2] := nQuantOP
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ TIPO 2 - Calculo baseado nos movimentos do periodo       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aQuant[1] := nQtdCons
	If nQtdProd > 0
		aQuant[2] := nQtdProd
	Else
		aQuant[2] := nQuantOP
	EndIf
EndIf

RestArea(aArea)

Return aQuant

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ REG0210Ter ³Autor ³ TOTVS S/A            ³ Data ³08/12/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a gravacao do Registro 0210 com base nos movimentos³±±
±±³          ³ das Notas de Entrada - Industrializacao em Terceiros.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAli0210   = Alias do arquivo de trabalho O210             ³±±
±±³          ³ cAliK250   = Alias do arquivo de trabalho K250             ³±±
±±³          ³ cAliK255   = Alias do arquivo de trabalho K255             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function REG0210Ter(cAli0210,cAliK250,cAliK255)

Local aArea		:= GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no inicio das tabelas                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliK250)->(dbGoTop())
(cAliK255)->(dbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Percorre todas as OP's do Registro K250                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !(cAliK250)->(Eof())
	If (cAliK255)->(MsSeek((cAliK250)->(FILIAL+CHAVE))) //"FILIAL+CHAVE+COD_ITEM"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Percorre o Registro K255 de cada Chave do Registro K250  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While (cAliK255)->(FILIAL+CHAVE) == (cAliK250)->(FILIAL+CHAVE)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Realiza a gravacao do Registro 0210                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !(cAli0210)->(MsSeek((cAliK250)->(FILIAL+COD_ITEM)+(cAliK255)->(COD_ITEM)))
				Reclock(cAli0210,.T.)
				(cAli0210)->FILIAL			:= (cAliK250)->FILIAL
				(cAli0210)->REG				:= "0210"
				(cAli0210)->COD_ITEM		:= (cAliK250)->COD_ITEM
				(cAli0210)->COD_I_COMP		:= (cAliK255)->COD_ITEM
				(cAli0210)->QTD_CONS		:= (cAliK255)->QTD			// Campo Auxiliar
				(cAli0210)->QTD_PROD		:= (cAliK250)->QTD			// Campo Auxiliar
				(cAli0210)->QTD_COMP		:= (cAli0210)->QTD_CONS / (cAli0210)->QTD_PROD
				(cAli0210)->PERDA			:= 0
				(cAli0210)->(MsUnLock())
				nRegsto++
			Else
				Reclock(cAli0210,.F.)
				(cAli0210)->QTD_CONS		+= (cAliK255)->QTD			// Campo Auxiliar
				(cAli0210)->QTD_PROD		+= (cAliK250)->QTD			// Campo Auxiliar
				(cAli0210)->QTD_COMP		:= (cAli0210)->QTD_CONS / (cAli0210)->QTD_PROD
				(cAli0210)->(MsUnLock())
			EndIf
			(cAliK255)->(dbSkip())
		EndDo
	EndIf
	(cAliK250)->(dbSkip())
EndDo

RestArea(aArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetAlmTerc ³Autor ³ TOTVS S/A            ³ Data ³21/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os Armazens de Terceiros, caso o cliente utilize o ³±±
±±³          ³ conceito do parametro MV_CONTERC.                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetAlmTerc()

Local cRet			:= "''"
Local lConTerc		:= SuperGetMv("MV_CONTERC",.F.,.F.)
Local cAlmTerc		:= SuperGetMv("MV_ALMTERC",.F.,"")

If lConTerc .And. At("/",cAlmTerc) > 0
	cRet	:= "'" + SubStr(cAlmTerc,1,Len(cAlmTerc)-1) + "'"
	cRet	:= StrTran(cRet,"/","','")
EndIf

Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetTerc    ³Autor ³ TOTVS S/A            ³ Data ³25/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Saldo DE ou Em Terceiros de um  produto.         ³±±
±±³          ³ Esta funcao foi baseada na SaldoTerc (SIGACUSA).           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCod      = Codigo do produto                              ³±±
±±³          ³ cLocal    = Armazem                                        ³±±
±±³          ³ dDataAte  = Data do saldo                                  ³±±
±±³          ³ lSldTesN3 = Considera TES que nao atualiza estoque         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetTerc(cCod,cLocal,dDataAte,lSldTesN3)

Local cQuery		:= ""
Local nPos			:= 0
Local aEmTerc		:= {}
Local aDeTerc		:= {}
Local aArea			:= GetArea()
Local cAliasTmp		:= GetNextAlias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                        OBSERVACAO IMPORTANTE!!!                       ³
//³ --------------------------------------------------------------------- ³
//³ A ordenacao da query nao pode ser alterada, pois as Remessas devem    ³
//³ ser processadas primeiro e na sequencia as Devolucoes. Se alterada o  ³
//³ saldo DE/EM Terceiros ficara incorreto.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery := "SELECT TERCEIRO,B6_IDENT,B6_TPCF,B6_CLIFOR,B6_LOJA, SUM(B6_QUANT) AS B6_QUANT,F4_PODER3,F4_ESTOQUE "
cQuery += "FROM (SELECT 'DE' AS TERCEIRO,B6_TIPO,B6_IDENT,F4_PODER3,B6_TPCF,B6_CLIFOR,B6_LOJA,F4_ESTOQUE, "
cQuery += "(CASE WHEN SF4.F4_PODER3 = 'R' THEN B6_QUANT WHEN SF4.F4_PODER3 = 'D' THEN B6_QUANT*-1 END) B6_QUANT "
cQuery += "FROM "+ RetSqlName("SB6") +" SB6 INNER JOIN "+ RetSqlName("SF4") +" SF4 ON "
cQuery += "SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND "
cQuery += "SF4.F4_CODIGO = SB6.B6_TES AND "
cQuery += "SF4.F4_PODER3 IN ('R','D') AND "
If !lSldTesN3
	cQuery += "SF4.F4_ESTOQUE = 'S' AND "
EndIf
cQuery += "SF4.D_E_L_E_T_ = ' ' "
cQuery += "WHERE SB6.B6_FILIAL = '"+ xFilial("SB6") +"' AND "
cQuery += "SB6.B6_TIPO = 'D' AND "
cQuery += "SB6.B6_PRODUTO = '"+ cCod +"' AND "
cQuery += "SB6.B6_DTDIGIT <= '"+ DtoS(dDataAte) +"' AND "
cQuery += "SB6.D_E_L_E_T_ = ' ' AND "
cQuery += "((SF4.F4_PODER3= 'R' AND SB6.B6_LOCAL = '"+ cLocal +"') OR SF4.F4_PODER3 = 'D') "
cQuery += "UNION ALL SELECT 'EM' AS TERCEIRO,B6_TIPO,B6_IDENT,F4_PODER3,B6_TPCF,B6_CLIFOR,B6_LOJA,F4_ESTOQUE, "
cQuery += "(CASE WHEN SF4.F4_PODER3 = 'R' THEN B6_QUANT WHEN SF4.F4_PODER3 = 'D'  THEN B6_QUANT*-1 END) B6_QUANT "
cQuery += "FROM "+ RetSqlName("SB6") +" SB6 INNER JOIN "+ RetSqlName("SF4") +" SF4 ON "
cQuery += "SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND "
cQuery += "SF4.F4_CODIGO = SB6.B6_TES AND "
cQuery += "SF4.F4_PODER3 IN ('R','D') AND "
If !lSldTesN3
	cQuery += "SF4.F4_ESTOQUE = 'S' AND "
EndIf
cQuery += "SF4.D_E_L_E_T_ = ' ' "
cQuery += "WHERE SB6.B6_FILIAL = '"+ xFilial("SB6") +"' AND "
cQuery += "SB6.B6_TIPO = 'E' AND "
cQuery += "SB6.B6_PRODUTO = '"+ cCod +"' AND "
cQuery += "SB6.B6_DTDIGIT <= '"+ DtoS(dDataAte) +"' AND "
cQuery += "SB6.D_E_L_E_T_ = ' ' AND "
cQuery += "((SF4.F4_PODER3= 'R' AND SB6.B6_LOCAL = '"+ cLocal +"') OR SF4.F4_PODER3 = 'D') "
cQuery += ") SALDO_EM_TERCEIROS "
cQuery += "GROUP BY TERCEIRO, B6_IDENT,B6_TPCF,B6_CLIFOR,B6_LOJA,F4_PODER3,F4_ESTOQUE ORDER BY 1,2,7 DESC"

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

While !(cAliasTmp)->(Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa saldo DE TERCEIROS                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAliasTmp)->TERCEIRO == "DE"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona no aDeTerc apenas o que for Remessa - OP. TRIANGULAR ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cAliasTmp)->F4_PODER3 == "R" .And. aScan(aDeTerc,{|x| x[3] == (cAliasTmp)->B6_IDENT}) == 0
			Aadd(aDeTerc,{If((cAliasTmp)->B6_TPCF == "C","SA1","SA2")+(cAliasTmp)->(B6_CLIFOR+B6_LOJA),;
				(cAliasTmp)->B6_QUANT,;
				(cAliasTmp)->B6_IDENT,;
				(cAliasTmp)->F4_ESTOQUE})
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Subtrai as Devolucoes da quantidade original da Remessa - OP. TRIANGULAR ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (cAliasTmp)->F4_PODER3 == "D"
			nPos := aScan(aDeTerc,{|x| x[3] == (cAliasTmp)->B6_IDENT})
			If nPos > 0
				aDeTerc[nPos][2] += (cAliasTmp)->B6_QUANT
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se Qtd = 0 remove do aDeTerc pois a Devolucao foi atendida ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aDeTerc[nPos][2] <= 0
					ADel(aDeTerc,nPos)
					ASize(aDeTerc,len(aDeTerc)-1)
				EndIf
			EndIf
			nPos := 0
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa saldo EM TERCEIROS                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf (cAliasTmp)->TERCEIRO == "EM"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona no aEmTerc apenas o que for Remessa - OP. TRIANGULAR ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cAliasTmp)->F4_PODER3 == "R" .And. aScan(aEmTerc,{|x| x[3] == (cAliasTmp)->B6_IDENT}) == 0
			Aadd(aEmTerc,{If((cAliasTmp)->B6_TPCF == "C","SA1","SA2")+(cAliasTmp)->(B6_CLIFOR+B6_LOJA),;
				(cAliasTmp)->B6_QUANT,;
				(cAliasTmp)->B6_IDENT,;
				(cAliasTmp)->F4_ESTOQUE})
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Subtrai as Devolucoes da quantidade original da Remessa - OP. TRIANGULAR ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (cAliasTmp)->F4_PODER3 == "D"
			nPos := aScan(aEmTerc,{|x| x[3] == (cAliasTmp)->B6_IDENT})
			If nPos > 0
				aEmTerc[nPos][2] += (cAliasTmp)->B6_QUANT
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se Qtd = 0 remove do aEmTerc pois a Devolucao foi atendida ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aEmTerc[nPos][2] <= 0
					ADel(aEmTerc,nPos)
					ASize(aEmTerc,len(aEmTerc)-1)
				EndIf
			EndIf
			nPos := 0
		EndIf
	EndIf
	(cAliasTmp)->(dbSkip())
EndDo

(cAliasTmp)->(dbCloseArea())
RestArea(aArea)

Return {aEmTerc,aDeTerc}

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetListPrd ³Autor ³ TOTVS S/A            ³ Data ³29/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o arquivo de trabalho contendo a lista de produtos ³±±
±±³          ³ com saldo inicial e se houve movimentacao no periodo.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTmp = Alias do arquivo de trabalho                   ³±±
±±³          ³ dDataAte  = Data do saldo                                  ³±±
±±³          ³ lTerc     = Monta o arquivo de trabalho para terceiros     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GetListPrd(cAliasTmp,dDataAte,dDataDe,lTerc)

Local cQuery		:= ""
Local cArqTmp		:= ""
Local aTam			:= {}
Local aCampos		:= {}
Local cAlmTerc		:= GetAlmTerc()
Local cAliasTRB		:= GetNextAlias()
Local lSldTesN3	    := SuperGetMV("MV_SDTESN3",.F.,0) <> 0
Local dUlmes		:= GetUlMes(dDataAte)
Local cDadosProd 	:=SuperGetMV("MV_ARQPROD",.F.,"SB1")

Default lTerc		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                        OBSERVACAO IMPORTANTE!!!                       ³
//³ --------------------------------------------------------------------- ³
//³ A ordenacao dos registros nao pode ser alterada, pois ao processar o  ³
//³ Reg. K200 espera-se que Produtos com N Armazens estejam sequenciais.  ³
//³ Se a ordenacao for alterada o processamento do K200 ficara incorreto. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query dos produtos que foram movimentados entre dUlmes e dDataAte     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT 'A' QRY,SB9.B9_FILIAL, ('S') AS STATS, SB9.B9_COD, SB9.B9_LOCAL, SB9.B9_DATA, SB9.B9_QINI, SB9.B9_VINI1 "
cQuery += "FROM "+ RetSqlName("SB9") +" SB9 JOIN "+ RetSqlName("SB1") +" SB1 ON "
cQuery += "SB1.B1_FILIAL = '"+ xFilial("SB1") +"' AND SB1.B1_COD = SB9.B9_COD AND SB1.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ.BZ_COD = SB1.B1_COD AND SBZ.D_E_L_E_T_ = ' ' "
EndIf
cQuery += "JOIN "+ RetSqlName("SB2") +" SB2 ON SB2.B2_FILIAL = '"+ xFilial("SB2") +"' AND "
cQuery += "SB2.B2_COD = SB9.B9_COD AND SB2.B2_LOCAL = SB9.B9_LOCAL AND SB2.D_E_L_E_T_ = ' ' WHERE "
// --- Where
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "	
Else
	cQuery += "SB1.B1_TIPO "
EndIF
cQuery += " IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","+cTipo04+","+cTipo05+","+cTipo06+","+cTipo10+") AND "
cQuery += "SB9.D_E_L_E_T_ = ' ' AND SB1.B1_FANTASM <> 'S' AND SB1.B1_CCCUSTO = ' ' AND SB1.B1_COD NOT LIKE 'MOD%' AND "
cQuery += "SB9.B9_LOCAL NOT IN ("+ cAlmTerc +") AND SB9.B9_DATA = (SELECT MAX(SB9B.B9_DATA) B9_DATAMAX "
cQuery += "FROM "+ RetSqlName("SB9") +" SB9B "
cQuery += "WHERE SB9B.B9_FILIAL = '"+ xFilial("SB9") + "' AND SB9B.B9_DATA <> '"+SPACE(TamSX3("B9_DATA")[1])+"' AND SB9B.B9_DATA <= '"+ DtoS(dDataAte)+"' AND SB9B.B9_COD = SB1.B1_COD AND SB9B.B9_LOCAL = SB2.B2_LOCAL AND SB9B.D_E_L_E_T_ = ' ')" 
cQuery	+= "AND SB9.B9_FILIAL = '"+ xFilial("SB9") +"' AND "
If lTerc
	// --- Exist SB6
	cQuery += "(EXISTS(SELECT 1 FROM "+ RetSqlName("SB6") +" SB6 , "+ RetSqlName("SF4") +" SF4 WHERE SB6.B6_FILIAL = '"+ xFilial("SB6") +"' AND "
	cQuery += "SB6.B6_PRODUTO = SB9.B9_COD AND SB6.B6_LOCAL = SB9.B9_LOCAL AND SB6.B6_PODER3 = 'R' AND "
	cQuery += "SB6.B6_EMISSAO <= '"+ DtoS(dDataAte)+"' AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND SF4.F4_CODIGO = SB6.B6_TES AND "
	If !lSldTesN3
		cQuery += "SF4.F4_ESTOQUE = 'S' AND "
	EndIf
	cQuery += "SF4.D_E_L_E_T_ = ' ' AND SB6.D_E_L_E_T_ = ' ')) "
Else
	// --- Exist SD1
	cQuery += "(EXISTS (SELECT 1 FROM "+ RetSqlName("SD1") +" SD1, "+ RetSqlName("SF4") +" SF4 WHERE SD1.D1_FILIAL = '"+ xFilial("SD1") +"' AND "
	cQuery += "SD1.D1_COD = SB9.B9_COD AND SD1.D1_LOCAL = SB9.B9_LOCAL AND SD1.D1_DTDIGIT BETWEEN (SELECT MAX(SB9B.B9_DATA) B9_DATAMAX "
	cQuery += "FROM "+ RetSqlName("SB9") +" SB9B "
	cQuery += "WHERE SB9B.B9_FILIAL = '"+ xFilial("SB9") + "' AND SB9B.B9_DATA <> '"+SPACE(TamSX3("B9_DATA")[1])+"' AND SB9B.B9_DATA <= '"+ DtoS(dDataAte)+"' AND SB9B.B9_COD = SB1.B1_COD AND SB9B.B9_LOCAL = SB2.B2_LOCAL AND SB9B.D_E_L_E_T_ = ' ') AND '"+ DtoS(dDataAte) +"' AND "
	cQuery += "SD1.D1_ORIGLAN <> 'LF' AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND SF4.F4_CODIGO = SD1.D1_TES AND "
	cQuery += "(SF4.F4_ESTOQUE = 'S' "
	If lSldTesN3
		cQuery += "OR (SF4.F4_ESTOQUE = 'N' AND SF4.F4_PODER3 IN ('R','D')) "
	EndIf
	cQuery += ") AND "
	cQuery += "SF4.D_E_L_E_T_ = ' ' AND SD1.D_E_L_E_T_ = ' ' ) "
	// --- Exist SD2
	cQuery += "OR EXISTS (SELECT 1 FROM "+ RetSqlName("SD2") +" SD2, "+ RetSqlName("SF4") +" SF4 WHERE SD2.D2_FILIAL = '"+ xFilial("SD2") +"' AND "
	cQuery += "SD2.D2_COD = SB9.B9_COD AND SD2.D2_LOCAL = SB9.B9_LOCAL AND SD2.D2_EMISSAO BETWEEN (SELECT MAX(SB9B.B9_DATA) B9_DATAMAX "
	cQuery += "FROM "+ RetSqlName("SB9") +" SB9B "
	cQuery += "WHERE SB9B.B9_FILIAL = '"+ xFilial("SB9") + "' AND SB9B.B9_DATA <> '"+SPACE(TamSX3("B9_DATA")[1])+"' AND SB9B.B9_DATA <= '"+ DtoS(dDataAte)+"' AND SB9B.B9_COD = SB1.B1_COD AND SB9B.B9_LOCAL = SB2.B2_LOCAL AND SB9B.D_E_L_E_T_ = ' ')AND '"+ DtoS(dDataAte) +"' AND "
	cQuery += "SD2.D2_ORIGLAN <> 'LF' AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND SF4.F4_CODIGO = SD2.D2_TES AND "
	cQuery += "(SF4.F4_ESTOQUE = 'S' " 
	If lSldTesN3
		cQuery += "OR (SF4.F4_ESTOQUE = 'N' AND SF4.F4_PODER3 IN ('R','D')) "
	EndIf
	cQuery += ") AND "
	cQuery += "SF4.D_E_L_E_T_ = ' ' AND SD2.D_E_L_E_T_ = ' ' ) "
	// --- Exist SD3
	cQuery += "OR EXISTS (SELECT 1 FROM "+ RetSqlName("SD3") +" SD3 WHERE SD3.D3_FILIAL = '"+ xFilial("SD3") +"' AND SD3.D3_COD = SB9.B9_COD AND "
	cQuery += "SD3.D3_LOCAL = SB9.B9_LOCAL AND SD3.D3_EMISSAO BETWEEN (SELECT MAX(SB9B.B9_DATA) B9_DATAMAX "
	cQuery += "FROM "+ RetSqlName("SB9") +" SB9B "
	cQuery += "WHERE SB9B.B9_FILIAL = '"+ xFilial("SB9") + "' AND SB9B.B9_DATA <> '"+SPACE(TamSX3("B9_DATA")[1])+"' AND SB9B.B9_DATA <= '"+ DtoS(dDataAte)+"' AND SB9B.B9_COD = SB1.B1_COD AND SB9B.B9_LOCAL = SB2.B2_LOCAL AND SB9B.D_E_L_E_T_ = ' ') AND '"+ DtoS(dDataAte) +"' "
	cQuery += "AND SD3.D3_ESTORNO = ' ' AND SD3.D_E_L_E_T_ = ' ' )) "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query dos produtos que NAO foram movimentados entre dUlmes e dDataAte ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += "UNION SELECT 'B' QRY, SB9.B9_FILIAL, ('N') AS STATS, SB9.B9_COD, SB9.B9_LOCAL, SB9.B9_DATA, SB9.B9_QINI, SB9.B9_VINI1 "
cQuery += "FROM "+ RetSqlName("SB9") +" SB9 JOIN "+ RetSqlName("SB1") +" SB1 ON "
cQuery += "SB1.B1_FILIAL = '"+ xFilial("SB1") +"' AND SB1.B1_COD = SB9.B9_COD AND SB1.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ.BZ_COD = SB1.B1_COD AND SBZ.D_E_L_E_T_ = ' ' "
EndIf
cQuery += "JOIN "+ RetSqlName("SB2") +" SB2 ON SB2.B2_FILIAL = '"+ xFilial("SB2") +"' AND "
cQuery += "SB2.B2_COD = SB9.B9_COD AND SB2.B2_LOCAL = SB9.B9_LOCAL AND SB2.D_E_L_E_T_ = ' ' WHERE "
// --- Where
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "	
Else
	cQuery += "SB1.B1_TIPO "
EndIF
cQuery += " IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","+cTipo04+","+cTipo05+","+cTipo06+","+cTipo10+") AND "
cQuery += "SB9.D_E_L_E_T_ = ' ' AND SB1.B1_FANTASM <> 'S' AND SB1.B1_CCCUSTO = ' ' AND SB1.B1_COD NOT LIKE 'MOD%' AND "
cQuery += "SB9.B9_LOCAL NOT IN ("+ cAlmTerc +") AND SB9.B9_DATA = (SELECT MAX(SB9B.B9_DATA) B9_DATAMAX "
cQuery += "FROM "+ RetSqlName("SB9") +" SB9B "
cQuery += "WHERE SB9B.B9_FILIAL = '"+ xFilial("SB9") + "' AND  SB9.B9_DATA <> '"+SPACE(TamSX3("B9_DATA")[1])+"' AND SB9B.B9_DATA <= '"+ DtoS(dDataAte)+"' AND SB9B.B9_COD = SB1.B1_COD AND SB9B.B9_LOCAL = SB2.B2_LOCAL AND SB9B.D_E_L_E_T_ = ' ')"  
cQuery	+= "AND SB9.B9_FILIAL = '"+ xFilial("SB9") +"' AND "
If lTerc
	// --- Exist SB6
	cQuery += "(NOT EXISTS(SELECT 1 FROM "+ RetSqlName("SB6") +" SB6 , "+ RetSqlName("SF4") +" SF4 WHERE SB6.B6_FILIAL = '"+ xFilial("SB6") +"' AND "
	cQuery += "SB6.B6_PRODUTO = SB9.B9_COD AND SB6.B6_LOCAL = SB9.B9_LOCAL AND SB6.B6_PODER3 = 'R' AND "
	cQuery += "SB6.B6_EMISSAO <= '"+ DtoS(dDataAte) +"' AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND SF4.F4_CODIGO = SB6.B6_TES AND "
	If !lSldTesN3
		cQuery += "SF4.F4_ESTOQUE = 'S' AND "
	EndIf
	cQuery += "SF4.D_E_L_E_T_ = ' ' AND SB6.D_E_L_E_T_ = ' ')) "
Else
	// --- Exist SD1
	cQuery += "(NOT EXISTS (SELECT 1 FROM "+ RetSqlName("SD1") +" SD1, "+ RetSqlName("SF4") +" SF4 WHERE SD1.D1_FILIAL = '"+ xFilial("SD1") +"' AND "
	cQuery += "SD1.D1_COD = SB9.B9_COD AND SD1.D1_LOCAL = SB9.B9_LOCAL AND SD1.D1_DTDIGIT BETWEEN (SELECT MAX(SB9B.B9_DATA) B9_DATAMAX "
	cQuery += "FROM "+ RetSqlName("SB9") +" SB9B "
	cQuery += "WHERE SB9B.B9_FILIAL = '"+ xFilial("SB9") + "' AND SB9B.B9_DATA <> '"+ Space(TamSX3("B9_DATA")[1]) +"' AND SB9B.B9_DATA <= '"+ DtoS(dDataAte)+"' AND SB9B.B9_COD = SB1.B1_COD AND SB9B.B9_LOCAL = SB2.B2_LOCAL AND SB9B.D_E_L_E_T_ = ' ') AND '"+ DtoS(dDataAte) +"' AND "
	cQuery += "SD1.D1_ORIGLAN <> 'LF' AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND SF4.F4_CODIGO = SD1.D1_TES AND "
	cQuery += "(SF4.F4_ESTOQUE = 'S' "
	If lSldTesN3
		cQuery += "OR (SF4.F4_ESTOQUE = 'N' AND SF4.F4_PODER3 IN ('R','D') ) "
	EndIf
	cQuery += ") AND "
	cQuery += "SF4.D_E_L_E_T_ = ' ' AND SD1.D_E_L_E_T_ = ' ' ) "
	// --- Exist SD2
	cQuery += "AND NOT EXISTS (SELECT 1 FROM "+ RetSqlName("SD2") +" SD2, "+ RetSqlName("SF4") +" SF4 WHERE SD2.D2_FILIAL = '"+ xFilial("SD2") +"' AND "
	cQuery += "SD2.D2_COD = SB9.B9_COD AND SD2.D2_LOCAL = SB9.B9_LOCAL AND SD2.D2_EMISSAO BETWEEN (SELECT MAX(SB9B.B9_DATA) B9_DATAMAX "
	cQuery += "FROM "+ RetSqlName("SB9") +" SB9B "
	cQuery += "WHERE SB9B.B9_FILIAL = '"+ xFilial("SB9") + "' AND SB9B.B9_DATA <> '"+ Space(TamSX3("B9_DATA")[1]) +"' AND SB9B.B9_DATA <= '"+ DtoS(dDataAte)+"' AND SB9B.B9_COD = SB1.B1_COD AND SB9B.B9_LOCAL = SB2.B2_LOCAL AND SB9B.D_E_L_E_T_ = ' ') AND '"+ DtoS(dDataAte) +"' AND "
	cQuery += "SD2.D2_ORIGLAN <> 'LF' AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND SF4.F4_CODIGO = SD2.D2_TES AND "
	cQuery += "(SF4.F4_ESTOQUE = 'S' " 
	If lSldTesN3
		cQuery += "OR (SF4.F4_ESTOQUE = 'N' AND SF4.F4_PODER3 IN ('R','D') ) "
	EndIf
	cQuery += ") AND "
	cQuery += "SF4.D_E_L_E_T_ = ' ' AND SD2.D_E_L_E_T_ = ' ' ) "
	// --- Exist SD3
	cQuery += "AND NOT EXISTS (SELECT 1 FROM "+ RetSqlName("SD3") +" SD3 WHERE SD3.D3_FILIAL = '"+ xFilial("SD3") +"' AND SD3.D3_COD = SB9.B9_COD AND "
	cQuery += "SD3.D3_LOCAL = SB9.B9_LOCAL AND SD3.D3_EMISSAO BETWEEN (SELECT MAX(SB9B.B9_DATA) B9_DATAMAX "
	cQuery += "FROM "+ RetSqlName("SB9") +" SB9B "
	cQuery += "WHERE SB9B.B9_FILIAL = '"+ xFilial("SB9") + "'  AND SB9B.B9_DATA <= '"+ DtoS(dDataAte)+"' AND SB9B.B9_COD = SB1.B1_COD AND SB9B.B9_LOCAL = SB2.B2_LOCAL AND SB9B.D_E_L_E_T_ = ' ')AND '"+ DtoS(dDataAte) +"' "
	cQuery += "AND SD3.D3_ESTORNO = ' ' AND SD3.D_E_L_E_T_ = ' ' )) "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query dos produtos incluidos via Saldo Inicial durante o periodo      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += "UNION "
cQuery += "SELECT 'C' QRY, SB9INI.B9_FILIAL,('S') AS STATS,SB9INI.B9_COD,SB9INI.B9_LOCAL,SB9INI.B9_DATA,SB9INI.B9_QINI,SB9INI.B9_VINI1 "
cQuery += "		FROM "+ RetSqlName("SB9") +" SB9INI " 
cQuery += "JOIN "+ RetSqlName("SB1") +" SB1 ON SB1.B1_FILIAL = '"+ xFilial("SB1") +"' "
cQuery += "		AND SB1.B1_COD = SB9INI.B9_COD " 
cQuery += "		AND SB1.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ.BZ_COD = SB1.B1_COD AND SBZ.D_E_L_E_T_ = ' ' "
EndIf
cQuery += "WHERE SB9INI.B9_FILIAL = '"+ xFilial("SB9") +"' "
cQuery += "		AND SB9INI.B9_DATA <= '"+ DtoS(dDataAte) +"' "
cQuery += "		AND SB9INI.B9_LOCAL NOT IN ("+ cAlmTerc +") "
cQuery += "		AND SB9INI.D_E_L_E_T_ = ' ' "
cQuery += "		AND SB1.B1_COD NOT LIKE 'MOD%' AND "
cQuery += "NOT EXISTS (SELECT 1 FROM "+ RetSqlName("SB9") +" SB9 WHERE  SB9.B9_FILIAL = '"+xFilial('SB9')+"' AND 
cQuery +="				SB9.B9_COD = SB9INI.B9_COD   AND
cQuery +="				SB9.B9_LOCAL = SB9INI.B9_LOCAL AND
cQuery +="				SB9.B9_DATA <> '"+ Space(TamSX3("B9_DATA")[1]) +"' AND SB9.B9_DATA <= '"+ DtoS(dDataAte) +"') AND "
																	 
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "	
Else
	cQuery += "SB1.B1_TIPO "
EndIF
cQuery += "		IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","+cTipo04+","+cTipo05+","+cTipo06+","+cTipo10+") "
cQuery += "		AND SB1.B1_FANTASM <> 'S' "
cQuery += "		AND SB1.B1_CCCUSTO = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query de produtos com saldo gerado no MATA103, tem SB2 mas nao tem SB9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += "UNION "
cQuery += "SELECT 'D' QRY, SB2.B2_FILIAL,('S') AS STATS,SB2.B2_COD,SB2.B2_LOCAL,SB9.B9_DATA,SB9.B9_QINI,SB9.B9_VINI1 "
cQuery += "FROM "+ RetSqlName("SB2") +" SB2 "
cQuery += "JOIN "+ RetSqlName("SB1") +" SB1 ON SB1.B1_FILIAL = '"+ xFilial("SB1") +"' "
cQuery += "AND SB1.B1_COD = SB2.B2_COD " 
cQuery += "AND SB1.D_E_L_E_T_ = ' ' "
cQuery += "LEFT JOIN "+ RetSqlName("SB9") +" SB9 ON SB9.B9_FILIAL = '"+ xFilial("SB9") +"' AND SB9.B9_COD = SB2.B2_COD AND "
cQuery += "SB9.B9_LOCAL = SB2.B2_LOCAL AND  SB9.B9_DATA <= '"+ DtoS(dDataAte) +"'  AND SB9.D_E_L_E_T_ = ' ' "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' AND SBZ.BZ_COD = SB1.B1_COD AND SBZ.D_E_L_E_T_ = ' ' "
EndIf
cQuery += "WHERE SB2.B2_FILIAL = '"+ xFilial("SB2") +"' AND "
If cDadosProd == 'SBZ' .And. lCpoBZTP
	cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "	
Else
	cQuery += "SB1.B1_TIPO "
EndIF
cQuery += " IN ("+cTipo00+","+cTipo01+","+cTipo02+","+cTipo03+","+cTipo04+","+cTipo05+","+cTipo06+","+cTipo10+") AND "
cQuery += "SB2.D_E_L_E_T_ = ' ' AND SB1.B1_FANTASM <> 'S' AND SB1.B1_CCCUSTO = ' ' AND "
cQuery += "SB1.B1_COD NOT LIKE 'MOD%' AND SB2.B2_LOCAL NOT IN ("+ cAlmTerc +") AND SB9.B9_DATA IS NULL "

// --- Order
cQuery += "ORDER BY 2,4,5"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTRB,.T.,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Arquivo de Trabalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam := TamSX3("B9_FILIAL")
Aadd(aCampos,{"B9_FILIAL",aTam[3],aTam[1],aTam[2]})

Aadd(aCampos,{"STATS","C",1,0})

aTam := TamSX3("B9_COD")
Aadd(aCampos,{"B9_COD",aTam[3],aTam[1],aTam[2]})

aTam := TamSX3("B9_LOCAL")
Aadd(aCampos,{"B9_LOCAL",aTam[3],aTam[1],aTam[2]})

aTam := TamSX3("B9_DATA")
Aadd(aCampos,{"B9_DATA",aTam[3],aTam[1],aTam[2]})

aTam := TamSX3("B9_QINI")
Aadd(aCampos,{"B9_QINI",aTam[3],aTam[1],aTam[2]})

cArqTmp := CriaTrab(,.F.)
DbCreate(cArqTmp,aCampos,'SQLITE_SYS')
cAliasTmp := cArqTmp
DbUseArea(.T.,'SQLITE_SYS',cArqTmp,cAliasTmp,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Arquivo de Trabalho com os dados da Query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !(cAliasTRB)->(Eof())
    RecLock(cAliasTmp,.T.)
    (cAliasTmp)->B9_FILIAL	:= (cAliasTRB)->B9_FILIAL
    (cAliasTmp)->STATS		:= (cAliasTRB)->STATS
    (cAliasTmp)->B9_COD		:= (cAliasTRB)->B9_COD
    (cAliasTmp)->B9_LOCAL	:= (cAliasTRB)->B9_LOCAL
    (cAliasTmp)->B9_DATA	:= StoD((cAliasTRB)->B9_DATA)
    (cAliasTmp)->B9_QINI	:= (cAliasTRB)->B9_QINI
    (cAliasTmp)->(MsUnLock())
	(cAliasTRB)->(DbSkip())
EndDo
(cAliasTRB)->(dbCloseArea())
(cAliasTmp)->(dbGoTop())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CalcThread ³Autor ³ TOTVS S/A            ³ Data ³30/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o Range de produtos de cada Thread que sera        ³±±
±±³          ³ processada.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTmp = Alias do arquivo de trabalho                   ³±±
±±³          ³ nThreads  = Numero de Threads                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CalcThread(cAliasTmp,nThreads)

Local nNumRec		:= 0
Local nTotRec		:= 0
Local nX			:= 0
Local nAuxIni		:= 1
Local nAuxFim		:= 0
Local cProd			:= ""
Local aThrAux		:= {}
Local aRet			:= {}

nTotRec := (cAliasTmp)->(LastRec())
nNumRec := Int(nTotRec / nThreads)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Ranges                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nThreads
	nAuxIni += nAuxFim
	nAuxFim += nNumRec
	Aadd(aThrAux,{nAuxIni,nAuxFim})
Next nX

If nThreads > 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta o RECNO da ultima Thread                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aThrAux[Len(aThrAux)][2] < nTotRec
		aThrAux[Len(aThrAux)][2] := nTotRec
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta o RECNO de cada Thread, pois Produtos com saldo     ³
	//³ em mais de um Armazem devem ser processados dentro de uma  ³
	//³ uma mesma Thread, caso contrario o resultado ficara errado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to nThreads
		// Recno inicial da Thread
		If nX == 1
			nAuxIni := aThrAux[nX][1]
		Else
			nAuxIni := aThrAux[nX-1][2] + 1
		EndIf
		(cAliasTmp)->(dbGoto(aThrAux[nX][2]))
		While !(cAliasTmp)->(Eof())
			cProd := (cAliasTmp)->B9_COD
			// Recno final da Thread
			nAuxFim := (cAliasTmp)->(Recno())
			(cAliasTmp)->(dbSkip())
			If cProd <> (cAliasTmp)->B9_COD
				Exit
			EndIf
		EndDo
		// Adiciona aRet
		If nX == 1
		 	Aadd(aRet,{nAuxIni,nAuxFim})
		Else
			Aadd(aRet,{aRet[nx-1][2]+1,nAuxFim})
		EndIf

		// Verifica se o ultimo Recno da Thread e igual ao total de recnos
		If nAuxFim == nTotRec
			Exit
		EndIf
	Next nX
	If Len(aRet)<> nThreads
		nThreads:= Len(aRet)
	EndIf
EndIf

If nThreads < 2 .And. Len(aRet) == 0
	Aadd(aRet,{nAuxIni,nAuxFim})
EndIf

(cAliasTmp)->(dbGoTop())

Return aRet




/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
|	REGISTRO H010: INVENTÁRIO.																							|
\	Tratamento destinado a geração de arquivo Bloco H010 															/
|	Este registro deve ser informado para discriminar os itens existentes no estoque.							|
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ REGH010        ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro H010           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTRB   = Alias do arquivo de trabalho do Bloco         ³±±
±±³          ³ dDataDe     = Data Inicial da Apuracao                      ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPDBlocH(cAliBLH,dDataDe,dDataAte)

/*Local cError	:= ""
Local aRecTHRs	:= {}
Local lRet		:= .T.
Local cAliProp	:= GetNextAlias()
Local cAliTerc	:= GetNextAlias()
Local nThread	:= If(SuperGetMV("MV_BLKMTHR",.F.,1) > 20, 20, SuperGetMV("MV_BLKMTHR",.F.,1))
Local nX

Private cName	:= "JobBlocoH"
Private oIpc
Private aIndTRB := {}
// Incluir função para criar arquivo TRB

Aadd(aIndTRB,BLHCriaTRB("H010",@cAliBLH))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o arquivo com os produtos que serao processados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Conout("###### Bloco H|00: Lista SLD Proprio : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
BLHListPrd(@cAliProp,dDataAte)
Conout("###### Bloco H|00: Lista SLD Terceiro: " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()))
BLHListPrd(@cAliTerc,dDataAte,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula os melhores RECNOs para cada Thread           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRecTHRs := BLHThread(cAliProp,@nThread)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara o Multi-Thread                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oIPC := FWIPCWait():New(cName,10000)
oIPC:SetThreads(nThread)
oIPC:SetEnvironment(cEmpAnt,cFilAnt)
oIPC:Start("JobBlocoH") 		// Funcao que vai rodar em Thread
oIPC:SetNoErrorStop(.T.)	//Se der erro em alguma thread sai imadiatamente

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre as Threads                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nX := 1 To nThread
	lRet := oIpc:Go(nX,cName,{cAliBLH,aIndTRB[1][1]},cAliProp,cAliTerc,dDataAte,aRecTHRs[nX][1],aRecTHRs[nX][2])
	If !lRet
		Exit
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza o Multi-Thread                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oIPC:Stop()
cError := oIPC:GetError()
FreeObj(oIpc)

If !Empty(cError)
	Help(,,"ERROR",,cError,1,0)
EndIf

(cAliProp)->(dbCloseArea())
Ferase((cAliProp)+GetDBExtension())

(cAliTerc)->(dbCloseArea())
Ferase((cAliTerc)+GetDBExtension())

Return aIndTRB*/

 BlocoH460(dDataAte,@cAliBLH)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ JobBlocoH        ³ Autor ³ Materiais        ³ Data ³ 30/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela gravacao do Registro H010           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nThread     = Numero da Thread em Execucao                  ³±±
±±³          ³ cName       = Controle interno                              ³±±
±±³          ³ aAliH010    = Alias do arquivo H010 / Indice do H010        ³±±
±±³          ³ cAliasTmp   = Alias TRB de produtos a processar (Proprio)   ³±±
±±³          ³ cAliTerc    = Alias TRB de produtos a processar (Terceiros) ³±±
±±³          ³ dDataAte    = Data Final da Apuracao                        ³±±
±±³          ³ nRecIni     = Recno inicial a processar                     ³±±
±±³          ³ nRecFin     = Recno final a processar                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function JobBlocoH(nThread,cName,aAliH010,cAliasTmp,cAliTerc,dDataAte,nRecIni,nRecFin)

Local nSaldo		:= 0
Local nX			:= 0
Local nValTot		:= 0
Local cProdAnt	:= ""
Local cProdAtu	:= ""
Local cUmAnt		:= ""
Local cContAnt	:= ""
Local cContAtu	:= ""
Local cPicAnt	 	:= ""
Local cPicAtu		:= ""
Local cOriAtu	 	:= ""
Local cClasAnt	:= ""
Local cClasAtu	:= ""
Local cCampoB1BZ	:= ""
Local cJoinB1BZ	:= ""
Local aTerc		:= {}
Local aEmTerc	:= {}
Local aDeTerc	:= {}
Local aSalAtu   := {}
Local lSldTesN3	:= SuperGetMV("MV_SDTESN3",.F.,0) <> 0
Local cAliBLH	:= aAliH010[1]
Local cSB9Filial:= xFilial("SB9")
Local cLocProc	:= GetMvNNR('MV_LOCPROC','99')
Local cMVARQPROD	:= SuperGetMV("MV_ARQPROD",.F.,"SB1")

DbUseArea(.T.,,cAliasTmp,cAliasTmp,.T.,.T.)
DbUseArea(.T.,,cAliTerc,cAliTerc,.T.,.T.)
DbUseArea(.T.,,cAliBLH,cAliBLH,.T.)
DBSetIndex(aAliH010[2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no RECNO Inicial ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliasTmp)->(dbGoto(nRecIni))

Conout("###### Bloco H|01: Inicio SLD Proprio  : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()) + " - Thread: "+Alltrim(Str(nThread)))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa Saldo de Propriedade do Informante no Informante: IND_EST = 0   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cProdAtu := (cAliasTmp)->B9_COD
cUmAtu   := (cAliasTmp)->B1_UM
cContAtu := (cAliasTmp)->B1_CONTA
cPicAtu  := (cAliasTmp)->B1_PICM
cOriAtu  := (cAliasTmp)->B1_ORIGEM
cClasAtu := (cAliasTmp)->B1_CLASFIS

While !(cAliasTmp)->(Eof()) .And. !(cAliasTmp)->(Recno()) > nRecFin
	If cProdAtu == (cAliasTmp)->B9_COD
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Roda a CALCEST apenas quando o produto foi movimentado entre o ultimo  ³
		//³ fechamento de estoque e a data final de processamento do Bloco K       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cAliasTmp)->STATS == "S" .Or. (cAliasTmp)->B9_LOCAL == cLocProc
			aSalAtu := CalcEst((cAliasTmp)->B9_COD,(cAliasTmp)->B9_LOCAL,dDataAte+1,Nil,lSldTesN3)
			nSaldo  += aSalAtu[1]
			nValTot += aSalAtu[2]
		ElseIf (cAliasTmp)->STATS == "N"
			nSaldo  += (cAliasTmp)->B9_QINI
			nValTot += (cAliasTmp)->B9_VINI1
		ElseIf (cAliasTmp)->STATS == "P" .And. (cAliasTmp)->B9_QINI > 0
			nSaldo  += (cAliasTmp)->B9_QINI
			nValTot += (cAliasTmp)->B9_CM1
		EndIf

		(cAliasTmp)->(dbSkip())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quando mudar o produto, grava o registro ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cProdAtu <> (cAliasTmp)->B9_COD
			cProdAnt := cProdAtu
			cUmAnt   := cUmAtu
			cContAnt := cContAtu
			cPicAnt  := cPicAtu
			cOriAnt  := cOriAtu
			cClasAnt := cClasAtu
			cProdAtu := (cAliasTmp)->B9_COD
			cUmAtu   := (cAliasTmp)->B1_UM
			cContAtu := (cAliasTmp)->B1_CONTA
			cPicAtu  := (cAliasTmp)->B1_PICM
			cOriAtu  := (cAliasTmp)->B1_ORIGEM
			cClasAtu := (cAliasTmp)->B1_CLASFIS
			If !nSaldo == 0
				Reclock(cAliBLH,.T.)
				(cAliBLH)->FILIAL		:= cSB9Filial
				(cAliBLH)->REG			:= "H010"
				(cAliBLH)->COD_ITEM  	:= cProdAnt
				(cAliBLH)->UNID			:= cUmAnt
				(cAliBLH)->QTD			:= nSaldo
				(cAliBLH)->VL_UNIT  	:= Round(nValTot / nSaldo,6)
				(cAliBLH)->VL_ITEM 		:= nValTot
				(cAliBLH)->VL_ITEM_IR	:= nValTot
				(cAliBLH)->IND_PROP		:= "0"
				(cAliBLH)->COD_PART		:= " "
				(cAliBLH)->COD_CTA		:= cContAnt
				(cAliBLH)->ALQ_PICM		:= cPicAnt
				(cAliBLH)->COD_ORIG		:= cOriAnt
				(cAliBLH)->CL_CLASS		:= cClasAnt
				(cAliBLH)->(MsUnLock())
			EndIf

			nSaldo := 0
			nValTot:= 0
		EndIf
	EndIf
EndDo

Conout("###### Bloco H|02: Inicio SLD Terceiro : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()) + " - Thread: "+Alltrim(Str(nThread)))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa Saldo DE e EM Terceiros para gravacao de IND_EST 1 e 2         ³
//³ ----------------------------------------------------------------------- ³
//³ O processamento fica fora do loop principal pois depende da gravacao do ³
//³ IND_EST = 0, pois a CALCEST retorna a QTDE somando o saldo DE TERCEIROS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliTerc)->(dbGoto(nRecIni))
While !(cAliTerc)->(EOF()) .And. !(cAliTerc)->(Recno()) > nRecFin
	If !((cAliTerc)->STATS == "S")
		(cAliTerc)->(dbSkip())
		Loop
	EndIf

	If cMVARQPROD == "SB1"
		cCampoB1BZ := "%SB1.B1_UM, SB1.B1_CONTA, SB1.B1_PICM, SB1.B1_ORIGEM, SB1.B1_CLASFIS, %"

		cJoinB1BZ := "%LEFT JOIN " +RetSQLName("SB1") + " SB1 ON "
		cJoinB1BZ += "SB1.D_E_L_E_T_ = ' 'AND SB1.B1_FANTASM <> 'S' AND SB1.B1_FILIAL = '" +xFilial("SB1") +"' AND "
		cJoinB1BZ += "SB1.B1_COD = SB6R.B6_PRODUTO%"
	ElseIf cMVARQPROD == "SBZ"
		cCampoB1BZ := "%SBZ.BZ_UM B1_UM, SBZ.BZ_CONTA B1_CONTA, SBZ.BZ_PICM B1_PICM, SBZ.BZ_ORIGEM B1_ORIGEM, "
		cCampoB1BZ += "SBZ.BZ_CLASFIS B1_CLASFIS, %"

		cJoinB1BZ := "%LEFT JOIN " +RetSQLName("SBZ") + " SBZ ON "
		cJoinB1BZ += "SBZ.D_E_L_E_T_ = ' ' AND SBZ.BZ_FANTASM <> 'S' AND SBZ.BZ_FILIAL = '" +xFilial("SBZ") +"' AND "
		cJoinB1BZ += "SBZ.B1_COD = SB6R.B6_PRODUTO%"
	Endif

	BeginSQL Alias "SB6TERC"

		SELECT SB6R.B6_TIPO, SB6R.B6_IDENT, SB6R.B6_PODER3, SB6R.B6_TPCF,
			SB6R.B6_CLIFOR, SB6R.B6_LOJA, %Exp:cCampoB1BZ%
			SB6R.B6_QUANT - ISNULL(SUM(SB6D.B6_QUANT),0) B6_QUANT,
			SB6R.B6_CUSTO1 - ISNULL(SUM(SB6D.B6_CUSTO1),0) B6_CUSTO1
		FROM %Table:SB6% SB6R
		%Exp:cJoinB1BZ%
		LEFT JOIN %Table:SB6% SB6D ON
			SB6D.%NotDel% AND SB6D.B6_FILIAL = %xFilial:SB6% AND SB6D.B6_PRODUTO = SB6R.B6_PRODUTO AND
			SB6D.B6_TIPO = SB6R.B6_TIPO AND SB6D.B6_IDENT = SB6R.B6_IDENT AND SB6D.B6_PODER3 = 'D' AND
			SB6D.B6_DTDIGIT <= %Exp:DToS(dDataAte)% AND SB6R.B6_ESTOQUE <> %Exp:Iif(lSldTesN3,' ','N')%
		WHERE SB6R.%NotDel% AND SB6R.B6_FILIAL = %xFilial:SB6% AND SB6R.B6_PRODUTO = %Exp:(cAliTerc)->B9_COD% AND
			SB6R.B6_LOCAL = %Exp:(cAliTerc)->B9_LOCAL% AND SB6R.B6_DTDIGIT <= %Exp:DToS(dDataAte)% AND SB6R.B6_PODER3 = 'R' AND
			SB6R.B6_ESTOQUE <> %Exp:Iif(lSldTesN3,' ','N')%
		GROUP BY SB6R.B6_TIPO, SB6R.B6_IDENT, SB6R.B6_PODER3, SB6R.B6_TPCF, SB6R.B6_CLIFOR, SB6R.B6_LOJA,
			%Exp:cCampoB1BZ% SB6R.B6_QUANT, SB6R.B6_CUSTO1
		HAVING SB6R.B6_QUANT - ISNULL(SUM(SB6D.B6_QUANT),0) > 0

	EndSQL

	While !SB6TERC->(EOF())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Saldo EM TERCEIROS para gravacao de IND_EST 1 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SB6TERC->B6_TIPO == "E"
			If !(cAliBLH)->(MsSeek(cSB9Filial+(cAliTerc)->B9_COD+"1"+(Iif(SB6TERC->B6_TPCF == "C","SA1","SA2")+SB6TERC->(B6_CLIFOR+B6_LOJA))))
				Reclock(cAliBLH,.T.)
				(cAliBLH)->FILIAL			:= cSB9Filial
				(cAliBLH)->REG			:= "H010"
				(cAliBLH)->COD_ITEM  	:= (cAliTerc)->B9_COD
				(cAliBLH)->UNID			:= SB6TERC->B1_UM
				(cAliBLH)->QTD			:= SB6TERC->B6_QUANT
				(cAliBLH)->VL_UNIT  		:= Round(SB6TERC->(B6_CUSTO1/B6_QUANT),6)
				(cAliBLH)->VL_ITEM 		:= Round(SB6TERC->B6_CUSTO1,2)
				(cAliBLH)->VL_ITEM_IR	:= Round(SB6TERC->B6_CUSTO1,2)
				(cAliBLH)->IND_PROP		:= "1"
				(cAliBLH)->COD_PART		:= (Iif(SB6TERC->B6_TPCF == "C","SA1","SA2")+SB6TERC->(B6_CLIFOR+B6_LOJA))
				(cAliBLH)->COD_CTA		:= SB6TERC->B1_CONTA
				(cAliBLH)->ALQ_PICM		:= SB6TERC->B1_PICM
				(cAliBLH)->COD_ORIG		:= SB6TERC->B1_ORIGEM
				(cAliBLH)->CL_CLASS		:= SB6TERC->B1_CLASFIS
				(cAliBLH)->(MsUnLock())
			Else
				If ((cAliBLH)->QTD + SB6TERC->B6_QUANT) <= 0
					Reclock(cAliBLH,.F.)
					DbDelete()
					(cAliBLH)->(MsUnLock())
				Else
					Reclock(cAliBLH,.F.)
					(cAliBLH)->QTD			+= SB6TERC->B6_QUANT
					(cAliBLH)->VL_ITEM 		+= Round(SB6TERC->B6_CUSTO1,2)
					(cAliBLH)->VL_ITEM_IR	+= Round(SB6TERC->B6_CUSTO1,2)
					(cAliBLH)->(MsUnLock())
				EndIf
			EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Saldo DE TERCEIROS para gravacao de IND_EST 2 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf SB6TERC->B6_TIPO == "D" //-- De terceiros
			If (cAliBLH)->(MsSeek(cSB9Filial+(cAliTerc)->B9_COD+"0"))
				If (cAliBLH)->QTD - SB6TERC->B6_QUANT <= 0
					Reclock(cAliBLH,.F.)
					DbDelete()
					(cAliBLH)->(MsUnLock())
				Else
					Reclock(cAliBLH,.F.)
					(cAliBLH)->QTD 			-= SB6TERC->B6_QUANT
					(cAliBLH)->VL_ITEM 		-= Round(SB6TERC->B6_CUSTO1,2)
					(cAliBLH)->VL_ITEM_IR	-= Round(SB6TERC->B6_CUSTO1,2)
					(cAliBLH)->(MsUnLock())
				EndIf
			EndIf
			If !(cAliBLH)->(MsSeek(cSB9Filial+(cAliTerc)->B9_COD+"2"+(Iif(SB6TERC->B6_TPCF == "C","SA1","SA2")+SB6TERC->(B6_CLIFOR+B6_LOJA))))
				Reclock(cAliBLH,.T.)
				(cAliBLH)->FILIAL			:= cSB9Filial
				(cAliBLH)->REG			:= "H010"
				(cAliBLH)->COD_ITEM  	:= (cAliTerc)->B9_COD
				(cAliBLH)->UNID			:= SB6TERC->B1_UM
				(cAliBLH)->QTD			:= SB6TERC->B6_QUANT
				(cAliBLH)->VL_UNIT  		:= Round(SB6TERC->B6_CUSTO1/SB6TERC->B6_QUANT,6)
				(cAliBLH)->VL_ITEM 		:= Round(SB6TERC->B6_CUSTO1,2)
				(cAliBLH)->VL_ITEM_IR	:= Round(SB6TERC->B6_CUSTO1,2)
				(cAliBLH)->IND_PROP		:= "2"
				(cAliBLH)->COD_PART		:= SB6TERC->(Iif(B6_TPCF == "C","SA1","SA2")+SB6TERC->(B6_CLIFOR+B6_LOJA))
				(cAliBLH)->COD_CTA		:= SB6TERC->B1_CONTA
				(cAliBLH)->ALQ_PICM		:= SB6TERC->B1_PICM
				(cAliBLH)->COD_ORIG		:= SB6TERC->B1_ORIGEM
				(cAliBLH)->CL_CLASS		:= SB6TERC->B1_CLASFIS
				(cAliBLH)->(MsUnLock())
			Else
				If ((cAliBLH)->QTD + SB6TERC->B6_QUANT) <= 0
					Reclock(cAliBLH,.F.)
					DbDelete()
					(cAliBLH)->(MsUnLock())
				Else
					Reclock(cAliBLH,.F.)
					(cAliBLH)->QTD			+= SB6TERC->B6_QUANT
					(cAliBLH)->VL_ITEM 		+= Round(SB6TERC->B6_CUSTO1,2)
					(cAliBLH)->VL_ITEM_IR 	+= Round(SB6TERC->B6_CUSTO1,2)
					(cAliBLH)->(MsUnLock())
				EndIf
			EndIf
		EndIf

		SB6TERC->(dbSkip())
	End

	SB6TERC->(dbCloseArea())

	(cAliTerc)->(dbSkip())
EndDo

(cAliasTmp)->(dbCloseArea())
(cAliTerc)->(dbCloseArea())
(cAliBLH)->(dbCloseArea())

Conout("###### Bloco H|03: Final Processamento : " + Alltrim(DtoC(Date())) + " - " + Alltrim(Time()) + " - Thread: "+Alltrim(Str(nThread)))

Return
/*
*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ BLHCriaTRB     ³ Autor ³ Materiais        ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Criacao do arquivo temporario para retorno de informacoes.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cBloco    = Nome do Bloco para geracao arquivo de trabalho  ³±±
±±³          ³ cAliasTRB = Nome do arquivo de trabalho                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function BLHCriaTRB(cBloco,cAliasTRB)

Local nX
Local aIndice		:= {}
Local aLayout		:= {}
Local cDirSPDK		:= GetSrvProfString("Startpath","")

Default cAliasTRB	:= ""
Default cBloco		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicoes: [1]Campos / [2]Indices                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aLayout := BLHLayout(cBloco)

If !ExistDir(cDirSPDK)
	MakeDir(cDirSPDK)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao do Arquivo de Trabalho                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cBloco)
	cAliasTRB := UPPER(cBloco)+"_"+CriaTrab(,.F.)
	DbCreate(cAliasTRB,aLayout[1],'SQLITE_TMP')
	dbUseArea(.T.,'SQLITE_TMP',cAliasTRB,cAliasTRB,.T.)
	For nX := 1 to Len(aLayout[2])
		Aadd(aIndice,CriaTrab(Nil,.F.))
		DBCreateIndex((cAliasTRB+Alltrim(STR(nX))),aLayout[2][nX])
	Next nX
	DbSetOrder(1)
EndIf

Return aIndice


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ BLHLayout      ³ Autor ³ Materiais		 ³ Data ³ 28/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela montagem do layout do bloco         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cBloco = Nome do bloco para geracao do Layout               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function BLHLayout(cBloco)

Local aCampos		:= {}
Local aIndices		:= {}
Local nTamFil		:= TamSX3("D1_FILIAL" )[1]
Local nTamCod		:= TamSX3("B1_COD"    )[1]
Local nTamUNID 		:= TamSX3("B1_UM"     )[1]
Local nTamCC		:= TamSX3("B1_CONTA"  )[1]
Local aTamPic  		:= TamSX3("B1_PICM"   )
Local nTamOri  		:= TamSX3("B1_ORIGEM" )[1]
Local nTamClF  		:= TamSX3("B1_CLASFIS")[1]
// ------ Tamanhos conforme especificado no Guia EFD ------
Local nTamReg		:= 4
Local aTamQtd		:= {16,3}
Local aTamVlr		:= {16,2}
Local aTmVlUn		:= {16,6}
// --------------------------------------------------------
Default cBloco		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                     *** ATENCAO!!! ***                     ³
//³ Antes de realizar alteracoes nos tamanhos dos campos para  ³
//³ montagem dos arquivos de trabalho, verificar especificacao ³
//³ deles no Guia Pratico EFD no site do SPED Fiscal(Receita)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Do Case
	Case cBloco == "H010"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do Arquivo de Trabalho - BLOCO H010              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	aCampos := {}
		AADD(aCampos,{"FILIAL"		,"C",nTamFil			,0	})
		AADD(aCampos,{"REG"			,"C",nTamReg			,0	})
		AADD(aCampos,{"COD_ITEM"	,"C",nTamCod			,0	})
		AADD(aCampos,{"UNID"		,"C",nTamUNID			,0	})
		AADD(aCampos,{"QTD"			,"N",aTamQtd[1],aTamQtd[2]	})
		AADD(aCampos,{"VL_UNIT"		,"N",aTmVlUn[1],aTmVlUn[2]	})
		AADD(aCampos,{"VL_ITEM"		,"N",aTamVlr[1],aTamVlr[2]	})
		AADD(aCampos,{"IND_PROP"	,"C",1					,0	})
		AADD(aCampos,{"COD_PART"	,"C",60					,0	})
		AADD(aCampos,{"COD_CTA"		,"C",nTamCC				,0	})
		AADD(aCampos,{"VL_ITEM_IR"	,"N",aTamVlr[1],aTamVlr[2]	})
		AADD(aCampos,{"ALQ_PICM"	,"N",aTamPic[1],aTamPic[2]	})
		AADD(aCampos,{"COD_ORIG"	,"C",nTamOri		        })
		AADD(aCampos,{"CL_CLASS"	,"C",nTamClF              	})

		// Indices
		AADD(aIndices,"FILIAL+COD_ITEM+IND_PROP+COD_PART")
EndCase

Return {aCampos,aIndices}


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ BLHListPrd ³Autor ³ TOTVS S/A            ³ Data ³29/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o arquivo de trabalho contendo a lista de produtos ³±±
±±³          ³ com saldo inicial e se houve movimentacao no periodo.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTmp = Alias do arquivo de trabalho                   ³±±
±±³          ³ dDataAte  = Data do saldo                                  ³±±
±±³          ³ lTerc     = Monta o arquivo de trabalho para terceiros     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function BLHListPrd(cAliasTmp,dDataAte,lTerc)

Local cQuery		:= ""
Local cArqTmp		:= ""
Local aTam			:= {}
Local aCampos		:= {}
Local cAlmTerc		:= BLHAlmTerc()
Local cAliasTRB		:= GetNextAlias()
Local lSldTesN3	    := SuperGetMV("MV_SDTESN3",.F.,0) <> 0
Local cDescTipo		:= SuperGetMV("MV_BLHDSTP",.F.,"''")
Local cMVARQPROD	:= SuperGetMV("MV_ARQPROD",.F.,"SB1")
Local dDataDe		:= GetUlMes(dDataAte)

Default lTerc		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                        OBSERVACAO IMPORTANTE!!!                       ³
//³ --------------------------------------------------------------------- ³
//³ A ordenacao dos registros nao pode ser alterada, pois ao processar o  ³
//³ Reg. H010 espera-se que Produtos com N Armazens estejam sequenciais.  ³
//³ Se a ordenacao for alterada o processamento do H010 ficara incorreto. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query dos produtos que foram movimentados entre dDataDe e dDataAte     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT SB9.B9_FILIAL, ('S') AS STATS, SB9.B9_COD, SB9.B9_LOCAL, SB9.B9_DATA, SB9.B9_QINI,SB9.B9_VINI1,SB9.B9_CM1,SB1.B1_UM,SB1.B1_CONTA,"
If cMVARQPROD == "SB1"
	cQuery += " SB1.B1_PICM B1_PICM,SB1.B1_ORIGEM  B1_ORIGEM,SB1.B1_CLASFIS B1_CLASFIS"
ElseIf cMVARQPROD == "SBZ"
	cQuery += " SBZ.BZ_ORIGEM B1_ORIGEM,SBZ.BZ_PICM B1_PICM ,SBZ.BZ_CLASFIS B1_CLASFIS"
EndIf
cQuery += "FROM "+ RetSqlName("SB9") +" SB9 JOIN "+ RetSqlName("SB1") +" SB1 ON "
cQuery += "SB1.B1_FILIAL = '"+ xFilial("SB1") +"' AND SB1.B1_COD = SB9.B9_COD AND SB1.D_E_L_E_T_ = ' ' "

If cMVARQPROD == "SBZ"
	cQuery += "INNER JOIN "+ RetSqlName("SBZ") +" SBZ ON SBZ.BZ_FILIAL = '"+ xFilial("SBZ") +"' AND SBZ.BZ_COD = SB1.B1_COD AND "
	cQuery += "SBZ.BZ_FANTASM <> 'S' AND SBZ.D_E_L_E_T_ = ' ' "
EndIf

cQuery += "JOIN "+ RetSqlName("SB2") +" SB2 ON SB2.B2_FILIAL = '"+ xFilial("SB2") +"' AND "
cQuery += "SB2.B2_COD = SB9.B9_COD AND SB2.B2_LOCAL = SB9.B9_LOCAL AND SB2.D_E_L_E_T_ = ' ' WHERE "
// --- Where
cQuery += "SB9.D_E_L_E_T_ = ' ' AND SB1.B1_CCCUSTO = ' ' AND SB1.B1_COD NOT LIKE 'MOD%' AND "

If cMVARQPROD == "SB1"
	cQuery += "SB1.B1_FANTASM <> 'S' AND "
EndIf

If !Empty(cDescTipo)
	If cMVARQPROD == "SBZ"
		cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "
	Else
		cQuery += "SB1.B1_TIPO "
	EndIF
	cQuery += " NOT IN (" + cDescTipo + ") AND "
EndIf
cQuery += "SB9.B9_LOCAL NOT IN ("+ cAlmTerc +") AND SB9.B9_DATA = '"+ DtoS(dDataDe) +"' AND SB9.B9_FILIAL = '"+ xFilial("SB9") +"' AND "
If lTerc
	// --- Exist SB6
	cQuery += "(EXISTS(SELECT 1 FROM "+ RetSqlName("SB6") +" SB6 , "+ RetSqlName("SF4") +" SF4 WHERE SB6.B6_FILIAL = '"+ xFilial("SB6") +"' AND "
	cQuery += "SB6.B6_PRODUTO = SB9.B9_COD AND SB6.B6_LOCAL = SB9.B9_LOCAL AND SB6.B6_PODER3 = 'R' AND "
	cQuery += "SB6.B6_EMISSAO <= '"+ DtoS(dDataAte)+"' AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND SF4.F4_CODIGO = SB6.B6_TES AND "
	If !lSldTesN3
		cQuery += "SF4.F4_ESTOQUE = 'S' AND "
	EndIf
	cQuery += "SF4.D_E_L_E_T_ = ' ' AND SB6.D_E_L_E_T_ = ' ')) "
Else
	// --- Exist SD1
	cQuery += "(EXISTS (SELECT 1 FROM "+ RetSqlName("SD1") +" SD1, "+ RetSqlName("SF4") +" SF4 WHERE SD1.D1_FILIAL = '"+ xFilial("SD1") +"' AND "
	cQuery += "SD1.D1_COD = SB9.B9_COD AND SD1.D1_LOCAL = SB9.B9_LOCAL AND SD1.D1_DTDIGIT BETWEEN '"+ Iif(Empty(dDataDe),DtoS(dDataDe),DtoS(dDataDe+1)) +"' AND '"+ DtoS(dDataAte) +"' AND "
	cQuery += "SD1.D1_ORIGLAN <> 'LF' AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND SF4.F4_CODIGO = SD1.D1_TES AND SF4.F4_ESTOQUE = 'S' AND "
	cQuery += "SF4.D_E_L_E_T_ = ' ' AND SD1.D_E_L_E_T_ = ' ' ) "
	// --- Exist SD2
	cQuery += "OR EXISTS (SELECT 1 FROM "+ RetSqlName("SD2") +" SD2, "+ RetSqlName("SF4") +" SF4 WHERE SD2.D2_FILIAL = '"+ xFilial("SD2") +"' AND "
	cQuery += "SD2.D2_COD = SB9.B9_COD AND SD2.D2_LOCAL = SB9.B9_LOCAL AND SD2.D2_EMISSAO BETWEEN '"+ Iif(Empty(dDataDe),DtoS(dDataDe),DtoS(dDataDe+1)) +"' AND '"+ DtoS(dDataAte) +"' AND "
	cQuery += "SD2.D2_ORIGLAN <> 'LF' AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND SF4.F4_CODIGO = SD2.D2_TES AND "
	cQuery += "SF4.F4_ESTOQUE = 'S' AND SF4.D_E_L_E_T_ = ' ' AND SD2.D_E_L_E_T_ = ' ' ) "
	// --- Exist SD3
	cQuery += "OR EXISTS (SELECT 1 FROM "+ RetSqlName("SD3") +" SD3 WHERE SD3.D3_FILIAL = '"+ xFilial("SD3") +"' AND SD3.D3_COD = SB9.B9_COD AND "
	cQuery += "SD3.D3_LOCAL = SB9.B9_LOCAL AND SD3.D3_EMISSAO BETWEEN '"+ Iif(Empty(dDataDe),DtoS(dDataDe),DtoS(dDataDe+1)) +"' AND '"+ DtoS(dDataAte) +"' "
	cQuery += "AND SD3.D3_ESTORNO = ' ' AND SD3.D_E_L_E_T_ = ' ' )) "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query dos produtos que NAO foram movimentados entre dDataDe e dDataAte ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += "UNION SELECT SB9.B9_FILIAL, ('N') AS STATS, SB9.B9_COD, SB9.B9_LOCAL, SB9.B9_DATA, SB9.B9_QINI, SB9.B9_VINI1,SB9.B9_CM1,SB1.B1_UM,SB1.B1_CONTA,"
If cMVARQPROD == "SB1"
	cQuery += " SB1.B1_PICM B1_PICM,SB1.B1_ORIGEM  B1_ORIGEM,SB1.B1_CLASFIS B1_CLASFIS"
ElseIf cMVARQPROD == "SBZ"
	cQuery += " SBZ.BZ_ORIGEM B1_ORIGEM,SBZ.BZ_PICM B1_PICM ,SBZ.BZ_CLASFIS B1_CLASFIS"
EndIf

cQuery += "FROM "+ RetSqlName("SB9") +" SB9 JOIN "+ RetSqlName("SB1") +" SB1 ON "
cQuery += "SB1.B1_FILIAL = '"+ xFilial("SB1") +"' AND SB1.B1_COD = SB9.B9_COD AND SB1.D_E_L_E_T_ = ' ' "

If cMVARQPROD == "SBZ"
	cQuery += "INNER JOIN "+ RetSqlName("SBZ") +" SBZ ON SBZ.BZ_FILIAL = '"+ xFilial("SBZ") +"' AND SBZ.BZ_COD = SB1.B1_COD AND "
	cQuery += "SBZ.BZ_FANTASM <> 'S' AND SBZ.D_E_L_E_T_ = ' ' "
EndIf

cQuery += "JOIN "+ RetSqlName("SB2") +" SB2 ON SB2.B2_FILIAL = '"+ xFilial("SB2") +"' AND "
cQuery += "SB2.B2_COD = SB9.B9_COD AND SB2.B2_LOCAL = SB9.B9_LOCAL AND SB2.D_E_L_E_T_ = ' ' WHERE "
// --- Where
cQuery += "SB9.D_E_L_E_T_ = ' ' AND SB1.B1_CCCUSTO = ' ' AND SB1.B1_COD NOT LIKE 'MOD%' AND "

If cMVARQPROD == "SB1"
	cQuery += "SB1.B1_FANTASM <> 'S' AND "
EndIf

If !Empty(cDescTipo)
	If cMVARQPROD == "SBZ"
		cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "
	Else
		cQuery += "SB1.B1_TIPO "
	EndIF
	cQuery += " NOT IN (" + cDescTipo + ") AND "	
EndIf
cQuery += "SB9.B9_LOCAL NOT IN ("+ cAlmTerc +") AND SB9.B9_DATA = '"+ DtoS(dDataDe) +"' AND SB9.B9_FILIAL = '"+ xFilial("SB9") +"' AND "
If lTerc
	// --- Exist SB6
	cQuery += "(NOT EXISTS(SELECT 1 FROM "+ RetSqlName("SB6") +" SB6 , "+ RetSqlName("SF4") +" SF4 WHERE SB6.B6_FILIAL = '"+ xFilial("SB6") +"' AND "
	cQuery += "SB6.B6_PRODUTO = SB9.B9_COD AND SB6.B6_LOCAL = SB9.B9_LOCAL AND SB6.B6_PODER3 = 'R' AND "
	cQuery += "SB6.B6_EMISSAO <= '"+ DtoS(dDataAte)+"' AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND SF4.F4_CODIGO = SB6.B6_TES AND "
	If !lSldTesN3
		cQuery += "SF4.F4_ESTOQUE = 'S' AND "
	EndIf
	cQuery += "SF4.D_E_L_E_T_ = ' ' AND SB6.D_E_L_E_T_ = ' ')) "
Else
	// --- Exist SD1
	cQuery += "(NOT EXISTS (SELECT 1 FROM "+ RetSqlName("SD1") +" SD1, "+ RetSqlName("SF4") +" SF4 WHERE SD1.D1_FILIAL = '"+ xFilial("SD1") +"' AND "
	cQuery += "SD1.D1_COD = SB9.B9_COD AND SD1.D1_LOCAL = SB9.B9_LOCAL AND SD1.D1_DTDIGIT BETWEEN '"+ Iif(Empty(dDataDe),DtoS(dDataDe),DtoS(dDataDe+1)) +"' AND '"+ DtoS(dDataAte) +"' AND "
	cQuery += "SD1.D1_ORIGLAN <> 'LF' AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND SF4.F4_CODIGO = SD1.D1_TES AND SF4.F4_ESTOQUE = 'S' AND "
	cQuery += "SF4.D_E_L_E_T_ = ' ' AND SD1.D_E_L_E_T_ = ' ' ) "
	// --- Exist SD2
	cQuery += "AND NOT EXISTS (SELECT 1 FROM "+ RetSqlName("SD2") +" SD2, "+ RetSqlName("SF4") +" SF4 WHERE SD2.D2_FILIAL = '"+ xFilial("SD2") +"' AND "
	cQuery += "SD2.D2_COD = SB9.B9_COD AND SD2.D2_LOCAL = SB9.B9_LOCAL AND SD2.D2_EMISSAO BETWEEN '"+ Iif(Empty(dDataDe),DtoS(dDataDe),DtoS(dDataDe+1)) +"' AND '"+ DtoS(dDataAte) +"' AND "
	cQuery += "SD2.D2_ORIGLAN <> 'LF' AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' AND SF4.F4_CODIGO = SD2.D2_TES AND "
	cQuery += "SF4.F4_ESTOQUE = 'S' AND SF4.D_E_L_E_T_ = ' ' AND SD2.D_E_L_E_T_ = ' ' ) "
	// --- Exist SD3
	cQuery += "AND NOT EXISTS (SELECT 1 FROM "+ RetSqlName("SD3") +" SD3 WHERE SD3.D3_FILIAL = '"+ xFilial("SD3") +"' AND SD3.D3_COD = SB9.B9_COD AND "
	cQuery += "SD3.D3_LOCAL = SB9.B9_LOCAL AND SD3.D3_EMISSAO BETWEEN '"+ Iif(Empty(dDataDe),DtoS(dDataDe),DtoS(dDataDe+1)) +"' AND '"+ DtoS(dDataAte) +"' "
	cQuery += "AND SD3.D3_ESTORNO = ' ' AND SD3.D_E_L_E_T_ = ' ' )) "
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query dos produtos incluidos via Saldo Inicial durante o periodo      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += "UNION SELECT SB9INI.B9_FILIAL,('S') AS STATS,SB9INI.B9_COD,SB9INI.B9_LOCAL,SB9INI.B9_DATA,SB9INI.B9_QINI,SB9INI.B9_VINI1,SB9INI.B9_CM1,SB1.B1_UM,SB1.B1_CONTA,"
If cMVARQPROD == "SB1"
	cQuery += " SB1.B1_PICM B1_PICM,SB1.B1_ORIGEM  B1_ORIGEM,SB1.B1_CLASFIS B1_CLASFIS"
ElseIf cMVARQPROD == "SBZ"
	cQuery += " SBZ.BZ_ORIGEM B1_ORIGEM,SBZ.BZ_PICM B1_PICM ,SBZ.BZ_CLASFIS B1_CLASFIS"
EndIf
cQuery += "FROM "+ RetSqlName("SB9") +" SB9INI JOIN "+ RetSqlName("SB1") +" SB1 ON SB1.B1_FILIAL = '"+ xFilial("SB1") +"' AND "
cQuery += "SB1.B1_COD = SB9INI.B9_COD AND SB1.D_E_L_E_T_ = ' ' "

If cMVARQPROD == "SBZ"
	cQuery += "INNER JOIN "+ RetSqlName("SBZ") +" SBZ ON SBZ.BZ_FILIAL = '"+ xFilial("SBZ") +"' AND SBZ.BZ_COD = SB1.B1_COD AND "
	cQuery += "SBZ.BZ_FANTASM <> 'S' AND SBZ.D_E_L_E_T_ = ' ' "
EndIf

cQuery += "LEFT JOIN "+ RetSqlName("SB9") +" SB9 ON SB9.B9_FILIAL = SB9INI.B9_FILIAL AND SB9.B9_COD = SB9INI.B9_COD AND "
cQuery += "SB9.B9_LOCAL = SB9INI.B9_LOCAL AND SB9.D_E_L_E_T_ = ' ' AND SB9.B9_DATA = '"+ DtoS(dDataDe) +"' "
cQuery += "WHERE SB9INI.D_E_L_E_T_ = ' ' AND SB9INI.B9_FILIAL = '"+ xFilial("SB9") +"' AND "
cQuery += "SB9INI.B9_DATA = '"+ Space(TamSX3("B9_DATA")[1]) +"' AND SB9.B9_COD IS NULL AND "
cQuery += "SB1.B1_CCCUSTO = ' ' AND SB1.B1_COD NOT LIKE 'MOD%' AND "

If cMVARQPROD == "SB1"
	cQuery += "SB1.B1_FANTASM <> 'S' AND "
EndIf

If !Empty(cDescTipo)
	If cMVARQPROD == "SBZ"
		cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "
	Else
		cQuery += "SB1.B1_TIPO "
	EndIF
	cQuery += " NOT IN (" + cDescTipo + ") AND "	
EndIf
cQuery += "SB9INI.B9_LOCAL NOT IN ("+ cAlmTerc +") "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query de produtos com saldo gerado no MATA103, tem SB2 mas nao tem SB9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += "UNION SELECT SB2.B2_FILIAL,('S') AS STATS,SB2.B2_COD,SB2.B2_LOCAL,SB9.B9_DATA,SB9.B9_QINI,SB9.B9_VINI1 ,SB9.B9_CM1,SB1.B1_UM,SB1.B1_CONTA, "
If cMVARQPROD == "SB1"
	cQuery += " SB1.B1_PICM B1_PICM,SB1.B1_ORIGEM  B1_ORIGEM,SB1.B1_CLASFIS B1_CLASFIS"
ElseIf cMVARQPROD == "SBZ"
	cQuery += " SBZ.BZ_ORIGEM B1_ORIGEM,SBZ.BZ_PICM B1_PICM ,SBZ.BZ_CLASFIS B1_CLASFIS"
EndIf
cQuery += "FROM "+ RetSqlName("SB2") +" SB2 JOIN "+ RetSqlName("SB1") +" SB1 ON SB1.B1_FILIAL = '"+ xFilial("SB1") +"' "
cQuery += "AND SB1.B1_COD = SB2.B2_COD AND SB1.D_E_L_E_T_ = ' ' "

If cMVARQPROD == "SBZ"
	cQuery += "INNER JOIN "+ RetSqlName("SBZ") +" SBZ ON SBZ.BZ_FILIAL = '"+ xFilial("SBZ") +"' AND SBZ.BZ_COD = SB1.B1_COD AND "
	cQuery += "SBZ.BZ_FANTASM <> 'S' AND SBZ.D_E_L_E_T_ = ' ' "
EndIf

cQuery += "LEFT JOIN "+ RetSqlName("SB9") +" SB9 ON SB9.B9_FILIAL = '"+ xFilial("SB9") +"' AND SB9.B9_COD = SB2.B2_COD AND "
cQuery += "SB9.B9_LOCAL = SB2.B2_LOCAL AND SB9.D_E_L_E_T_ = ' ' "

// --- Where
cQuery += "WHERE SB2.B2_FILIAL = '"+ xFilial("SB2") +"' AND "
If !Empty(cDescTipo)
	If cMVARQPROD == "SBZ"
		cQuery += MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "
	Else
		cQuery += "SB1.B1_TIPO "
	EndIF
	cQuery += " NOT IN (" + cDescTipo + ") AND "	
EndIf
cQuery += "SB2.D_E_L_E_T_ = ' ' AND SB1.B1_CCCUSTO = ' ' AND "
If cMVARQPROD == "SB1"
	cQuery += "SB1.B1_FANTASM <> 'S' AND "
EndIf
cQuery += "SB1.B1_COD NOT LIKE 'MOD%' AND SB2.B2_LOCAL NOT IN ("+ cAlmTerc +") AND SB9.B9_DATA IS NULL "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query de produtos com saldo em processo.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery += "UNION SELECT SD3.D3_FILIAL, ( 'P' ) AS STATS, SD3.D3_COD B9_COD, SD3.D3_LOCAL B9_LOCAL,SD3.D3_EMISSAO D3_EMISSAO,"
cQuery += " Sum(CASE WHEN SD3.D3_CF LIKE ( 'DE%' ) THEN ( SD3.D3_QUANT * -1 )"
cQuery += " WHEN SD3.D3_CF LIKE ( 'RE%' ) THEN ( SD3.D3_QUANT ) ELSE 0 END)  AS QUANT,0 B9_VINI1, Sum(SD3.D3_CUSTO1) B9_CM1, SD3.D3_UM D3_UM, SB1.B1_CONTA B1_CONTA,"
If cMVARQPROD == "SB1"
	cQuery += " SB1.B1_PICM B1_PICM,SB1.B1_ORIGEM  B1_ORIGEM,SB1.B1_CLASFIS B1_CLASFIS"
ElseIf cMVARQPROD == "SBZ"
	cQuery += " SBZ.BZ_ORIGEM B1_ORIGEM,SBZ.BZ_PICM B1_PICM ,SBZ.BZ_CLASFIS B1_CLASFIS"
EndIf
cQuery += " FROM "+ RetSqlName("SD3") +" SD3 JOIN "+ RetSqlName("SB1") +" SB1 ON SB1.B1_FILIAL = '"+ xFilial("SB1") +"' AND SB1.B1_COD = SD3.D3_COD"
cQuery += " AND SB1.D_E_L_E_T_ = ' '"
If cMVARQPROD == "SBZ"
	cQuery += " INNER JOIN "+ RetSqlName("SBZ") +" SBZ ON SBZ.BZ_FILIAL = '"+ xFilial("SBZ") +"' AND SBZ.BZ_COD = SB1.B1_COD AND "
	cQuery += " SBZ.BZ_FANTASM <> 'S' AND SBZ.D_E_L_E_T_ = ' ' "
EndIf
cQuery += " JOIN "+ RetSqlName("SC2") +" SC2 ON SD3.D3_OP = SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD"
cQuery += " AND SC2.C2_FILIAL = '"+xFilial("SC2")+"' AND SC2.D_E_L_E_T_ = ' ' AND SC2.C2_ITEM <> 'OS'"
cQuery += " AND ( SC2.C2_DATRF = '"+DTOS(Criavar("C2_DATRF",.F.))+" ' OR SC2.C2_DATRF > '"+ DtoS(dDataAte) +"' )"
cQuery += " AND SC2.D_E_L_E_T_ = ' ' JOIN "+ RetSqlName("SB1") +" SB1_OP ON SB1_OP.B1_FILIAL = '"+ xFilial("SB1") +"' AND SB1_OP.B1_COD = SC2.C2_PRODUTO"
If cMVARQPROD == "SBZ"
	cQuery += " LEFT JOIN "+ RetSqlName("SBZ") +" SBZ_OP ON SBZ.BZ_FILIAL = '"+ xFilial("SBZ") +"' AND SBZ_OP.BZ_COD = SB1.B1_COD AND SBZ_OP.D_E_L_E_T_ = ' ' "
EndIf
cQuery += " WHERE SD3.D3_FILIAL = '"+ xFilial("SB1") +"' AND SD3.D_E_L_E_T_ = ' ' AND SD3.D3_ESTORNO = ' ' AND SD3.D3_OP <> ' '"
cQuery += " AND SD3.D3_OP <> ' ' AND ( SD3.D3_CF LIKE ( 'RE%' ) OR SD3.D3_CF LIKE ( 'DE%' ) ) AND SB1.B1_CCCUSTO = ' '"
cQuery += " AND SB1.B1_COD NOT LIKE 'MOD%' AND D3_EMISSAO BETWEEN '"+ Iif(Empty(dDataDe),DtoS(dDataDe),DtoS(dDataDe+1)) +"' AND '"+ DtoS(dDataAte) +"' AND SD3.D_E_L_E_T_ = ' '"
cQuery += " AND D3_CF <> 'DE1' "
cQuery += " AND D3_CF <> 'RE1' "
If !Empty(cDescTipo)
	If cMVARQPROD == "SBZ"
		cQuery += " AND " +MatIsNull()+"(SBZ.BZ_TIPO,SB1.B1_TIPO) "
	Else
		cQuery += " AND SB1.B1_TIPO "
	EndIF
	cQuery += " NOT IN (" + cDescTipo + ")"	
EndIf
cQuery += " AND SB1_OP.B1_CCCUSTO = ' ' AND SB1_OP.B1_COD NOT LIKE 'MOD%'"
If !Empty(cDescTipo)
	If cMVARQPROD == "SBZ"
		cQuery += " AND " +MatIsNull()+"(SBZ_OP.BZ_TIPO,SB1_OP.B1_TIPO) "
	Else
		cQuery += " AND SB1_OP.B1_TIPO "
	EndIF
	cQuery += " NOT IN (" + cDescTipo + ")"		
EndIf
cQuery += " GROUP BY SD3.D3_FILIAL, SD3.D3_COD,SD3.D3_LOCAL,SD3.D3_EMISSAO, SD3.D3_UM, SB1.B1_CONTA,"
If cMVARQPROD == "SB1"
	cQuery += " SB1.B1_PICM,SB1.B1_ORIGEM,SB1.B1_CLASFIS"
Else
	cQuery += " SBZ.BZ_PICM,SBZ.BZ_ORIGEM,SBZ.BZ_CLASFIS"
EndIf

// --- Order
cQuery += " ORDER BY 1,3,4"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTRB,.T.,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Arquivo de Trabalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam := TamSX3("B9_FILIAL")
Aadd(aCampos,{"B9_FILIAL",aTam[3],aTam[1],aTam[2]})

Aadd(aCampos,{"STATS","C",1,0})

aTam := TamSX3("B9_COD")
Aadd(aCampos,{"B9_COD",aTam[3],aTam[1],aTam[2]})

aTam := TamSX3("B9_LOCAL")
Aadd(aCampos,{"B9_LOCAL",aTam[3],aTam[1],aTam[2]})

aTam := TamSX3("B9_DATA")
Aadd(aCampos,{"B9_DATA",aTam[3],aTam[1],aTam[2] })

aTam := TamSX3("B9_QINI")
Aadd(aCampos,{"B9_QINI",aTam[3],aTam[1],aTam[2] })

aTam := TamSX3("B9_VINI1")
Aadd(aCampos,{ "B9_VINI1",aTam[3],aTam[1],aTam[2]})

aTam := TamSX3("B9_CM1")
Aadd(aCampos,{ "B9_CM1",aTam[3],aTam[1],aTam[2] })

aTam := TamSX3("B1_UM")
Aadd(aCampos,{ "B1_UM",aTam[3],aTam[1],aTam[2]  })

aTam := TamSX3("B1_CONTA")
Aadd(aCampos,{ "B1_CONTA",aTam[3],aTam[1],aTam[2]})

aTam := TamSX3("B1_PICM")
Aadd(aCampos,{ "B1_PICM",aTam[3],aTam[1],aTam[2] })

aTam := TamSX3("B1_ORIGEM")
Aadd(aCampos,{ "B1_ORIGEM",aTam[3],aTam[1],aTam[2]})

aTam := TamSX3("B1_CLASFIS")
Aadd(aCampos,{ "B1_CLASFIS",aTam[3],aTam[1],aTam[2]})


cArqTmp := CriaTrab(aCampos,.T.)
cAliasTmp := cArqTmp
DbUseArea(.T.,,cArqTmp,cAliasTmp,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Arquivo de Trabalho com os dados da Query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !(cAliasTRB)->(Eof())
    RecLock(cAliasTmp,.T.)
    (cAliasTmp)->B9_FILIAL	:= (cAliasTRB)->B9_FILIAL
    (cAliasTmp)->STATS		:= (cAliasTRB)->STATS
    (cAliasTmp)->B9_COD		:= (cAliasTRB)->B9_COD
    (cAliasTmp)->B9_LOCAL	:= (cAliasTRB)->B9_LOCAL
    (cAliasTmp)->B9_DATA	:= StoD((cAliasTRB)->B9_DATA)
    (cAliasTmp)->B9_QINI	:= (cAliasTRB)->B9_QINI
    (cAliasTmp)->B9_VINI1	:= (cAliasTRB)->B9_VINI1
    (cAliasTmp)->B9_CM1	  	:= (cAliasTRB)->B9_CM1
    (cAliasTmp)->B1_UM		:= (cAliasTRB)->B1_UM
    (cAliasTmp)->B1_CONTA	:= (cAliasTRB)->B1_CONTA
    (cAliasTmp)->B1_PICM	:= (cAliasTRB)->B1_PICM
    (cAliasTmp)->B1_ORIGEM	:= (cAliasTRB)->B1_ORIGEM
    (cAliasTmp)->B1_CLASFIS	:= (cAliasTRB)->B1_CLASFIS

    (cAliasTmp)->(MsUnLock())
	(cAliasTRB)->(DbSkip())
EndDo
(cAliasTRB)->(dbCloseArea())
(cAliasTmp)->(dbGoTop())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ BLHAlmTerc ³Autor ³ TOTVS S/A            ³ Data ³21/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os Armazens de Terceiros, caso o cliente utilize o ³±±
±±³          ³ conceito do parametro MV_CONTERC.                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function BLHAlmTerc()

Local cRet			:= "''"
Local lConTerc		:= SuperGetMv("MV_CONTERC",.F.,.F.)
Local cAlmTerc		:= SuperGetMv("MV_ALMTERC",.F.,"")

If lConTerc .And. At("/",cAlmTerc) > 0
	cRet	:= "'" + SubStr(cAlmTerc,1,Len(cAlmTerc)-1) + "'"
	cRet	:= StrTran(cRet,"/","','")
EndIf

Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ BLHThread ³Autor ³ TOTVS S/A            ³ Data ³30/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o Range de produtos de cada Thread que sera        ³±±
±±³          ³ processada.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasTmp = Alias do arquivo de trabalho                   ³±±
±±³          ³ nThreads  = Numero de Threads                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function BLHThread(cAliasTmp,nThreads)

Local nNumRec		:= 0
Local nTotRec		:= 0
Local nX			:= 0
Local nAuxIni		:= 1
Local nAuxFim		:= 0
Local cProd			:= ""
Local aThrAux		:= {}
Local aRet			:= {}

nTotRec := (cAliasTmp)->(LastRec())
nNumRec := Int(nTotRec / nThreads)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Ranges                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nThreads
	nAuxIni += nAuxFim
	nAuxFim += nNumRec
	Aadd(aThrAux,{nAuxIni,nAuxFim})
Next nX

If nThreads > 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta o RECNO da ultima Thread                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aThrAux[Len(aThrAux)][2] < nTotRec
		aThrAux[Len(aThrAux)][2] := nTotRec
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta o RECNO de cada Thread, pois Produtos com saldo     ³
	//³ em mais de um Armazem devem ser processados dentro de uma  ³
	//³ uma mesma Thread, caso contrario o resultado ficara errado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to nThreads
		// Recno inicial da Thread
		If nX == 1
			nAuxIni := aThrAux[nX][1]
		Else
			nAuxIni := aThrAux[nX-1][2] + 1
		EndIf
		(cAliasTmp)->(dbGoto(aThrAux[nX][2]))
		While !(cAliasTmp)->(Eof())
			cProd := (cAliasTmp)->B9_COD
			// Recno final da Thread
			nAuxFim := (cAliasTmp)->(Recno())
			(cAliasTmp)->(dbSkip())
			If cProd <> (cAliasTmp)->B9_COD
				Exit
			EndIf
		EndDo
		// Adiciona aRet
		Aadd(aRet,{nAuxIni,nAuxFim})

		// Verifica se o ultimo Recno da Thread e igual ao total de recnos
		If nAuxFim == nTotRec
			Exit
		EndIf
	Next nX
	If Len(aRet)<> nThreads
		nThreads:= Len(aRet)
	EndIf
EndIf

If nThreads < 2 .And. Len(aRet) == 0
	Aadd(aRet,{nAuxIni,nAuxFim})
EndIf

(cAliasTmp)->(dbGoTop())

Return aRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetUlMes   ³Autor ³ TOTVS S/A            ³ Data ³22/12/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Saldo DE ou Em Terceiros de um  produto.         ³±±
±±³          ³ Esta funcao foi baseada na SaldoTerc (SIGACUSA).           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dDataAte = Datra final do processamento                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetUlMes(dDataAte)

Local dRet
Local cQuery		:= ""
Local cAliasTRB		:= GetNextAlias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query que retorna a 1a data menor que a data Ate         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT SB9.B9_DATA "
cQuery += "FROM "+ RetSqlName("SB9") +" SB9 "
cQuery += "WHERE SB9.B9_FILIAL = '"+ xFilial("SB9") + "' AND SB9.B9_DATA <= '"+ DtoS(dDataAte)+"' AND SB9.D_E_L_E_T_ = ' '"
cQuery += "ORDER BY 1 DESC "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTRB,.T.,.T.)

dRet := StoD((cAliasTRB)->B9_DATA)

(cAliasTRB)->(dbCloseArea())

Return dRet

//----------------------------------------------------------------------------------------------------------//
//	Ponto de entrada para geracao do Bloco H010     														//
//----------------------------------------------------------------------------------------------------------//

Static Function BlocoH460(dDataAte,cAliBLH)
Local aArea			:= GetArea()
Local cCodPart		:= ""
Local cDirSPDK		:= GetSrvProfString("Startpath","")
Local cMVARQPROD	:= SuperGetMV("MV_ARQPROD",.F.,"SB1")
Local lCpoBZCT		:= SBZ->(ColumnPos("BZ_CONTA")) > 0
Local lExistArq		:= .F. 
Local cARQTMP		:= "ARQTMP"
Local cDriverDefault:= __LocalDriver 

SaveInter()

If Substr(cDirSPDK,Len(cDirSPDK),Len(cDirSPDK)+1) <> "\"
	cDirSPDK += "\"
EndIf

If !Empty(dDataAte)
	cDirSPDK  += (DTOS(dDataAte)+STRTRAN(AllTrim(FWGrpCompany())+"_"+AllTrim(cFilant), " ", "_"))
	lExistArq := File(cDirSPDK+GetDBExtension())
EndIf


If lExistArq
	BLHCriaTRB("H010",@cAliBLH)
	
	dbUseArea(.T., cDriverDefault, cDirSPDK, cARQTMP, .T.)
	
	SB1->(dbSetOrder(1))
	If cMVARQPROD == "SBZ"
		SBZ->(dbSetOrder(1))
	EndIf

	dbSelectArea(cArqTMP)

	dbGoTop()
	While !(cArqTMP)->(EOF())
		If (cArqTMP)->SITUACAO $ "3 "
			(cArqTMP)->(dbSkip())
			Loop
		EndIf

		SB1->(MsSeek(xFilial("SB1")+(cArqTMP)->PRODUTO))
		If cMVARQPROD == "SBZ"
			SBZ->(MsSeek(xFilial("SBZ")+(cArqTMP)->PRODUTO))
		EndIf

		If !Empty((cArqTMP)->TPCF)
			cCodPart := Iif((cArqTMP)->TPCF == "C","SA1","SA2")+(cArqTMP)->(CLIFOR+LOJA)
		EndIf

		If (cArqTMP)->SITUACAO $ "1|2" .And. (cAliBLH)->(MsSeek((cArqTMP)->(FILIAL+PRODUTO)+"0"))
			RecLock(cAliBLH,.F.)
		ElseIf ((cArqTMP)->SITUACAO == "4" .And. (cAliBLH)->(MsSeek((cArqTMP)->(FILIAL+PRODUTO)+"2"+cCodPart))) ;
			.Or. ((cArqTMP)->SITUACAO == "5" .And. (cAliBLH)->(MsSeek((cArqTMP)->(FILIAL+PRODUTO)+"1"+cCodPart)))
			RecLock(cAliBLH,.F.)
		Else
			RecLock(cAliBLH,.T.)
		EndIf
		REG         := "H010"
		CL_CLASS    := IIF (cMVARQPROD == "SBZ" ,SBZ->BZ_CLASFIS,SB1->B1_CLASFIS)
		COD_CTA     := IIF (cMVARQPROD == "SBZ" .And. lCpoBZCT ,SBZ->BZ_CONTA,SB1->B1_CONTA)
		COD_ITEM    := (cArqTMP)->PRODUTO
		If !Empty((cArqTMP)->TPCF)
			COD_PART := cCodPart
		EndIf
		(cAliBLH)->FILIAL     := (cArqTMP)->FILIAL
		IND_PROP   := Iif((cArqTMP)->SITUACAO $ "1|2","0",Iif((cArqTMP)->SITUACAO == "5","1","2"))
		COD_ORIG   := IIF (cMVARQPROD == "SBZ" ,SBZ->BZ_ORIGEM,SB1->B1_ORIGEM)
		ALQ_PICM   := IIF (cMVARQPROD == "SBZ" ,SBZ->BZ_PICM,SB1->B1_PICM)
		QTD        += (cArqTMP)->QUANTIDADE
		UNID       := (cArqTMP)->UM
		VL_ITEM    += (cArqTMP)->TOTAL
		VL_ITEM_IR += (cArqTMP)->TOTAL
		VL_UNIT    := VL_ITEM / QTD
    	MsUnLock()

		(cArqTMP)->(dbSkip())
	End

	(cArqTMP)->(dbCloseArea())
EndIf

RestInter()
RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BlkApgArq
Funçao de fecha os alias e dropa as tabelas temporarias criadas para o bloco K

@author Andre Maximo
@since 04/01/2018
@version 1.0
@Param arqTMP
/*/
//-------------------------------------------------------------------
Function BlkApgArq (aArqTMP)
Local nX:= 0

Default aArqTMP := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha os Arquivos Temporarios    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(aArqTMP)
	If Select(aArqTMP[nX])>0
		(aArqTMP[nX])->(DbCloseArea())
	EndIf
	DBSqlExec( "K", 'DROP TABLE ' + 'K_'+aArqTMP[nX] , 'SQLITE_SYS')
Next nX


Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} GetPerdMov
Funçao que retornar a quantidade apontada de perda no MATA685
@author Andre Maximo
@since 04/01/2018
@version 1.0
@Param arqTMP
/*/
//-------------------------------------------------------------------
Function GetPerdMov(cOP,cCodComp,dDataDe,dDataAte)

Local nQuant
Local cFilialSBC := xFilial("SBC") 
Local cAliasTRB := Getnextalias()

BeginSql Alias cAliasTRB
	SELECT ISNULL(SUM(BC_QUANT),0) BC_QUANT
		FROM %Table:SBC% SBC
			WHERE	SBC.BC_FILIAL = %Exp:cFilialSBC% AND 
					SBC.BC_PRODUTO = %Exp:cCodComp% AND
					SBC.BC_CODDEST = ' ' AND 
					SBC.BC_NUMSEQ <> ' ' AND
					SBC.BC_OP = %Exp:cOP % AND
					SBC.BC_DATA BETWEEN %Exp: DtoS(dDataDe) % AND %Exp: DtoS(dDataAte)% AND
					SBC.%NotDel% 
EndSql
nQuant:= (cAliasTRB)->BC_QUANT
      
(cAliasTRB)->(dbCloseArea())      
      
Return(nQuant)