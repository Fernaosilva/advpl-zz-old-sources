#Include 'Protheus.ch'
#Include 'SmTitulosUtil.ch'
#include "ISAMQRY.ch"

/*/{Protheus.doc} BaixaMult
Rotina para baixa múltipla/simultânea de títulos
	
@author thiago.santos
@since 17/10/2013
@version 1.0
		
@param cAlias, character, Alias da tabela
@param nReg, numérico, Registro atual (compatibilidade)
@param nOpc, numérico, Número da opção selecionada (compatibilidade)
@param lChk, boolean, Compatibilidade

/*/
Function BaixaMult(cAlias,nReg,nOpc,lChk)
Local nX := 0
Local oTH        := TableHash():New(cAlias)
Local aPergs  := {;
					{ "NUM", .F., .T., "_"+SubStr(cAlias, 2) }	; //De Até obrigatório com consulta padrão em cAlias
				,	"EMISSAO"	;
				,	"VENCREA"	;
				,	"VALOR"	;
				,	{ "TIPO", .T., .F. }	;
				,	"PESSOA"	;
			}

Local aTitulos  := oTH:DoFilter(aPergs, GetCols(), "SALDO > 0", 1 ;
						, cFilAnt+IIF(oTH:cTable == "SE1", "SM1M010", "SM1M020")+"BAIXAMULTI" ;
						, "Selecione os títulos")
Local lOk       := .F.
Local cCodBco	:= Space(Len(SE1->E1_BANCO))
Local cAg		:= " "
Local cAgencia  := Space(Len(SE1->E1_AGENCIA))
Local cConta    := Space(Len(SE1->E1_CONTA))
Local cCodLP

For nX := 1 TO LEN(aTitulos)
	If aTitulos[nX][5] <= 0 						//Saldo = 0 ou negativo
		SmHelp(2,"VALTIT", "O saldo de um dos títulos selecionado está negativo ou com o valor zero.",;
							 "Por favor, verifique os títulos selecionados")
		aTitulos := {}
		Exit
	ElseIf aTitulos[nX][5] > aTitulos[nX][4]	//Saldo maior que o total do título
		SmHelp(2,"VALTIT", "O saldo de um dos títulos selecionado está maior que o valor total do título",;
							 "Por favor, verifique os títulos selecionados")
		aTitulos := {}
		Exit
	EndIf
Next

// Restaura as perguntas originais do cliente
Pergunte(IIF(oTH:cTable == "SE1", "M1M010", "M1M020"),.F.)
cCodLP    := Mv_Par03

If Len(aTitulos) > 0

	DEFINE MSDIALOG oDlg FROM 110,111 TO 280,500 TITLE STR0003 PIXEL //"Confirmaçáo de Credito"
	
	@  15 ,10 SAY STR0010 OF oDlg PIXEL
	@  25 ,10 SAY STR0011 OF oDlg PIXEL
	@  35 ,10 SAY STR0012 OF oDlg PIXEL

	@  47 ,10 SAY STR0002 Of oDlg PIXEL SIZE 37 ,9 //"Banco"
	@  47 ,28 MSGET oCodBco VAR cCodBco Valid ExistCpo("SA6",cCodBco) .And. BuscaBco(cCodBco,@cAg,@cAgencia,@cConta) OF oDlg PIXEL SIZE 28 ,9
	
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SA6", cCodBco, oCodBco)
	
	@  47 ,60 MSGET cAgencia Valid ExistCpo("SA6",cCodBco+cAgencia) OF oDlg HASBUTTON PIXEL SIZE 10 ,9
	
	@  47 ,87 MSGET cConta Valid ExistCpo("SA6",cCodBco+cAgencia+cConta) OF oDlg HASBUTTON PIXEL SIZE 35,9
	
	@ 65 ,10 SAY STR0013 Of oDlg PIXEL SIZE 48,9 //"Cod Lanc Pad"
	@ 65 ,48 MSGET oCodLP VAR cCodLP Of oDlg Valid Vazio(cCodLP) .Or. (ExistCpo("CVA",cCodLP) .And. FValLPAtiv(cCodLP,"5")) PIXEL SIZE 47,9
	
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("VA5", cCodLP, oCodLP)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lOk:=.T.,Iif(BaixaOk(cCodBco,cAgencia,cConta),oDlg:End(),lOk := .F.)},{||oDlg:End()}) CENTERED

	If lOk
		Processa({|| BaixaProc(aTitulos, oTH, nOpc, lChk, cCodBco, cConta, cAgencia, cCodLP) }, STR0001)
	EndIf
EndIf

Return

/*/{Protheus} BaixaProc
Rotina auxiliar para processamento das baixas dos títulos selecionados
	
@author thiago.santos
@since 17/10/2013
@version 1.0
		
@param aTitulos, array, Títulos selecionados
@param oTH, object, TableHash com a tabela do processamento
@param nOpc, numérico, Número da opção selecionada (compatibilidade)
@param lChk, boolean, Compatibilidade
@param cCodBco, character, Banco padrão para baixa
@param cConta, character, Conta padrão para baixa
@param cAgencia, character, Agencia padrão para baixa
@param cCodLP, character, Código de lançamento padrão

/*/
Static Function BaixaProc(aTitulos, oTH, nOpc, lChk, cCodBco, cConta, cAgencia, cCodLP)
Local oLog       := Logger():New(STR0004)
Local cLogOk     := STR0005
Local cLogErr    := STR0007
Local cSaldo
Local cLog
Local nI

ProcRegua(Len(aTitulos))

For nI := 1 To Len(aTitulos)
	oTH:GoTo(aTail(aTitulos[nI]))
	IncProc(oTH:Get("NUM")+oTH:Title("SERIE")+oTH:Title("TIPO")+oTH:Title("PARCELA")+oTH:Title("PESSOA"))
	cLog := ""
	cSaldo := STR0014+": "+ ALLTRIM(TRANSFORM(aTitulos[nI][5],"@ze 999,999,999,999,999,999.99"))
	If oTH:cTable == "SE1"
		M010Baixa(oTH:cTable, oTH:Recno(), nOpc, lChk, cCodBco, cConta, cAgencia, cCodLP, .F., @cLog, aTitulos[nI][5], aTitulos[nI][3])
	Else
		M020Baixa(oTH:cTable, oTH:Recno(), nOpc, lChk, cCodBco, cConta, cAgencia, cCodLP, .F., @cLog, aTitulos[nI][5], aTitulos[nI][3])
	EndIf
	oLog:Put(IIf(Empty(cLog), cLogOk, cLogErr), ;
				oTH:Title("NUM")+": "+oTH:Get("NUM")+CRLF ;
			+	oTH:Title("SERIE")+": "+oTH:Get("SERIE")+CRLF ;
			+	oTH:Title("TIPO")+": "+oTH:Get("TIPO")+CRLF ;
			+	oTH:Title("PARCELA")+": "+oTH:Get("PARCELA")+CRLF ;
			+	oTH:Title("PESSOA")+": "+oTH:Get("PESSOA")+" - "+Posicione("SA1",1,oTH:Get("PESSOA"),"A1_NOME") + CRLF;
			+	cSaldo ;
			+ 	IIf(Empty(cLog), "", CRLF + cLog) ;
			)
Next
oLog:Show({cLogOk, cLogErr})
oLog:Finalize()

Return

/*/{Protheus} BaixaOk
Rotina de validação para os parâmetros padrão de baixa
	
@author thiago.santos
@since 17/10/2013
@version 1.0
		
@param cCodBco, character, Banco padrão para baixa
@param cAgencia, character, Agencia padrão para baixa
@param cConta, character, Conta padrão para baixa
/*/
Static Function BaixaOk(cCodBco,cAgencia,cConta)
Local lRet := .T.

// Não foi informado corretamente banco/agencia/conta
If ! ExistCpo("SA6",cCodBco+cAgencia+cConta)
	Help(2,"M010BaiTdOk",STR0008,STR0009) //"Um ou alguns campos obrigatorios nao foram preenchidos." ## "Verifique se o codigo, agencia e conta corrente do banco foram informados corretamente."
	lRet := .F.
Endif

Return( lRet )


/*/{Protheus.doc} SmTitRateio
Rotina para preenchimento de rateios em títulos
	
@author thiago.santos
@since 17/10/2013
@version 1.0
		
@param cAlias, character, Alias da tabela
@param nReg, numérico, Registro atual (compatibilidade)
@param nOpc, numérico, Número da opção selecionada (compatibilidade)
@param lChk, boolean, Compatibilidade

/*/
Function SmTitRateio(cAlias)
Local oTH        := TableHash():New(cAlias)
Local cPrefRot   := IIF(oTH:cTable == "SE1", "M1M010", "M1M020")
Local aPergs     := {;
					{ "NUM", .F., .T., "_"+SubStr(cAlias, 2) }	; //De Até obrigatório com consulta padrão em cAlias
				,	"EMISSAO"	;
				,	"VENCREA"	;
				,	"VALOR"		;
				,	{ "TIPO", .T., .F. }	;
				,	{ "E2_CNAB",,,,,STR0016,"2",,,,,,.T. }	; // "Considerar títulos com rateio  "
			}

Local aTitulos  := oTH:DoFilter(aPergs, GetCols(),, 1 ;
						, cFilAnt+cPrefRot+"Rateio" ;
						, "Selecione os títulos")
Local lOk       := .F.
Private aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aColsSDE := {}

// Restaura as perguntas originais do cliente
Pergunte(cPrefRot,.F.)

If Len(aTitulos) > 0 .And. Eval(&("{|nOpc| "+cPrefRot+"Rate(nOpc,,,,2) }"), 3)
	Processa({|| SmTitRtPrc(aTitulos, oTH, 3, cPrefRot, MV_PAR10 != "1") }, STR0001)
EndIf

Return

/*/{Protheus} SmTitRtPrc
Rotina auxiliar para processamento rateios de títulos
	
@author thiago.santos
@since 17/10/2013
@version 1.0
		
@param aTitulos, array, Títulos selecionados
@param oTH, object, TableHash com a tabela do processamento
@param nOpc, numérico, Número da opção selecionada (compatibilidade)
@param lChk, boolean, Compatibilidade
@param cCodBco, character, Banco padrão para baixa
@param cConta, character, Conta padrão para baixa
@param cAgencia, character, Agencia padrão para baixa
@param cCodLP, character, Código de lançamento padrão

/*/
Static Function SmTitRtPrc(aTitulos, oTH, nOpc, cPrefRot, lIgnora)
Local oLog       := Logger():New(STR0004)
Local cLogOk     := STR0015
Local nTotal     := 0
Local cSaldo
Local cLog
Local nI

ProcRegua(Len(aTitulos))

If lIgnora .Or. MsgYesNo(STR0017)

	If lIgnora .Or. Len(aColsSDE) > 0 .Or. MsgYesNo(STR0018)
		For nI := 1 To Len(aTitulos)
			oTH:GoTo(aTail(aTitulos[nI]))
			SDE->(dbSetOrder(3))
			If !lIgnora .Or. !SDE->(DbSeek(xFilial("SDE")+oTH:Get("NUM+SERIE+PESSOA+TIPO+DTOS(EMISSAO)+PARCELA+'S"+cPrefRot+"   '+FILORIG")))
				nTotal++
				IncProc(oTH:Get("NUM")+oTH:Title("SERIE")+oTH:Title("TIPO")+oTH:Title("PARCELA")+oTH:Title("PESSOA"))
				cSaldo := STR0014+": "+oTH:MaskValue("SALDO")
				Eval(&("{|nOpc| "+cPrefRot+"GrRa(nOpc, .T.) }"), nOpc)
			
				oLog:Put(cLogOk, ;
							oTH:Title("NUM")+": "+oTH:Get("NUM")+CRLF ;
						+	oTH:Title("SERIE")+": "+oTH:Get("SERIE")+CRLF ;
						+	oTH:Title("PARCELA")+": "+oTH:Get("PARCELA")+CRLF ;
						+	oTH:Title("TIPO")+": "+oTH:Get("TIPO")+CRLF ;
						+	oTH:Title("PARCELA")+": "+oTH:Get("PARCELA")+CRLF ;
						+	oTH:Title("PESSOA")+": "+oTH:Get("PESSOA")+" - "+Posicione("SA1",1,oTH:Get("PESSOA"),"A1_NOME") + CRLF ;
						)
			EndIf
		Next
	EndIf
	If nTotal > 0
		oLog:Show()
	Else
		MsgInfo(STR0019)
	EndIf
EndIf

oLog:Finalize()

Return

/*/{Protheus.doc} GetTitulos
Obtém
	
@author thiago.santos
@since 17/10/2013
@version 1.0
		
@param cAlias, character, Alias da tabela
@param cCond, numérico, Registro atual (compatibilidade)
@param nOpc, numérico, Número da opção selecionada (compatibilidade)
@param lChk, boolean, Compatibilidade
@param nSelected, numeric, 1 - Todos os registros devem vir selecionados, 0 - Todos devem vir desselecionados (padrão 1)
/*/
Function GetTitulos(cAlias, cCond, nOrder, oTH, bFor, nSelected)
Default oTH        := TableHash():New(cAlias)
Default nOrder     := 1

Return oTH:RegSelect(GetCols(), cCond, nOrder, "Selecione os títulos", bFor, nSelected)

/*/{Protheus.doc} GetCols
Retorna as colunas exibidas nas pesquisas de título a receber deste prw
	
@author thiago.santos
@since 17/10/2013
@version 1.0
		
@return array, Colunas a exibir para os títulos
/*/
Static Function GetCols()

Return {;
			"NUM"		;
		,	"EMISSAO"	;
		,	"VENCREA"	;
		,	"VALOR"		;
		,	"SALDO"		;
		,	"PARCELA"	;
		,	"TIPO"		;
		,	"SERIE"		;
		,	"PESSOA"	;
		,	"NOME"		;
		,	"BANCO"		;
		,	"AGENCIA"	;
		,	"CONTA"		;
		,	"CODCAT"	;
		,	{"Registro", "Recno()", "", {0,0}} ; //cField, cValue, cTitle, cPicture, aTamanho
	}

/*/{Protheus.doc} SmTitValor
Retorna o valor do título, tratado de acordo com o tipo do título para fins de exibição em relatório
	
@author thiago.santos
@since 17/10/2013
@version 1.0
		
@return numeric, valor do título
/*/
Function SmTitValor(oTH)

Return oTH:Get("IIF(TIPO > '9' .And. TIPO != 'N', 0, VALOR)")

/*/{Protheus.doc} SmTitValor
Retorna o saldo do título, tratado de acordo com o tipo do título para fins de exibição em relatório
	
@author thiago.santos
@since 17/10/2013
@version 1.0
		
@return numeric, valor do título
/*/
Function SmTitSaldo(oTH)

Return oTH:Get("IIF(TIPO > '9' .And. !(TIPO $ 'N|A|B'), -SALDO, SALDO)")

/*/{Protheus.doc} SmTitUtGet
	Função responsavel pela buscas dos titulos 

@author bruno akyo kubagawa
@since 19/03/2014
@version 1.0
/*/
Function SmTitUtGet(cAlias,cNum,cParc,cTipo,cPessoa,cSerie)
Local cWhere     := "" 
Local cPrefixo   := ""
Local nCount     := 0
Local aRet
Default cAlias     := "SE1"
Default cNum       := ""
Default cParc      := ""
Default cTipo      := "2"
Default cPessoa    := ""
Default cSerie     := ""

If !Empty(cNum)
	cPrefixo := SubStr(cAlias,2,Len(cAlias))
	cWhere := cPrefixo+"_FILIAL == ?xFilial('"+cAlias+"')? .And. "
	cWhere += cPrefixo+"_NUM == ?cNum?"
	
	If !Empty(cParc)
		cWhere += " .And. " + cPrefixo+"_NUM == ?cParc?"
	EndIf
	
	cWhere += " .And. " + cPrefixo+"_TIPO == ?cTipo?"

	If !Empty(cPessoa)
		cWhere += " .And. " + cPrefixo+"_PESSOA == ?cPessoa?"
	EndIf
	
	If !Empty(cSerie)
		cWhere += " .And. " + cPrefixo + "_SERIE == ?cSerie?"
	EndIf
			
	aRet := XSELECT #(Recno());
				FROM (TAB &(cAlias) ;
						WHERE &cWhere ;
						ORDER 1 ;			
					) ;
				COUNT TO nCount ;
				PARAMS {{"cNum", cNum} ;
					, 	{"cParc", cParc};
					, 	{"cTipo", cTipo};
					, 	{"cPessoa", cPessoa};
					, 	{"cSerie", cSerie};
					} ;

	If nCount == 0
		aRet := {}
	EndIf

EndIf

Return aRet

/*/{Protheus.doc} SmTpDtCNAB
	Função retorna o código do formato correto para data nos parâmetros CNAB, de acordo com o Banco

@author bruno akyo kubagawa
@since 19/03/2014
@version 1.0
/*/
Function SmTpDtCNAB(cBanco)

//TODO: criar diferenças de acordo com o banco passado

Return "1"