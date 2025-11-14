#Include "PROTHEUS.CH"
#Include "AP5MAIL.CH"
#include "FINA205.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FinA205  ³ Autor ³ Aldo Barbosa dos Santos³ Data ³ 30/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorno da comunica‡„o banc ria via Job  (Receber)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FinA205()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        	³  /  /  ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FinA205(aParam)
Local nCntFor

// Executa apenas se for chamado pelo Schedule
// a variavel abaixo e util para debug da rotina via execucao normal
Private lExecJob := .F.
Private aMsgSch  := {}

// seta uma empreas
//RpcSetEnv( '99', '01' )

Private cCadastro  := STR0001 // "Retorno Bancario Automatico (Receber)"

ConOut("*** INICIO >> "+cCadastro+Dtoc(Date())+" "+Time())

if Valtype(aParam) <> "A" 
	ConOut("*** "+STR0002) // "Processo pode ser executado apenas via Schedule"
	Return Nil
Endif

// ao passar parametros considera que foi chamado pelo schedule
lExecJob := .T.

// manter posicionado pois o FINA200 vai utilizar estas informacoes
if Valtype(aParam) == "A"
	RpcSetEnv( aParam[1], aParam[2] )
Endif

BatchProcess(cCadastro, cCadastro , "FA205JOB" , { || FA205JOB() } , { || .F. } )

// se o parametro nao esta definido, envia as mensagens para o console
If Empty(GetMv("MV_RETMAIL",, "")) .and. Len(aMsgSch) > 0
	For nCntFor := 1 to Len(aMsgSch)
		ConOut(aMsgSch[nCntFor])
	Next
EndIf

ConOut("*** "+STR0003+"   >> "+cCadastro+Dtoc(Date())+" "+Time()) // FIM

Return Nil



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FA205JOB ³ Autor ³ Aldo Barbosa dos Santos³ Data ³ 15/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorno da comunica‡„o banc ria via Job                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FA205JOB()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           	³  /  /  ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FA205JOB()
Local cPerg	:= Padr("AFI200",Len(SX1->X1_GRUPO))
Local cQuery  // query de bancos que serao executados automaticamente
Local aVetPar // vetor das perguntas
Local cAliasSEE  // alias temporario dos banco que serao executados
Local nA, nB, nC
Local aVetArqs 	:= {}
Local lDirInc 	:= SEE->( ColumnPos( "EE_INCREC" ) ) > 0
Local cDirInc 	:= ""

SA6->( Dbsetorder(1))
SEE->( Dbsetorder(1))

// le as perguntas do FINA200 que serao modificadas de acordo com os novos
// campos da tabela de bancos
//Pergunte(cPergunta,lAsk,cTitle,lOnlyView,oDlg,lUseProf,aPerg,lBreakLine,lHasHelp)
Pergunte(cPerg,    .F., Nil,    Nil,     Nil, .F.)

// seleciona todas as contas que estao programadas para recebimento automatico
cQuery := "SELECT R_E_C_N_O_ REGSEE "
cQuery += " FROM "+RetSqlName("SEE")+ " SEE "
cQuery += "WHERE EE_FILIAL ='"+xFilial("SEE")+"'"
cQuery += "  AND EE_RETAUT IN ('1','3') " // 1.recebimento; 3.ambos
cQuery += "  AND SEE.D_E_L_E_T_ <> '*'"
cQuery += " ORDER BY EE_DIRREC"

cAliasSEE := GetNextAlias()
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSEE,.T.,.T.)

Do While (cAliasSEE)->( ! Eof())
	 Aadd(aVetArqs, (cAliasSEE)->REGSEE )
	(cAliasSEE)->( Dbskip())
Enddo

(cAliasSEE)->( DbcloseArea())



For nC := 1 to Len(aVetArqs)
	// manter posicionado pois o FINA200 vai utilizar estas informacoes
	SEE->( Dbgoto( aVetArqs[nC]))

	/*__________________________________
	| Perguntas:								|
	| __________________________________|
	|												|
	| 01	Mostra Lanc Contab ?				|
	| 02	Aglut Lancamentos ?				|
	| 03	Atualiza Moedas por ?			|
	| 04	Arquivo de Entrada ?				|
	| 05	Arquivo de Config ?				|
	| 06	Codigo do Banco ?					|
	| 07	Codigo da Agencia ?				|
	| 08	Codigo da Conta ?					|
	| 09	Codigo da Sub-Conta ?			|
	| 10	Abate Desc Comissao ?			|
	| 11	Contabiliza On Line ?			|
	| 12	Configuracao CNAB ?				|
	| 13	Processa Filial?					|
	| 14	Contabiliza Transferencia ?	|
	| 15	Considera Dias de Retencao ?	|
	|___________________________________|
	*/

	// verifica se todos os parametros necessarios foram preechindos e grava no log
	if ! SEE->EE_RETAUT $ "123" .or. FA205ERRO()
		Loop
	Endif


	// atualiza o pergunte do FINA200 de acordo com a tabela de bancos
	//	          valor atual	valor novo
	aVetPar := {{mv_par01	, '2'					},; // 01	Mostra Lanc Contab ?
					{mv_par02	,SEE->EE_AGLCTB 	},; // 02	Aglut Lancamentos ?
					{mv_par03	,SEE->EE_ATUMOE 	},; // 03	Atualiza Moedas por ?
					{mv_par04	, mv_par04        },; // 04	Arquivo de Entrada ?
					{mv_par05	,SEE->EE_CFGREC	},; // 05	Arquivo de Config ?
					{mv_par06	,SEE->EE_CODIGO	},; // 06	Codigo do Banco ?
					{mv_par07	,SEE->EE_AGENCIA	},; // 07	Codigo da Agencia ?
					{mv_par08	,SEE->EE_CONTA		},; // 08	Codigo da Conta ?
					{mv_par09	,SEE->EE_SUBCTA	},; // 09	Codigo da Sub-Conta ?
					{mv_par10	,SEE->EE_DESCOM	},; // 10	Abate Desc Comissao ?
					{mv_par11	, '2'					},; // 11	Contabiliza On Line ?
					{mv_par12	,SEE->EE_CNABRC 	},; // 12	Configuracao CNAB ?
					{mv_par13	,SEE->EE_PROCFL 	},; // 13	Processa Filial?
					{mv_par14	,SEE->EE_CTBTRF	},; // 14	Contabiliza Transferencia ?
					{mv_par15	,SEE->EE_RETBCO	}}  // 15	Considera Dias de Retencao ?


	// le os arquivos do diretorio configurado
	cDirArq := Alltrim(SEE->EE_DIRREC)
	cDirBk  := Alltrim(SEE->EE_BKPREC)
	If lDirInc
		cDirInc := Alltrim(SEE->EE_INCREC)
	Endif
	aArq    := Directory(cDirArq+"*."+SEE->EE_EXTEN)
	For nA := 1 to Len(aArq)
		// armazena o nome do arquivo nos parametros
		aVetPar[04,2] := cDirArq+aArq[nA,1]

		// atualiza as perguntas do FINA200 conforme os dados do arquivo de bancos
		SX1->( dbSetORder(1))
		For nB := 1 to Len(aVetPar)
			If SX1->( DbSeek(PadR( cPerg, Len(SX1->X1_GRUPO)) +Strzero(nB,2)))
				Reclock("SX1",.F.)
				SX1->X1_CNT01 := aVetPar[nB,2]
				if SX1->X1_GSC == "C"
					SX1->X1_PRESEL := Val(aVetPar[nB,2])
				Endif

				SX1->( DbUnlock() )
		    EndIf
		Next

		// atualiza o pergunte do FINR650
		aVet650 := {{mv_par01	, aVetPar[04,2]	},; // 01 Arquivo de Entrada ?
						{mv_par02	, SEE->EE_CFGREC	},; // 02 Arquivo de Config ?
						{mv_par03	, SEE->EE_CODIGO	},; // 03 Codigo do Banco ?
						{mv_par04	, SEE->EE_AGENCIA	},; // 04 Codigo da Agencia ?
						{mv_par05	, SEE->EE_CONTA	},; // 05 Codigo da Conta ?
						{mv_par06	, SEE->EE_SUBCTA	},; // 06 Codigo da SubConta ?
						{mv_par07	, "1"					},; // 07 Carteira ?  1=Receber;2=Pagar
						{mv_par08	, SEE->EE_CNABRC	}}  // 08 Configuracao CNAB ?

		// atualiza as perguntas do FINR650 conforme os dados do arquivo de bancos
		SX1->( dbSetORder(1))
		For nB := 1 to Len(aVet650)
			If SX1->( DbSeek(PadR("FIN650", Len(SX1->X1_GRUPO)) +Strzero(nB,2)))
				Reclock("SX1",.F.)
				SX1->X1_CNT01 := aVet650[nB,2]
				if SX1->X1_GSC == "C"
					SX1->X1_PRESEL := Val(aVet650[nB,2])
				Endif

				SX1->( DbUnlock() )
		    EndIf
		Next

  		// controle de mensagens de erro
  		aMsgSch := {}

  		// controle de titulos baixados
  		aFA205R := {}

		ProcLogAtu("INICIO",STR0001+" - "+STR0004+aVetPar[04,2]) // "Retorno Bancario Automatico (Receber)" # "Arquivo:"

		SaveInter()

		// executa a consistencia antes de executar o recebimento
		FINR650()

		// executa a rotina de recebimento
		FINA200()

		FA205MAIL(STR0001,aVetPar[04,2],aMsgSch) // "Retorno Bancario Automatico (Receber)"

		RestInter()

		if Len(aMsgSch) == 0 .OR. Substr(aMsgSch[1],1,46) == STR0027
			// copia o arquivo para o diretorio de backup
			cArq 	:= aArq[nA,1]
			if ! _CopyFile(aVetPar[04,2], cDirBk+cArq)
				Aadd(aMsgSch, STR0021+aVetPar[04,2]+STR0022+cDirBk+STR0023)
			Else
				Ferase(aVetPar[04,2])
				if File(aVetPar[04,2])
					Aadd(aMsgSch,STR0024+aVetPar[04,2]+STR0025+cDirBk)
				Endif
			Endif
		ElseIf lDirInc
		// copia o arquivo para o diretorio de Inconsistencia.
			cArq 	:= aArq[nA,1]
			if ! _CopyFile(aVetPar[04,2], cDirInc+cArq)
				Aadd(aMsgSch, STR0021+aVetPar[04,2]+STR0022+cDirInc+STR0023)
			Else
				Aadd(aMsgSch, STR0004+aVetPar[04,2]+STR0028+cDirInc+STR0029)
				Ferase(aVetPar[04,2])
				if File(aVetPar[04,2])
					Aadd(aMsgSch,STR0024+aVetPar[04,2]+STR0025+cDirInc)
				Endif
			Endif	
		Endif

		ProcLogAtu("FIM",STR0001+" - "+STR0004+aVetPar[04,2]) // "Retorno Bancario Automatico (Receber)" # "Arquivo:"
		cPerg	:= Padr("AFI200",Len(SX1->X1_GRUPO))

		Sleep(3000)

	Next

Next

Return



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA205VLD  ºAutor  ³ Aldo Barbosa dos Santos º Data ³ 06/06/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida os campos relativos ao processo automatico via Job    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA200/FINA205                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FA205VLD(cCampo, cDado, lMsg)
Local lRet   := .T.
Local cMsg   := ""

Default lMsg := .T.

if cCampo == "EE_RETAUT"
	if cDado $ '0123'
		if cDado $ '01'
			M->EE_DIRPAG := Space(Len(M->EE_DIRPAG))
			M->EE_CFGPAG := Space(Len(M->EE_CFGPAG))
			M->EE_BKPPAG := Space(Len(M->EE_BKPPAG))
			M->EE_CNABPG := Space(Len(M->EE_CNABPG))
   	Endif

		if cDado $ '02'
			M->EE_ATUMOE := Space(Len(M->EE_ATUMOE))
			M->EE_DIRREC := Space(Len(M->EE_DIRREC))
			M->EE_CFGREC := Space(Len(M->EE_CFGREC))
			M->EE_BKPREC := Space(Len(M->EE_BKPREC))
			M->EE_CNABRC := Space(Len(M->EE_CNABRC))
			M->EE_PROCFL := Space(Len(M->EE_PROCFL))
   	Endif
	Endif

Elseif cCampo == "EE_AGLCTB"
	if M->EE_RETAUT $ "1;2;3" .and. ! cDado $ '0123'
		cMsg := STR0005 // "Quando o retorno automatico de Recebimento, Pagamento ou Ambos for selecionado, este campo e obrigatorio"
		lRet := .F.
	Endif
Elseif cCampo == "EE_ATUMOE"
	if M->EE_RETAUT $ "1;3" .and. ! cDado $ '123'
		cMsg := STR0006 // "Quando o retorno automatico de Recebimento ou Ambos for selecionado, este campo e obrigatorio"
		lRet := .F.
	Endif
Elseif cCampo == "EE_DIRPAG"
	if M->EE_RETAUT $ "2;3"
		if Empty(cDado)
			cMsg := STR0007 // "Quando o retorno automatico de Pagamento ou Ambos for selecionado, este campo e obrigatorio"
			lRet := .F.
		Else
			M->EE_DIRPAG := Padr(Alltrim(M->EE_DIRPAG)+if(Right(Alltrim(M->EE_DIRPAG),1)=="\","","\"),Len(SEE->EE_DIRPAG))
			if Len(Directory(Alltrim(M->EE_DIRPAG)+"*.*","D")) <= 0
				cMsg := STR0008 // "Diretorio de retorno automatico de Pagamento nao encontrado. Especifique um diretorio existente e tente novamente."
				lRet := .F.
			Else
				if ! ChkDiret("EE_DIRPAG", M->EE_DIRPAG)
					cMsg := 	STR0018 // "Todos os diretorios utilizados devem ser diferentes."
					lRet := .F.
				Else				
					if ! FA205DIR('EE_DIRPAG',M->EE_DIRPAG)
						cMsg := STR0009 // "O diretorio especificado ja esta em uso em outro banco. Especifique um diretorio ainda nao usado e tente novamente."
						lRet := .F.
					Endif
				Endif	
			Endif
		Endif
	Endif
Elseif cCampo == "EE_DIRREC"
	if M->EE_RETAUT $ "1;3"
		if Empty(cDado)
			cMsg := STR0006 // "Quando o retorno automatico de Recebimento ou Ambos for selecionado, este campo é obrigatorio"
			lRet := .F.
		Else
			M->EE_DIRREC := Padr(Alltrim(M->EE_DIRREC)+if(Right(Alltrim(M->EE_DIRREC),1)=="\","","\"),Len(SEE->EE_DIRREC))
			if Len(Directory(Alltrim(M->EE_DIRREC)+"*.*","D")) <= 0
				cMsg := STR0011 // "Diretorio de retorno automatico de Recebimento nao encontrado. Especifique um diretorio existente e tente novamente."
				lRet := .F.
			Else
				if ! ChkDiret("EE_DIRREC", M->EE_DIRREC)
					cMsg := 	STR0018 // "Todos os diretorios utilizados devem ser diferentes."
					lRet := .F.
				Else	
					if ! FA205DIR('EE_DIRREC',M->EE_DIRREC)
						cMsg := STR0009 // "O diretorio especificado já está em uso em outro banco. Especifique um diretorio ainda nao usado e tente novamente."
						lRet := .F.
					Endif
				Endif	
			Endif
		Endif
	Endif
Elseif cCampo == "EE_CFGPAG"
	if M->EE_RETAUT $ "2;3" .and. Empty(cDado)
		cMsg := STR0007 // "Quando o retorno automatico de Pagamento ou Ambos for selecionado, este campo é obrigatorio"
		lRet := .F.
	Endif
Elseif cCampo == "EE_CFGREC"
	if M->EE_RETAUT $ "1;3" .and. Empty(cDado)
		cMsg := STR0006 // "Quando o retorno automatico de Recebimento ou Ambos for selecionado, este campo é obrigatorio"
		lRet := .F.
	Endif
Elseif cCampo == "EE_BKPPAG"
	if M->EE_RETAUT $ "2;3" .and. Empty(cDado)
		cMsg := STR0007 // "Quando o retorno automatico de Pagamento ou Ambos for selecionado, este campo é obrigatorio"
		lRet := .F.
	Else
		M->EE_BKPPAG := Padr(Alltrim(M->EE_BKPPAG)+if(Right(Alltrim(M->EE_BKPPAG),1)=="\","","\"),Len(SEE->EE_BKPPAG))
		if ! ChkDiret("EE_BKPPAG", M->EE_BKPPAG)
			cMsg := 	STR0018 // "Todos os diretorios utilizados devem ser diferentes."
			lRet := .F.
		Else	
			if Len(Directory(Alltrim(M->EE_BKPPAG)+"\*.*","D")) <= 0
				cMsg := STR0012 // "Diretorio de backup nao encontrado. Especifique um diretorio existente e tente novamente."
				lRet := .F.
			Endif
		Endif	
   Endif
Elseif cCampo == "EE_BKPREC"
	if M->EE_RETAUT $ "1;3" .and. Empty(cDado)
		cMsg := STR0006 // "Quando o retorno automatico de Recebimento ou Ambos for selecionado, este campo é obrigatorio"
		lRet := .F.
	Else
		M->EE_BKPREC := Padr(Alltrim(M->EE_BKPREC)+if(Right(Alltrim(M->EE_BKPREC),1)=="\","","\"),Len(SEE->EE_BKPREC))
		if ! ChkDiret("EE_BKPREC", M->EE_BKPREC)
			cMsg := 	STR0018 // "Todos os diretorios utilizados devem ser diferentes."
			lRet := .F.
		Else
			if Len(Directory(Alltrim(M->EE_BKPREC)+"\*.*","D")) <= 0
				cMsg := STR0012 // "Diretorio de backup nao encontrado. Especifique um diretorio existente e tente novamente."
				lRet := .F.
			Endif
		Endif
   Endif
Elseif cCampo == "EE_DESCOM"
	if M->EE_RETAUT $ "1;3" .and. Empty(cDado)
		cMsg := STR0006 // "Quando o retorno automatico de Recebimento ou Ambos for selecionado, este campo é obrigatorio"
		lRet := .F.
	Endif
Elseif cCampo == "EE_CNABPG"
	if M->EE_RETAUT $ "2;3" .and. Empty(cDado)
		cMsg := STR0006 // "Quando o retorno automatico de Pagamento ou Ambos for selecionado, este campo é obrigatorio"
		lRet := .F.
	Endif
Elseif cCampo == "EE_CNABRC"
	if M->EE_RETAUT $ "1;3" .and. Empty(cDado)
		cMsg := STR0006 // "Quando o retorno automatico de Recebimento ou Ambos for selecionado, este campo é obrigatorio"
		lRet := .F.
	Endif
Elseif cCampo == "EE_PROCFL"
	if M->EE_RETAUT $ "1;2;3" .and. Empty(cDado)
		cMsg := STR0005 // "Quando o retorno automatico de Recebimento, Pagamento ou Ambos for selecionado, este campo é obrigatorio"
		lRet := .F.
	Endif
Elseif cCampo == "EE_MULTNT"
	if M->EE_RETAUT $ "2;3" .and. Empty(cDado)
		cMsg := STR0007 // "Quando o retorno automatico de Pagamento ou Ambos for selecionado, este campo é obrigatorio"
		lRet := .F.
	Endif
Endif

if lMsg .and. ! lRet .and. ! Empty(cMsg)
	Aviso("ATENCAO",cMsg,{"Ok"})
Endif

Return( lRet )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ChkDiret  ºAutor  ³ Aldo Barbosa dos Santos º Data ³ 28/10/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se todos os diretorios informados sao diferentes      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA200/FINA205                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ChkDiret(cCampo, cConteudo)
Local aCpo := {{"EE_DIRPAG",Alltrim(Upper(M->EE_DIRPAG))},;
		         {"EE_DIRREC",Alltrim(Upper(M->EE_DIRREC))},;
		         {"EE_BKPPAG",Alltrim(Upper(M->EE_BKPPAG))},;
		         {"EE_BKPREC",Alltrim(Upper(M->EE_BKPREC))}}
Local lRet := .T.
Local nElem, nA

cConteudo := Alltrim(Upper(cConteudo))

nElem := Ascan(aCpo,{|e| e[1] == cCampo})

For nA := 1 to Len(aCpo)
	if nA <> nElem
		if ! Empty(aCpo[nA,2]) .and. cConteudo == aCpo[nA,2]
			lRet := .F.
			Exit
		Endif
	Endif
Next			

Return( lRet )		   



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA205DIR  ºAutor  ³ Aldo Barbosa dos Santos º Data ³ 06/06/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida os campos relativos ao processo automatico via Job    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA200/FINA205                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FA205DIR(cCampo, cDado, cRecno)
Local cQuery  // query de bancos que serao executados automaticamente
Local cAlias  // alias temporario dos banco que serao executados
Local nQtdReg := 0
Local lRet   := .T.

if cCampo == "EE_DIRPAG" .or. cCampo == "EE_DIRREC"
	// seleciona todas as contas que estao programadas para recebimento automatico
	cQuery := "SELECT Count(EE_FILIAL) QTDREG "
	cQuery += " FROM "+RetSqlName("SEE")+ " SEE "
	cQuery += "WHERE EE_FILIAL ='"+xFilial("SEE")+"'"
	cQuery += "  AND UPPER("+cCampo+ ") = UPPER('"+Alltrim(cDado)+"') "
	cQuery += "  AND SEE.D_E_L_E_T_ <> '*'"
	cAlias := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAlias,.T.,.T.)

	TCSetField(cAlias,"QTDREG","N",14,2)
	nQtdReg := (cAlias)->QTDREG
	(cAlias)->( DbcloseArea())
	
	if INCLUI
		lRet := (nQtdReg == 0 )
	Elseif ALTERA
		lRet := (nQtdReg <= 1 )
	Endif	
Endif

Return( lRet )



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA205WHN  ºAutor  ³ Aldo Barbosa dos Santos º Data ³ 06/06/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida os campos relativos ao processo automatico via Job    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA200/FINA205                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FA205WHN(cCampo, cDado)
Local lRet   := .T.

if cCampo == "EE_AGLCTB"
	lRet := (M->EE_RETAUT$'123')
Elseif cCampo == "EE_ATUMOE"
	lRet := (M->EE_RETAUT$'13')
Elseif cCampo == "EE_DIRPAG"
	lRet := (M->EE_RETAUT$'23')
Elseif cCampo == "EE_DIRREC"
	lRet := (M->EE_RETAUT$'13')
Elseif cCampo == "EE_CFGPAG"
	lRet := (M->EE_RETAUT$'23')
Elseif cCampo == "EE_CFGREC"
	lRet := (M->EE_RETAUT$'13')
Elseif cCampo == "EE_BKPPAG"
	lRet := (M->EE_RETAUT$'23')
Elseif cCampo == "EE_BKPREC"
	lRet := (M->EE_RETAUT$'13')
Elseif cCampo == "EE_DESCOM"
	lRet := (M->EE_RETAUT$'13')
Elseif cCampo == "EE_CNABPG"
	lRet := (M->EE_RETAUT$'23'	)
Elseif cCampo == "EE_CNABRC"
	lRet := (M->EE_RETAUT$'13')
Elseif cCampo == "EE_PROCFL"
	lRet := (M->EE_RETAUT$'123')
Elseif cCampo == "EE_MULTNT"
//	lRet := (M->EE_RETAUT$'123')
Elseif cCampo == "EE_CTBTRF"
	lRet := (M->EE_RETAUT$'23')
Elseif cCampo == "EE_RETBCO"
	lRet := (M->EE_RETAUT$'23')
Endif

Return( lRet )
                   


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA205Mail ³ Autor ³ Aldo Barbosa dos Santos        ³08/06/11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Prepara os dados para envio de email 							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FA205MAIL(cTitulo,cArq, aMsgSch, lEnvAtch)
Local aArea			:= GetArea()
Local lSendMail	:= .F.
Local nAux			:= 0
Local cSubject		:= ""
Local cBody			:= ""
Local	cMsgErr     := ""
Local aDestE		:= {}
Local cDestE      := GetMv("MV_RETMAIL",, "") // destinatarios do email de retorno automatico via schedule
Local lFA205MAIL  := ExistBlock('FA205MAIL')  // ponto de entrada que permite ajustar envio de email
Local aFA205MAIL  := {}
Local cAttach     := ""

Default cTitulo := "Retorno Bancario Automatico"
Default cArq    := "ARQ.NAO.INFORMADO"
Default lEnvAtch:= .T.  // envia ou nao o arquivo como attach

// se o parametro de destinatarios de envio de email estiver vazio ignora o envio
If ValType(cDestE) <> "C" .or. Empty(cDestE)
	Return Nil
EndIf

aDestE := StrTokArr(cDestE,";")
If Len(aDestE) == 0
	Return Nil
EndIf

cSubject	:= cTitulo + ' - Arquivo: '+cArq + '  Processamento: ' +Dtoc(dDataBase) + ' - ' + Time()

// corpo principal do email com o resumo do emvio
cBody	:= '<HTML>'
cBody	+= ' <HEAD>'
cBody	+= '  <TITLE>'+cTitulo+' - Arquivo: '+cArq+'</TITLE>'
cBody	+= ' </HEAD>'
cBody	+= ' <BODY>'
cBody	+= '  <H1>'
cBody	+= '   <FONT SIZE="4" COLOR="#000099">'
cBody	+= '    <B>'+cTitulo+'</B>'
cBody	+= '   </FONT>'
cBody	+= '  </H1>'
cBody += '  <BR>
cBody	+= '   <FONT SIZE="3" COLOR="#000099">'
cBody	+= '    <B>Arquivo: '+cArq+'</B>'
cBody	+= '   </FONT>'
cBody	+= '  <H1><HR></H1>'

// adiciona as mensagens contidas no vetor
If Len(aMsgSch) >= 0
	cBody	+= '  <H1>'
	cBody	+= '   <FONT SIZE="3" COLOR="#000000">'
	cBody	+= '    Mensagens do Processamento : '
	cBody	+= '   </FONT>'
	cBody	+= '  </H1>'

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³MONTAGEM DO E-MAIL³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if Len(aMsgSch) == 0
		cBody += '<BR>&nbsp;&nbsp;-&nbsp;Processamento sem inconsistencias'
	Else
		For nAux := 1 To Len(aMsgSch)
			cBody += '<BR>&nbsp;&nbsp;-&nbsp;' + aMsgSch[nAux]
		Next
	Endif	
	cBody	+= '  <H1><HR></H1>'
EndIf

cBody	+= '  <H1>'
cBody	+= '   <FONT SIZE="2" COLOR="#FF0000">'
cBody	+= '    '+cSubject
cBody	+= '   </FONT>'
cBody	+= '  </H1>'
cBody	+= ' </BODY>'
cBody	+= '</HTML>'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PONTO DE ENTRADA PARA MANIPULAR A MENSAGEM         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lFA205MAIL
	aFA205MAIL := ExecBlock('FA205MAIL',.F.,.F.,{cSubject,cBody,aDestE,aMsgSch})
	If ValType(aFA205MAIL ) == 'A'
		If ValType(aFA205MAIL[1]) == 'C'
			cSubject := aFA205MAIL[1]  			// assunto
		EndIf
		If ValType(aFA205MAIL[2]) == 'C'
			cBody  	:= aFA205MAIL[2]  			// corpo do email
		EndIf
		If ValType(aFA205MAIL[3]) == 'A'
			aDestE	:= aClone(aFA205MAIL[3])  // destinatarios
		EndIf
		If ValType(aFA205MAIL[4]) == 'A'
			aMsgSch := aClone(aFA205MAIL[4])		// mensagens de erro
		EndIf
	EndIf
Endif

// processa o relatorio de processamento e grava fisicamente no disco retornando o nome com o caminho
if lEnvAtch
	cPath		:=ALLTRIM(GETMV('MV_RELT'))
	wnrel 	:= Substr(cArq,rat("\",cArq)+1,len(cArq))           //Nome Default do relatorio em Disco
	wnrel		:= Substr(wnrel,1, rat(".",wnrel)-1)
	if File(cPath+wnrel+".##R")
		cAttach := cPath+wnrel+".##R"
	Endif	
Endif

// se nao tem assunto, ou corpo, ou destinatario - nao envia email para nao dar erro
If ! Empty(cSubject) .and. !Empty(cBody) .and. !Empty(aDestE)
	lSendMail 	:= FA205SENDMAIL( aDestE, cSubject, cBody, cAttach, cArq )

  	If !lSendMail .And. !Empty(cMsgErr)
  		ConOut(cMsgErr)  //-- Ocorreu um problema no envio do e-mail:
  	EndIf
EndIf

RestArea(aArea)

Return Nil



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA205Erro ³ Autor ³ Aldo Barbosa dos Santos        ³09/06/11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³le os dados do pergunte												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FA205ERRO()
Local aCpoVld := {}		// vetor com as validacoes dos campos necessários para o processamento
Local lErrVld := .F.		// controle de mensagem de alerta na validacao dos campos
Local nA

// validacao dos campos necessarios para o processamento automatico
if SEE->EE_RETAUT $ '13' // pagar ou ambos
	AAdd(aCpoVld,{'EE_ATUMOE',	{|| SEE->EE_ATUMOE <> ' ' }	,.F.})	// Atualiza Moeda
	AAdd(aCpoVld,{'EE_DIRREC',	{|| SEE->EE_DIRREC <> ' ' }	,.F.})	// Diretorio de Importacao Recebimento
	AAdd(aCpoVld,{'EE_CFGREC',	{|| SEE->EE_CFGREC <> ' ' }	,.F.})	// Diretorio de Configuracao Recebimento
	AAdd(aCpoVld,{'EE_BKPREC',	{|| SEE->EE_BKPREC <> ' ' }	,.F.})	// Diretorio de Backup Recebimento
	AAdd(aCpoVld,{'EE_DESCOM',	{|| SEE->EE_DESCOM <> ' ' }	,.F.})	// Abate desconto da Comissao
	AAdd(aCpoVld,{'EE_CNABRC',	{|| SEE->EE_CNABRC <> ' ' }	,.F.})	// Configuracao CNAB Recebimento
	AAdd(aCpoVld,{'EE_PROCFL',	{|| SEE->EE_PROCFL <> ' ' }	,.F.})	// Processa Filial
Endif	
if SEE->EE_RETAUT == '23'  // receber ou ambos
	AAdd(aCpoVld,{'EE_DIRPAG',	{|| SEE->EE_DIRPAG <> ' ' }	,.F.})	// Diretorio de Importacao Recebimento
	AAdd(aCpoVld,{'EE_CFGPAG',	{|| SEE->EE_CFGPAG <> ' ' }	,.F.})	// Diretorio de Configuracao Recebimento
	AAdd(aCpoVld,{'EE_BKPPAG',	{|| SEE->EE_BKPPAG <> ' ' }	,.F.})	// Diretorio de Backup Recebimento
	AAdd(aCpoVld,{'EE_CNABPG',	{|| SEE->EE_CNABPG <> ' ' }	,.F.})	// Configuracao CNAB Recebimento
Endif
if SEE->EE_RETAUT == '3'  // receber ou ambos
	AAdd(aCpoVld,{'EE_AGLCTB',	{|| SEE->EE_AGLCTB <> ' ' }	,.F.})	// Aglutina lancamento contabil
	AAdd(aCpoVld,{'EE_MULTNT',	{|| SEE->EE_MULTNT <> ' ' }	,.F.})	// Considera Multiplas naturezas
Endif

lErrVld := .F.
For nA := 1 to Len(aCpoVld)
	if ! Eval(aCpoVld[nA,2])
		aCpoVld[nA,3] := .T.  // marca o campo com erro
		lErrVld := .T.
	Endif
Next

// se existe campos que nao atendam a validacao deve gravar o problema no log
if lErrVld
	ProcLogAtu("INICIO",STR0001+" - "+STR0010+SEE->EE_CODIGO+" "+SEE->EE_AGENCIA+" "+SEE->EE_CONTA+" "+SEE->EE_SUBCTA) // "Retorno Bancario Automatico (Receber) # "Parametros de Bancos - Banco:"
	For nA := 1 to Len(aCpoVld)
		if aCpoVld[nA,3]
			ProcLogAtu("ALERTA",STR0013+aCpoVld[nA,1]+STR0014) // "Campo:" # " com conteudo invalido ou nao informado."
		Endif
	Next
	ProcLogAtu("FIM",STR0001+" - "+STR0010+SEE->EE_CODIGO+" "+SEE->EE_AGENCIA+" "+SEE->EE_CONTA+" "+SEE->EE_SUBCTA) // "Retorno Bancario Automatico (Receber) # "Parametros de Bancos - Banco:"
Endif		

Return( lErrVld )




/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA205SENDMAIL ºAutor  ³ Aldo Barbosa dos Santos  º Data ³ 10/06/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de envio de e-mail                                             º±±
±±º          ³                                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA205                                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FA205SendMail( aDest, cAssunto, cMensagem, cAttach )

Local aArea     := GetArea()
Local cEmailTo  := ""								// E-mail de destino
Local cEmailBcc := ""								// E-mail de copia
Local lResult   := .F.								// Se a conexao com o SMPT esta ok
Local cError    := ""								// String de erro
Local lRelauth  := SuperGetMv("MV_RELAUTH",, .F.)	// Parametro que indica se existe autenticacao no e-mail
Local lRet	    := .F.								// Se tem autorizacao para o envio de e-mail
Local cCtaAut   := Trim(GetMV('MV_RELAUSR')) 		// usuario para Autenticacao Ex.: fuladetal
Local cConta    := Trim(GetMV('MV_RELACNT')) 		// Conta Autenticacao Ex.: fuladetal@fulano.com.br
Local cPsw      := Trim(GetMV('MV_RELAPSW')) 		// Senha de acesso Ex.: 123abc
Local cServer   := Trim(GetMV('MV_RELSERV')) 		// Ex.: smtp.ig.com.br ou 200.181.100.51
Local cFrom	    := Trim(GetMV('MV_RELFROM')) 		// e-mail utilizado no campo From'MV_RELACNT' ou 'MV_RELFROM' e 'MV_RELPSW'
Local nCntFor

Default cAttach := ""  

// remonta os destinatarios utilizando o vetor
cEmail := ""
For nCntFor := 1 To Len(aDest)
	If !Empty(cEmail)
		cEmail += ';'
	EndIf
	cEmail += aDest[nCntFor]
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Envia o mail para a lista selecionada. Envia como BCC para que a pessoa pense³
//³que somente ela recebeu aquele email, tornando o email mais personalizado.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cEmailTo := cEmail
//If At( ";", cEmail ) > 0 // existe um segundo e-mail.
//	cEmailBcc := SubStr( cEmail, At( ";", cEmail ) + 1, Len( cEmail ) )
//Endif

CONNECT SMTP SERVER cServer ACCOUNT cConta PASSWORD cPsw RESULT lResult

// Se a conexao com o SMPT esta ok
If lResult
	
	// Se existe autenticacao para envio valida pela funcao MAILAUTH
	If lRelauth
		lRet := Mailauth( cCtaAut, cPsw )
	Else
		lRet := .T.
	Endif
	
	If lRet
		SEND MAIL; 
		FROM 		cFrom;
		TO      	cEmailTo;
		BCC     	cEmailBcc;
		SUBJECT 	cAssunto;
		BODY    	cMensagem;
		ATTACHMENT  cAttach  ;
		RESULT 		lResult
		
		If !lResult
			//Erro no envio do email
			GET MAIL ERROR cError
			If !IsBlind()
				Help( " ", 1, "01 - " + "ATENCAO", , cError + " " + cEmailTo, 4, 5 )
			Else
				ApMsgInfo( "01 - " + "ATENCAO" + " " + cError + " " + cEmailTo )
			EndIf
		Endif
		
	Else
		GET MAIL ERROR cError
		If !IsBlind()
			Help( " ", 1, "02 - " + STR0015, , cError, 4, 5 ) // "Autenticacao"
		Else
			ApMsgInfo("02 - " + STR0016+" "+STR0017 )
		EndIf
	Endif
	
	DISCONNECT SMTP SERVER
Else
	//Erro na conexao com o SMTP Server
	GET MAIL ERROR cError
	If !IsBlind()
		Help( " ", 1, "03 - " + "ATENCAO", , cError, 4, 5 )
	Else
		ApMsgInfo( "03 - " + "ATENCAO" + " " + cError )
	EndIf
Endif
 
RestArea( aArea )

Return( lResult )

