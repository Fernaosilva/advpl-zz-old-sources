#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"	
#INCLUDE "GPEM023.CH"

STATIC aEfd	 := If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.,.F.}), {.F.,.F.,.F.,.F.} )
Static nOrdemMult	:= 0 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GPEM023D ³ Autor ³ Marcia Moura                                ³ Data ³ 10/11/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Envio de Eventos - Estabelecimentos e lotações                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM023D()                                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcia Moura |30/10/2015|                |TTHMWK   ³Integracao do registro S-1005 com o TAF    ³±±
±±³Marcia Moura |17/11/2015|                |TTHN03   ³Integracao do registro S-1020 com o TAF    ³±±
±±³Marcia Moura ³18/05/2016|                ³TVEJZM   ³Adaptacao leiaute 2.2                      ³±±
±±³Marcos Cout  ³13/04/2017|               ³RHESOCP-81³Adaptação do leiaute do eSocial            ³±±
±±³             ³          |               ³          ³Manutenção na tabela S-1005 e S-1020       ³±±
±±³Marcia Moura |01/06/2017|  DRHESOCP-315  |         ³Pacote para Atendimento                    ³±±
±±³Marcia Moura |16/06/2017|  DRHESOCP-406  |         ³Realizar compatibilização de programa entre³±±
±±³             ³          |                ³          ³versões P11 e P12. Ajustes no Rel S-1020  ³±±
±±³Marcia Moura |11/07/2017|  DRHESOCP-590  |         ³Correções para a Carga Inicial             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GPEM023D()

Local aArea		 	:= GetArea()
Local aAreaCR9  	:= {}
Local oProcesso	 	:= Nil
Local oDlgEven		:= Nil
Local cAliasTRB		:= GetNextAlias()
Local cProcesso		:= ""
Local nOpcX			:= 0
Local dDataRef		:= SToD("  /  /    ")
Local aSizeTel		:= MsAdvSize(.F.) 
Local aObjects		:= {}
Local aInfo			:= {}
Local aPosObj		:= {}
Local oFWLayer		:= FWLayer():New()
Local aBotoes  	 	:= {}

RestArea(aArea)
Return()


/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp23Inco ³ Autor ³ Alessandro Santos     ³ Data ³14/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Adiciona informacoes no array para impressao de inconsisten ³±± 
±±³          ³cias.                                                       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp23Inco()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ nTpCarga: 1-Rubricas/2-Lotacao/3-Obras/4-Processo          ³±± 
±±³          ³ 5-Portuario                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fGp23InCTT(aLogProc, nTpCarga, cAliasTmp, cMsgLog, lConsulta, aAuxErro)

Local nI      	:= 0
Local aCposImp	:= {}
Local aArea		:= GetArea()
Local lRet		:= .T.
Default aAuxErro := {}

Default lConsulta := .F.

SX3->(dbSetOrder(2))

//Verificacao dos campos inconsistentes de Rubricas
Do Case	
	Case nTpCarga == 2 //Lotacoes				
		//Inicia inconsistencias, CTT ja posicionada
		aAdd(aLogProc, OemToAnsi(STR0084) + ": " + OemToAnsi(CTT->CTT_CUSTO) + " -> " + OemToAnsi(CTT->CTT_DESC01)) //##"inconsistencias: "

		If CTT->CTT_TPLOT $ "03|04|05|06|07|08|09"
			aCposImp :=	{"CTT_TPLOT", "CTT_FPAS", "CTT_CODTER","CTT_CUSTO", "CTT_TIPO2", "CTT_CEI2"}
		ElseIf CTT->CTT_TPLOT == "02"
			aCposImp :=	{"CTT_TPLOT", "CTT_FPAS", "CTT_CODTER","CTT_CUSTO", "CTT_TIPO2", "CTT_CEI2", "CTT_TPINCT", "CTT_NRINCT", "CTT_TPINPR", "CTT_NRINPR"}
		EndIf

	Case nTpCarga == 3 //Estabelecimentos/Obras				
		//Inicia inconsistencias, CTT ja posicionada
		aAdd(aLogProc, OemToAnsi(STR0084) + ": " + OemToAnsi(CTT->CTT_CUSTO) + " -> " + OemToAnsi(CTT->CTT_DESC01)) //##"inconsistencias: "
		
		aCposImp :=	{"CTT_TIPO2", "CTT_CEI2", "CTT_FPAS", "CTT_CODTER", "CTT_CNAE", "CTT_PERRAT", "CTT_FAP", "CTT_PERCAC"}
	
	Case nTpCarga == 5 //Portuarios			
		//Inicia inconsistencias, CTT ja posicionada
		aAdd(aLogProc, OemToAnsi(STR0084) + ": " + OemToAnsi(CTT->CTT_CUSTO) + " -> " + OemToAnsi(CTT->CTT_DESC01)) //##"inconsistencias: "
		
		//Verifica tipo de lotacao
		If (cAliasTmp)->CTT_TPLOT == "08"
			aCposImp :=	{"CTT_NOME", "CTT_TIPO2", "CTT_CEI2", "CTT_PERRAT", "CTT_FAP", "CTT_PERCAC"}
		Else	
			aCposImp :=	{"CTT_NOME", "CTT_TIPO", "CTT_CEI", "CTT_PERRAT", "CTT_FAP", "CTT_PERCAC"}
		EndIf										  
EndCase
	
//Busca as informacoes para cada campo			 
For nI := 1 To Len(aCposImp)
	If (ValType((cAliasTmp)->(FieldGet(FieldPos(aCposImp[nI])))) $ "C|D" .And. Empty((cAliasTmp)->(FieldGet(FieldPos(aCposImp[nI]))))) .Or.; 
		(ValType((cAliasTmp)->(FieldGet(FieldPos(aCposImp[nI])))) == "N" .And. (cAliasTmp)->(FieldGet(FieldPos(aCposImp[nI]))) == 0) 
		
		If SX3->(MsSeek(aCposImp[nI]))
			lRet := .F.
			If !lConsulta
				aAdd(aLogProc, AllTrim(SX3->X3_CAMPO) + " -> " + AllTrim(SX3->X3_DESCRIC))
				cMsgLog	+= " - " + AllTrim(SX3->X3_CAMPO)
			Endif 									
		EndIf 
	EndIf
	//Se for ultimo registro, pula uma linha
	If ( nI == Len(aCposImp) )
		aAdd(aLogProc, "" )
	EndIf
Next nI

//Pula linha
aAuxErro := aClone(aLogProc)						

RestArea(aArea)

Return(lRet)

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp23Infil³ Autor ³ Alessandro Santos     ³ Data ³27/05/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Adiciona informacoes no array para impressao de inconsisten ³±± 
±±³          ³cias para Sigamat.                                          ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp23InFIL()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023D  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fGp23InFIL(aLogProc, aEstObras, cMsgLog)

Local aArea	 := GetArea()

//Inicia inconsistencias  
aAdd(aLogProc, OemToAnsi(STR0086) +  " -> " + aEstObras[9]) //##"Filial"
//tem que ter tipo e numero de inscricao, percetual acidente trabalho, CNAE, RAT, Contrata aprendiz e Informação de ponto
//Campo tipo vazio					
If Empty(aEstObras[1])
	aAdd(aLogProc,   OemToAnsi(STR0129) + " - " + OemToAnsi(STR0130)) //##"Sigamat" ##"Tipo de Inscrição"
	cMsgLog += " - " + OemToAnsi(STR0130) //##"Tipo de Inscrição"						
EndIf

//Campo Cei2 vazio					
If Empty(aEstObras[2])
	aAdd(aLogProc,   OemToAnsi(STR0129) + " - " + OemToAnsi(STR0131)) //##"Sigamat" ##"CEI"
	cMsgLog += " - " + OemToAnsi(STR0131) //##"CEI"					
EndIf 

If Empty(aEstObras[3])
	aAdd(aLogProc,   OemToAnsi(STR0155) + " - " + OemToAnsi(STR0137)) //##"PERCENTUAL ACIDENTE DE TRABALHO"
	cMsgLog += " - " + OemToAnsi(STR0137) //##"PERCENTUAL ACIDENTE DE TRABALHO"				
EndIf 

//Campo Cnae vazio					
If Empty(aEstObras[4])
	aAdd(aLogProc,   OemToAnsi(STR0129) + " - " + OemToAnsi(STR0135)) //##"Sigamat" ##"Código CNAE"
	cMsgLog += " - " + OemToAnsi(STR0135) //##"Código CNAE"					
EndIf

//Campo percentual Rat zerado					
If empty(aEstObras[5])
	aAdd(aLogProc,   OemToAnsi(STR0155) + " - " + OemToAnsi(STR0136)) //##"tABELA s037" ##"% RAT"
	cMsgLog += " - " + OemToAnsi(STR0136) //##"% RAT"
EndIf

//Aprendiz
If empty(aEstObras[6])
	aAdd(aLogProc,   OemToAnsi(STR0159) ) //##"PReencher os dados de Aprendiz
	cMsgLog += " - " + OemToAnsi(STR0159)	//##"PReencher os dados de Aprendiz			
EndIf

//Aprendiz
If empty(aEstObras[7])
	aAdd(aLogProc,   OemToAnsi(STR0160) ) //##"PReencher os dados de Aprendiz
	cMsgLog += " - " + OemToAnsi(STR0160)	//##"PReencher os dados de Aprendiz			
EndIf


//Pula linha
aAdd(aLogProc, "")

RestArea(aArea)

Return()
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fObraX14  ³ Autor ³ Alessandro Santos     ³ Data ³02/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de Obras para o TAF               ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargObras()                                          	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fObraX14(cPar1, nPar2, aLogProc, aDados, aPar6, dPar7)

Local aArea		 	:= GetArea()
Local cMenIni		:= "" 
Local cInscric		:= ""
Local cTpInscr		:= ""
Local cTpPcd 		:= ""
Local cNrPcd 		:= ""
Local cResumo		:= ""
Local cMsgLog		:= ""
Local cLayout		:= ""
Local cTpReg 		:= ""
Local cTpApr 		:= ""
Local cNrApr 		:= ""
Local cTpEEn 		:= ""
Local cFilEnv		:= ""
Local cAnoMes		:= AnoMes(dPar7)
Local cSub			:= "" 
Local cMesAnoP 		:= ""

Local nOpcAP 		:= 1
Local nFAP			:= 0
Local nRAT			:= 0
Local nAcident		:= 0 
Local nI			:= 0
Local nCont			:= 0   
Local z1 			:= 0
Local nPos 			:= 0
Local nPos1 		:= 0

Local cFPAS 		:= ""
Local aInfoFil		:= {}
Local aEstObras		:= {}
Local aErros		:= {}
Local aFilEnv		:= {}
Local aSM0    		:= FWLoadSM0(.T.,,.T.)
Local aX14			:= {}
Local aTabS119		:= {}
Local aTabS120		:= {}
Local aEstEd		:= {}
Local aArrayP 		:= {}	
Local aAreaRA0
Local dDataRef 
Local nX 			:= 0			 

Default cPar1 		:= ""
Default nPar2 		:= 1               
Default aPar6 		:= {}

Private aInfRAIS 	:= {}

cMesAnoP  	:= cPar1
nOpcAP	 	:= nPar2               
aArrayFilP 	:= aPar6
  
cFilEnv		:= aArrayFilP[2]
aFilEnv		:= aArrayFilP[3]

//Verifica se o parametro 14 foi atualizado (aumento dos campos)
If fVerX14Dec()
	Aviso(OemToAnsi(STR0036), OemToAnsi(STR0058), {OemToAnsi(STR0059)}) //"Atencao"##"Antes de prosseguir, é necessário executar os procedimentos do boletim técnico - Atualização do parâmetro 14"##"Ok"
	Return()
EndIf

//Monta variavel dDataRef da data de competencia em aberto p/ busca do fCarrTab
dDataRef := cToD( "01/" + SubStr( cMesAnoP, 1, 2 ) + "/" + SubStr( cMesAnoP, 3, 4 ) )
 
If Len(aFilEnv) > 0 			      

    aRet:= TafExisEsc( 'S1005' )
    if aRet[1] := .F. .or. 	aRet[2] <> '2.2'
		Aviso(OemToAnsi(STR0036), OemToAnsi(STR0144), {OemToAnsi(STR0059)}) //"Atencao"##"A versão do TAF está desatualizada, não será possivel efetuar o envio dos eventos."##"Ok"
		Return()
    EndIf

	For nI := 1 To Len(aFilEnv)
		//Inicializa regua de processamento
		ProcRegua(nI)
  	    	    	   																           	              		                                              		           		           		           	
		//Busca informacoes detalhadas da filial pois FWLoadSM0 nao traz todas necessarias 
		fInfo(aInfoFil, aFilEnv[nI], cEmpAnt)		           			           

	    //Limpa variaveis       	
		cInscric := ""
		cTpInscr := "" 
           
		//Busca CNPJ ou CEI da Filial e Tipo de Inscricao
		If Valtype(aInfoFil[15]) <> "N" 
			If val(aInfoFil[15]) == 1
				cInscric := aInfoFil[27] //CEI
				cTpInscr := "4" 
			ElseIf val(aInfoFil[15]) == 2 
				cInscric := aInfoFil[8] //CGC
				cTpInscr := "1"
			ElseIf val(aInfoFil[15]) == 3 
				cInscric := aInfoFil[8] //CPF
				cTpInscr := "2"
			EndIf
           
       Else
			If aInfoFil[15] == 1
				cInscric := aInfoFil[27] //CEI
				cTpInscr := "4" 
			ElseIf aInfoFil[15] == 2 
				cInscric := aInfoFil[8] //CGC
				cTpInscr := "1"
			ElseIf aInfoFil[15] == 3 
				cInscric := aInfoFil[8] //CPF
				cTpInscr := "2"
			EndIf
		Endif       
		
		//Busca informacoes do Parametro45 // ponto		           	     
		fCar_RAIS(@aInfRAIS, aFilEnv[nI],.F., substr(cAnoMes,1,4))
		
		//Busca informacoes do Parametro14		           	     
		fInssEmp(aFilEnv[nI],@aX14,.F.,cAnoMes)

		//carrega dados de contratacao pessoa com deficiencia             
		fCarrTab( @aTabS119, "S119", dDataRef,.T. )

		
		//carrega as entidades de ensino dos tomadores 
		fCarrTab( @aTabS120, "S120", dDataRef , .T.)
		
		nPos1	:= Ascan(aTabS120,{|x| x[2] == aFilEnv[nI] }) // registro da filial
		
		IF len(aEstEd) == 0  // so deve carregar uma vez este array	   
			if nPos1 > 0 
				for z1 = 1 to len(aTabS120)
					if ( ALLTRIM(aTabS120[z1,2]) == alltrim(aFilEnv[nI]) .OR. Empty(aTabS120[z1,2]).and. Empty(aTabS120[Z1,6]) ) 
						Aadd(aEstEd, aTabS120[z1,7] )
					Endif
				Next z1
			Endif	 	    	                                                                                      				           	    									
		endif	
			
				
		//Busca somente o campo 30 (Sub Patronal) , que nao consta no fInssEmp.
		If cTpInscr == "4" 
			If FpHist82(aFilEnv[nI],"14",RhTamFilial(aFilEnv[nI])+cAnoMes+Str(1,1)+"4" ) .Or.;
					FpHist82(aFilEnv[nI],"14",RhTamFilial(Space(FWGETTAMFILIAL))+cAnoMes+Str(1,1)+"4" ) .or.;
					Fphist82(aFilEnv[nI],"14",RhTamFilial(aFilEnv[nI])+ "      " +Str(1,1)+"4" ) .or. ;
					Fphist82(aFilEnv[nI],"14",RhTamFilial(Space(FWGETTAMFILIAL))+"      " +Str(1,1)+"4") 
					cSub := IIf(SubStr(SRX->RX_TXT,49,01)=='3',"",SubStr(SRX->RX_TXT,49,01))
			EndIf
		EndIf
						
		If LEN(aX14) > 0  

			// Dados da Filial 
			cNrPcd := cTpPcd := cTpReg := cTpApr := cNrApr := cTpEEn := ""
	
			nPos	:= Ascan(aTabS119,{|x| alltrim(x[2])+ ALLTRIM(x[8])== alltrim(aFilEnv[nI])+"" })
			if nPos > 0
				cTpReg := aTabS119[nPos][9]
				cTpApr := aTabS119[nPos][10]
				cNrApr := aTabS119[nPos][11]
				cTpEEn := aTabS119[nPos][12]
				cTpPcd := aTabS119[nPos][6]
				cNrPcd := aTabS119[nPos][7]
			else
				nPos1	:= Ascan(aTabS119,{|x| alltrim(x[2])+ ALLTRIM(x[8]) == ""+"" })
				if nPos1 > 0
					cTpReg := aTabS119[nPos1][9]
					cTpApr := aTabS119[nPos1][10]
					cNrApr := aTabS119[nPos1][11]
					cTpEEn := aTabS119[nPos1][12]
					cTpPcd := aTabS119[nPos1][6]
					cNrPcd := aTabS119[nPos1][7]
				endif
			endif

			nRAT := INT(aX14[29,1]*100)
			nFAP :=  (aX14[3,1]*100) / (aX14[29,1]* 100)
			cFPAS := alltrim(str(val(aInfoFil[17])))
			If !(Empty(cTpInscr)) .AND. !(Empty(cInscric)) .AND. aX14[3,1] > 0 .AND. !(empty(aInfoFil[16])) .and.  nRAT > 0 .and. !(empty(cTpApr)) .and. !(empty(aInfRAIS[14]))
			// tem que ter tipo e numero de inscricao, percetual acidente trabalho, CNAE, RAT, Contrata aprendiz e Informação de ponto
			
				Aadd(aEstObras, {cTpInscr,;		//1 
					cInscric,;				    //2				
					cFPAS,;						//3 - FPAS
					aX14[25,1],;			   	//4 - cod terceiro !
					aInfoFil[16],;		   		//5 - CNAE
					nRAT,;					   	//6 - RAT
					(aX14[3,1]*100),;			//7 - Perc Acidente
					aFilEnv[nI],;			   	//8	- Codigo Filial
					cSub ,;						//9 - Sub Patronal
					nFAP ,;						//10 -FAP
			 		aInfRAIS[14],;				//11 Tipo de Registro de Ponto
					cTpApr,;					//12 contrata aprendiz
					cNrApr,;					//13 Numero de Processo
					cTpEEn,;							//14 - Tipo de entidade educacional
					cTpPcd,;							//15 - Tipo de PCD
					cNrPcd})							//16 - Processo PCD
			Else 
				//Impressao
				If Empty(cMenIni)
					cMenIni := OemToAnsi(STR0060) //##"Inconsistências de Estabelecimento/Obra - Os campos abaixo estão vazios ou zerados e são de preenchimento obrigatórios:"                                                                                                                                                                                                                                                                                                                                                                                           						
						
					aAdd(aLogProc, cMenIni)
					aAdd(aLogProc, "")
					aAdd(aLogProc, "")
				EndIf
				
				//Mensagem de log que sera gravado
				cMsgLog := OemToAnsi(STR0086) //##"Filial"																																	
				
				//Mensagem de log
				cMsgLog += " " + aFilEnv[nI] + " - " + OemToAnsi(STR0125) + ": " //##"Preenchimento de campos obrigatórios"
				//Busca campos incosistentes
				fGp23InFIL(aLogProc, {cTpInscr,cInscric,aX14[3,1],aInfoFil[16],nRAT,cTpApr,aX14[3,1],aInfRAIS[14],aFilEnv[nI]}, @cMsgLog)
				
				//Tratando looping para pegar somente os registros uteis e não as sujeiras
				For nX := 5 To Len(aLogProc)-1
					aAdd(aDados, aLogProc[nX] )
				Next

				//Pula linha para deixar esteticamente melhor
				aAdd(aDados, "" )
										 		 					 			 
			EndIf
			
			//Incrementa regua
			IncProc(OemToAnsi(STR0069) + " " + aFilEnv[nI]+" - "+ cInscric) //##"Gerando o registro de: "
		EndIf	
	Next nI

	//Alimentando o aDados para impressão dos campos com erros caso seja geracao de arquivo
	If ( nOpcAP == 1 )
		aDados := aClone(aLogProc)
	Endif
	//Carga do parametro 14 no TAF	    
	For nI := 1 To Len(aEstObras)
		If nOpcAP == 1 //Gerar arquivo
			Begin Transaction       			    	
		 		cXml := '<eSocial>'
	 			cXml += '	<evtTabEstab>' 					 										
				cXml += '		<infoEstab>'
				cXml += '			<inclusao>' 
				cXml += '				<ideEstab>'
				cXml += '					<tpInsc>' + cValToChar( aEstObras[nI, 1] ) + '</tpInsc>'
				cXml += '					<nrInsc>' + aEstObras[nI, 2] + '</nrInsc>'
				cXml += '					<iniValid>' + substr(cMesAnoP,3,4)+substr(cMesAnoP,1,2) + '</iniValid>'
				cXml += '					<fimValid>'	+ '' + '</fimValid>' 
		     	cXml += '				</ideEstab>'
		     	cXml += '				<dadosEstab>'
		     	cXml += '					<cnaePrep>' + aEstObras[nI, 5] + '</cnaePrep>'
		     	cXml += '				    <aliqGilrat>'
		     	cXml += '						<aliqRat>' + Str(aEstObras[nI, 6]) + '</aliqRat>'
		     	If cValToChar( aEstObras[nI, 1] ) == "1"
		     		cXml += '						<fap>'		    + alltrim(StrTran(Str(NoRound( aEstObras[nI, 10], 4 )), ".",","))+ '</fap>'
		     		cXml += '						<aliqRatAjust>' + StrTran(Str(aEstObras[nI, 7]), ".",",")	+ '</aliqRatAjust>'
		     	Endif
		     	cXml += '					</aliqGilrat>'
		     	If !Empty(aEstObras[nI, 9]) 
		     		cXml += '				    <infoObra>'
		     		cXml += '						<indSubstPatrObra>' + aEstObras[nI, 9] + '</indSubstPatrObra>'
		     		cXml += '					</infoObra>'
		     	Endif		     	 
	     		cXml += '			          <infoTrab>'
	     		if val(aEstObras[nI, 11]) < 2 
	     			cXml += '					      <regPt>0</regPt>'
	     		elseif val(aEstObras[nI, 11]) == 2	
	     			cXml += '					      <regPt>1</regPt>'
	     		elseif val(aEstObras[nI, 11]) == 3	
	     			cXml += '					      <regPt>2</regPt>'
	     		elseif val(aEstObras[nI, 11]) == 4	
	     			cXml += '					      <regPt>3</regPt>'
	     		elseif val(aEstObras[nI, 11]) == 5	
	     			cXml += '					      <regPt>4</regPt>'
	     		elseif val(aEstObras[nI, 11]) == 6	
	     			cXml += '					      <regPt>5</regPt>'
				Endif
	     		cXml += '					      <infoApr>' 
	     		cXml += '					         <contApr>' + cValToChar( aEstObras[nI, 12] ) + '</contApr>'
	     		cXml += '					         <nrProcJud>' + cValToChar( aEstObras[nI, 13] ) + '</nrProcJud>'
	     		IF val( aEstObras[nI, 14] ) == 1
	     			cXml += '					         <contEntEd>S</contEntEd>'
	     		ELSE
	     			cXml += '					         <contEntEd>N</contEntEd>'
				Endif	     		
				if val(cTpApr) > 0 
					aAreaRA0 	:= GetArea()
			     	cXml += '							<infoEntEduc>'
					for z1=1 to len(aEstEd)
						dbSelectArea("RA0")
						RA0->(DbSetOrder(1))
						if RA0->(MsSeek(FwxFilial("RA0",aEstObras[nI, 8]) + aEstEd[z1]))
		     				cXml += '								<nrInsc>' + RA0->RA0_CGC + '</nrInsc>'
		     	 		endif
			     	next z1
			     	RestArea(aAreaRA0)
		 	    	cXml += '							</infoEntEduc>'
              Endif	
	     		cXml += '					      </infoApr>' 
	     		cXml += '					      <infoPCD>' 
	     		if !(empty( aEstObras[nI, 15] ))
	     			cXml += '					  	   		 <contPCD>' + cValToChar( aEstObras[nI, 15] )	+ '</contPCD>'
	     			cXml += '					            <nrProcJud>' + cValToChar( aEstObras[nI, 16] ) 	+ '</nrProcJud>'

	     		else
	     			
	     			cXml += '					  	   		 <contPCD></contPCD>'
	     			cXml += '					            <nrProcJud></nrProcJud>'
				Endif	     		
	     		cXml += '					      </infoPCD>' 
	     		cXml += '			          </infoTrab>'
				cXml += '				</dadosEstab>'
				cXml += '			</inclusao>'													 								 			
				cXml += '		</infoEstab>'
	 			cXml += '	</evtTabEstab>'						
	 			cXml += '</eSocial>'	
	 			
				//Enviar como parametro a filial do Protheus na posição 1 e o XML na posição 2			 							 	
			 	aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1005")		 			
			 	//GrvTxtArq(cXml)
		 			 
			 	If Len( aErros ) <= 0
               //Carrega array de controle de carga
 					aAdd(aDados, OemToAnsi(STR0025) + ": " + aEstObras[nI ,8]+" - "+ aEstObras[nI, 2] + " - " + OemToAnsi(STR0030)) //##"Enviada ao TAF com sucesso."
 					aAdd(aDados, "")

   				Else
   					//Varrendo array de erro para envio de msg para log
   					cResumo	:= ""
   					for nCont:= 1 to len(aErros)
   						cResumo += aErros[nCont]
   					next

   					aAdd(aDados, OemToAnsi(STR0025) + " " + aEstObras[nI, 2] + " " + OemToAnsi(STR0032) + CRLF +"Inconsistência(s): " + cResumo ) //##"Estabelecimentos/Obras" ##"Não enviado ao TAF."
   				EndIf						       	
    			
    			//Incrementa regua
				IncProc(OemToAnsi(STR0069) + " " + aEstObras[nI, 2]) //##"Gerando o registro de: "
    		End Transaction	
       	EndIf
	Next nI				
EndIf

RestArea(aArea)

Return()        
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fObraCTT  ³ Autor ³ Glaucia Messina       ³ Data ³11/06/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de Obras para o TAF via CTT       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fObraCTT()                                            	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function fObraCTT(cPar1,   nPar2, aLogProc, aDados, aPar6,dPar7)

//Váriáveis Strings
Local cMenIni     	:= "" 
Local cCnae       	:= ""
Local cMsgLog		:= ""
Local cSubPat		:= ""
Local cXml			:= ""
Local cLayout		:= ""
Local aFilEnv		:= ""
Local cFilEnv		:= ""
Local cQryWhere		:= "%"    
Local cMesAnoP 		:= ""
Local cTpReg 		:= ""
Local cTpApr 		:= "" 
Local cNrApr 		:= ""
Local cTpEEn 		:= ""
Local cAnoMes    	:= AnoMes(dPar7)

//Variáveis numéricas
Local nI          	:= 0
Local z1 			:= 0
Local nOpcAP 		:= 1               
Local nPos  		:= 0
Local nPos1 		:= 0

//Váriaveis Lógicas
Local lSemFilial 	:= .F.
Local lAchou		:= .F.
Local lContinua		:= .T.
Local lConsolid		:= .T.

//Váriaveis de Data
Local dDataRef 


//Alias/Arrays/Structs
Local aSM0    		:= FWLoadSM0(.T.,,.T.)
Local cAliasCTT  	:= GetNextAlias()
Local aLogCNPJ    	:= {}
Local aInfoFil    	:= {}
Local aEstObras   	:= {}
Local aErros		:= {}
Local aArrayP 		:= {}
Local aTabS119		:= {}
Local aTabS120		:= {}
Local aEstEd		:= {}
Local aArea		 	:= GetArea()
Local aAreaCTT  	:= CTT->(GetArea())
Local aAreaRA0

default cPar1 := ""
default nPar2 := 1               
default aPar6 := {}

cMesAnoP	:= cPar1
nOpcAP		:= nPar2               
aArrayFilP	:= aPar6
  
cFilEnv		:= aArrayFilP[2]
lConsolid	:= aArrayFilP[1]

    
//Tratamento de compartilhamento da tabela CTT
If FWModeAccess("CTT", 1) == "C" .AND. FWModeAccess("CTT", 2) == "C" .AND. FWModeAccess("CTT", 3) == "C" //CTT compartilhada							 
	lSemFilial := .T.								
EndIf


//Monta variavel dDataRef da data de competencia em aberto p/ busca do fCarrTab
dDataRef := cToD( "01/" + SubStr( cMesAnoP, 1, 2 ) + "/" + SubStr( cMesAnoP, 3, 4 ) )

//carrega dados de ponto e contratacao de aprendiz para os tomadores
fCarrTab( @aTabS119, "S119", dDataRef, .t. )
//carrega as entidades de ensino dos tomadores 
fCarrTab( @aTabS120, "S120", dDataRef, .t. )	



cQryWhere:="%(CTT_FILIAL >= '"+ Space(TamSx3("CTT_FILIAL")[1])+ "')%"
 
#IFDEF TOP
	If !ExeInAs400()       		          			                      				                                                                                                              
		BeginSql alias cAliasCTT
			SELECT 
				CTT_FILIAL, CTT_TIPO2, CTT_CEI2, CTT_FPAS, CTT_CODTER, CTT_CNAE, CTT_PERRAT, CTT_FAP,  
				CTT_PERCAC, CTT_CUSTO, CTT_TPLOT, CTT_ICTPAT, CTT_CLASSE
			FROM 
				%table:CTT% CTT                                            
			WHERE 
				CTT.%notDel% AND %exp:cQryWhere%                  
           ORDER BY 
           	CTT.CTT_FILIAL, CTT.CTT_CUSTO
		EndSql
                
		dbSelectArea(cAliasCTT)
	EndIf
#ELSE
	cAliasCTT := "CTT"
	dbSelectArea(cAliasCTT)       	
#ENDIF
           			
(cAliasCTT)->(dbGoTop()) //Posiciona no inicio do arquivo	
aEstObras := {}
aEstEd		:= {}

    	
While (cAliasCTT)->(!EOF())
			
	If lSemFilial //Compartilhada
		lContinua := .T.
	ElseIf aScan(aArrayFilP[3], {|X| FwxFilial("CTT", X) == (cAliasCTT)->CTT_FILIAL}) > 0 //Exclusiva				
		lContinua := .T.
	Else
		lContinua := .F.		
	EndIf 
		    	    	    	 	    	    	
	If lContinua .AND. (cAliasCTT)->CTT_TPLOT == "02" .AND. (cAliasCTT)->CTT_CLASSE == "2"   		    

		// alimenta a tabela S120
		if lSemFilial
			nPos1	:= Ascan(aTabS120,{|x| ALLTRIM(x[6]) == ALLTRIM((cAliasCTT)->CTT_CUSTO) })
		else
			nPos1	:= Ascan(aTabS120,{|x| alltrim(x[2])+ ALLTRIM(x[6]) == alltrim((cAliasCTT)->CTT_FILIAL) + ALLTRIM((cAliasCTT)->CTT_CUSTO) })
		endif
		IF len(aEstEd) == 0  // so deve carregar uma vez este array	   
			if nPos1 > 0 
				for z1 = 1 to len(aTabS120)
					if ALLTRIM(aTabS120[z1,6]) == ALLTRIM((cAliasCTT)->CTT_CUSTO)
						Aadd(aEstEd, {aTabS120[Z1,6],; 
				  	  	aTabS120[z1,7] })
					Endif
				Next z1
			Endif	 	    	                                                                                      				           	    									
		endif	
	
		//Procura dados na tabela S119
		cTpReg :=  cTpApr := cNrApr := cTpEEn := ""

		if lSemFilial
			nPos	:= Ascan(aTabS119,{|x| alltrim(x[8])== alltrim((cAliasCTT)->CTT_CUSTO) })
		else
			nPos	:= Ascan(aTabS119,{|x| alltrim(x[2])+ alltrim(x[8]) == alltrim((cAliasCTT)->CTT_FILIAL) +  alltrim ((cAliasCTT)->CTT_CUSTO) })
		endif
		if nPos > 0
			cTpReg := aTabS119[nPos][9]
			cTpApr := aTabS119[nPos][10]
			cNrApr := aTabS119[nPos][11]
			cTpEEn := aTabS119[nPos][12] 
		Endif
		
		//Tratamento para remover caracteres do campo CNAE
		cCnae := AllTrim(StrTran(StrTran((cAliasCTT)->CTT_CNAE, "-",""), "/",""))
		
		//Busca informacao SubPatronal
		cSubPat := ""
		
		If (cAliasCTT)->CTT_TIPO2 == "4" 						
			cSubPat := (cAliasCTT)->CTT_ICTPAT 				
		EndIf			
		
		//Adiciona Obras	
		Aadd(aEstObras, {	(cAliasCTT)->CTT_FILIAL,; 
						  		(cAliasCTT)->CTT_TIPO2,;
						  		(cAliasCTT)->CTT_CEI2,;
						  		(cAliasCTT)->CTT_FPAS,;
						  		(cAliasCTT)->CTT_CODTER,;
					  	  		cCnae,;								  
					  	  		(cAliasCTT)->CTT_PERRAT,;
					  	  		(cAliasCTT)->CTT_FAP,;
					  	  		(cAliasCTT)->CTT_PERCAC,; 
					  	  		(cAliasCTT)->CTT_CUSTO,;
					  	  		cSubPat,;
					  	 		cTpReg,;			
					  	 		cTpApr,;			
					 	 		cNrApr,;			
					  	  		cTpEEn })
	EndIf
	(cAliasCTT)->(dbSkip())
EndDo
	
//Inicializa regua de processamento
ProcRegua(Len(aEstObras))
	
//Verifica as obras de Centro de Custo
For nI := 1 To Len(aEstObras)
	If nOpcAP == 1 //Gerar arquivo						   		   			   			 
		If !Empty(aEstObras[nI, 2]) .And. !Empty(aEstObras[nI, 3]) .And. !Empty(aEstObras[nI, 13]) .and.; 
   			!empty(aEstObras[nI, 9]) .and. !empty(aEstObras[nI, 6]) .and. !empty(aEstObras[nI, 12]) .And.; 
   			fGp23VlFil(nI, aEstObras, aLogCNPJ, nOpcAP, lSemFilial, lConsolid, 1) 
   			   			   		
   			Begin Transaction           
   			
		 		cXml := '<eSocial>'
	 			cXml += '	<evtTabEstab>' 					 										
				cXml += '		<infoEstab>'
				cXml += '			<inclusao>' 
				cXml += '				<ideEstab>'
				cXml += '					<tpInsc>'		   + aEstObras[nI, 2]		+ '</tpInsc>'
				cXml += '					<nrInsc>'		   + aEstObras[nI, 3]		+ '</nrInsc>'
				cXml += '					<iniValid>' 	   + substr(cMesAnoP,3,4)+substr(cMesAnoP,1,2)	+ '</iniValid>'
				cXml += '					<fimValid>'	       + ''        				+ '</fimValid>' 
		     	cXml += '				</ideEstab>'
		     	cXml += '				<dadosEstab>'
		     	cXml += '					<cnaePrep>'   	    + aEstObras[nI, 6] 		+ '</cnaePrep>'
		     	cXml += '				    <aliqGilrat>'
		     	cXml += '						<aliqRat>' 	    + Str(aEstObras[nI, 9])	+ '</aliqRat>'
		     	if val(aEstObras[nI, 2]) == 1
		     		cXml += '						<fap>'		    + Str(aEstObras[nI, 8])	+ '</fap>'
		     		cXml += '						<aliqRatAjust>' + Str(aEstObras[nI, 7])	+ '</aliqRatAjust>'
		     	endif
		     	cXml += '					</aliqGilrat>'
		     	If !Empty(aEstObras[nI, 11])
		     		cXml += '				    <infoObra>'
		     		cXml += '						<indSubstPatrObra>' + aEstObras[nI, 11] 	+ '</indSubstPatrObra>'
		     		cXml += '					</infoObra>'
		     	Endif		

		     	cXml += '				    <infoTrab>'
	     		if val(aEstObras[nI, 12]) < 2 
	     			cXml += '					      <regPt>0</regPt>'
	     		elseif val(aEstObras[nI, 12]) == 2	
	     			cXml += '					      <regPt>1</regPt>'
	     		elseif val(aEstObras[nI, 12]) == 3	
	     			cXml += '					      <regPt>2</regPt>'
	     		elseif val(aEstObras[nI, 12]) == 4	
	     			cXml += '					      <regPt>3</regPt>'
	     		elseif val(aEstObras[nI, 12]) == 5	
	     			cXml += '					      <regPt>4</regPt>'
	     		elseif val(aEstObras[nI, 12]) == 6	
	     			cXml += '					      <regPt>5</regPt>'
				Endif
		     	 
		     	
		     	cXml += '				 		<infoApr>'	
		     	cXml += '							<contApr>' + aEstObras[nI, 13]	+ '</contApr>'
		     	cXml += '							<nrProcJud>' + aEstObras[nI, 14] + '</nrProcJud>'
		     	cXml += '					         <contEntEd>'+aEstObras[nI, 15]+'</contEntEd>'
				if val(aEstObras[nI, 13]) > 0 
		     		aAreaRA0 	:= GetArea()
			     	cXml += '							<infoEntEduc>'
					for z1=1 to len(aEstEd)
						if alltrim(aEstEd[z1,1]) == alltrim(aEstObras[nI, 10])
							dbSelectArea("RA0")
							RA0->(DbSetOrder(1))
							If RA0->(MsSeek(FwxFilial("RA0",aEstObras[nI, 1]) + aEstEd[z1,2]))
			     				cXml += '								<nrInsc>' + RA0->RA0_CGC + '</nrInsc>'
			     	 		endif
			     	 	endif
			     	next z1
			     	RestArea(aAreaRA0)
		 	    	cXml += '							</infoEntEduc>'
              Endif	
           	cXml += '						</infoApr>'
		     	cXml += '				    </infoTrab>'
				cXml += '				</dadosEstab>'
				cXml += '			</inclusao>'													 								 			
				cXml += '		</infoEstab>'
	 			cXml += '	</evtTabEstab>'						
	 			cXml += '</eSocial>'	
	 			
				//Enviar como parametro a filial do Protheus na posição 1 e o XML na posição 2			 							 	
			 	aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1005")   	
			 	//GrvTxtArq(cXml)
			 	If Len( aErros ) <= 0
                	//Carrega array de controle de carga
 					aAdd(aDados, OemToAnsi(STR0025)+": "+ aEstObras[nI ,1]+" - " + aEstObras[nI, 10] + " - " + aEstObras[nI, 3] + " " + OemToAnsi(STR0030)) //##"Enviada ao TAF com sucesso."

   			Else
   			
				aAdd(aDados, OemToAnsi(STR0025) + ": " + aEstObras[nI, 10] + " - " + aEstObras[nI, 3] + " " + OemToAnsi(STR0032)) //##"Estabelecimentos/Obras" ##"Falha no envio ao TAF: "
   			EndIf		
                     	           
	 			//Incrementa regua
				IncProc(OemToAnsi(STR0069) + " " + aEstObras[nI ,1] + " - " + aEstObras[nI, 3]) //##"Gerando o registro de: "                                                                  				
	    	End Transaction
    	Else
	    	aAdd(aDados, OemToAnsi(STR0025) + ": " + aEstObras[nI ,1]+ " - " + aEstObras[nI, 10] + " - " + aEstObras[nI, 3] + " " + OemToAnsi(STR0029) + " " + OemToAnsi(STR0084) + ": " ) //#"Estabelecimentos/Obras" ##"Não enviado ao TAF." ##" Inconsistencias: ."
	    	
	    	If( Empty(aEstObras[nI, 2]) )
	    		aAdd(aDados, OemToAnsi(STR0152) )
	    	EndIf
	    		
	    	If( Empty(aEstObras[nI, 3]) )
	    		aAdd(aDados, OemToAnsi(STR0153) ) 
			EndIf

		   	If( aEstObras[nI, 9] == 0 )	
	    		aAdd(aDados, OemToAnsi(STR0156) )  
	    	Endif	 

	    	If empty(aEstObras[nI, 6])	
	   			aAdd(aDados, OemToAnsi(STR0157) )  
	    	Endif	 

	    	If empty(aEstObras[nI, 12])	
	   			aAdd(aDados, OemToAnsi(STR0158) )  
	    	Endif	 

	    	If empty(aEstObras[nI, 13])	
	   			aAdd(aDados, OemToAnsi(STR0159) )  
	    	Endif	 
	    	
	    	aAdd(aDados, "")
    	EndIf	    	    		           		           	           	           	    							
	Else //Impressao			 	      						
		//Verifica campos vazios ou zerados
		If Empty(aEstObras[nI, 2]) .Or. Empty(aEstObras[nI, 3]) .Or. Empty(aEstObras[nI, 6]) .Or.;  
   				aEstObras[nI, 7] == 0 .Or. aEstObras[nI, 8] == 0 .Or. aEstObras[nI, 9] == 0 .And.;   					 
   				fGp23VlFil(nI, aEstObras, aLogCNPJ, nOpcAP, lSemFilial, lConsolid, 1) //Validacao CNPJ								  	    				
				
			If Empty(cMenIni) .And. Len(aLogProc) == 0
				cMenIni := OemToAnsi(STR0060) //##"Inconsistências de Estabelecimento/Obra - Os campos abaixo estão vazios ou zerados e são de preenchimento obrigatórios:"                                                                                                                                                                                                                                                                                                                                                                                           						
					
				aAdd(aLogProc, cMenIni)
				aAdd(aLogProc, "")
				aAdd(aLogProc, "")
			EndIf
			
			//Mensagem de log que sera gravado
			cMsgLog := OemToAnsi(STR0105) //##"Centro de Custo"
					
			//Verifica inconsistencias								
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Posiciona na tabela CTT - Fisica                    	 	   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			CTT->(dbSetOrder(1))
			CTT->(MsSeek(aEstObras[nI, 1] + aEstObras[nI, 10]))										
			
			//Mensagem de log
		 	cMsgLog += " " + aEstObras[nI, 10] + " - " + OemToAnsi(STR0125) + ": " //##"Preenchimento de campos obrigatórios"
									 						 						 	
			//Busca campos incosistentes
			fGp23InCTT(aLogProc, 3, "CTT", @cMsgLog)
		EndIf
		//Incrementa regua
		IncProc(OemToAnsi(STR0069) + " " + aEstObras[nI ,1] + " - " + aEstObras[nI, 2]) //##"Gerando o registro de: "			
	EndIf
Next nI
	
//Se impressao, adiciona Log de Inconsistencias do CNPJ
If nOpcAP == 2 
	For nI := 1 To Len(aLogCNPJ)		
		aAdd(aLogProc, OemToAnsi(STR0025)+" "+ aLogCNPJ[nI, 1] +" "+OemToAnsi(STR0061)) //##"Estabelecimentos/Obras"##"está cadastrado em duas ou mais filiais com dados de cadastro diferentes CTT_FPAS, CTT_CODTER"		
		aAdd(aLogProc, OemToAnsi(STR0062)) //##"CTT_CNAE, CTT_PERRAT, CTT_FAT ou CTT_PERCAC"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
		aAdd(aLogProc, "")
	Next nI
Else
	//Grava log
	//cMsgLog := OemToAnsi(STR0025) + " - " + OemToAnsi(STR0032) + OemToAnsi(aIncons[1]) //##"Estabelecimentos/Obras" ##"Falha no envio ao TAF: "
	//fGp23GrLog(aFilEnv[1], "S1005", cMsgLog, "2")		
EndIf    

//Fecha alias em uso
#IFDEF TOP
	If (Select(cAliasCTT) > 0)
		(cAliasCTT)->(dbCloseArea())
	EndIf
#ENDIF

RestArea(aAreaCTT)
RestArea(aArea)

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp23VlFil³ Autor ³ Alessandro Santos     ³ Data ³24/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Verificacao se CNPJ esta cadastrado para mais de 1 filial   ³±± 
±±³          ³e se RAT, FAP e RAT Alterado estao diferentes - Consolidado ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp23VlFil()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ nTpCarga: 1-Estabelecimentos e Obras/2-Portuarios          ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fGp23VlFil(nPosAtu, aDados, aLogCNPJ, nOpcA, lSemFilial, lConsolid, nTpCarga)

Local nI   := 0
Local nPos 	:= 0
Local lRet 	:= .T.
Local aArea := GetArea()

//Tratamento para inconsistenacia de CNPJ repetido - Apenas para consolidado
If lConsolid .And. !lSemFilial
	For nI := 1 To Len(aDados)						
		//CNPJ repetido e com divergencias
		If nTpCarga == 1 //Estabelecimentos/Obras 
			If nI <> nPosAtu .And. (aDados[nI, 2] == aDados[nPosAtu, 2] .And. aDados[nI, 3] == aDados[nPosAtu, 3]) .And.; 
				(aDados[nI, 5] <> aDados[nPosAtu, 5] .Or.aDados[nI, 6] <> aDados[nPosAtu, 6])
				
				
				If nOpcA == 2 // Se impressao adiciona informacao de divergencia no CNPJ				 
					nPos := aScan(aLogCNPJ, {|X| X[1] == aDados[nI, 3]})
				
					If nPos == 0				 				
			 			Aadd(aLogCNPJ, {aDados[nI, 3]})
			 		EndIf 						       	 							  	    						  	  				 
				EndIf
			
				lRet := .F.
			EndIf
		Endif
	Next nI
EndIf

RestArea(aArea)

Return(lRet)	


/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargLota ³ Autor ³ Alessandro Santos     ³ Data ³03/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de lotacoes para o TAF            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargLota()                                          	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023   					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fCargLota(cPar1, nPar2, aLogProc, aDados, aPar6,dPar7)				  

Local oModel     	:= Nil

//Variáveis String
Local cMenIni     	:= ""
Local cMsgLog		:= "" 
Local cXml			:= ""
Local cLayout		:= ""
Local cLotInsc		:= "02|03|04|05|06|07|08|09"
Local cFilEnv		:= ""   
Local cQryWhere		:= "%(CTT_FILIAL >= '"+ Space(TamSx3("CTT_FILIAL")[1])+ "') AND CTT_CLASSE = '2'%"
Local cMesAnoP 		:= ""
Local cAliasCTT  	:= GetNextAlias()
Local aArea		 	:= GetArea()
Local aAreaCTT  	:= CTT->(GetArea())
Local cFPAS

//Variáveis Numerico
Local nIndex     	:= 5
Local nOpc       	:= 3
Local nOpcAP 		:= 1  
Local nTerc
             
//Variáveis Array
Local aArrayP 		:= {}
Local aErros		:= {}
Local aParam 		:= Array(4)
Local aRet      	:= {}
Local aExclu	  	:= {}
Local aInfoFil    	:= {}
Local aX14			:= {}

//Variáveis Lógicas
Local lSemFilial 	:= .F.
Local lContinua		:= .T.

//Variaveis de Auxilio de Erro
Local aAuxErro		:= {}
Local aConcat		:= ""
Local nX 			:= 0 

default cPar1	:= ""
default nPar2	:= 1               
default aPar6	:= {}

cMesAnoP	:= cPar1
nOpcAP		:= nPar2               
aArrayFilP	:= aPar6

cFilEnv		:= aArrayFilP[2]   

			   
																																																			
		 
	 

// verifica se TAF está preparado
aRet:= TafExisEsc( 'S1020' )
if aRet[1] := .F. .or. 	aRet[2] <> '2.2'
	Aviso(OemToAnsi(STR0036), OemToAnsi(STR0144), {OemToAnsi(STR0059)}) //"Atencao"##"A versão do TAF está desatualizada, não será possivel efetuar o envio dos eventos."##"Ok"
	Return()
EndIf

//Tratamento de compartilhamento da tabela CTT
If FWModeAccess("CTT", 1) == "C" .AND. FWModeAccess("CTT", 2) == "C" .AND. FWModeAccess("CTT", 3) == "C" //CTT compartilhada							 
	lSemFilial := .T.								
EndIf	


If !Empty(cFilEnv)
    
    fInfo(aInfoFil, cFilEnv, cEmpAnt)	
    
	fInssEmp(cFilEnv,@aX14,.F.,cMesAnoP)

	//Busca informacoes CTT - Centro de Custo
	#IFDEF TOP
    	If !ExeInAs400()       		                                                                                                                                    
           BeginSql alias cAliasCTT
	           SELECT 
	           	CTT_FILIAL, CTT_CUSTO, CTT_NOME, CTT_TPLOT, CTT_TIPO, CTT_CEI, CTT_FPAS, CTT_CODTER, 
	           	CTT_TPINCT,	CTT_NRINCT, CTT_TPINPR, CTT_NRINPR, CTT_TIPO2, CTT_CEI2, CTT_CLASSE
	           FROM 
	           	%table:CTT% CTT                                            
	            WHERE 
	           	CTT.%notDel% AND %exp:cQryWhere% 	           	 
	           ORDER BY 
	           	CTT.CTT_FILIAL, CTT.CTT_CUSTO
           EndSql
                
         	dbSelectArea(cAliasCTT)
       EndIf
	#ELSE 
    	cAliasCTT := "CTT"
       	dbSelectArea(cAliasCTT)       	
	#ENDIF
    
    //Posiciona no inicio do arquivo
    (cAliasCTT)->(dbGoTop())
    
    //Inicializa regua de processamento
    ProcRegua((cAliasCTT)->(RecCount()))   
    
    While (cAliasCTT)->(!EOF())    	    	    			  									    	    	    	
    	//Verifica filiais					 			
		If lSemFilial //Compartilhada
			lContinua := .T.
		ElseIf aScan(aArrayFilP[3], {|X| FwxFilial("CTT", X) == (cAliasCTT)->CTT_FILIAL}) > 0 //Exclusiva				
			lContinua := .T.
		Else
			lContinua := .F.		
		EndIf         
    	
    	If lContinua .and. (cAliasCTT)->CTT_CLASSE == "2"
			cCodLot := IIf(lSemFilial,(cAliasCTT)->CTT_CUSTO, (cAliasCTT)->CTT_FILIAL+(cAliasCTT)->CTT_CUSTO)
    		aAuxErro := {}
    	
    		If nOpcAP == 1 //Carga   
				CTT->(dbSetOrder(1))
				CTT->(MsSeek((cAliasCTT)->CTT_FILIAL + (cAliasCTT)->CTT_CUSTO)) 
				   		
	    		lContinua := fGp23InCTT(aLogProc, 2, "CTT", @cMsgLog, .F., aAuxErro)
	    		
	    		If lContinua
					If !Empty((cAliasCTT)->CTT_TPLOT) .or. (((cAliasCTT)->CTT_TPLOT $ "02|03|04|05|06|07|08|09" .AND. !Empty((cAliasCTT)->CTT_TIPO2) .AND. !Empty((cAliasCTT)->CTT_CEI2)))
	   
			        	cFPAS:=(cAliasCTT)->CTT_FPAS 
						nTerc:=(cAliasCTT)->CTT_CODTER
							
						If (cAliasCTT)->CTT_TPLOT $ "01" 
							If empty(cFPAS)  
								cFPAS := AllTrim(Str(Val(aInfoFil[17])))
							EndIf
							If Empty(nTerc)  
								nTerc := aX14[25,1]
							EndIf
						Endif

		       		Begin Transaction
			       		cXml := fCarrLot(cCodLot,cMesAnoP,(cAliasCTT)->CTT_TPLOT ,cLotInsc,(cAliasCTT)->CTT_TIPO2,(cAliasCTT)->CTT_CEI2,cFPAS,nTerc,(cAliasCTT)->CTT_TPINCT,(cAliasCTT)->CTT_NRINCT, (cAliasCTT)->CTT_TPINPR,(cAliasCTT)->CTT_NRINPR,3 )
	
							//Enviar como parametro a filial do Protheus na posição 1 e o XML na posição 2			 							 	
						 	aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1020")		 			
								
							If Len( aErros ) <= 0
		              	//Carrega array de controle de carga
		 						aAdd(aDados, OemToAnsi(STR0052)+": "+cCodLot+" - "+OemToAnsi(STR0030)) //#""Lotação""#"Enviada ao TAF com sucesso."
		   				Else
		   					aConcat := {}
								//Le o erro e quebra num array de acordo com a quantidade de enter
	   						aConcat := StrTokArr(aErros[1], chr(13)+chr(10))
	   					
	   						//Adiciona cabeçalho do erro (Lotação: XYS - Não enviado ao TAF)
	   						aAdd(aDados, OemToAnsi(STR0052) + ": " + cCodLot + " - Não enviada ao TAF")
	   						
	   						If( Len(aConcat) == 1 )
	   							aAdd(aDados, "Erro: " + aConcat[1])
	   						EndIf
	   						
		   					//Atribui o erro no aDados para impressão em tela
		   					For nX := 2 To len(aConcat) step 2 
			   					aAdd(aDados, "Erro: " + aConcat[nX])
			   				Next 
		   				EndIf				       	
			    			
			    			//Incrementa regua
							IncProc(OemToAnsi(STR0069) + " " + cCodLot + " " + AllTrim((cAliasCTT)->CTT_NOME))
			    		End Transaction
			    	Else
	    				aAdd(aDados, OemToAnsi(STR0052) + ": " + cCodLot + " - Não enviada ao TAF") //Lotação XYZ - Não enviada ao TAF
	    				If( Empty((cAliasCTT)->CTT_TPLOT) )
	    					aAdd(aDados, "Campo Vazio: O Campo CTT_TPLOT deve ser preenchido" ) //"Campo Vazio: O Campo CTT_TPLOT deve ser preenchido"
	    					
	    				ElseIf( (cAliasCTT)->CTT_TPLOT $ "02|03|04|05|06|07|08|09" .AND. !Empty((cAliasCTT)->CTT_TIPO2) .AND. !Empty((cAliasCTT)->CTT_CEI2) )
	    					aAdd(aDados, "Dados Inválidos: Se o campo CTT_TPLOT for igual a '02|03|04|05|06|07|08|09', os campos CTT_TIPO2 e CTT_CEI2 não podem ser preenchidos." ) //"Dados Inválidos: Se o campo CTT_TPLOT for igual a '02|03|04|05|06|07|08|09', os campos CTT_TIPO2 e CTT_CEI2 não podem ser preenchidos."

	    				EndIf	
			    	EndIf
			    Else
					//-------------------------------------------
					//| Caso seja encontrado algum erro na Lotacao
					//-------------------------------------------   					
    				If( !lContinua )
    					aAdd(aDados, OemToAnsi(STR0052) + ": " + cCodLot + " - Não enviada ao TAF") //Lotação XYZ - Não enviada ao TAF"
						For nX := 1 To Len( aAuxErro )
							aAdd(aDados, aAuxErro[nX])
						Next
    				ElseIf( (cAliasCTT)->CTT_CLASSE == "2" )
	    				aAdd(aDados, OemToAnsi(STR0052) + ": " + cCodLot + " - Não enviada ao TAF") //Lotação XYZ - Não enviada ao TAF"
	    				aAdd(aDados, "Tipo Inválido: A lotação não foi enviada ao TAF, pois é do tipo Sintético" ) 
    				EndIF
			    Endif 
			   
			   //Pula Linha
				aAdd(aDados, "") 
			       		    	
	    	Else //Impressao	    		    	 	    											
				If (((cAliasCTT)->CTT_TPLOT $ "02|03|04|05|06|07|08|09" .AND. (Empty((cAliasCTT)->CTT_TIPO2) .OR. Empty((cAliasCTT)->CTT_CEI2)))) .OR. Empty((cAliasCTT)->CTT_TPLOT)
				
					If Empty(cMenIni)
						cMenIni := OemToAnsi(STR0051) //##"Inconsistências de Lotações - Os campos abaixo estão vazios e são de preenchimento obrigatórios:"						
							
						aAdd(aLogProc, cMenIni)
						aAdd(aLogProc, "")
						aAdd(aLogProc, "")
					EndIf
					
					//Mensagem de log que sera gravado
					cMsgLog := OemToAnsi(STR0105) //##"Centro de Custo" 
					
					//Verifica inconsistencias								
					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³ Posiciona na tabela CTT - Fisica                    	 	   ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					CTT->(dbSetOrder(1))
					CTT->(MsSeek((cAliasCTT)->CTT_FILIAL + (cAliasCTT)->CTT_CUSTO))										
					
					//Mensagem de log
			 		cMsgLog += " " + (cAliasCTT)->CTT_CUSTO + " - " + OemToAnsi(STR0125) + ": " //##"Preenchimento de campos obrigatórios"
						 									 						 						 				 												 						 						 	
					//Busca campos incosistentes
					fGp23InCTT(aLogProc, 2, "CTT", @cMsgLog, .F.)
					If empty(aEstObras[nI, 12])	
	    				cMsgLog += " " + OemToAnsi(STR0158) // rregime do ponto em branco
	    			Endif	 

			    	If empty(aEstObras[nI, 13])	
			    		cMsgLog += " " + OemToAnsi(STR0159) // rregime do ponto em branco
	    			Endif	 
			
					cMsgLog += " " + aEstObras[nI, 10] + " - " + OemToAnsi(STR0125) + ": " //##"Preenchimento de campos obrigatórios"


					//Incrementa regua
					IncProc(OemToAnsi(STR0069) + " " + cCodLot + " " + AllTrim((cAliasCTT)->CTT_NOME))
				EndIf 					 					 																				   
		    EndIf
		EndIf
	                   	
       (cAliasCTT)->(dbSkip())                                                                                                  
	EndDo
Else
EndIf                                                                                    

//Fecha alias em uso
#IFDEF TOP
	If (Select(cAliasCTT) > 0)
		(cAliasCTT)->(dbCloseArea())
	EndIf
#ENDIF

RestArea(aAreaCTT)
RestArea(aArea)

Return()   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fCarrLot    ºAutor  ³Marcia Moura        º Data ³  06/11/15 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega Lotacoes                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023-                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fCarrLot(cPar1,cPar2,cPar3 ,cPar4,cPar5,cPar6,cPar7,cPar8,cPar9,cPar10,cPar11,cPar12,nPar13)
Local cXml := ""


//cPar1 = Codigo da Lotacao
//cPar2 = Descricao
//cPar3=CBO
//cpar4 = opcao
//cpar5 data

default cPar1 	:= ""
default cPar2 	:= ""
default cPar3 	:= ""
default cPar4 	:= ""
default cpar6 	:= ""
default cPar7 	:= ""
default cPar8 	:= ""
default cPar9 	:= ""
default cPar10 	:= ""
default cpar11 	:= ""
default cpar12 	:= ""
default npar13 	:= 3


cXml := '<eSocial>'
cXml += '	<evtTabLotacao>' 					 										
cXml += '		<infoLotacao>'
if npar13 == 3 
	cXml += '			<inclusao>'
elseif  npar13 == 4
	cXml += '			<alteracao>'
elseif  npar13 == 5
	cXml += '			<exclusao>'
Endif
cXml += '				<ideLotacao>'
cXml += '					<codLotacao>'	+ cPar1					+ '</codLotacao>'
if npar13 == 3 
	cXml += '					<iniValid>' 	+ substr(cPar2,3,4) + '-' + substr(cPar2,1,2) + '</iniValid>'
Else
	cXml += '					<iniValid></iniValid>'
Endif
cXml += '					<fimValid>'	    + ''        				+ '</fimValid>' 
cXml += '				</ideLotacao>'
cXml += '				<dadosLotacao>'
cXml += '					<tpLotacao>'   	 + cPar3 	+ '</tpLotacao>'
cXml += '					<tpInsc>'   	 + IIF(cPar3 $ cPar4, cPar5, "") + '</tpInsc>'
cXml += '					<nrInsc>' 	 	 + IIF(cPar3 $ cPar4, cPar6, "")  + '</nrInsc>'
cXml += '				    <fpasLotacao>'
cXml += '						<fpas>'   	 + cPar7 	+ '</fpas>'
cXml += '						<codTercs>'	 + cPar8  + '</codTercs>'
cXml += '					</fpasLotacao>' 
If cPar3 == "02" //Dados de Subempreitada
 	cXml += '				    <infoEmprParcial>'
 	cXml += '						<tpInscContrat>' + cPar9 	+ '</tpInscContrat>'
 	cXml += '						<nrInscContrat>' + cPar10 	+ '</nrInscContrat>'
 	cXml += '						<tpInscProp>' 	 + cPar11	+ '</tpInscProp>'
 	cXml += '						<nrInscProp>' 	 + cPar12	+ '</nrInscProp>'						     	
 	cXml += '					</infoEmprParcial>'				              	
EndIf						     	
cXml += '				</dadosLotacao>'
if npar13 == 3 
	cXml += '			</inclusao>'
elseif  npar13 == 4
	cXml += '			</alteracao>'
elseif  npar13 == 5
	cXml += '			</exclusao>'
Endif

cXml += '		</infoLotacao>'
cXml += '	</evtTabLotacao>'						
cXml += '</eSocial>'	

//GrvTxtArq(cXml) // teste taf			 			

Return (cXml)
