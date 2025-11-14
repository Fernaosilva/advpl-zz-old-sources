#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"	
#INCLUDE "GPEM023.CH"

STATIC aEfd	 := If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )
Static nOrdemMult	:= 0

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GPEM023B ³ Autor ³ Marcia Moura                                ³ Data ³ 10/11/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Envio de Eventos - Processos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM023B()                                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcia Moura |06/11/2015|                |TTHNB7   ³Integracao do registro S-1070 com o TAF    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GPEM023B()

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
±±³Funcao    ³fCargProc ³ Autor ³ Alessandro Santos     ³ Data ³02/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de processos para o TAF           ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargProc()                                          	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ nOpc - Numero da acao Aitva (inc- alt- vis - apagar)       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fCargProc(cPar1,nPar2, aLogProc, aDados, aPar6)

Local oModel     	:= Nil   
Local cQryWhere   	:= "%"
Local cMenIni   	:= "" 
Local cMsgVara		:= "" 
Local cUfVara		:= ""
Local cCodMunVr		:= ""
Local cTpProc		:= ""
Local cMsgLog		:= "" 
Local cXml			:= ""
Local cLayout		:= ""
Local nIndex     	:= 6
Local nOpc		 	:= 3
Local aInfComp    	:= {}
Local aArea		 	:= GetArea()
Local aAreaRE0  	:= RE0->(GetArea())
Local aAreaRE1  	:= RE1->(GetArea())
Local cAliasProc 	:= GetNextAlias()
Local lSemFilial 	:= .F.
Local lDataDBF 		:= .F.
Local lContinua		:= .T.
Local aParam	  := {}
Local aRet      := {}
Local aExclu	  := {}

Local cMesAnoP := ""
Local nOpcAP := 1               
Local aArrayP := {}

Default cPar1 := ""
Default nPar2 := 1               
Default aPar6 := {}

cMesAnoP   := cPar1
nOpcAP	 	 := nPar2               
aArrayFilP := aPar6
  
cFilEnv		:= aArrayFilP[2]



//Tratamento de compartilhamento da tabela RE0
If FWModeAccess("RE0", 1) == "C" .AND. FWModeAccess("RE0", 2) == "C" .AND. FWModeAccess("RE0", 3) == "C" //RE0 compartilhada							 
	lSemFilial := .T.								
EndIf


RE1->(dbSetOrder(1))

If !Empty(cFilEnv)

	aRet:= TafExisEsc( 'S1070' )
    if aRet[2] <> '2.1'
		Aviso(OemToAnsi(STR0036), OemToAnsi(STR0144), {OemToAnsi(STR0059)}) //"Atencao"##"A versão do TAF está desatualizada, não será possivel efetuar o envio dos eventos."##"Ok"
		Return()
    EndIf

    
	//Busca informacoes RE0 - Processos e RE1 - Varas
	#IFDEF TOP
		lDataDBF := .F.
		
		If !ExeInAs400()												
			//Query para buscar informacoes de processos e varas		
			cQryWhere += "RE0.RE0_NUM <> '' %"
			BeginSql alias cAliasProc
				SELECT DISTINCT 
					RE0_FILIAL, RE0_NUM, RE0_TPPROC, RE0_PROJUD, RE0_INDSUS, RE0_DTDECI, RE0_IDDEP, RE0_VARA, RE0_DESCR, RE0_COMAR
				FROM 
					%table:RE0% RE0				 			
				WHERE 
					RE0.%notDel% AND %exp:cQryWhere% 					
	   			ORDER BY 
	   				RE0.RE0_FILIAL, RE0.RE0_NUM
			EndSql
	
			dbSelectArea(cAliasProc)
		EndIf
	#ELSE
		lDataDBF 	:= .T.
		cAliasProc 	:= "RE0"      
		dbSelectArea(cAliasProc)		
	#ENDIF
	
	//Posiciona no inicio do arquivo
	(cAliasProc)->(dbGoTop())
		
	//Inicializa regua de processamento
	ProcRegua((cAliasProc)->(RecCount())) 
		          		  				
	
	While (cAliasProc)->(!EOF())
		//Verifica filiais					 			
		If lSemFilial //Compartilhada
			lContinua := .T.
		ElseIf aScan(aArrayFilP[3], {|X| FwxFilial("RE0", X) == (cAliasProc)->RE0_FILIAL}) > 0 //Exclusiva				
			lContinua := .T.
		Else
			lContinua := .F.		
		EndIf
		
		cTpProc := IIF((cAliasProc)->RE0_TPPROC == "A", "1","2")
							
		If lContinua			 									
			If nOpcAP == 1							 
				lContinua := fG17VRE0(cAliasProc) // se voltar false significa inconsistencia 
				
            	If lContinua
            		Begin Transaction
					    cXml := fCarrProc((cAliasProc)->RE0_TPPROC,(cAliasProc)->RE0_INDSUS,(cAliasProc)->RE0_DTDECI,(cAliasProc)->RE0_IDDEP,(cAliasProc)->RE0_VARA,(cAliasProc)->RE0_FILIAL,(cAliasProc)->RE0_COMAR,(cAliasProc)->RE0_PROJUD,3,substr(cMesAnoP,3,4)+substr(cMesAnoP,1,2))
		
						//GrvTxtArq(cXml) // teste taf			 			
						//Enviar como parametro a filial do Protheus na posição 1 e o XML na posição 2			 							 	
					 	
					 	aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1070")		 		 			
							
					 	If Len( aErros ) <= 0
	 						aAdd(aDados, OemToAnsi(STR0041) + " " + (cAliasProc)->RE0_PROJUD+" "+OemToAnsi(STR0042)) //##"Processo"##"Enviada ao TAF com sucesso."
	   					Else
	   						aAdd(aDados, OemToAnsi(STR0041) + " " + (cAliasProc)->RE0_PROJUD + " " + aErros[1])		//##"Processo" ##"Não enviada ao TAF." ##"Reavaliar o cadastro."
	   					EndIf						       	
   						
   						//Incrementa regua
						IncProc(OemToAnsi(STR0069) + " " + (cAliasProc)->RE0_PROJUD) //##"Gerando o registro de: "
   					End Transaction
   				Else
   					aAdd(aDados, OemToAnsi(STR0041) + " " +(cAliasProc)->RE0_PROJUD + " " + OemToAnsi(STR0029) + " " + OemToAnsi(STR0037)) //##"Processo" ##"Não enviada ao TAF." ##"Reavaliar o cadastro."
   				EndIf	
	 		Else //Impressao

				//Verificacao da condicao do registro para DBF
				If Empty(cMenIni)        
					cMenIni := OemToAnsi(STR0049) + Chr(13) + Chr(10) //##"Inconsistências de Processos - Os campos abaixo estão vazios e são de preenchimento obrigatórios:" 										
					aAdd(aLogProc, cMenIni)
					aAdd(aLogProc, "")
					aAdd(aLogProc, "")
				EndIf

				fG17VRE0(cAliasProc) // se voltar false significa inconsistencia
				//Incrementa regua
				IncProc(OemToAnsi(STR0069) + " " + (cAliasProc)->RE0_TPPROC + " " + (cAliasProc)->RE0_PROJUD) //##"Gerando o registro de: "
	 		EndIf	 			 				 	    			
		EndIf
		(cAliasProc)->(dbSkip())
	EndDo							                                                    
Else
	//Grava log
	//cMsgLog := OemToAnsi(STR0041) + " - " + OemToAnsi(STR0032) + OemToAnsi(aIncons[1]) //##"Processo" ##"Falha no envio ao TAF: "
	//fGp23GrLog(cFilEnv, "S1070", cMsgLog, "2")
Endif	

//Fecha alias aberto
#IFDEF TOP
	If (Select(cAliasProc) > 0)
		(cAliasProc)->(dbCloseArea())
	EndIf
#ENDIF

RestArea(aAreaRE0)
RestArea(aAreaRE1)
RestArea(aArea)

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fCarrProc   ºAutor  ³Marcia Moura        º Data ³  11/09/15 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega processos                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- APTA100                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fCarrProc(cPar1,cPar2,cPar3,cPar4,cPar5,cPar6,cPar7,cPar8,cPar9,cPar10)
Local cXml := ""
local cTpProc := ""

//cPar1 = RE0_TPPROC
//cPar2 = RE0_INDSUS
//cPar3=RE0_DTDECI
//cPar4 = RE0_IDDEP
//cPar5 = RE0_VARA
//cpar6 = RE0_FILIAL
//cpar7 = RE0_COMAR
//cpar8 = RE0_PROJUD
//cpar9 = opcao
//cpar10 data

default cPar1 := ""
default cPar2 := ""
default cPar3 := ""
default cPar4 := ""
default cPar5 := ""
default cpar6 := ""
default cpar7 := ""
default cpar8 := ""
default cpar9 := 1


cTpProc := IIF(cpar1 == "A", "1","2")
		


cXml := '<eSocial>'
cXml += '	<evtTabProcesso>' 					 										
cXml += '		<infoProcesso>'
if cpar9 == 3 
	cXml += '			<inclusao>'
elseif cpar9 == 4
	cXml += '			<alteracao>'
elseif cpar9 == 5
	cXml += '			<exclusao>'
endif 
cXml += '				<ideProcesso>'
cXml += '					<tpProc>'		+ cTpProc + '</tpProc>'
cXml += '					<nrProc>'		+ cpar8					+ '</nrProc>'
if cpar9 == 3 
	cXml += '					<iniValid>' 	+ cPar10	+ '</iniValid>'
else
	cXml += '					<iniValid></iniValid>'
endif
cXml += '					<fimValid>'	    + ''        				+ '</fimValid>' 
cXml += '				</ideProcesso>'
if cpar9 <> 5
	cXml += '				<dadosProcesso>'
	cXml += '					<indSusp>'     	 + cPar2 + '</indSusp>' 
	cXml += '					<dtDecisao>'   	 + cPar3 + '</dtDecisao>'
	cXml += '					<indDeposito>' 	 + cPar4  + '</indDeposito>'
	cXml += '				</dadosProcesso>'

		 		 		//Dados da Vara - Identificacao Vara
		If cTpProc == "2" .And. !Empty(cPar5) 		 		 				 		 				 		 										 		 									
			If RE1->(MsSeek(cPar6 + cPar7 + cPar5))
				cXml += '				<dadosProdJud>'
				cXml += '					<ufVara>'		+ RE1->RE1_UF			+ '</ufVara>'
				cXml += '					<codMunic>'		+ RE1->RE1_CODMUN		+ '</codMunic>'
				cXml += '					<idVara>'		+ RE1->RE1_IDVARA 		+ '</idVara>'
				cXml += '					<indAutoria>'	+ '2'					+ '</indAutoria>' //Como se trata de processo trabalhista o indicador sera sempre 2		 		
				cXml += '				</dadosProdJud>'
			EndIf
		EndIf
Endif

if cpar9 == 3 
	cXml += '			</inclusao>'
elseif cpar9 == 4 
	cXml += '			</alteracao>'
elseif cpar9 == 5 
	cXml += '			</exclusao>'
endif 
cXml += '		</infoProcesso>'
cXml += '	</evtTabProcesso>'						
cXml += '</eSocial>'	

GrvTxtArq(cXml)

Return (cXml)
