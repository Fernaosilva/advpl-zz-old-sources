#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEM044.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "SCOPECNT.CH"

#DEFINE TAMIMP 120

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao		³ GPEM044    ³ Autor ³ Claudinei Soares               ³ Data ³ 14/09/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao 	³ Atualizacao PPE                 									    ³±±
±±³          	³ Rotina para atualizar no histórico de contratos (RGE) os funcionarios ³±±
±±³          	³ que irao aderir ao PPE - Programa de Protecao ao Emprego              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPEM044()                                   			    		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      	³ Generico (DOS e Windows)                                   		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data     ³ FNC			³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Claudinei S. ³29/09/2015³ TTEA07         ³Criacao novo fonte.                        ³±±
±±ºClaudinei S. ³28/10/2015³ TTEA07         |Ajustada a fGp044Info() para buscar corretaº±±
±±º           . ³          ³                |mente a tabela quando a filial da tabela   º±±
±±º           . ³          ³                |S061 nao for preenchida                    º±±
±±ºClaudinei S. ³29/03/2016³ TTEA07         |Ajustada a fGp044Info() para buscar corretaº±±
±±º           . ³          ³                |mente a tabela quando a filial da tabela   º±±
±±º           . ³          ³                |S061 nao for preenchida,alterada a consultaº±±
±±º           . ³          ³                |padrão do pergunte 11                      º±±
±±³Claudinei S. ³23/05/2016³ TTEA07         |Ajustado no pergunte 01 a consulta padrão. º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function GPEM044()

Local aSays		   	:= {}
Local aButtons	   	:= {}
Local cPerg        	:= "GPEM044"
Local nOpcA		  	:= 0

Private aArea			:= GetArea()
Private aAreaSRA		:= SRA->( GetArea() )
Private cCadastro 	:= OemToAnsi(STR0001) //"PPE - Programa de Proteção ao Emprego"

Private cSraFilter	:= ""
Private aRetFiltro	:= {}
Private aFilterExp	:= {} 

SX3->( dbSetOrder(2)) 
If !( SX3->( dbSeek( "RGE_PPE" ) ) )	
	MsgInfo(OemToAnsi(STR0002)+"292")//"Antes de prosseguir, é necessário executar o compatibilizador 292"                                                                                                                                                                                                                                                                                                                                    
    Return()
Endif

//Ajusta Perguntas
fGp044Sx1(cPerg)
Pergunte(cPerg, .F.)

aAdd( aFilterExp , { "FILTRO_ALS" , "SRA"    	, .T. } )			 	/* Retorne os Filtros que contenham os Alias Abaixo */
aAdd( aFilterExp , { "FILTRO_PRG" , FunName()	, NIL , NIL    } )	/* Que Estejam Definidos para a Função */

aAdd(aSays,OemToAnsi(STR0003))			//"Rotina de atualização de funcionários no PPE - Programa de Proteção ao Emprego"
aAdd(aSays,OemToAnsi(STR0004))			//"Consiste em atualizar o campo RGE_PPE do Histórico de Contratos, a fim de "
aAdd(aSays,OemToAnsi(STR0005))			//"incluir funcionários no programa, será gerado de acordo com os parâmetros "
aAdd(aSays,OemToAnsi(STR0006))			//"informados."

aAdd(aButtons, { 17,.T.,{||  aRetFiltro := FilterBuildExpr( aFilterExp ) } } )
aAdd(aButtons, { 5 ,.T.,{||  Pergunte(cPerg,.T. ) } } )
aAdd(aButtons, { 1 ,.T.,{|o| nOpcA := 1,IF(gpconfOK(),FechaBatch(),nOpcA:=0) }} )
aAdd(aButtons, { 2 ,.T.,{|o| FechaBatch() }} )
FormBatch( cCadastro, aSays, aButtons )

IF nOpcA == 1
	Processa({|lEnd| fGp044Pro(cPerg),STR0001})  //"PPE - Programa de Proteção ao Emprego"
EndIF

//Restaura os Dados de Entrada						   	        
RestArea( aAreaSRA ) 
RestArea( aArea )

Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Funcao    ³ fGp044Pro		³Autor³  Claudinei Soares³ Data ³14/09/2015 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descricao ³Processo de atualização do campo RGE_PPE no Histórico de    ³
³          ³contratos    													  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³																	  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM044                                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

Static Function fGp044Pro(cPerg)

Local aInfoSRA	:= {}
Local aContrato	:= {}
Local aArea		:= GetArea()
Local cOperacao	:= "" // A=Altera registro RGE; I=Inclui registro RGE; E= Inclui inconsistência no Log
Local nC			:= 0
Local nI        	:= 0
Local nTam			:= 0
Local cMsgLog		:= ""
Local cMsgAux		:= ""
Local cItem		:= " - "
Local cChaveRGE	:= ""
Local aTitle		:= {}
Local aLogProc  	:= {}

//Log de ocorrencias
Aadd( aLogProc,OemToAnsi(STR0007))  //"Inicio do processamento"
Aadd( aLogProc,{} )

//Busca os funcionarios conforme parametros de geracao
If !fGp044Info(@aInfoSRA)
	Return()
EndIf

dbSelectArea("RGE")
RGE->(DbSetOrder(2))

For nI := 1 To Len(aInfoSRA) 
	Aadd(aTitle, OemToAnsi(STR0009)) //"Log de Ocorrencias - PPE"
	Aadd( aLogProc,{})

	cMsgLog := "" //Limpa variavel que armazena erros
				
	If dbSeek(aInfoSRA[nI,1]+aInfoSRA[nI,2])
		While !Eof() .And. RGE->RGE_FILIAL+RGE->RGE_MAT == aInfoSRA[nI,1]+aInfoSRA[nI,2]
			aAdd(aContrato, { RGE->RGE_DATAIN, RGE->RGE_DATAFI })
			cChaveRGE:= RGE->RGE_FILIAL+RGE->RGE_MAT+DTOS(RGE->RGE_DATAIN)
			dbSkip()
		EndDo
		
		//Busca o último contrato do funcionario
		nC := LEN( aContrato )
		If Empty(aContrato[nC,2])
			If aInfoSRA[nI,4] >= aContrato[nC,1] .Or. aInfoSRA[nI,5] >= aContrato[nC,1] 
				cOperacao := "A" //Alterar o contrato
			Else
				cOperacao := "E" //Mostrar no log a inconsistência
			Endif
		
		ElseIf (aInfoSRA[nI,4] >= aContrato[nC,1] .And. aContrato[nC,2] >= aInfoSRA[nI,4] );
		.Or. (aInfoSRA[nI,4] <= aContrato[nC,1] .And. aInfoSRA[nI,5] >= aContrato[nC,1] )
			cOperacao := "A" //Alterar o contrato
		Else
			//Se a data final do último contrato for inferior a data de início do PPE gera um novo registro no histórico de contratos
			If aContrato[nC,2] < aInfoSRA[nI,4]
				cOperacao := "I" // Incluir um novo contrato
			Else
				cOperacao := "E" //Mostrar no log a inconsistência
			Endif
		Endif
	Else //Caso não encontre registro do funcionário no histórico de contratos, irá incluir.
		cOperacao := "I" //Incluir um novo contrato
	EndIf
	
	If cOperacao 	== "E" //Incluir no log a mensagem de inconsistência
		cMsgLog += cItem + OemToAnsi(STR0010)//"Já existe um contrato cadastrado para o funcionário, mas está fora da vigência informada para o PPE."
		cMsgLog += space(TAMIMP - Len(OemToAnsi(STR0010)) - Len(cItem))
		cMsgLog += cItem + OemToAnsi(STR0011)//"Verifique a necessidade deste funcionário estar no PPE."
		cMsgLog += space(TAMIMP - Len(OemToAnsi(STR0011)) - Len(cItem))
		cMsgLog += OemToAnsi(STR0012)//"Se for realmente necessário altere a vigência do contrato ou encerre este e inclua um novo contrato com vigência compatível com o PPE."
		cMsgLog += space(TAMIMP - Len(OemToAnsi(STR0012)))
	ElseIf cOperacao == "I" //Incluir na RGE um novo contrato com a vigencia igual a vigencia do PPE
		RecLock ("RGE", .T. )
		RGE->RGE_FILIAL 	:= aInfoSRA[nI,1]
		RGE->RGE_MAT 		:= aInfoSRA[nI,2]
		RGE->RGE_PPE		:= "1"
		RGE->RGE_DATAIN	:= aInfoSRA[nI,4]
		RGE->RGE_DATAFI	:= aInfoSRA[nI,5]
		RGE->( MsUnlock() )
		cMsgLog += cItem + OemToAnsi(STR0013)//"Incluído um novo registro no Histórico de Contratos do funcionário"
		cMsgLog += space(TAMIMP - Len(OemToAnsi(STR0013)) - Len(cItem))
					
	ElseIf cOperacao == "A" //Alterar o contrato atual na RGE atualizando o campo RGE_PPE
		If dbSeek(cChaveRGE)
			RecLock ("RGE", .F. )
			RGE->RGE_PPE		:= "1"
			cMsgLog += cItem + OemToAnsi(STR0014)//"Atualizado o Histório de Contratos do funcionário"
			cMsgLog += space(TAMIMP - Len(OemToAnsi(STR0014)) - Len(cItem))
			RGE->( MsUnlock() )
		Endif
	Endif

	//Geracao do nome do funcionario no log de ocorrencias
	cMsgAux := DToC(dDataBase) + " - " + AllTrim(aInfoSRA[nI,1]) + " - "
	cMsgAux += AllTrim(aInfoSRA[nI,2]) + " - " + AllTrim(aInfoSRA[nI,3]) + " : "
	cMsgAux += space(TAMIMP - Len(cMsgAux))
	cMsgAux += cMsgLog
	cMsgLog := cMsgAux

	//Tratamento para tamanho do Log
	If Len(cMsgLog) <= TAMIMP
		aAdd(aLogProc, cMsgLog)
	Else
		aAdd(aLogProc, Subs(cMsgLog, 1, TAMIMP))
		For nTam:= 1 to Int(Len(cMsgLog)/TAMIMP)
			aAdd(aLogProc, Subs(cMsgLog, TAMIMP * nTam + 1, TAMIMP))
		Next nTam
	EndIf
Next nI

If Len(aLogProc) > 0 //Imprime Log
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Apresenta o Log                                         ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If Len(aLogProc) == 2 
		Aadd( aLogProc,OemToAnsi(STR0015))	//"A consulta não retornou informações, favor verificar os parâmetros de geração."
	Endif

	fMakeLog({aLogProc}, aTitle, Nil, Nil, cPerg, OemToAnsi(STR0009), "M", "P",, .F.) //"Log de Ocorrencias - PPE"
Endif

Return()

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Funcao    ³ fGp044Info      ³Autor³  Claudinei Soares³ Data ³14/09/2015³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descricao ³Busca informacoes dos funcionarios conforme os parametros   ³
³          ³informados na geracao.          								  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM044                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³.T.     															  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ aInfoSRA = Array com o resultado da Query  				  ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

Static Function fGp044Info(aInfoSRA)
Local aArea		:= GetArea()
Local aInfoFIL	:= {}
Local nPosTab		:= 0
Local nFil			:= 0
Local cFilQry 	:= ""
Local cItem		:= " - "
Local cCatQuery  	:= ""
Local cSitQuery  	:= ""
Local cWhere	 	:= ""
Local cWhereFil	:= ""
Local cFilDe     	:= If(Empty(MV_PAR01),"''"	, MV_PAR01)	//Filial De
Local cFilAte    	:= If(Empty(MV_PAR02),"''"	, MV_PAR02)	//Filial Ate
Local cCCDe      	:= If(Empty(MV_PAR03),"''"	, MV_PAR03)	//Centro de Custo De
Local cCCAte     	:= If(Empty(MV_PAR04),"''"	, MV_PAR04)	//Centro de Custo Ate
Local cMatDe     	:= If(Empty(MV_PAR05),"''"	, MV_PAR05)	//Matricula De
Local cMatAte    	:= If(Empty(MV_PAR06),"''"	, MV_PAR06)	//Matricula Ate
Local cDeptoDe  	:= If(Empty(MV_PAR07),""		, MV_PAR07)	//Departamento De
Local cDeptoAte  	:= If(Empty(MV_PAR08),""		, MV_PAR08)	//Departamento Ate
Local cCategoria 	:= MV_PAR09 									//Categoria
Local cSituacao  	:= MV_PAR10 									//Situacao
Local cSindic   	:= ""											//Sindicato (conforme cadastrado na tabela S061)
Local lFilVazia	:= .F. 
Local cFilS061	:= ""


SX3->(dbSetOrder(2)) //Indice por campo

//Busca informacoes dos funcionarios
#IFDEF TOP
	If !ExeInAs400()

		cAliasFIL := "QFIL"

		//Verifica se alias esta em uso
		If (Select(cAliasFIL) > 0)
			(cAliasFIL)->(dbCloseArea())
		EndIf

		cWhereFil += 'SRA.RA_FILIAL BETWEEN' + " '"+cFilDe +"'" + " AND "+ "'"+cFilAte + "'"
		cWhereFil := "% " + cWhereFil + " %"			

		BeginSql alias cAliasFIL
			SELECT DISTINCT 
			RA_FILIAL 
			FROM %table:SRA% SRA
			WHERE %exp:cWhereFil% 
   			ORDER BY SRA.RA_FILIAL
		EndSql

		dbSelectArea(cAliasFIL)
	EndIf

#ELSE
	cAliasSRA := "SRA"
	//Filtrar os funcionarios que serao processados
	dbSelectArea(cAliasSRA)
	(cAliasSRA)->(dbSetOrder(1))
	(cAliasSRA)->(dbSeek(cFilDe, .T.))
	lDbf := .T.
#ENDIF

///

//Posicionamento do primeiro registro e Loop Principal
While (cAliasFIL)->(!Eof())
	//Condicoes para DBF, nao serao necessarias em TOP pois estao aplicadas na query
	#IFNDEF TOP
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Consiste o De / Ate 										   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
    	If ((cAliasFIL)->RA_FILIAL < cFilDe .Or. (cAliasFIL)->RA_FILIAL > cFilAte)
			(cAliasFIL)->(dbSkip())
			Loop
		EndIf
	#ELSE
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Posiciona na tabela SRA - Fisica                    	 	   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		dbSelectArea("SRA")
		dbSetOrder(RetOrder("SRA", "RA_FILIAL+RA_MAT"))
		dbSeek((cAliasFIL)->(RA_FILIAL),.F.)
		cSraFilter	:= GpFltAlsGet( aRetFiltro , "SRA" )
		If !Empty( cSraFilter )
			If !( &( cSraFilter ) )
				(cAliasFIL)->(dbSkip())
				Loop
			EndIf
		EndIf
	
	#ENDIF

	aAdd( aInfoFIL, {(cAliasFIL)->RA_FILIAL} )
		(cAliasFIL)->(dbSkip())
EndDo

//Fecha alias que esta em uso
If (Select(cAliasFIL) > 0)
	(cAliasFIL)->(dbCloseArea())
EndIf

dbSelectArea("SRA")
dbGotop()

For nFil := 1 To Len(aInfoFil)
	//TRATAMENTO PARA O SINDICATO DA TABELA S061
	lContinua := .T.
	If ( nPosTab := fPosTab("S061", MV_PAR11, "==", 4, aInfoFil[nFil,1], "==" ,1) ) > 0
		If Empty(fTabela("S061",nPosTab, 5,,aInfoFil[nFil,1]))
			lSindVazio := .T. //Sindicato Vazio
		Else
			cSindic := fTabela("S061",nPosTab, 5,,aInfoFil[nFil,1])
		Endif
  	ElseIf ( nPosTab := fPosTab("S061", MV_PAR11, "==", 4, Space(LEN(MV_PAR01)),"==" ,1,,,,,Space(LEN(MV_PAR01)) ) ) > 0
		If Empty(fTabela("S061",nPosTab, 5))
			lSindVazio := .T. //Sindicato Vazio
		Else
			cSindic := fTabela("S061",nPosTab, 5)
		Endif
	Else
		lContinua := .F.
	Endif	 		

	//TRATAMENTO PARA A FILIAL DA TABELA S061
	If lContinua
		If ( nPosTab := fPosTab("S061", MV_PAR11, "==", 4, aInfoFil[nFil,1], "==" ,1) ) > 0
			If Empty(fTabela("S061",nPosTab, 1,,aInfoFil[nFil,1]))
				lFilVazia := .T. //Filial Vazia
			Else
				cFilS061 := fTabela("S061",nPosTab, 1,,aInfoFil[nFil,1])
			Endif
	  	ElseIf ( nPosTab := fPosTab("S061", MV_PAR11, "==", 4, Space(LEN(MV_PAR01)),"==" ,1,,,,,Space(LEN(MV_PAR01)) ) ) > 0
			lFilVazia := .T. //Filial Vazia
		Else
			lContinua := .F.
		Endif	
	Endif

	If lContinua	
		//Busca informacoes dos funcionarios
		#IFDEF TOP
			If !ExeInAs400()
		
				cAliasSRA := "QSRA"
		
				//Verifica se alias esta em uso
				If (Select(cAliasSRA) > 0)
					(cAliasSRA)->(dbCloseArea())
				EndIf
				
				//Tratamento categorias
				cCatQuery := ""
				If Empty(cCategoria)
					cCatQuery := "'" + "*" + "'"
				Else
					cCatQuery := Upper("" + fSqlIN(cCategoria, 1) + "")
				EndIf
		
				//Tratamento situacoes
				cSiqQuery := ""
				If Empty(cSituacao)
					cSitQuery := "'" + " " + "'"
				Else
					cSitQuery := Upper("" + fSqlIN(cSituacao, 1) + "")
				EndIf
				cWhere := ""
				If lFilVazia
					cWhere += " SRA.RA_FILIAL =" + "'" +aInfoFil[nFil,1]+ "'""
				Else
					cWhere += " SRA.RA_FILIAL =" + "'" +cFilS061+ "'""
				Endif
				
				cWhere += " AND SRA.RA_CC BETWEEN " + "'"+cCCDe +"'" + " AND "+ "'"+cCCAte + "'""
		   		If !Empty(cSindic)
		   			cWhere += " AND SRA.RA_SINDICA 	=" + "'" +cSindic + "'""
		   		Endif
		   		cWhere += " AND SRA.RA_MAT BETWEEN " + "'"+cMatDe +"'" + " AND "+ "'"+cMatAte + "'""
		   		cWhere += " AND SRA.RA_DEPTO BETWEEN " + "'"+cDeptoDe +"'" + " AND "+ "'"+cDeptoAte + "'""
		  		cWhere += " AND SRA.RA_CATFUNC IN ("+ cCatQuery + ") "
				cWhere += " AND SRA.RA_SITFOLH IN ("+ cSitQuery + ") "  
				cWhere += " AND SRA.D_E_L_E_T_ = ' ' "
		   		cWhere := "% " + cWhere + " %"
		                                          
				BeginSql alias cAliasSRA
					SELECT 
					RA_FILIAL, RA_MAT, RA_NOME, RA_SINDICA
					FROM %table:SRA% SRA
					WHERE %exp:cWhere% 
		   			ORDER BY SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME
				EndSql
		
				dbSelectArea(cAliasSRA)
			EndIf
		#ELSE
			cAliasSRA := "SRA"
			//Filtrar os funcionarios que serao processados
			dbSelectArea(cAliasSRA)
			(cAliasSRA)->(dbSetOrder(1))
			(cAliasSRA)->(dbSeek(cFilDe + cMatDe, .T.))
			lDbf := .T.
		#ENDIF
		
		ProcRegua((cAliasSRA)->(RecCount()))
		
		//Posicionamento do primeiro registro e Loop Principal
		While (cAliasSRA)->(!Eof())
			//Condicoes para DBF, nao serao necessarias em TOP pois estao aplicadas na query
			#IFNDEF TOP
				/*
				ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³ Consiste o De / Ate 										   ³
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		    	If ((cAliasSRA)->RA_FILIAL < cFilDe .Or. (cAliasSRA)->RA_FILIAL > cFilAte) .Or.;
		    		((cAliasSRA)->RA_CC < cCcDe .Or. (cAliasSRA)->RA_CC > cCCAte) .Or.;
					((cAliasSRA)->RA_MAT < cMatDe .Or. (cAliasSRA)->RA_MAT > cMatAte) .Or. ;
					!((cAliasSRA)->RA_SITFOLH $ cSituacao) .Or. !((cAliasSRA)->RA_CATFUNC $ cCategoria)
		
					(cAliasSRA)->(dbSkip())
					Loop
				EndIf
			#ELSE
				/*
				ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³ Posiciona na tabela SRA - Fisica                    	 	   ³
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				dbSelectArea("SRA")
				dbSetOrder(RetOrder("SRA", "RA_FILIAL+RA_MAT"))
				dbSeek((cAliasSRA)->(RA_FILIAL+RA_MAT),.F.)
				cSraFilter	:= GpFltAlsGet( aRetFiltro , "SRA" )
				If !Empty( cSraFilter )
					If !( &( cSraFilter ) )
						(cAliasSRA)->(dbSkip())
						Loop
					EndIf
				EndIf
			
			#ENDIF
		
			//IncProc para melhor performance
			IncProc(OemToAnsi(STR0008) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + (cAliasSRA)->RA_NOME)//"Gerando o registro de:"
			aAdd( aInfoSRA, {(cAliasSRA)->RA_FILIAL,(cAliasSRA)->RA_MAT, (cAliasSRA)->RA_NOME, fTabela("S061", nPosTab,6), fTabela("S061", nPosTab,7),fTabela("S061", nPosTab,5)  } )
			(cAliasSRA)->(dbSkip())
		EndDo
		
		//Fecha alias que esta em uso
		If (Select(cAliasSRA) > 0)
			(cAliasSRA)->(dbCloseArea())
		EndIf
	Endif
Next nFil

RestArea(aArea)

Return .T.

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Funcao    ³ fGp044Sx1		³Autor³  Claudinei Soares ³ Data ³14/09/2015³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descricao ³Verifica a existencia das perguntas criando-as caso nao     ³
³          ³existam.                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM044                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³Nil             												  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									  ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

Static Function fGp044Sx1(cPerg)

Local aSaveArea := GetArea()
Local aHelpEng 	:= {}
Local aHelpPor 	:= {}
Local aHelpSpa 	:= {}
Local aRegs		:= {}

//Tratamento para tamanho do grupo de perguntas
cPerg := PadR(cPerg, 11)

SX1->(dbSetOrder(1))

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³             Grupo   Ordem    Perg.Port.              		Perg.Esp.                   Perg.Ingles                    	Variavel     	Tipo   Tamanho 					Decimal 	Presel  	GSC    Valid               				Var01           Def01	DefSPA1	DefEng1	Cnt01 	Var02 	Def02	DefSpa2	DefEng2	Cnt02	Var03	Def03	DefSpa3      	DefEng3      	Cnt03    	Var04 	Def04    	DefSpa4  	DefEng4  	Cnt04 	Var05 	Def05 	DefSpa5  	DefEng5  	Cnt05 	XF3		GrgSxg     cPyme    	aHelpPor 	aHelpEng	   aHelpSpa      cHelp             ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
Aadd( aRegs,{ cPerg, "01"		,"Filial De?"		     		,"¿De Sucursal ?"         	,"From Branch ?"            	,"MV_CH1"		,"C"	,FWGETTAMFILIAL  			,00   		,00   		,"G" 	,""                 				,"MV_PAR01" ,   " "     	," "      	,""			,"" 	,""  	,""    ,""    	,""  	  	,""   	,""  	,""    ,""  	    	,""   		 	,""   		,""   	,""  		,""   		,""   		,""   	,""   	,""   	,""    	,""    	,""  	,"XM0" ,"033"   	,"S"   	,{}      	,{}      		,{}  			,".RHFILDE."	} )
Aadd( aRegs,{ cPerg, "02"		,"Filial Ate?"	     		,"¿A Sucursal ?"          	,"To Branch ?"              	,"MV_CH2"		,"C"	,FWGETTAMFILIAL  			,00   		,00   		,"G" 	,""                 				,"MV_PAR02" ,   " "     	," "      	,""			,""   	,""  	,""    ,""    	,""  	  	,""   	,""  	,""    ,""     	   	,""   			,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"XM0" ,"033"   	,"S"   	,{}      	,{}      		,{}      		,".RHFILAT."	} )
Aadd( aRegs,{ cPerg, "03"		,"Centro de Custo De?" 		,"¿De Centro de Costo ?"		,"From Cost Center ?" 	     	,"MV_CH5"		,"C"	,TamSx3("RA_CC")[1]  	,00   		,00   		,"G" 	,""        	 					,"MV_PAR03" ,   " "     	," "      	,""			,""   	,""  	,""    ,""       	,""  		,""   	,""  	,""    ,""   	    	,""   		 	,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"CTT" ,"004"   	,"S"   	,{}      	,{}      		,{}      		,".RHCCDE."	} )
Aadd( aRegs,{ cPerg, "04"		,"Centro de Custo Ate?"		,"¿A Centro de Costo ?"  	,"To Cost Center ?"		 		,"MV_CH6"		,"C"	,TamSx3("RA_CC")[1]  	,00   		,00   		,"G" 	,""                 	 			,"MV_PAR04" ,   " "     	," "     	,""			,""   	,""  	,""    ,""  		,""    	,""   	,""  	,""    ,""  			,""   	 	 	,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"CTT" ,"004"   	,"S"   	,{}      	,{}      		,{}   			,".RHCCAT."	} )
Aadd( aRegs,{ cPerg, "05"		,"Matricula De?"	     		,"¿De Matricula ?"        	,"From Registration ?"      	,"MV_CH3"		,"C"	,TamSx3("RA_MAT")[1]  	,00   		,00   		,"G" 	,""                 				,"MV_PAR05" ,   " " 		," "    	,""			,""		,""  	,""  	,""  	 	,"" 		,""    ,""  	,""    ,""  	    	,""   		 	,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"SRA" ,""   		,"S"   	,{}      	,{}      		,{}    		,".RHMATD."	} )
Aadd( aRegs,{ cPerg, "06"		,"Matricula Ate?"	     		,"¿A Matricula ?"     		,"To Registrations ?"       	,"MV_CH4"		,"C"	,TamSx3("RA_MAT")[1] 	,00   		,00   		,"G" 	,""                 				,"MV_PAR06" ,   " "     	," " 		,""			,""   	,""  	,""    ,""     	,""	   		,""   	,""  	,""  	,""  			,"" 			,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"SRA" ,""   		,"S"  	 	,{}      	,{}      		,{}   			,".RHMATA."	} )
Aadd( aRegs,{ cPerg, "07"		,"Departamento De?"	   		,"¿Departamento De?"       	,"From Registration ?"      	,"MV_CH3"		,"C"	,TamSx3("RA_DEPTO")[1]  	,00   		,00   		,"G" 	,""                 				,"MV_PAR07" ,   " " 		," "    	,""			,""		,""  	,""  	,""  	 	,"" 		,""    ,""  	,""    ,""  	    	,""   		 	,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"SQB" ,""   		,"S"   	,{}      	,{}      		,{}    		,".RHDPTDE."	} )
Aadd( aRegs,{ cPerg, "08"		,"Departamento Ate?"    		,"¿Departamento Ate?"   		,"To Registrations ?"       	,"MV_CH4"		,"C"	,TamSx3("RA_DEPTO")[1] 	,00   		,00   		,"G" 	,""                 				,"MV_PAR08" ,   " "     	," " 		,""			,""   	,""  	,""    ,""     	,""	   		,""   	,""  	,""  	,""  			,"" 			,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"SQB" ,""   		,"S"  	 	,{}      	,{}      		,{}   			,".RHDPTAT."	} )
Aadd( aRegs,{ cPerg, "09"		,"Categorias?"		 		,"¿Categorias por Calc. ?"	,"Categories to Calculate ?"	,"MV_CH7"		,"C"	,015  						,00   		,00   		,"G" 	,"fCategoria()"             	,"MV_PAR09" ,   " " 		," "    	,""			,""		,""  	,""  	,""  	  	,"" 		,""    ,""  	,""    ,""  	    	,""   		 	,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,""    ,""   		,"S"   	,{}      	,{}      		,{}    		,".RHCATEG."	} )
Aadd( aRegs,{ cPerg, "10"		,"Situações?"		     		,"¿Situaciones ?"		    	,"Status"				     		,"MV_CH8"		,"C"	,005  						,00   		,00   		,"G" 	,"fSituacao()"              	,"MV_PAR10" ,   " "     	," " 		,""			,""   	,""  	,""    ,""     	,""	   		,""   	,""  	,""  	,""  			,""  			,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,""    ,""   		,"S"   	,{}      	,{}      		,{}   			,".RHSITUA."	} )
Aadd( aRegs,{ cPerg, "11"		,"Tabela PPE ?"     			,"¿Tabla PPE ?"        		,"PPE Table ?"          			,"MV_CHA"		,"C"	,002  						,00   		,00   		,"G" 	,"NaoVazio()"       	 			,"MV_PAR11" ,   " "		," " 		,""			,""   	,""  	,""		,""			,"" 		,""   	,""  	,""    ,""  			,""   	 	 	,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"S61" ,""   		,"S"   	,{}      	,{}      		,{}   			,".RHTBS061."	} )

ValidPerg(aRegs,cPerg,.F.)			//-- Inclui Pergunta 
	
	//Adiciona helps das perguntas
	aAdd(aHelpPor,"Informe ou Selecione o Código da Filial")
	aAdd(aHelpPor,"para Filtro dos dados.")
	PutSX1Help("P"+".RHFILDE.", aHelpPor, aHelpEng, aHelpSpa,.T.) 
	
	aHelpPor := {}
	aAdd(aHelpPor,"Informe ou Selecione o Código da Filial")
	aAdd(aHelpPor,"Final para Filtro dos dados.")
	PutSX1Help("P"+ ".RHFILAT.", aHelpPor, aHelpEng, aHelpSpa,.T.)

	aHelpPor := {}
	aAdd(aHelpPor,"Informe ou Selecione o Código do")
	aAdd(aHelpPor,"Centro de Custo Inicial para")
	aAdd(aHelpPor,"Filtro dos dados.")
	PutSX1Help("P"+ ".RHCCDE.", aHelpPor, aHelpEng, aHelpSpa,.T.) 
	
	aHelpPor := {}
	aAdd(aHelpPor,"Informe ou Selecione o Código do")
	aAdd(aHelpPor,"Centro de Custo Final para")
	aAdd(aHelpPor,"Filtro dos dados.")
	PutSX1Help("P"+ ".RHCCAT.", aHelpPor, aHelpEng, aHelpSpa,.T.) 

	aHelpPor := {}
	aAdd(aHelpPor,"Informe ou Selecione o Código da")
	aAdd(aHelpPor,"Matrícula Inicial para Filtro dos dados.")
	PutSX1Help("P"+".RHMATA.", aHelpPor, aHelpEng, aHelpSpa,.T.)            
	
	aHelpPor := {}
	aAdd(aHelpPor,"Informe ou Selecione o Código da")
	aAdd(aHelpPor,"Matrícula Final para Filtro dos dados.")
	PutSX1Help("P"+".RHMATD.", aHelpPor, aHelpEng, aHelpSpa,.T.) 

	aHelpPor := {}
	aAdd(aHelpPor,"Informe ou Selecione o Código do")
	aAdd(aHelpPor,"Departamento Inicial para Filtro")
	aAdd(aHelpPor,"dos dados.")
	PutSX1Help("P"+".RHDPTDE.", aHelpPor, aHelpEng, aHelpSpa,.T.) 

	aHelpPor := {}
	aAdd(aHelpPor,"Informe ou Selecione o Código do")
	aAdd(aHelpPor,"Departamento Final para Filtro")
	aAdd(aHelpPor,"dos dados.")
	PutSX1Help("P"+".RHDPTAT.", aHelpPor, aHelpEng, aHelpSpa,.T.)

	aHelpPor := {}
	aAdd(aHelpPor,"Informe ou Selecione uma Categoria p/ ")
	aAdd(aHelpPor,"Funcionários para Filtro dos dados.")
	PutSX1Help("P"+".RHCATEG.", aHelpPor, aHelpEng, aHelpSpa,.T.)

	aHelpPor := {}
	aAdd(aHelpPor,"Informe ou Selecione as Situações dos ")
	aAdd(aHelpPor,"Funcionários para Filtro dos dados.")
	PutSX1Help("P"+".RHSITUA.", aHelpPor, aHelpEng, aHelpSpa,.T.) 

	aHelpPor := {}
	aAdd(aHelpPor,"Informe ou Selecione o código da")
	aAdd(aHelpPor,"Tabela S061 onde constam os dados do PPE.")
	PutSX1Help("P"+".RHTBS061.", aHelpPor, aHelpEng, aHelpSpa,.T.)

RestArea(aSaveArea)

Return Nil