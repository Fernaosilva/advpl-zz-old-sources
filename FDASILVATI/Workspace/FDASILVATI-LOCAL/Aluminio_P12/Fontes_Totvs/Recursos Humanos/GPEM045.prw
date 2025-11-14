#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEM045.CH"

#DEFINE TAMIMP  120
#DEFINE TAMTELA 086

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    	³ GPEM045    ³ Autor ³ Alessandro Santos     	      ³ Data ³ 06/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao 	³ Qualificacao cadastral do eSocial.                           			³±±
±±³             ³ Rotina para exportar informacoes de funcionarios e gerar arquivo txt	³±±
±±³             ³ na integracao com eSocial conforme parametros informados pelo usuario.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPEM045()                                                    			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      	³ Generico (DOS e Windows)                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data     ³ FNC			³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Claudinei S. ³06/10/2015³ TTLACN         ³Criacao novo fonte.                        ³±±
±±³Claudinei S. ³04/04/2016³ TTLACN         ³Ajustada a consulta padrao do pergunte.    ³±±
±±³Gustavo M.   ³22/12/2016³ MRH-3262       ³Ajuste na impressao de disco removivel.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function GPEM045()

Local cPerg       := "GPEM045"
Local nOpca       := 0                          
Local nContSays   := 1
Local aSays       := {}
Local aButtons	  := {} //Arrays locais de preferencia
Local aTitle      := {}
Local aArea	      := GetArea()
Local aAliasSRA   := SRA->(GetArea()) //Salva area SRA
Local bProcesso   := {|oSelf| fGp45Pro(oSelf, aTitle, cPerg, lVersao101)}
Local cCadastro   := OemToAnsi(STR0012) + " " + OemToAnsi(STR0013) + " " + OemToAnsi(STR0014)
/*"Geração de Arquivo txt para realizar validação dos CPF, NIS, Nome e data de nascimento em lote para não"
"comprometer o cadastramento inicial ou admissões de trabalhadores no eSocial."
"Se qualquer um dos campos CPF, NIS, Nome e data de nascimento do trabalhador, não possuir conteúdo,  a linha de registro do mesmo não será gerada."
*/

Private lVersao101 	:= (GetRpoRelease("R1.1"))
Private oProcess		:= Nil

//Adiciona titulo para Log
Aadd(aTitle, OemToAnsi(STR0011)) //"Log de Ocorrencias - Qualificação Cadastral"

//Ajusta Perguntas
fGp45Sx1(cPerg)
Pergunte(cPerg, .F.)

//Verificacao de versao
If lVersao101
	oProcess := tNewProcess():New(cPerg, OemToAnsi(STR0002), bProcesso, cCadastro, cPerg,,,,, .T., .T.) //"Qualificação cadastral eSocial"
Else
	AADD(aSays, OemToAnsi(Subs(cCadastro, nContSays, TAMTELA)))
	nContSays += Len(aSays[1])

	AADD(aSays, OemToAnsi(Subs(cCadastro, nContSays, TAMTELA - 1)))
	nContSays += Len(aSays[2])

	AADD(aSays, OemToAnsi(Subs(cCadastro, nContSays, TAMTELA - 1)))
	nContSays += Len(aSays[3])

	AADD(aSays, OemToAnsi(Subs(cCadastro, nContSays, TAMTELA)))
	nContSays += Len(aSays[4])

	AADD(aSays, OemToAnsi(Subs(cCadastro, nContSays, TAMTELA)))

	AADD(aButtons, {5,.T.,{|| Pergunte(cPerg, .T.)}})
	AADD(aButtons, {1,.T.,{|o| nOpca := 1, FechaBatch()}})
	AADD(aButtons, {2,.T.,{|o| FechaBatch() }} )

	FormBatch(OemToAnsi(STR0002), aSays, aButtons,,,) //"Qualificação cadastral eSocial"

	//Confirmacao
	IF nOpca == 1
		Processa({|lEnd| fGp45Pro(oProcess, aTitle, cPerg, lVersao101)}, OemToAnsi(STR0001)) //"Geração de arquivo txt"
	EndIf
EndIf

//Restaura Areas
RestArea(aAliasSRA)
RestArea(aArea)

Return()

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Funcao    ³ fGp45Pro		³Autor³  Alessandro Santos³ Data ³06/12/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descricao ³Processo de exportacao para txt e gravacao do arquivo.      ³
³          ³O controle dos campos que serao gravados sera pelo array    ³
³          ³aCposTxt, caso seja necessario incluir novos campos         ³
³          ³adicionar nesse array.                                      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM045                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

Static Function fGp45Pro(oProcess, aTitle, cPerg, lVersao101)

Local nHdl      	:= Nil
Local cLin 	   	:= ""
Local cArqTxt		:= MV_PAR09		// Diretorio + Nome do arquivo
Local nI        	:= 0
Local nX      	:= 0
Local cEOL  		:= CHR(13) + CHR(10)
Local aInfoSRA  	:= {}  
Local aLogProc  	:= {}
Local aCposTxt  	:= {"RA_CIC", "RA_PIS", "RA_NOMECMP", "RA_NASC"}

If lVersao101
	oProcess:SaveLog(OemToAnsi(STR0005)) //"Inicio do processamento"
EndIf

Private nOpc     	:= MV_PAR10 	// Opcao de Processamento

//Efetua validacoes
If !fGp45Vld(nOpc, @nHdl, aCposTxt, @cArqTxt, aLogProc, oProcess)
	Return()
EndIf

//Busca informacoes
fGp45Info(oProcess, aInfoSRA, aCposTxt, aLogProc, lVersao101)

If nOpc == 1 //Geracao de arquivo txt	
	If Len(aInfoSRA) > 0
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Gravacao do registro   									   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

		//Loop para geracao do arquivo
		For nI := 1 To Len(aInfoSRA)
			//Prepara buffer para receber os dados
			cLin := ""

			//Busca todos os campos para geracao do arquivo
			For nX := 1 To Len(aCposTxt)
				If nX < Len(aCposTxt)
					cLin += aInfoSRA[nI, nX] + ";"
				Else
					cLin += aInfoSRA[nI, nX]
				EndIf
			Next nX

			//Grava o buffer no arquivo de saida
			cLin += cEOL

			//Efetua gravacao
			fWrite(nHdl, cLin, Len(cLin))
		Next nI

		If lVersao101
			oProcess:SaveLog(OemToAnsi(STR0019) + " - " + cArqTxt) //"Arquivo de Qualificação Cadastral gerado"
		Else
			MsgInfo(OemToAnsi(STR0019) + " - " + cArqTxt) //"Arquivo de Qualificação Cadastral gerado"
		EndIf	
	EndIf
	
	//Encerramento
	fClose(nHdl)
	nHdl := Nil
	 
	 //Imprime inconsistencias		
	If Len(aLogProc) > 0 //Imprime inconsistencias
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Apresenta com Log de erros                              ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
   		fMakeLog({aLogProc}, aTitle, Nil, Nil, cPerg, OemToAnsi(STR0011), "M", "P",, .F.) //"Log de Ocorrencias - Qualificação Cadastral"
	EndIf		
Else //Impressao de Inconsistencias
	//Apresentacao de Log
	If Len(aLogProc) > 0
		If lVersao101
			oProcess:SaveLog(OemToAnsi(STR0018)) //"Impressão do Relatório de Inconsistências do eSocial"
		EndIf

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Apresenta com Log de erros                              ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
   		fMakeLog({aLogProc}, aTitle, Nil, Nil, cPerg, OemToAnsi(STR0011), "M", "P",, .F.) //"Log de Ocorrencias - Qualificação Cadastral"
	Else		
		MsgAlert(OemToAnsi(STR0017)) //"Não existem informações para serem impressas, verifique os parâmetros de impressão"
	EndIf
EndIf

Return()

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Funcao    ³ fGp45Vld       ³Autor³  Alessandro Santos³ Data ³06/12/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descricao ³Validacoes para geracao do arquivo txt ou impressao de incon³
³          ³cistencias.                                                 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM045                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

Static Function fGp45Vld(nOpc, nHdl, aCposTxt, cArqTxt, aLogProc, oProcess)

Local nI        := 0
Local lNivelSRA := .T.

//Validacao do nivel do usuario, caso nao seja suficiente nao entra no processo
For nI := 1 To Len(aCposTxt)
	If !CpoChkNivel(aCposTxt[nI])
		lNivelSRA := .F.
	EndIf
Next nI

//Campo SRA_NOME verificado a parte pois utilizado somente se RA_NOMECMP vazio, portando nao pode estar no array aCposTxt
If !CpoChkNivel("RA_NOME")
	lNivelSRA := .F.
EndIf

If nOpc == 1 .And. !lNivelSRA //Geracao de arquivo txt porem sem permissao de acesso a tabela SRA
	If lVersao101
		oProcess:SaveLog(OemToAnsi(STR0015) + " - " +  OemToAnsi(STR0016)) //"Nível do usuário não permite acessar a rotina"##"Consulte o administrador do sistema"
	Else
		aAdd(aLogProc, OemToAnsi(STR0015) + " - " + OemToAnsi(STR0016)) //"Nível do usuário não permite acessar a rotina"##"Consulte o administrador do sistema"
	EndIf

	Return(.F.)
ElseIf nOpc == 2 .And. !lNivelSRA //Impressao de Inconsistencias porem sem permissao de acesso a tabela SRA
	MsgAlert(OemToAnsi(STR0016) + " - " +  OemToAnsi(STR0017))
	
	Return(.F.)
EndIf

//Cria o Arquivo de Saida
If nOpc == 1
	Ferase(cArqTxt)
	nHdl := fCreate(cArqTxt)

	If nHdl == -1
		If lVersao101
			oProcess:SaveLog(OemToAnsi(STR0003) + " - " +  OemToAnsi(STR0004)) //"Não foi possivel criar o arquivo de saída"##"Favor verificar parametros"
		Else
			aAdd(aLogProc, OemToAnsi(STR0003) + " - " + OemToAnsi(STR0004)) //"Não foi possivel criar o arquivo de saída"##"Favor verificar parametros"
		EndIf

		Return(.F.)
	EndIf
EndIf

Return(.T.)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Funcao    ³ fGp45Info      ³Autor³  Alessandro Santos³ Data ³06/12/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descricao ³Busca informacoes dos funcionarios e verifica a existencia  ³
³          ³de inconsistencias conforme parametros informados.          ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM045                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

Static Function fGp45Info(oProcess, aInfoSRA, aCposTxt, aLogProc, lVersao101)

Local nI         := 0
Local nGera	   := 0
Local cAliasSRA  := ""
Local cCposQuery := ""
Local cCatQuery  := ""
Local cSitQuery  := ""
Local cMsgErro   := ""
Local cCpoAux    := ""
Local cCpo       := ""
Local cFilDe     := MV_PAR01 //Filial De
Local cFilAte    := MV_PAR02 //Filial Ate
Local cMatDe     := MV_PAR03 //Matricula De
Local cMatAte    := MV_PAR04 //Matricula Ate
Local cCCDe      := MV_PAR05 //Centro de Custo De
Local cCCAte     := MV_PAR06 //Centro de Custo Ate
Local cCategoria := MV_PAR07 //Categoria
Local cSituacao  := MV_PAR08 //Situacao
Local cLogGera   := ""
Local aLogGera   := {}

SX3->(dbSetOrder(2)) //Indice por campo

//Busca informacoes dos usuarios
#IFDEF TOP
	If !ExeInAs400()

		cAliasSRA := "QSRA"

		//Verifica se alias esta em uso
		If (Select(cAliasSRA) > 0)
			(cAliasSRA)->(dbCloseArea())
		EndIf

		//Adiciona campos da consulta
		cCposQuery 	:= "%RA_FILIAL,RA_MAT, RA_NOME, RA_CATFUNC,"

		For nI := 1 To Len(aCposTxt)
			If nI < Len(aCposTxt) //Verifica se ultimo registro
				cCposQuery += aCposTxt[nI] + ","
			Else
				cCposQuery += aCposTxt[nI] + "%"
			EndIf
		Next nI

		//Tratamento categorias
		If Empty(cCategoria)
			cCatQuery := "%'" + "*" + "'%"
		Else
			cCatQuery := Upper("%" + fSqlIN(cCategoria, 1) + "%")
		EndIf

		//Tratamento situacoes
		If Empty(cSituacao)
			cSitQuery := "%'" + " " + "'%"
		Else
			cSitQuery := Upper("%" + fSqlIN(cSituacao, 1) + "%")
		EndIf

		//Sempre que alterar esta query, a query abaixo (count), tb devera ser alterada.
		BeginSql alias cAliasSRA
			SELECT %exp:cCposQuery%
			FROM %table:SRA% SRA
			WHERE  SRA.RA_FILIAL BETWEEN %exp:cFilDe% AND %exp:cFilAte%
				   AND SRA.RA_MAT BETWEEN %exp:cMatDe% AND %exp:cMatAte%
				   AND SRA.RA_CC BETWEEN %exp:cCCDe% AND %exp:cCCAte%
				   AND SRA.RA_CATFUNC IN (%exp:cCatQuery%)
				   AND SRA.RA_SITFOLH IN (%exp:cSitQuery%)
   				   AND SRA.%notDel%
   			ORDER BY SRA.RA_FILIAL, SRA.RA_MAT
		EndSql

		dbSelectArea(cAliasSRA)
	EndIf
#ELSE
	cAliasSRA := "SRA"

	//Filtrar os funcionarios que serao processados
	dbSelectArea(cAliasSRA)
	(cAliasSRA)->(dbSetOrder(1))
	(cAliasSRA)->(dbSeek(cFilDe + cMatDe, .T.))
#ENDIF

//Layout do Arquivo de Saida

If lVersao101
	oProcess:SetRegua1((cAliasSRA)->(RecCount()))
Else
	ProcRegua((cAliasSRA)->(RecCount()))
EndIf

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
	#ENDIF

	//IncProc para melhor performance
	If lVersao101
		oProcess:IncRegua1(OemToAnsi(STR0006) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + (cAliasSRA)->RA_NOME) //"Gerando o registro de:"
	Else
		IncProc((cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + (cAliasSRA)->RA_NOME)
	EndIf

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Validacoes do funcionario  								   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
    cMsgErro := "" //Limpa variavel que armazena erros

	//CPF
	If Empty((cAliasSRA)->RA_CIC)
		cMsgErro += OemToAnsi(STR0007) + " / " //"CPF esta vazio"
	EndIf

	//PIS
	If Empty((cAliasSRA)->RA_PIS)
		cMsgErro += OemToAnsi(STR0008) + " / " //"PIS está vazio"
	EndIf

	//Nome Completo e Nome
	If Empty((cAliasSRA)->RA_NOMECMP) .And. Empty((cAliasSRA)->RA_NOME)
		cMsgErro += OemToAnsi(STR0009) + " / " //"Nome completo e Nome estão vazios"
	EndIf

	//Data Nascimento
	If Empty((cAliasSRA)->RA_NASC) //Data nascimento vazia
		cMsgErro += OemToAnsi(STR0010) + " / " //"Data de nascimento esta vazia"
	EndIf

	If Empty(cMsgErro) //Adiciona informacoes no array
		aAdd(aInfoSRA, Array(Len(aCposTxt))) //Inicializa array para adicionar informacoes do funcionario

		//Busca todos os campos para geracao do arquivo
		For nI := 1 To Len(aCposTxt)
			If SX3->(dbSeek(aCposTxt[nI]))
				//Inicializa as variaveis de informacoes
				cCpoAux := ""
				cCpo    := ""

				If SX3->X3_TIPO == "D" //Campo Data
					cCpoAux := DToS(FieldGet(FieldPos(aCposTxt[nI])))

					If !Empty(cCpoAux)
						//Tratamento para gravacao em formato dia/mes/ano
						cCpo := Subs(cCpoAux, 7, 2)
						cCpo += Subs(cCpoAux, 5, 2)
						cCpo += Subs(cCpoAux, 1, 4)
					EndIf
				ElseIf SX3->X3_TIPO == "C" // Campo Caractere
					cCpoAux := AllTrim(FieldGet(FieldPos(aCposTxt[nI])))

					//Tratamento de tamanho das informacoes e gravacao de Nome caso Nome completpo esteja vazio
					If SX3->X3_CAMPO == "RA_NOMECMP" .And. Len(cCpoAux) > 60
						cCpo := Subs(cCpoAux, 1, 60)
					ElseIf SX3->X3_CAMPO == "RA_NOMECMP" .And. Empty(cCpoAux) //Nome completo vazio grava nome
						cCpo := AllTrim((cAliasSRA)->RA_NOME)
					Else
						cCpo := cCpoAux
					EndIf
				Else  //Campo Numerico
					cCpoAux := CValToChar(FieldGet(FieldPos(aCposTxt[nI])))
					cCpo    := cCpoAux
				EndIf
			EndIf

			aInfoSRA[Len(aInfoSRA), nI] := cCpo
		Next nI
		
		//Tratamento para funcionarios gerados no arquivo - LOG
 		cLogGera	:= 	DToC(dDataBase) + " - " + AllTrim((cAliasSRA)->RA_FILIAL) + " - "  
 		cLogGera	+= 	AllTrim((cAliasSRA)->RA_MAT) + " - " + AllTrim((cAliasSRA)->RA_NOME)

		//Tratamento para tamanho do Log de funcionarios gerados no arquivo.		
 		If Len(cLogGera) <= TAMIMP
 			aAdd(aLogGera, cLogGera)
 		Else
 			aAdd(aLogGera, Subs(cLogGera, 1, TAMIMP))
 			aAdd(aLogGera, Subs(cLogGera, TAMIMP + 1, Len(cLogGera) - TAMIMP))
 		EndIf
	Else //Adiciona registro no Log
		cMsgAux := DToC(dDataBase) + " - " + AllTrim((cAliasSRA)->RA_FILIAL) + " - "
		cMsgAux += AllTrim((cAliasSRA)->RA_MAT) + " - " + AllTrim((cAliasSRA)->RA_NOME) + " - "
		cMsgAux += Subs(cMsgErro, 1, Len(cMsgErro) - 3) //Remove barra " / " do final da string

		cMsgErro := cMsgAux

		//Tratamento para tamanho do Log
		If Len(cMsgErro) <= TAMIMP
			aAdd(aLogProc, cMsgErro)
		Else
			aAdd(aLogProc, Subs(cMsgErro, 1, TAMIMP))
			aAdd(aLogProc, Subs(cMsgErro, TAMIMP + 1, Len(cMsgErro) - TAMIMP))
		EndIf
    EndIf

	(cAliasSRA)->(dbSkip())
EndDo

//Se algum funcionario foi gerado no arquivo adiciona no log.
If Len(aLogGera) > 0
	Aadd( aLogProc,{})
	If nOpc == 1
		Aadd( aLogProc, OemToAnsi(STR0020))
	Else
		Aadd( alogProc, OemToAnsi(STR0021))
	Endif
	Aadd( aLogProc,{})
	For nGera = 1 to Len(aLogGera)
		aAdd(aLogProc,aLogGera[nGera])
	Next nGera
Endif

//Fecha alias que esta em uso
If (Select(cAliasSRA) > 0)
	(cAliasSRA)->(dbCloseArea())
EndIf

Return()

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Funcao    ³ fGp45Sx1		³Autor³  Alessandro Santos³ Data ³06/12/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descricao ³Verifica a existencia das perguntas criando-as caso nao     ³
³          ³existam.                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM045                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

Static Function fGp45Sx1(cPerg)

Local cKey     := ""
Local aHelpEng := {}
Local aHelpPor := {}
Local aHelpSpa := {}
Local aRegs	 := {}

//Tratamento para tamanho do grupo de perguntas
cPerg := PadR(cPerg, 10)

SX1->(dbSetOrder(1))

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³             Grupo   Ordem    Perg.Port.              		Perg.Esp.                   Perg.Ingles                    	Variavel     	Tipo   Tamanho 					Decimal 	Presel  	GSC    Valid               				Var01           Def01                  DefSPA1    	           DefEng1  	       	Cnt01 	Var02 	Def02               		DefSpa2             	DefEng2	  			Cnt02	Var03	Def03	DefSpa3      	DefEng3      	Cnt03    	Var04 	Def04    	DefSpa4  	DefEng4  	Cnt04 	Var05 	Def05 	DefSpa5  	DefEng5  	Cnt05 	XF3		GrgSxg     cPyme    	aHelpPor 	aHelpEng	   aHelpSpa      cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd( aRegs,{ cPerg, "01"		,"Filial De ?"		    	,"¿De Sucursal ?"         	,"From Branch ?"            	,"MV_CH1"		,"C"	,FWGETTAMFILIAL  		,0   		,0   		,"G" 	,""                 			,"MV_PAR01" ,   " "               	,    " "       	  		  	,""               	,"" 	,""  	,""                			,""    					,""  	  		   	,""   	,""  	,""		,""  	    	,""   		 	,""   		,""   	,""  		,""   		,""   		,""   	,""   	,""   	,""    	,""    	,""  	,"XM0" ,"033"   	,"S"   	,{}      	,{}      		,{}  		,".RHFILDE."	} )
Aadd( aRegs,{ cPerg, "02"		,"Filial Ate ?"	     		,"¿A Sucursal ?"          	,"To Branch ?"              	,"MV_CH2"		,"C"	,FWGETTAMFILIAL  		,0   		,0   		,"G" 	,""                 			,"MV_PAR02" ,   " "               	,    " "           		  	,""               	,""   	,""  	,""                			,""    					,""  	  		   	,""   	,""  	,""		,""     	   	,""   			,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"XM0" ,"033"   	,"S"   	,{}      	,{}      		,{}      	,".RHFILAT."	} )
Aadd( aRegs,{ cPerg, "03"		,"Matricula De ?"	     	,"¿De Matricula ?"        	,"From Registration ?"      	,"MV_CH3"		,"C"	,TamSx3("RA_MAT")[1]  	,0   		,0   		,"C" 	,""                 			,"MV_PAR03" ,   " " 				,    " "    				,""   				,""		,""  	,""  						,""  	 				,"" 				,""		,""  	,""		,""  	    	,""   		 	,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"SRA" ,""   		,"S"   	,{}      	,{}      		,{}    		,".RHMATD."		} )
Aadd( aRegs,{ cPerg, "04"		,"Matricula Ate ?"	     	,"¿A Matricula ?"     		,"To Registrations ?"       	,"MV_CH4"		,"C"	,TamSx3("RA_MAT")[1] 	,0   		,0   		,"C" 	,""                 			,"MV_PAR04" ,   " "       			,    " " 		  			,""	      			,""   	,""  	,""         				,""     		  		,""	   				,""   	,""  	,""		,""  			,"" 			,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"SRA" ,""   		,"S"	,{}      	,{}      		,{}   		,".RHMATA."		} )
Aadd( aRegs,{ cPerg, "05"		,"Centro de Custo De ?" 	,"¿De Centro de Costo ?"	,"From Cost Center ?" 	     	,"MV_CH5"		,"C"	,TamSx3("RA_CC")[1]  	,0   		,0   		,"G" 	,""        	 					,"MV_PAR05" ,   " "               	,    " "           		  	,""     	        ,""   	,""  	,""                			,""        				,""  		 	   	,""   	,""  	,""		,""   	    	,""   		 	,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"CTT" ,"004"   	,"S"   	,{}      	,{}      		,{}      	,".RHCCDE."		} )
Aadd( aRegs,{ cPerg, "06"		,"Centro de Custo Ate ?"	,"¿A Centro de Costo ?"  	,"To Cost Center ?"		 		,"MV_CH6"		,"C"	,TamSx3("RA_CC")[1]  	,0   		,0   		,"C" 	,""                 	 		,"MV_PAR06" ,   " "        			,    " "     		  		,""         		,""   	,""  	,""            				,""  			  		,""    	   			,""   	,""  	,""		,""  			,""   	 	 	,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,"CTT" ,"004"   	,"S"   	,{}      	,{}      		,{}   		,".RHCCAT."		} )
Aadd( aRegs,{ cPerg, "07"		,"Categorias ?"		 		,"¿Categorias por Calc. ?"	,"Categories to Calculate ?"	,"MV_CH7"		,"C"	,015  					,0   		,0   		,"C" 	,"fCategoria()"             	,"MV_PAR07" ,   " " 				,    " "    				,""   				,""		,""  	,""  						,""  	  				,"" 				,""		,""  	,""		,""  	    	,""   		 	,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,""    ,""   		,"S"   	,{}      	,{}      		,{}    		,".RHCATEG."	} )
Aadd( aRegs,{ cPerg, "08"		,"Situações ?"		     	,"¿Situaciones ?"		    ,"Status"				     	,"MV_CH8"		,"C"	,005  					,0   		,0   		,"C" 	,"fSituacao()"              	,"MV_PAR08" ,   " "       			,    " " 		  			,""   	   			,""   	,""  	,""         				,""     		  		,""	   				,""   	,""  	,""  	,""  			,""  			,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,""    ,""   		,"S"   	,{}      	,{}      		,{}   		,".RHSITUA."	} )
Aadd( aRegs,{ cPerg, "09"		,"Dir. Arquivo Saida ?" 	,"¿Dir. Archivo Salida ?" 	,"Dir. Output File ?"       	,"MV_CH9"		,"C"	,090  					,0   		,0   		,"G" 	,"GetDir() .and. NaoVazio()"	,"MV_PAR09" ,   " "               	,    " "           		  	,""     	        ,""   	,""  	,""                			,""        				,""  		 	   	,""   	,""  	,""		,""   	    	,""   		 	,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,""    ,""   		,"S"   	,{}    		,{}      		,{}     	,".RHARQSA."	} )
Aadd( aRegs,{ cPerg, "10"		,"Processamento ?"      	,"¿Tratamineto?"        	,"Processing ?"          		,"MV_CHA"		,"N"	,001  					,0   		,0   		,"C" 	,""                 	 		,"MV_PAR10" ,   "Gerar Arquivo "	,    "Generar el Archivo " 	,"Generate File "	,""   	,""  	,"Imprimir Incon."			,"Impression Incon."	,"Print Incons." 	,""   	,""  	,""		,""  			,""   	 	 	,""   		,""   	,""  		,""   		,""   		,""    ,""   	,""   	,""    	,""    	,""   	,""    ,""   		,"S"   	,{}      	,{}      		,{}   		,".RHPROCE."	} )

ValidPerg(aRegs,cPerg,.F.)			//-- Inclui Pergunta 

	
	//Adiciona helps das perguntas
	cKey := ".RHARQSA." //Dir. Arquivo Saida

	aHelpPor := {}
	aHelpSpa := {}
	aHelpEng := {}

	//Portugues
	aAdd(aHelpPor,"Informe o diretório de saída para ")
	aAdd(aHelpPor,"gravação do arquivo.")

	//Espanhol
	aAdd(aHelpSpa,"Informe el directorio de salida para ")
	aAdd(aHelpSpa,"escribir el archivo.")

	//Ingles
	aAdd(aHelpEng, "Enter the output directory to ")
	aAdd(aHelpEng, "write the file.")

	PutSX1Help(cKey, aHelpPor, aHelpEng, aHelpSpa)

	cKey := ".RHPROCE." //Processamento

	aHelpPor := {}
	aHelpSpa := {}
	aHelpEng := {}

	//Portugues
	aAdd(aHelpPor,"Selecione o tipo de processamento ")
	aAdd(aHelpPor,"para execução.")

	//Espanhol
	aAdd(aHelpSpa,"Seleccionar el tipo de procesamiento ")
	aAdd(aHelpSpa,"para llevar a cabo.")

	//Ingles
	aAdd(aHelpEng, "Select the type of processing  ")
	aAdd(aHelpEng, "to perform.")

	PutSX1Help(cKey, aHelpPor, aHelpEng, aHelpSpa)
//EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GetDire  ºAutor  ³ Claudinei Soares   º Data ³ 26/06/2014  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Usado no Pergunte para indicar o diretorio a ser gerado o  º±±
±±º          ³ arquivo texto.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM024                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetDir()

Local mvRet:=Alltrim(ReadVar())
Local cFile                                                    

oWnd   := GetWndDefault()
cFile  := cGetFile("Arquivo Texto","Informe o nome do arquivo com a extensão TXT:",,"C:\",.F.,GETF_LOCALHARD + GETF_RETDIRECTORY + GETF_LOCALFLOPPY) ////"Arquivo Texto"###"Informe o nome do arquivo com a extensão TXT:"

If Empty(cFile)
	Return(.F.)
Endif

cDrive := Alltrim(Upper(cFile))

&mvRet := cFile

If oWnd != Nil
	GetdRefresh()
EndIf

Return( .T. )