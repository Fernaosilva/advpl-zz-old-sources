#INCLUDE "FIVEWIN.CH"
#INCLUDE "APTM010.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ APTM010  ³ Autor ³ Tania Bronzeri            ³ Data ³ 18/05/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Integra APT com GPE, gravando da REP na SRC/SRK.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³         	    			                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 	                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³  BOPS    ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tania       ³02/09/2005³Ensaios   ³Colocacao dos FkCommit() nos Unlocks, para³±±
±±³            ³          ³Internos  ³gravacao de lanctos c/rateio de c.custo.  ³±±
±±³Tania       ³21/03/2006³0095450   ³Acerto nos parametros da fMakeLog(), para ³±±
±±³            ³          ³          ³reduzir o nome do arquivo de log.         ³±±
±±³Tania       ³26/10/2006³0109014   ³Inclusao da verificacao do numero de ocor-³±±
±±³            ³          ³          ³rencias possiveis na SRV.                 ³±± 
±±|Luiz Gustavo|06/02/2007³          ³Retiradas funcoes de ajuste de dicionario.|±± 
±±³Ademar Jr.  ³09/11/2007³084339    ³Criado a Ordem 13 da Pergunta .APTM1013. e³±±
±±³            ³          ³          ³ajustado a funcao APTM10Proc para tratar a³±±
±±³            ³          ³          ³a pergunta "Sobrepor Lancamentos (Sim/Nao/³±±
±±³            ³          ³          ³/Nova Sequencia)"                         ³±±
±±³Bruno       ³08/05/2008³0140389   ³Incluido mais 2 novos perguntes, Filial de³±±
±±³   		   ³		  ³		     ³e filial ate, alem do tratamento de       ³±±
±±³   		   ³		  ³		     ³filiais.                                  ³±±
±±³Bruno       ³25/06/2008³0147285   ³Ajustado a funcao Aptm10Perguntas para a  ³±±
±±³   		   ³		  ³	 	     ³retirada do valid do mv_par11.            ³±±
±±³Marcelo     ³07/11/2008³00006042  ³Ajuste para gravacao da filial correta    ³±±
±±³   		   ³		  ³		     ³na SRC no caso da tabela ser exclusiva.   ³±±
±±³Andreia     ³29/12/08  ³83942008  ³ Chamada da nova regua de processamento   ³±±
±±³            ³          ³          ³ para versoes posteriores a "R1.1".       ³±±
±±³Andreia     ³29/06/2009³0153932912³Ajuste na gravacao da filial do funcionario±±
±±³   		   ³		  ³		 2009³quando gerar o lancamento para o SRK      ³±±
±±³Alex        ³21/07/2009³          ³Ajuste na solicitação da filial 4 Digítos ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function APTM010()
Local oDlg
Local nOpca 	:= 0
Local aSays 	:= {}
Local aButtons	:= {} //<== arrays locais de preferencia
Local aFilterExp:= {} //Expressao de filtro
Local cPerg		:= "APTM10"       

Local cFunction		:= "APTM010"
Local bProcess	  	:= {|oSelf| APTM10Proc(oSelf)}
Local cDescription	:=	OemToAnsi(STR0004) +" "+;//"Este programa gera lancamentos para a Folha de Pagamento."
						OemToAnsi(STR0002) +" "+;//"Sera iniciado o processo de lancamentos com a Folha de Pagamento."  
						OemToAnsi(STR0005) +" "+;//"Apos este processo, os lancamentos serao apresentados como LIBERADOS"
						OemToAnsi(STR0006) +" "+;//"(Lancamentos Integrados), ou INCONSISTENTES (Lancamentos com problemas"
						OemToAnsi(STR0007) +" "+;//"na integracao). A manutencao dos lancamentos LIBERADOS, somente podera"
						OemToAnsi(STR0008)		  //"ser efetuada atraves do modulo Folha de Pagamento SIGAGPE." 					    

Private mv_par01 := ""
Private mv_par02 := ""
Private mv_par03 := ""
Private mv_par04 := ""
Private mv_par05 := ""
Private mv_par06 := ""
Private mv_par07 := ""
Private mv_par08 := ""
Private mv_par09 := ""
Private mv_par10 := ""
Private mv_par11 := ""
Private mv_par12 := ""
Private mv_par13 := ""
Private mv_par14 := ""
Private mv_par15 := ""


Private lAbortPrint :=	.F.              
Private cCadastro   :=	OemtoAnsi(STR0003)		//"Gera‡„o dos Lancamentos para a Folha de Pagamento."
Private lRelease11	:= (GetRpoRelease("R1.1"))

Aptm10Perguntas()                                          

If lRelease11
	tNewProcess():New(cFunction,cCadastro,bProcess,cDescription,cPerg)        
Else	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a tela principal de aviso                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(aSays,OemToAnsi(STR0004))	//"Este programa gera lancamentos para a Folha de Pagamento."
	AADD(aSays,OemToAnsi(STR0002))	//"Sera iniciado o processo de lancamentos com a Folha de Pagamento."
	AADD(aSays,OemToAnsi(STR0005))	//"Apos este processo, os lancamentos serao apresentados como LIBERADOS"
	AADD(aSays,OemToAnsi(STR0006))  //"(Lancamentos Integrados), ou INCONSISTENTES (Lancamentos com problemas"
	AADD(aSays,OemToAnsi(STR0007))  //"na integracao). A manutencao dos lancamentos LIBERADOS, somente podera"
	AADD(aSays,OemToAnsi(STR0008))  //"ser efetuada atraves do modulo Folha de Pagamento SIGAGPE."
	                                            
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(APTM10OK(),FechaBatch(),nOpca:=0) }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons )
	
	Pergunte(cPerg,.F.)
	
	If nOpca == 1                      
		ProcGpe({|lEnd| APTM10Proc()})	// Chamada do Processamento
	EndIf
	
EndIf
	     
Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³APTM10Proc³ Autor ³ Tania Bronzeri        ³ Data ³18/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava os lancamentos do Processo na Folha de Pagamento.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APTM10Proc    			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 							                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function APTM10Proc(oSelf)
Local cAlias    	:= ALIAS()
Local nContErro 	:= 0
Local nOpc
Local cFilAux  		:= cFilAnt
Local cOrigem  		:= "APTA100"  
Local cTipo1		:=	"" 
Local cProcesso		:=	""
Local cRepMat		:=	""
Local cRepPd		:=	""
Local cRepCc		:=	""     
Local cRepPer		:=	""
Local cPerFolMes	:= GetMv( "MV_FOLMES",,Space(06) )	// Data do Periodo Atual
Local cAuxPer		:=	""                  
Local cLog			:= 	"" 
Local aLog			:= {}
Local aTitle		:= {}   
Local nTotRegs		:= 0
Local nQtLanc		:= 0
Local cRepFil		:= Space(FWGETTAMFILIAL)
Local lRecLock		:= .T.

// Definicao das variaveis para o SX1
Local cFilDe		:= Space(FWGETTAMFILIAL)  //	Filial De
Local cFilAte		:= Space(FWGETTAMFILIAL)  // 	Filial Ate
Local cProcDe		:= ""		//	Processo De
Local cProcAte		:= ""		// 	Processo Ate
Local cSentDe		:= ""		//	Data de Sentenca De
Local cSentAte		:= ""		//	Data de Sentenca Ate
Local cMatDe		:= ""		//	Matricula De
Local cMatAte		:= ""		//  Matricula Ate
Local cVerbaDe		:= ""		//	Verba De
Local cVerbaAte		:= ""		//	Verba Ate
Local cCcDe			:= ""		//	Centro de Custo De
Local cCcAte 		:= ""		// 	Centro de Custo Ate
Local cPeriod		:= ""		//	Periodo da Folha (RCF)
Local cSemana		:= ""		//	Semana da Folha (RCF) 
Local cOpcLcto		:= ""		//?-Sobrepor Lancamentos (Sim/Nao/Nova Seq.)
Local cData			:= ""
Local cHora			:= ""
Local cChaveSrc		:= ""
Local cSeq			:= " "
Local lGrava		:= .T.
Local l2Grav		:= .F.	//?-Confirma gravacao (Opc 3)
Local cSituacao		:= ""	//?-Situacao do Funcionario
Local cUltDia		:= ""	//?-Ultimo Dia dp Mes
Local cFil 			:= Space(FWGETTAMFILIAL)
Local cInicio		:= ""
Local cFim			:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01  - Filial De										 ³
//³	mv_par02  - Filial Ate										 ³
//³	mv_par03  - Processo De 									 ³
//³ mv_par04  - Processo Ate									 ³
//³ mv_par05  - Data da Sentenca De 							 ³
//³ mv_par06  - Data de Sentenca Para 							 ³
//³ mv_par07  - Matricula De 	 								 ³
//³ mv_par08  - Matricula Ate		 							 ³
//³ mv_par09  - Verba De 		    							 ³
//³ mv_par10  - Verba Ate 		    	 						 ³
//³ mv_par11  - Centro de Custo De     	 						 ³
//³ mv_par12  - Cetro de Custo Ate     							 ³
//³ mv_par13  - Período para Lancamento (MM/AAAA) 				 ³
//³ mv_par14  - Semana para Lancamento em Folha                  ³
//³ mv_par15  - Sobrepor Lancamentos (Sim/Nao/Nova Seq.)         ³
//³                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregando as Perguntas                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//--Paramentros Selecionados para geracao dos lancamentos para a Folha de Pagamento

cFilDe 		:= mv_par01				// Filial De
cFilAte     := mv_par02           	// Filial Ate
cProcDe		:= mv_par03				//	Processo De
cProcAte	:= mv_par04				// 	Processo Ate
cSentDe		:= DtoS(mv_par05)		//	Data de Sentenca De
cSentAte	:= DtoS(mv_par06)		//	Data de Sentenca Ate
cMatDe		:= mv_par07				//	Matricula De
cMatAte		:= mv_par08				//  Matricula Ate
cVerbaDe	:= mv_par09				//	Verba De
cVerbaAte	:= mv_par10				//	Verba Ate
cCcDe		:= mv_par11				//	Centro de Custo De
cCcAte 		:= mv_par12				// 	Centro de Custo Ate
cPeriod		:= mv_par13				//	Periodo da Folha (RCF)
cSemana		:= mv_par14				//	Semana da Folha (RCF) 
cOpcLcto	:= mv_par15				//?-Sobrepor Lancamentos (Sim/Nao/Nova Seq.)

cAuxPer		:= substr(cPeriod,3,4)+substr(cPeriod,1,2)
	
IF cAuxPer == cPerFolMes
	
	dbSelectArea( "REP" )
	dbSetOrder(1)
	dbGoTop()                                                                                             
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Regua Processamento	                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                                                                    
	If lRelease11
		oSelf:SetRegua1(REP->(RecCount()))
		oSelf:SaveLog(STR0001 + " - " + STR0027)	//"Inicio do Processamento"
	Else
		GpProcRegua(REP->(RecCount()))
	EndIf
		
cFil := xFilial("REP", cFilDe)

REP->( dbSeek(cFil , .T.) )
cInicio  := "REP->REP_FILIAL+REP->REP_PRONUM+DTOS(REP_DTSTCA)+REP->REP_MAT+REP_PERIOD+REP_PD"
cFim     := cFilAte+cProcAte+cSentAte+cMatAte+cPeriod+cVerbaAte 
While REP->(!Eof() .And. &cInicio <= cFim )

		IF lAbortPrint
			Exit                 
		EndIF 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Consiste parametrizacao										 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		cProcesso	:=	REP->REP_PRONUM
		cRepMat		:=	REP->REP_MAT  
		cRepPd		:=	REP->REP_PD
		cRepCc		:=	REP->REP_CC   
		cRepPer		:=	REP->REP_PERIOD
        cRepFil		:=  REP->REP_FILIAL
        
		IF REP->REP_INTEGR == "1"
			If nTotRegs == 0
				//123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
				//" Filial   Processo  Sentenca   Lancado   Matricula  Verba  C.Custo     Valor           Ocorrencia"
				// 	123456   123456    99/99/9999   99/99/9999  123456     123    1234567890  999,999,999.99 
				cLog := (OemToAnsi(STR0029) + OemToAnsi(STR0016) + OemToAnsi(STR0021) + OemToAnsi(STR0022) + OemToAnsi(STR0010) + OemToAnsi(STR0009) + OemToAnsi(STR0023) + OemToAnsi(STR0024) + OemToAnsi(STR0025) )
				Aadd(aTitle,cLog)  
				Aadd(aLog,{})
				nTotRegs := len(aLog)
			EndIf	
			Aadd(aLog[nTotRegs],(cRepFil + space(5) + cProcesso + space(4) + DtoC(REP->REP_DTSTCA) + space(3) + DtoC(REP->REP_DTLCTO) + ;
				space(6) + cRepMat + space(5) + cRepPd + space(4) + cRepCC + space(2) + ;
				Transform(REP->REP_VALOR,"@E 999,999,999.99") + space(2) + OemToAnsi(STR0020) ) ) 
					//"Filial" ### " - " + "Processo " ### " - " + "Sentenca de " ### " - " ;
					//+ "Lancado em " ### " - " + "Matricula " ### "Verba " ### " - " ;
					//+ "C.Custo " ### " - " + "Valor " ###.## " - " + "Lancamento nao pode ser integrado novamente."
	   	   	dbSelectArea( "REP" )
			nContErro ++
	   	   	dbSkip()
	   	   	IF cRepFil <> REP->REP_FILIAL
		        Aadd(aLog[nTotRegs],{replicate("-",255)})
   				cRepFil := REP->REP_FILIAL
			Endif
	   	   	Loop
		EndIF

		IF SRV->(DBSEEK(xFilial("SRV")+cRepPd))
			cTipo1	:=	SRV->RV_TIPO
			nQtLanc	:=	Val(SRV->RV_QTDLANC)
		Else
			If nTotRegs == 0
				cLog := (OemToAnsi(STR0029) + OemtoAnsi(STR0016) + OemtoAnsi(STR0021) + OemtoAnsi(STR0022) + OemtoAnsi(STR0010) + OemtoAnsi(STR0009) + OemtoAnsi(STR0023) + OemtoAnsi(STR0024) + OemtoAnsi(STR0025) )
				Aadd(aTitle,cLog)  
				Aadd(aLog,{})
				nTotRegs := len(aLog)
			EndIf	
			Aadd(aLog[nTotRegs],(cRepFil + space(5) + cProcesso + space(4) + DtoC(REP->REP_DTSTCA) + space(3) + DtoC(REP->REP_DTLCTO) + ;
				space(6) + cRepMat + space(5) + cRepPd + space(4) + cRepCC + space(2) + ;
				Transform(REP->REP_VALOR,"@E 999,999,999.99") + space(2) + OemToAnsi(STR0017) ) ) 
					//"Filial " ### " - " + "Processo " ### " - " + "Sentenca de " ### " - " ;
					//+ "Lancado em " ### " - " + "Matricula " ### "Verba " ### " - " ;
					//+ "C.Custo " ### " - " + "Valor " ###.## " - " + "Verba não encontrada."
	   	   	dbSelectArea( "REP" )
			nContErro ++
			RecLock("REP",.F.,.F.)
			REP->REP_INTEGR := "2"
			MsUnlock()
			FkCommit()
	   	   	dbSkip()
	   	   	IF cRepFil <> REP->REP_FILIAL
		   		Aadd(aLog[nTotRegs],{replicate("-",255)})
   				cRepFil := REP->REP_FILIAL
			Endif
	   	   	Loop
		EndIF

		IF cRepPer # cPeriod
			If nTotRegs == 0
				cLog := (OemToAnsi(STR0029) + OemToAnsi(STR0016) + OemToAnsi(STR0021) + OemToAnsi(STR0022) + OemToAnsi(STR0010) + OemToAnsi(STR0009) + OemToAnsi(STR0023) + OemToAnsi(STR0024) + OemToAnsi(STR0025) )
				Aadd(aTitle,cLog)  
				Aadd(aLog,{})
				nTotRegs := len(aLog)
			EndIf	
			Aadd(aLog[nTotRegs],(cRepFil + space(5) + cProcesso + space(4) + DtoC(REP->REP_DTSTCA) + space(3) + DtoC(REP->REP_DTLCTO) + ;
				space(6) + cRepMat + space(5) + cRepPd + space(4) + cRepCC + space(2) + ;
				Transform(REP->REP_VALOR,"@E 999,999,999.99") + space(2) + OemToAnsi(STR0019) ) ) 
					//"Filial " ### " - " + "Processo " ### " - " + "Sentenca de " ### " - " ;
					//+ "Lancado em " ### " - " + "Matricula " ### "Verba " ### " - " ;
					//+ "C.Custo " ### " - " + "Valor " ###.## " - " + "Periodo de Lancamento nao e o Atual."
	   	   	dbSelectArea( "REP" )
			nContErro ++
			RecLock("REP",.F.,.F.)
			REP->REP_INTEGR := "2"
			MsUnlock()
			FkCommit()
	   	   	dbSkip()
	   	   	IF cRepFil <> REP->REP_FILIAL
		   		Aadd(aLog[nTotRegs],{replicate("-",255)})
   				cRepFil := REP->REP_FILIAL
			Endif
	   	   	Loop
		EndIF
		
	If REP->REP_INTEGR == "1"
		If ((cProcesso		< cProcDe 		) .Or. (cProcesso		 > cProcAte 		  ) .Or.;
		   (REP->REP_DTSTCA < CtoD(cSentDe)	) .Or. (REP->REP_DTSTCA > CtoD(cSentAte) 	  )	.Or.;
	 	   (cRepMat    		< cMatDe   		) .Or. (cRepMat	 	   	 > cMatAte  		  ) .Or.;
	   	   (cRepPd 	 	    < cVerbaDe 		) .Or. (cRepPd 	 	   	 > cVerbaAte		  ) .Or.;
	   	   (cRepCc 	 	    < cCcDe    		) .Or. (cRepCc 	 	   	 > cCcAte   		  ) .Or.;
	  	   (REP->REP_PERIOD # cPeriod	))	.And. !Empty(cSentDe+cSentAte) .oR.;
	  	   (cRepFil			<= cFilDe		) .Or.	(cRepFil		 >= cFilAte			  )	  
	   	   dbSelectArea( "REP" )
	   	   dbSkip()
	   	   Loop
		EndIf
	EndIf	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mostra o Lancamento que esta sendo processado                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  lRelease11
			oSelf:IncRegua1(OemToAnsi(STR0010) + cRepMat + " - " + OemToAnsi(STR0009) + cRepPd) 		//"Matricula: "###" - Verba: " 
		Else
			GPIncProc(OemToAnsi(STR0010) + cRepMat + " - " + OemToAnsi(STR0009) + cRepPd) 	   			//"Matricula: "###" - Verba: "
		EndIf
		Begin Transaction
			
			//?-Verifica se o funcionario esta Demitido
			//?-Se Sim, Grava Valores Futuros
			//?-Se Nao, Grava Movimento Mensal
			cSituacao := Posicione("SRA", 1, REP->REP_FILFUN+cRepMat, "RA_SITFOLH")
			
			If cSituacao == "D"
				cUltDia := StrZero(F_ULTDIA(CTOD("01/"+SubStr(cRepPer,1,2)+"/"+SubStr(cRepPer,3,4))),2)
				
				dbSelectArea("SRK")
				dbSetOrder(1)	//?-RK_FILIAL+RK_MAT+RK_PD
				
				cChaveSrk := xFilial("SRK")+cRepMat+cRepPd
				dbSeek(cChaveSrk,.F.)
				
				If cOpcLcto == 1	//?-Sim, sobrepor lancto
					If Found()
						RecLock("SRK",.F.)
					Else
						RecLock("SRK",.T.)
					EndIf
				ElseIf cOpcLcto == 2	//?-Nao sobrepor Lancto
					If Found()
						//?-Gravar no Log ***********************
						lGrava := .F.
					Else
						RecLock("SRK",.T.)
					EndIf
				ElseIf cOpcLcto == 3	//?-Nova Sequencia
					If Found()
						//?-Gravar no Log ***********************
						lGrava := .F.
					Else
						RecLock("SRK",.T.)
					EndIf
				EndIf

				If lGrava
					SRK->RK_FILIAL 	:= REP->REP_FILFUN
					SRK->RK_MAT		:= cRepMat
					SRK->RK_PD		:= cRepPd
					SRK->RK_VALORTO	:= REP->REP_VALOR
					SRK->RK_PARCELA	:= 1
					SRK->RK_VALORPA	:= REP->REP_VALOR
					SRK->RK_DTVENC	:= CTOD(cUltDia+"/"+SubStr(cRepPer,1,2)+"/"+SubStr(cRepPer,3,4))
					SRK->RK_DOCUMEN	:= ""	//?cDocument
					SRK->RK_CC		:= cRepCc
					SRK->RK_DTMOVI	:= CTOD("01/"+SubStr(cRepPer,1,2)+"/"+SubStr(cRepPer,3,4))
					SRK->RK_VALORAR	:= 0
					MsUnlock()
					FkCommit()
				EndIf
			Else
				
				dbSelectArea("SRC")
				dbSetOrder(1)	//?-RC_FILIAL+RC_MAT+RC_PD+RC_CC+RC_SEMANA+RC_SEQ
				
				cChaveSrc := REP->REP_FILFUN+cRepMat+cRepPd+cRepCc+cSemana+cSeq
				
				//Tratamento para RC_SEQ, de acordo com numero de lanctos do SRV
				If dbSeek(cChaveSrc,.F.)
					If cOpcLcto == 2	//?-Nao sobrepor Lancto
						//?-Gravar no Log ***********************
						lGrava	:= .F.
					
					ElseIf cOpcLcto == 3	//?-Nova Sequencia
						If nQtLanc < 2
							//?-Gravar no Log ***********************
							lGrava	:= .F.
						EndIf
						While !Eof() .And. lGrava .And. ;
							RC_FILIAL+RC_MAT+RC_PD+RC_CC+RC_SEMANA+RC_SEQ == REP->REP_FILFUN+cRepMat+cRepPd+cRepCc+cSemana+cSeq
							
							cSeq := Iif(SRC->RC_SEQ > cSeq, SRC->RC_SEQ, cSeq)
							dbSkip()
						EndDo					
						lGrava := If(lGrava .And. (nQtLanc > Val(cSeq)),.T. ,.F.)
						l2Grav := lGrava
						
						dbSeek(cChaveSrc,.F.)
				    EndIf
			    EndIf
				
				If lGrava
					If cOpcLcto == 1	//?-Sim, sobrepor lancto
						If Found()
							lRecLock := .F.
						Else
							lRecLock := .T.
						EndIf
					ElseIf cOpcLcto == 2	//?-Nao sobrepor Lancto
						If Found()
							//?-Gravar no Log ***********************
							lGrava := .F.
						Else
							lRecLock := .T.
						EndIf
					ElseIf cOpcLcto == 3	//?-Nova Sequencia
						If Found() .And. !l2Grav
							//?-Gravar no Log ***********************
							lGrava := .F.
						Else
							lRecLock := .T.
						EndIf
					EndIf
				EndIf
				If SRC->(dbSeek(REP->REP_FILFUN+cRepMat+cRepPd+cRepCc+cSemana+cSeq)) 
			       RecLock("SRC",lRecLock)
					If lGrava
						Replace SRC->RC_FILIAL 	With REP->REP_FILFUN
						Replace SRC->RC_MAT		With cRepMat
						Replace SRC->RC_PD		With cRepPd
						Replace SRC->RC_TIPO1	With cTipo1
						Replace SRC->RC_VALOR	With REP->REP_VALOR
						Replace SRC->RC_SEMANA	With cSemana
						Replace SRC->RC_CC		With cRepCc
						Replace SRC->RC_TIPO2	With "G"
						Replace SRC->RC_SEQ		With Iif(Empty(cSeq) .And. !l2Grav," ",Soma1(cSeq))
						MsUnlock()
						FkCommit()
					EndIf
				Else    
					RecLock("SRC",lRecLock)
					If lGrava
						Replace SRC->RC_FILIAL 	With REP->REP_FILFUN
						Replace SRC->RC_MAT		With cRepMat
						Replace SRC->RC_PD		With cRepPd
						Replace SRC->RC_TIPO1	With cTipo1
						Replace SRC->RC_VALOR	With REP->REP_VALOR
						Replace SRC->RC_SEMANA	With cSemana
						Replace SRC->RC_CC		With cRepCc
						Replace SRC->RC_TIPO2	With "G"
						Replace SRC->RC_SEQ		With Iif(Empty(cSeq) .And. !l2Grav," ",Soma1(cSeq))
						MsUnlock()
						FkCommit()
					EndIf
				EndIf
			EndIf
			    
			If lGrava
			    //?-Atualiza o registro no APT com Sim
			    dbSelectArea( "REP" )
				RecLock("REP",.F.,.F.)
				REP->REP_INTEGR := "1"
				MsUnLock() 
				FkCommit()
			Else
				If nTotRegs == 0
					cLog := (OemToAnsi(STR0029) + OemToAnsi(STR0016) + OemToAnsi(STR0021) + OemToAnsi(STR0022) + OemToAnsi(STR0010) + OemToAnsi(STR0009) + OemToAnsi(STR0023) + OemToAnsi(STR0024) + OemToAnsi(STR0025) )
					Aadd(aTitle,cLog)  
					Aadd(aLog,{})
					nTotRegs := len(aLog)
				EndIf	
				Aadd(aLog[nTotRegs],(cRepFil + space(4) + cProcesso + space(5) + DtoC(REP->REP_DTSTCA) + space(3) + DtoC(REP->REP_DTLCTO) + ;
									space(6) + cRepMat + space(5) + cRepPd + space(4) + cRepCC + space(2) + ;
									Transform(REP->REP_VALOR,"@E 999,999,999.99") + space(2) + OemToAnsi(STR0026) ) ) 
									//"Filial " ### " - " + "Processo " ### " - " + "Sentenca de " ### " - " ;
									//+ "Lancado em " ### " - " + "Matricula " ### "Verba " ### " - " ;
									//+ "C.Custo " ### " - " + "Valor " ###.## " - " + "Quantidade de lancamentos excedido para a verba."
			    
			    //?-Atualiza o registro no APT com Sim
		   	   	dbSelectArea( "REP" )
				nContErro ++
				RecLock("REP",.F.,.F.)
				REP->REP_INTEGR := "2"
				MsUnlock()
				FkCommit()
			EndIf 
		End Transaction
		
		dbSkip()
EndDo

	If lRelease11	
		oSelf:SaveLog(STR0001 + " - " + STR0028)	//"Término do Processamento"
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se gerou novo arquivo de erro, apaga o anterior e gera novo  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nContErro > 0
		If MsgYesNo(OemToAnsi(STR0012 + "  ( " + lTrim(Str(nContErro,5)) + " )  " + OemToAnsi(STR0013)),;
				    OemToAnsi(STR0011))
				    //"Ocorreram problemas com " ### " lancamentos durante o processo de integracao. 
				    // Deseja visualiza-los agora?" ### "Aten‡„o!"     
			cData	:=	DtoS(DDATABASE)      
			cHora	:=	Time()
			fMakeLog (aLog,aTitle,Nil,.T.,"APTI" + Substr(cData,3,6) + substr(cHora,1,2) + substr(cHora,4,2) ;
				     ,OemToAnsi(STR0018)+cPeriod,"M","P",,.T.)	//	"Log de Ocorrencias da Integracao com a Folha"
		EndIf
	EndIf

	dbSelectArea( cAlias )
	dbGoTop()

Else
	Aviso( OemToAnsi(STR0011), OemToAnsi(STR0015), { "OK" } )		// "Atencao!"###"Periodo selecionado diferente do Periodo corrente. Nenhum lancamento sera integrado."
EndIF                                                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna filial original para o cFilAnt                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilAnt := cFilAux

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³APTM10OOk³ Autor ³ Emerson Rosa de Souza ³ Data ³ 13.08.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Confirma parametros             							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APTM10OK()    			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 							                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function APTM10OK()
Return (MsgYesNo(OemToAnsi(STR0014),OemToAnsi(STR0011))) //"Confirma configura‡„o dos parƒmetros?"###"Aten‡„o"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Aptm10Perguntas	³ Autor ³ Tania Bronzeri		³ Data ³18/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria Perguntas para APTM010 e gera Log.       					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao        					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Aptm10Perguntas()

Local aRegs		:= {}
Local aHelp		:= {}	//?-Help em Portugues 
Local aHelpE	:= {}	//?-Help em Espanhol
Local aHelpI	:= {}	//?-Help em Ingles
Local cHelp		:= ""                       

aHelp := {	"Informe a partir de qual ",;
			"filial deseja efetuar a  ",;
			"Integracao com a Folha.   "}  
cHelp := ".APTM1001."
Aadd(aRegs,{"APTM10","01","Filial De ?"      		,"¿De Sucursal ?"        ,"From Branch ?"     		,"MV_CH1","C",FWGETTAMFILIAL,0,0,"G",""           ,"MV_PAR01","","","",""								,"","","","","","","","","","","","","","","","","","","","","XM0"   ,"","S",aHelp,"","",cHelp})

aHelp := {	"Informe ate qual filial ",;
			"deseja efetuar a Integracao ",;
			"com a folha"				}								 
cHelp := ".APTM1002."
Aadd(aRegs,{"APTM10","02","Filial Ate ?"     		,"¿A Sucursal ?"         ,"To Branch ?"       		,"MV_CH2","C",FWGETTAMFILIAL,0,0,"G","NaoVazio()" ,"MV_PAR02","","","",""								,"","","","","","","","","","","","","","","","","","","","","XM0"   ,"","S",aHelp,"","",cHelp})
 
aHelp := {	"Informe Processo Inicial para ",;
			"Integracao com a Folha. "} 
cHelp := ".APTM1003."
Aadd(aRegs,{"APTM10","03","Nr. Processo De ?"      ,"¿De Nº Proceso ?"       ,"From Process No. ?"     ,"MV_CH3","C",06,0,00,"G","",			"MV_PAR03","","","","000001"                        ,"","","","","","","","","","","","","","","","","","","","","RE0"   ,"","S",aHelp,"","",cHelp})
aHelp := {	"Informe Processo Final para ",;
			"Integracao com a Folha. "} 
cHelp := ".APTM1004."
Aadd(aRegs,{"APTM10","04","Nr. Processo Ate ?"     ,"¿A Nº Proceso ?"        ,"To Process No. ?"       ,"MV_CH4","C",06,0,00,"G","NaoVazio()"  ,"MV_PAR04","","","","999999"                        ,"","","","","","","","","","","","","","","","","","","","","RE0"   ,"","S",aHelp,"","",cHelp})
aHelp := {	"Informe Data de Sentenca Inicial ",;
			"para Integracao com a Folha. "} 
cHelp := ".APTM1005."
Aadd(aRegs,{"APTM10","05","Data de Sentenca De ?"  ,"¿De Fecha de Fallo ?"   ,"From Law Suit Date ?"   ,"MV_CH5","D",08,0,00,"G",""          ,"MV_PAR05","","","","  /  /  "                      ,"","","","","","","","","","","","","","","","","","","","",""      ,"","S",aHelp,"","",cHelp})
aHelp := {	"Informe Data de Sentenca Final ",;
			"para Integracao com a Folha. "} 
cHelp := ".APTM1006."
Aadd(aRegs,{"APTM10","06","Data de Sentenca Ate ?" ,"¿A Fecha de Fallo ?"    ,"To Law Suit Date ?"     ,"MV_CH6","D",08,0,00,"G","NaoVazio()" ,"MV_PAR06","","","","  /  /  "                      ,"","","","","","","","","","","","","","","","","","","","",""      ,"","S",aHelp,"","",cHelp})
aHelp := {	"Informe Matrícula Inicial para ",;
			"Integracao com a Folha. "} 
cHelp := ".APTM1007."
Aadd(aRegs,{"APTM10","07","Matricula De ?"         ,"¿De Matricula ?"        ,"From Registration ?"    ,"MV_CH7","C",06,0,00,"G",""          ,"MV_PAR07","","","","000000"                        ,"","","","","","","","","","","","","","","","","","","","","SRA"   ,"","S",aHelp,"","",cHelp})
aHelp := {	"Informe Matrícula Final para ",;
			"Integracao com a Folha. "} 
cHelp := ".APTM1008."
Aadd(aRegs,{"APTM10","08","Matricula Ate ?"        ,"¿A Matricula ?"         ,"To Registration ?"      ,"MV_CH8","C",06,0,00,"G","NaoVazio()" ,"MV_PAR08","","","","999999"                        ,"","","","","","","","","","","","","","","","","","","","","SRA"   ,"","S",aHelp,"","",cHelp})
aHelp := {	"Informe Verba Inicial para ",;
			"Integracao com a Folha. "} 
cHelp := ".APTM1009."
Aadd(aRegs,{"APTM10","09","Verba De ?"             ,"¿De Fondo ?"            ,"From Allowance ?"       ,"MV_CH9","C",03,0,00,"G",""          ,"MV_PAR09","","","","000"                           ,"","","","","","","","","","","","","","","","","","","","","SRV"   ,"","S",aHelp,"","",cHelp})
aHelp := {	"Informe Verba Final para ",;
			"Integracao com a Folha. "} 
cHelp := ".APTM1010."
Aadd(aRegs,{"APTM10","10","Verba Ate ?"            ,"¿A Fondo ?"             ,"To Allowance ?"          ,"MV_CHa","C",03,0,00,"G","NaoVazio()","MV_PAR10","","","","999"                           ,"","","","","","","","","","","","","","","","","","","","","SRV"   ,"","S",aHelp,"","",cHelp})
aHelp := {	"Informe Centro de Custo Inicial ",;
			"para Integracao com a Folha. "} 
cHelp := ".APTM1011."
Aadd(aRegs,{"APTM10","11","Centro de Custo De?"   ,"¿De Centro de Costo?"  ,"From Cost Center?"     ,"MV_CHb","C",20,0,00,"G",""          ,"MV_PAR11","","","","                    "          ,"","","","","","","","","","","","","","","","","","","","","CTT"   ,"004","S",aHelp,"","",cHelp})
aHelp := {	"Informe Centro de Custo Final ",;
			"para Integracao com a Folha. "} 
cHelp := ".APTM1012."
Aadd(aRegs,{"APTM10","12","Centro de Custo Ate ?"  ,"¿A Centro de Costo ?"   ,"To Cost Center ?"       ,"MV_CHc","C",20,0,00,"G","NaoVazio()" ,"MV_PAR12","","","","ZZZZZZZZZZZZZZZZZZZZ"          ,"","","","","","","","","","","","","","","","","","","","","CTT"   ,"004","S",aHelp,"","",cHelp})
aHelp := {	"Informe Periodo para geracao dos ",;
			"lancamentos para Integracao com a Folha. "} 
cHelp := ".APTM1013."
Aadd(aRegs,{"APTM10","13","Periodo ?"              ,"¿Período ?"             ,"Period ?"               ,"MV_CHd","C",06,0,00,"G","APTM10SX1PeriodValid()","MV_PAR13","","","",""		            ,"","","","","","","","","","","","","","","","","","","","","RCFAPT","","S",aHelp,"","",cHelp})
aHelp := {	"Informe Semana do Periodo para geracao ",;
			"dos lancamentos para Integracao com a Folha. "} 
cHelp := ".APTM1014."
Aadd(aRegs,{"APTM10","14","Semana ?"               ,"¿Semana ?"              ,"Week ?"                 ,"MV_CHe","C",02,0,00,"G",""          ,"MV_PAR14","","","","      "                        ,"","","","","","","","","","","","","","","","","","","","",""     ,"","S",aHelp,"","",cHelp})
//?-Tratamento pra Opcao de Gravacao do Movimento
aHelp	:= { "Informe se deseja Sobrepor os Lança-",;
			 "mentos ou Não deseja ou cria uma no-",;
			 "va Sequencia de Lançamento no SRC.  " } 
aHelpE	:= {}
aHelpI	:= {}
cHelp	:= ".APTM1015."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo   Ordem  Pergunta Portugues Pergunta Espanhol  Pergunta Ingles Variavel Tipo Tamanho Decimal Presel GSC  Valid        Var01      Def01       DefSPA1     DefEng1    Cnt01 Var02  Def02        DefSpa2     DefEng2      Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{"APTM10","15","Sobrepor Lançamentos ?"  ,"¿Sobrepor Asientos ?"," ?","MV_CHf","N" ,1      ,0      ,1     ,"C","NaoVazio()","MV_PAR15","Sim"     ,"Sim"     ,"Yes"    ,""   ,""    ,"Não" ,"Nao","No"  ,""   ,""   ,"Nova Seq."   ,"Nueva Seq."     ,"New Seq."     ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""    ,""     ,""   ,"" ,""    ,"S"  ,""      ,""      ,""     ,cHelp})

ValidPerg(aRegs,"APTM10",.T.)

Return Nil
