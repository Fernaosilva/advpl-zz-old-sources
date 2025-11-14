#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"	
#INCLUDE "GPEM023.CH"

Static nOrdemMult	:= 0

/*/ 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GPEM023C ³ Autor ³ Marcia Moura                                ³ Data ³ 10/11/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Envio de Eventos - Cargos e turnos                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM023C()                                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcia Moura |09/11/2015|                |TTHPT7   |Integracao do registro S-1030 com o TAF    ³±±
±±³Marcia Moura |09/11/2015|                |TTHNKK   |Integracao do registro S-1050 com o TAF    ³±±
±±³Marcia Moura ³18/05/2016|                |TVEJZM   |Adaptacao leiaute 2.2                      ³±±
±±|Marcia Moura |27/09/2016|                |TVUUFA   |Melhoria para gerar registro de horario TAF³±±
±±|Marcos Cout. |17/04/2017|                |         |Compatibilizar o programa para o layout    ³±±
±±|             |          |                |         |2.2.01 do eSocial                          ³±±
±±³Marcia Moura |01/06/2017|  DRHESOCP-315  |         ³Pacote para Atendimento                    ³±±
±±³Marcos Cout. |30/06/2017|  DRHESOCP-512  |         ³Realizado ajustes na rotina de geracao do  ³±±
±±³             |          |                |         ³XML do evento S-1030                       ³±±
±±³Marcos Cout. |04/06/2017|  DRHESOCP-562  |         ³Realizado ajustes evento S-1030            ³±±
±±³Marcia Moura |11/07/2017|  DRHESOCP-590  |         ³Correções para a Carga Inicial             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GPEM023C()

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
±±³Funcao    ³fCargHorar³ Autor ³ Alessandro Santos     ³ Data ³03/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de Horarios para o TAF            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargFunc()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ nOpc - Numero da acao Aitva (inc- alt- vis - apagar)       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fCargHorar(cPar1,  nPar2, aLogProc, aDados, aPar6,aPar7,nP)

Local aArea	    	:= GetArea()
Local aAreaSR6  	:= SR6->(GetArea())
Local aAreaSPA  	:= SPA->(GetArea())
Local aAreaSPJ  	:= SPJ->(GetArea())
Local cAliasTMP 	:= GetNextAlias()
Local cAliasSRA 	:= GetNextAlias()
Local cLayout		:= ""
Local cTpInterv		:= ""
Local cSeek			:= ""
Local cMsgLog		:= ""
Local cMenIni   	:= ""
Local cXml			:= ""
Local cFilEnv		:= ""
Local nHrSaida		:= 0
Local nDurInt		:= 0
Local nDuracao		:= 0
Local nDeltaE		:= 0
Local nDeltaS		:= 0
Local lConsolid		:= .T.
Local lSemFilial	:= .F. 
Local lContinua		:= .T.
Local aHorario 		:= {}
Local aErros		:= {} 
Local nPosH			:= 0  
Local nZ 			:= 0
Local aFilTAF := {}
Local aAreaSRA:= ""
Local cMesAnoP := ""
Local nOpcAP := 1               
Local aArrayP := {}
Local cChave := ""
Local cChaveSPA := ""
Local cChaveSR6 := ""
Local cChaveSPJ := ""
Local lRegra := .F.
Local lTurno := .F.
Local cDia 		:= ""
Local nX			:= 0

Default cPar1 := "" 
Default nPar2 := 1               
Default aPar6 := {}
Default aPar7 := {}

cMesAnoP   := cPar1
nOpcAP	  := nPar2               
aArrayFilP := aPar6
  
cFilEnv		:= aArrayFilP[2]
lConsolid	:= aArrayFilP[1]

aFilTAF := fGM23Fil(aPAr7,nP)

aRet:= TafExisEsc( 'S1050' )
if aRet[2] <> '2.2'
	Aviso(OemToAnsi(STR0036), OemToAnsi(STR0144), {OemToAnsi(STR0059)}) //"Atencao"##"A versão do TAF está desatualizada, não será possivel efetuar o envio dos eventos."##"Ok"
	Return()
EndIf

If !Empty(cFilEnv)
	//Busca informacoes de horarios
	If !ExeInAs400()											
		BeginSql alias cAliasSRA
				SELECT 
					RA_FILIAL, RA_MAT,RA_TNOTRAB, RA_REGRA, RA_SEQTURN,
					RA_CATEFD, RA_TIPOADM, RA_SITFOLH
				FROM 
					%table:SRA% SRA 			
				WHERE 
					SRA.%notDel% AND
					SRA.RA_FILIAL IN (%exp:aFilTAF[1]%) AND  
					SRA.RA_SITFOLH IN ( %exp:" ","A","F"% ) AND
 					SRA.RA_TPJORNA IN ( %exp:"1"% ) 
				ORDER BY 
	   				SRA.RA_FILIAL, SRA.RA_MAT
			EndSql
	EndIf
		
 	(cAliasSRA)->(dbGoTop())
	nK := 0
	   		  			
	While (cAliasSRA)->(!EOF())
		aAreaSRA	:= GetArea()
		lSemFilial := .F.								

		if empty(SR6->R6_FILIAL)
			lSemFilial := .T. 
		Endif
		
		//Procura Regra
		lRegra := .F. 
		dbSelectArea("SPA")
		SPA->(dbGoTop()) //Posiciona no inicio da tabela de regras
		if empty(spa->pa_filial) 
			cChaveSPA := xFilial("SPA")+(cAliasSRA)->RA_REGRA
		else
			cChaveSPA := spa->pa_filial+(cAliasSRA)->RA_REGRA
		Endif
		if dbseek(cChaveSPA) // so gera se a regra for encontrada
			lRegra := .T.
		Endif
		  
		//Procura Turno
		lTurno := .F.
		dbSelectArea("SR6")
		SR6->(dbGoTop()) //Posiciona no inicio da tabela de regras
		IF empty(SR6->R6_FILIAL)
			cChaveSR6 := xFilial("SR6")+ (cAliasSRA)->RA_TNOTRAB
		Else
			cChaveSR6 := SR6->R6_FILIAL+ (cAliasSRA)->RA_TNOTRAB
		Endif
		if dbseek(cChaveSR6) // so gera se o turno for encontrado
			lTurno := .T.
		Endif
		
		lErro := .F.
		if lTurno .and. lRegra 
			lErro := .F.
			dbSelectArea("SPJ")
			SPJ->(dbGoTop()) //Posiciona no inicio do arquivo temporario
			IF empty(spj->pj_filial)
				cChaveSPJ := xFilial("SPJ")+ (cAliasSRA)->RA_TNOTRAB + (cAliasSRA)->RA_SEQTURN + "1"
			else
				cChaveSPJ := spj->pj_filial + (cAliasSRA)->RA_TNOTRAB + (cAliasSRA)->RA_SEQTURN + "1"
			Endif			
			if dbseek(cChaveSPJ) // so gera se o turno for encontrado
				While SPJ->(!EOF()) .AND.;
			 	(( empty(SPJ->PJ_FILIAL) .AND. (cAliasSRA)->RA_TNOTRAB + (cAliasSRA)->RA_SEQTURN == SPJ->PJ_TURNO + SPJ->PJ_SEMANA ) .OR. ;
			  	 (!empty(SPJ->PJ_FILIAL) .AND. (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_TNOTRAB + (cAliasSRA)->RA_SEQTURN == SPJ->PJ_FILIAL + SPJ->PJ_TURNO + SPJ->PJ_SEMANA ) .OR. ;
			  	 (!empty(SPJ->PJ_FILIAL) .AND. ( AllTrim(SPJ->PJ_FILIAL) $ (cAliasSRA)->RA_FILIAL ) .AND. (cAliasSRA)->RA_TNOTRAB + (cAliasSRA)->RA_SEQTURN ==  SPJ->PJ_TURNO + SPJ->PJ_SEMANA ))

					if (SPJ->PJ_SAIDA4 + SPJ->PJ_SAIDA3 + SPJ->PJ_SAIDA2 + SPJ->PJ_SAIDA1 == 0)  .or. (SPJ->PJ_TPDIA <> "S")
						lErro := .T.
					Endif
					
					//Horario de saida 
					nHrSaida := ""
					If SPJ->PJ_SAIDA4 <> 0 
						nHrSaida := SPJ->PJ_SAIDA4
					ElseIf SPJ->PJ_SAIDA3 <> 0
						nHrSaida := SPJ->PJ_SAIDA3				
					ElseIf SPJ->PJ_SAIDA2 <> 0
						nHrSaida := SPJ->PJ_SAIDA2 
					Else
						nHrSaida := SPJ->PJ_SAIDA1				
					EndIf
							
					//Tempo de durcao
					nDuracao := Int(SPJ->PJ_HRSTRAB) * 60 + ((SPJ->PJ_HRSTRAB - Int(SPJ->PJ_HRSTRAB)) * 100)        
					nDuracao += Int(SPJ->PJ_HRSTRA2) * 60 + ((SPJ->PJ_HRSTRA2 - Int(SPJ->PJ_HRSTRA2)) * 100)
					nDuracao += Int(SPJ->PJ_HRSTRA3) * 60 + ((SPJ->PJ_HRSTRA3 - Int(SPJ->PJ_HRSTRA3)) * 100) 
					nDuracao += Int(SPJ->PJ_HRSTRA4) * 60 + ((SPJ->PJ_HRSTRA4 - Int(SPJ->PJ_HRSTRA4)) * 100)
							
					//Tempo de Intervalo
					nDurInt := Int(SPJ->PJ_HRSINT1) * 60 + ((SPJ->PJ_HRSINT1 - Int(SPJ->PJ_HRSINT1)) * 100)
					nDurInt += Int(SPJ->PJ_HRSINT2) * 60 + ((SPJ->PJ_HRSINT2 - Int(SPJ->PJ_HRSINT2)) * 100)
					nDurInt += Int(SPJ->PJ_HRSINT3) * 60 + ((SPJ->PJ_HRSINT3 - Int(SPJ->PJ_HRSINT3)) * 100)
																
					//Delta de Entrada
					nDeltaE := Int(SR6->R6_HORMENO) * 60 + ((SR6->R6_HORMENO - Int(SR6->R6_HORMENO)) * 100)
	 				
					//Delta de Saida
					nDeltaS := Int(SR6->R6_HORMAIS) * 60 + ((SR6->R6_HORMAIS - Int(SR6->R6_HORMAIS)) * 100)																			
					
					//Tipo de Intervalo
					if SPA->PA_INMOVEL == "N" 
						cTpInterv := "1"
					Else
						cTpInterv := "2"
					Endif
																																			
																																								//Controle para gravar o domingo
					cDia := SPJ->PJ_DIA
					if cDia == "1" 
						cDia := "8"
					Endif
																																			
																																			
					//Monta chave de busca
					if Empty(SPJ->PJ_FILIAL)
						cSeek := SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + cDia
					Else
						cSeek := SPJ->PJ_FILIAL + SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + cDia
					Endif
												
					nPosH 	:= aScan( aHorario , { |x| x[19] == cSeek  } )
					if nPosH == 0 .AND. !lErro 
						if Empty(SPJ->PJ_FILIAL)
							cChave := SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + cDia
						Else
							cChave := SPJ->PJ_FILIAL + SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + cDia
						Endif

						aAdd	( aHorario ,{cFilEnv,;                       
											cChave,;
											SPJ->PJ_ENTRA1,;
											nHrSaida,;
											nDuracao,;  
											SPA->PA_HRMOVEL,;
											cTpInterv,;
											IIF(SPJ->PJ_INTSREP == "1I".and. cTpInterv == "1" .and. SPJ->PJ_SAIDA1<>0 .and. SPJ->PJ_ENTRA2<>0, SPJ->PJ_SAIDA1, 0),;
											IIF(SPJ->PJ_INTSREP == "1I".and. cTpInterv == "1" .and. SPJ->PJ_SAIDA1<>0 .and. SPJ->PJ_ENTRA2<>0, SPJ->PJ_ENTRA2, 0),;
											IIF(SPJ->PJ_INTSREP == "1I", Int(SPJ->PJ_HRSINT1) * 60 + ((SPJ->PJ_HRSINT1 - Int(SPJ->PJ_HRSINT1)) * 100),0),;
											IIF(SPJ->PJ_INTSREP == "2I" .and. cTpInterv == "1" .and. SPJ->PJ_SAIDA2<>0 .and. SPJ->PJ_ENTRA3<>0, SPJ->PJ_SAIDA2, 0),;
											IIF(SPJ->PJ_INTSREP == "2I" .and. cTpInterv == "1" .and. SPJ->PJ_SAIDA2<>0 .and. SPJ->PJ_ENTRA3<>0, SPJ->PJ_ENTRA3, 0),;
											IIF(SPJ->PJ_INTSREP == "2I", Int(SPJ->PJ_HRSINT2) * 60 + ((SPJ->PJ_HRSINT2 - Int(SPJ->PJ_HRSINT2)) * 100),0),;
											IIF(SPJ->PJ_INTSREP == "3I" .and. cTpInterv == "1" .and. SPJ->PJ_SAIDA3<>0 .and. SPJ->PJ_ENTRA4<>0, SPJ->PJ_SAIDA3, 0),;
											IIF(SPJ->PJ_INTSREP == "3I" .and. cTpInterv == "1" .and. SPJ->PJ_SAIDA3<>0 .and. SPJ->PJ_ENTRA4<>0, SPJ->PJ_ENTRA4, 0),;
											IIF(SPJ->PJ_INTSREP == "3I", Int(SPJ->PJ_HRSINT3) * 60 + ((SPJ->PJ_HRSINT3 - Int(SPJ->PJ_HRSINT3)) * 100),0),;
											nDeltaE,;
											nDeltaS,;
											cChave,;						
											SR6->R6_FILIAL + SPA->PA_CODIGO})
					Endif
					SPJ->(dbSkip())
				Enddo 
			Endif
		Endif
		restarea(aAreaSra)
		(cAliasSRA)->(dbSkip())		
	End
Endif	
		
//Inicializa regua de processamento
For nZ := 1 to len(aHorario)
	If nOpcAp == 1 // Carga
		//Verifica filiais					 						
		If aScan(aArrayFilP[3], {|X| aHorario[nZ,1] == cFilEnv}) > 0 				
			lContinua := .T.
		Else
			lContinua := .F.		
		EndIf
		
		aErros := {}
		If lContinua			
	 		cXml := '<eSocial>'
 			cXml += '	<evtTabHorTur>' 					 										
			cXml += '		<infoHorContratual>'
			cXml += '			<inclusao>' 
			cXml += '				<ideHorContratual>'
			cXml += '					<codHorContrat>'+ aHorario[nZ,2]			+ '</codHorContrat>'
			cXml += '					<iniValid>' 	+ substr(cMesAnoP,3,4)+substr(cMesAnoP,1,2)+ '</iniValid>'
			cXml += '					<fimValid>'	    + ''        				+ '</fimValid>' 
	     	cXml += '				</ideHorContratual>'
	     	cXml += '				<dadosHorContratual>'
	     	cXml += '					<hrEntr>'     	 + StrTran(StrZero(aHorario[nZ,3], 5, 2), ".", "") + '</hrEntr>'
	     	cXml += '					<hrSaida>'    	 + StrTran(StrZero(aHorario[nZ,4], 5, 2), ".", "") + '</hrSaida>'
	     	cXml += '					<durJornada>' 	 + Transform(aHorario[nZ,5], PesqPict("C90", "C90_DURJOR")) + '</durJornada>'
	     	cXml += '					<perHorFlexivel>'+ aHorario[nZ,6] 			+ '</perHorFlexivel>'

			if aHorario[nZ,7] == "2" .and. aHorario[nZ,8] == 0  // vai gravar o total de minutos 
				cXml += '				<horarioIntervalo>'
				cXml += '					<tpInterv>'		+ aHorario[nZ,7] 											+ '</tpInterv>'
				cXml += '					<durInterv>'	+ alltrim(STR(aHorario[nZ,10]+aHorario[nZ,13]+aHorario[nZ,16]))									+ '</durInterv>'
				cXml += '					<iniInterv>'	+ '' 	+ '</iniInterv>'
				cXml += '					<termInterv>'	+ ''	+ '</termInterv>'		 		
				
				cXml += '				</horarioIntervalo>'	
			Else
				If aHorario[nZ,10] > 0	
					cXml += '				<horarioIntervalo>'
					cXml += '					<tpInterv>'		+ aHorario[nZ,7]										+ '</tpInterv>'
					cXml += '					<durInterv>'	+ alltrim(STR(aHorario[nZ,10]))									+ '</durInterv>'
					cXml += '					<iniInterv>'	+ StrTran(StrZero(aHorario[nZ,8], 5, 2), ".", "") 	+ '</iniInterv>'
					cXml += '					<termInterv>'	+ StrTran(StrZero(aHorario[nZ,9], 5, 2), ".", "")	+ '</termInterv>'		 		
					cXml += '				</horarioIntervalo>'			
				Endif
	
				If aHorario[nZ,13] > 0
					cXml += '				<horarioIntervalo>'
					cXml += '					<tpInterv>'		+ aHorario[nZ,7]											+ '</tpInterv>'
					cXml += '					<durInterv>'	+ alltrim(STR(aHorario[nZ,13]))									+ '</durInterv>'
					cXml += '					<iniInterv>'	+ StrTran(StrZero(aHorario[nZ,11], 5, 2), ".", "") 	+ '</iniInterv>'
					cXml += '					<termInterv>'	+ StrTran(StrZero(aHorario[nZ,12], 5, 2), ".", "")	+ '</termInterv>'		 		
					cXml += '				</horarioIntervalo>'	
				Endif		 			
					
				If aHorario[nZ,16] > 0
					cXml += '				<horarioIntervalo>'
					cXml += '					<tpInterv>'		+ aHorario[nZ,7]										+ '</tpInterv>'
					cXml += '					<durInterv>'	+ alltrim(STR(aHorario[nZ,16]))									+ '</durInterv>'
					cXml += '					<iniInterv>'	+ StrTran(StrZero(aHorario[nZ,14], 5, 2), ".", "") 	+ '</iniInterv>'
					cXml += '					<termInterv>'	+ StrTran(StrZero(aHorario[nZ,15], 5, 2), ".", "")	+ '</termInterv>'	
					cXml += '				</horarioIntervalo>'
				Endif
			Endif

			cXml += '				</dadosHorContratual>'
			cXml += '			</inclusao>'													 								 			
			cXml += '		</infoHorContratual>'
 			cXml += '	</evtTabHorTur>'						
 			cXml += '</eSocial>'	
 			
			//Enviar como parametro a filial do Protheus na posição 1 e o XML na posição 2	
			//GrvTxtArq(cXml)			 							 	
			aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1050")	
				
		 	If Len( aErros ) <= 0
		 		aAdd(aDados, OemToAnsi(STR0065) + ": " + aHorario[nZ,2] +" - "+ OemToAnsi(STR0030)) //##"Horário/Turno"##"Enviada ao TAF com sucesso."		
   			Else	
		   		aConcat := {}
				
				//Le o erro e quebra num array de acordo com a quantidade de enter
	   			aConcat := StrTokArr(aErros[1], chr(13)+chr(10))
	   					
	   		//Adiciona cabeçalho do erro (Cargo/Turno: XYS - Não enviado ao TAF)
	   			aAdd(aDados, OemToAnsi(STR0065) + ": " + aHorario[nZ,2] + " - Não enviada ao TAF")
	   						
	   			If( Len(aConcat) == 1 )
	   				aAdd(aDados, "Erro: " + aConcat[1])
	   			EndIf
	   						
		   	//Atribui o erro no aDados para impressão em tela
			   	For nX := 2 To len(aConcat) step 2 
				   	aAdd(aDados, "Erro: " + aConcat[nX])
				Next    							   					
  			EndIf
  			aAdd(aDados, "") //Pula Linha
		EndIf
	Else //Listagem
		//Verificacao da condicao do registro para DBF
		If Empty(cMenIni)
			cMenIni := OemToAnsi(STR0145) //##"Inconsistências de Rúbricas:"						
			aAdd(aLogProc, cMenIni)
			aAdd(aLogProc, "")
			aAdd(aLogProc, "")
		EndIf
		//Aadd(aLogProc, OemToAnsi(STR0065) + ": " + aHorario[nZ,2] )
		fG17VSR6(aHorario[nZ], aLogProc) // se voltar false significa inconsistencia
		
		Aadd(aLogProc, "" )

	Endif			
	//Incrementa regua
	IncProc(OemToAnsi(STR0069) + " " + aHorario[nZ,2]) //##"Gerando o registro de: "
Next nZ								


Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp23Comp	³ Autor ³ Alessandro Santos     ³ Data ³05/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Verificacao do compartilhamento das tabelas SPA e SR6 para  ³±± 
±±³          ³cargas de horarios.                                         ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp23Comp()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ cFilSPA: Filial da SPA - cFilSR6: Filial da SR6            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fGp23Comp(cFilSPA, cFilSR6)

Local lRet 			:= .T.
Local nTamLayEmp 	:= Len(FWCompany()) //Tamanho empresa
Local nTamLayUO	  	:= Len(FWUnitBusiness()) //Tamanho Unidade Organizacional
Local aArea 		:= GetArea()

//Tratamentos para compartilhamentos SPA e SR6
If FWModeAccess("SPA", 1) == "C" .AND. FWModeAccess("SPA", 2) == "C" .AND. FWModeAccess("SPA", 3) == "C" //SPA compartilhada nao trata
	lRet := .T.
ElseIf FWModeAccess("SR6", 1) == "C" .AND. FWModeAccess("SR6", 2) == "C" .AND. FWModeAccess("SR6", 3) == "C" //SR6 compartilhada nao trata
	lRet := .T.
Else 
	Do Case
		Case FWModeAccess("SPA", 1) == "E" .AND. FWModeAccess("SPA", 2) == "C" .AND. FWModeAccess("SPA", 3) == "C" //SPA com Empresa exclusiva
			If FWModeAccess("SR6", 1) == "E" //Tratamento empresa
				If Substr(cFilSPA, 1, nTamLayEmp) <> Substr(cFilSR6, 1, nTamLayEmp)
					lRet := .F.
				EndIf									
			EndIf
		Case FWModeAccess("SPA", 1) == "E" .AND. FWModeAccess("SPA", 2) == "E" .AND. FWModeAccess("SPA", 3) == "C" //SPA com UO exclusiva
			If FWModeAccess("SR6", 1) == "E" .And. FWModeAccess("SR6", 2) == "C" //Tratamento Empresa
				If Substr(cFilSPA, 1, nTamLayEmp) <> Substr(cFilSR6, 1, nTamLayEmp)
					lRet := .F.
				EndIf
			ElseIf FWModeAccess("SR6", 1) == "E" .And. FWModeAccess("SR6", 2) == "E" //Tratamento Empresa e UO
				If Substr(cFilSPA, 1, nTamLayEmp + nTamLayUO) <> Substr(cFilSR6, 1, nTamLayEmp + nTamLayUO)
					lRet := .F.
				EndIf
			EndIf						
		Case FWModeAccess("SPA", 1) == "E" .AND. FWModeAccess("SPA", 2) == "E" .AND. FWModeAccess("SPA", 3) == "E" //SPA totalmente exclusiva
			If FWModeAccess("SR6", 1) == "E" .And. FWModeAccess("SR6", 2) == "C" .And. FWModeAccess("SR6", 3) == "C" //Tratamento Empresa
				If Substr(cFilSPA, 1, nTamLayEmp) <> Substr(cFilSR6, 1, nTamLayEmp)
					lRet := .F.
				EndIf
			ElseIf FWModeAccess("SR6", 1) == "E" .And. FWModeAccess("SR6", 2) == "E" .And. FWModeAccess("SR6", 3) == "C" //Tratamento Empresa e UO
				If Substr(cFilSPA, 1, nTamLayEmp + nTamLayUO) <> Substr(cFilSR6, 1, nTamLayEmp + nTamLayUO)
					lRet := .F.
				EndIf
			ElseIf FWModeAccess("SR6", 1) == "E" .And. FWModeAccess("SR6", 2) == "E" .And. FWModeAccess("SR6", 3) == "E" //Tratamento Empresa, UO e Filial
				If cFilSPA <> cFilSR6
					lRet := .F.
				EndIf
			EndIf
	EndCase
EndIf

RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fCarrFun    ºAutor  ³Marcia Moura        º Data ³  06/11/15 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega Cargos  (estamos levando tab funcao)               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023-                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ cFuncao - Codigo da Funcao que sera enviado ao TAF         º±±
±±º          ³ cDescricao - Descricao do Codigo que seja enviado ao TAF   º±±
±±º          ³ cCodCBO - Codigo CBO da Função                             º±±
±±º          ³ nOper - Operacao que esta sendo realizada                  º±±
±±º          ³ cAnoMes - Data de insercao do evento                       º±±
±±º          ³ aErros - Array de referencia para capturar os erros geradosº±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fCarrFun(cFuncao,cDescricao,cCodCBO,nOper,cAnoMes,aErros)
Local cXml	:= ""
Local cDesc := ""
Local lGravou := .T.
Local aIncons		:= {} 
Local aErros		:= {}

default cFuncao		:= ""
default cDescricao	:= ""
default cCodCBO		:= ""
default nOper		:= 3// inclusao
default cAnoMes		:= ""

cDesc := FSubst(cDescricao)

//----------------
//| Inicio do XML
//----------------
cXml := '<eSocial>'
cXml += '	<evtTabCargo>' 					 										
cXml += '		<infoCargo>'

//Verifica o tipo de operacao
If nOper == 3 
	cXml += '			<inclusao>'
Elseif  nOper == 4
	cXml += '			<alteracao>'
Elseif  nOper == 5
	cXml += '			<exclusao>'
Endif

cXml += '				<ideCargo>'
cXml += '					<codCargo>'		+ cFuncao	+ '</codCargo>'

//Se for inclusao, informa a data inicial
If nOper == 3 
	cXml += '					<iniValid>' 	+ cAnoMes	+ '</iniValid>'
Else
	cXml += '					<iniValid></iniValid>'
Endif

cXml += '					<fimValid></fimValid>' 
cXml += '				</ideCargo>'

If nOper <> 5
	cXml += '				<dadosCargo>'
	cXml += '					<nmCargo>' + AllTrim( cDesc ) + '</nmCargo>' 
	cXml += '					<codCBO>' + cCodCBO + '</codCBO>'
	cXml += '				</dadosCargo>'
EndIf

If nOper == 3 
	cXml += '			</inclusao>'
Elseif nOper == 4 
	cXml += '			</alteracao>'
Elseif nOper == 5 
	cXml += '			</exclusao>'
EndIf
 
cXml += '		</infoCargo>'
cXml += '	</evtTabCargo>'					 	
cXml += '</eSocial>'	
//---------------
//| Final do XML
//---------------		 			

//Recupera a filial Pai
cFilSM0 := fTafGetFil(cEmpAnt+cFilant, aIncons)

//-----------------------------------------------
//| Realiza a integração do evento S-1030 no TAF
//-----------------------------------------------
aErros := TafPrepInt( cEmpAnt, cFilSM0 , cXml,, "1", "S1030")

If Len( aErros ) > 0
	Aviso(OemtoAnsi(STR0001), aErros[1],{"Ok"},3) //"Integração - TAF"
	lGravou := .F.
Endif

Return lGravou 


/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargFunc ³ Autor ³ Alessandro Santos     ³ Data ³03/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de funcoes para o TAF             ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargFunc()                                          	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fCargFunc(cPar1,   nPar2, aLogProc, aDados, aPar6)


Local cFuncao		:= ""
Local cMsgLog		:= ""
Local cMenIni   	:= ""
Local cXml			:= ""
Local cLayout		:= ""
Local cFilEnv		:= ""
Local aArea		 	:= GetArea()
Local aAreaSRJ  	:= SRJ->(GetArea())
Local cAliasSRJ		:= GetNextAlias()     
Local lContinua		:= .T.
Local lSemFilial	:= .F.                                 
Local cMesAnoP := ""
Local nOpcAP := 1               
Local aArrayP := {}
Local aErros	:= {}

Default cPar1 := ""
Default nPar2 := 1               
Default aPar6 := {}

cMesAnoP   := cPar1
nOpcAP	 	 := nPar2               
aArrayFilP := aPar6
  
cFilEnv		:= aArrayFilP[2]

//Tratamento de compartilhamento da tabela SRJ
If FWModeAccess("SRJ", 1) == "C" .AND. FWModeAccess("SRJ", 2) == "C" .AND. FWModeAccess("SRJ", 3) == "C" //SRJ compartilhada							 
	lSemFilial := .T.								
EndIf	

If !Empty(cFilEnv)

	aRet:= TafExisEsc( 'S1030' )
    if aRet[2] <> '2.2'
		Aviso(OemToAnsi(STR0036), OemToAnsi(STR0144), {OemToAnsi(STR0059)}) //"Atencao"##"A versão do TAF está desatualizada, não será possivel efetuar o envio dos eventos."##"Ok"
		Return()
    EndIf

    
	//Busca informacoes SRJ - Funcoes
	#IFDEF TOP
		If !ExeInAs400()									
			//Query para buscar informacoes de processos e varas		
			BeginSql alias cAliasSRJ
				SELECT 
					RJ_FILIAL, RJ_FUNCAO, RJ_DESC, RJ_CODCBO
				FROM 
					%table:SRJ% SRJ			
				WHERE 
					SRJ.%notDel% 			
	   			ORDER BY 
	   				SRJ.RJ_FILIAL, SRJ.RJ_FUNCAO
			EndSql
	
			dbSelectArea(cAliasSRJ)
		EndIf
	#ELSE
		cAliasSRJ := "SRJ"
		dbSelectArea(cAliasSRJ)		
	#ENDIF
	
	//Posiciona no inicio do arquivo
	(cAliasSRJ)->(dbGoTop())
	
	//Inicializa regua de processamento
	ProcRegua((cAliasSRJ)->(RecCount()))
		          		  				
	While (cAliasSRJ)->(!EOF())	
		//Verifica filiais					 			
		If lSemFilial //Compartilhada
			lContinua := .T.
		ElseIf aScan(aArrayFilP[3], {|X| FwxFilial("SRJ", X) == (cAliasSRJ)->RJ_FILIAL}) > 0 //Exclusiva				
			lContinua := .T.
		Else
			lContinua := .F.		
		EndIf
			 					
		If lContinua
			If nOpcAP == 1 //Carga		
				//CBO não informado			
				If Empty((cAliasSRJ)->RJ_CODCBO)								
					aAdd(aDados, OemToAnsi(STR0040) + " " + (cAliasSRJ)->RJ_FUNCAO + ": " + OemToAnsi(STR0038) + " " + OemToAnsi(STR0029)) //"Função" ##"Não enviado ao TAF" ##"CBO não informado." 
					lContinua := .F.
				EndIf	
				If lContinua								
					Begin Transaction
						//Tratamento para Cargo
						cFuncao := IIf(lSemFilial,ALLTRIM((cAliasSRJ)->RJ_FUNCAO), ALLTRIM((cAliasSRJ)->RJ_FILIAL+(cAliasSRJ)->RJ_FUNCAO))

						lRet:= fCarrFun( cFuncao ,(cAliasSRJ)->RJ_DESC, (cAliasSRJ)->RJ_CODCBO,3,substr(cMesAnoP,3,4)+substr(cMesAnoP,1,2), @aErros )	 	 			
							
					 	If Len( aErros ) <= 0
	 						aAdd(aDados, OemToAnsi(STR0040)+" "+cFuncao+" "+OemToAnsi(STR0030)) //##"Enviada ao TAF com sucesso."
	   				Else
	   					aAdd(aDados, OemToAnsi(STR0040) + " " + cFuncao + " " + aErros[1]) //##"Função" ##"Falha no Envio ao TAF."
	   				EndIf
				   		
				   		//Incrementa regua
						IncProc(OemToAnsi(STR0069) + " " + cFuncao)					
						
					End Transaction
				Endif		
			Else //Impressao
				If Empty(cMenIni)        
					cMenIni := OemToAnsi(STR0146) + Chr(13) + Chr(10) //##"Inconsistências de Funções - Os campos abaixo estão vazios e são de preenchimento obrigatórios:" 										
					aAdd(aLogProc, cMenIni)
					aAdd(aLogProc, "")
					aAdd(aLogProc, "")
				EndIf

				If Empty((cAliasSRJ)->RJ_CODCBO)								
					aAdd(aLogProc, OemToAnsi(STR0111) + OemToAnsi((cAliasSRJ)->RJ_FILIAL)+OemToAnsi((cAliasSRJ)->RJ_FUNCAO) + " -> " + OemToAnsi((cAliasSRJ)->RJ_DESC)) //##"Processo "

					If SX3->(MsSeek("RJ_CODCBO"))
						aAdd(aLogProc, AllTrim(SX3->X3_CAMPO) + " - " + AllTrim(SX3->X3_DESCRIC)+" - Mot.: " + OemToAnsi(STR0038))
					EndIf 
  
					aAdd(aLogProc, "")
				EndIf	
				
				//Incrementa regua
				IncProc(OemToAnsi(STR0069) + " " + (cAliasSRJ)->RJ_FUNCAO + " " + (cAliasSRJ)->RJ_DESC) //##"Gerando o registro de: "
	 		EndIf
				
		EndIf
		
		(cAliasSRJ)->(dbSkip())
	EndDo
Else
	//Grava log
	//cMsgLog := OemToAnsi(STR0040) + " - " + OemToAnsi(STR0032) + OemToAnsi(aIncons[1]) //##"Função" ##"Falha no envio ao TAF: "
	//fGp23GrLog(cFilEnv, "S1040", cMsgLog, "2") 		 
EndIf

//Fecha alias em uso
#IFDEF TOP
	If (Select(cAliasSRJ) > 0)
		(cAliasSRJ)->(dbCloseArea())
	EndIf
#ENDIF

RestArea(aAreaSRJ)
RestArea(aArea)
	
Return()


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FSubst        ³ Autor ³ Cristina Ogura   ³ Data ³ 17/09/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que substitui os caracteres especiais por espacos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FSubst()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM610                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FSubst(cTexto)

Local aAcentos:={}
Local aAcSubst:={}
Local cImpCar := Space(01)
Local cImpLin :=""
Local cAux 	  :=""
Local cAux1	  :=""   
Local nTamTxt := Len(cTexto)	
Local j
Local nPos
  
// Para alteracao/inclusao de caracteres, utilizar a fonte TERMINAL no IDE com o tamanho
// maximo possivel para visualizacao dos mesmos.
// Utilizar como referencia a tabela ASCII anexa a evidencia de teste (FNC 807/2009).

aAcentos :=	{;
			Chr(199),Chr(231),Chr(196),Chr(197),Chr(224),Chr(229),Chr(225),Chr(228),Chr(170),;
			Chr(201),Chr(234),Chr(233),Chr(237),Chr(244),Chr(246),Chr(242),Chr(243),Chr(186),;
			Chr(250),Chr(097),Chr(098),Chr(099),Chr(100),Chr(101),Chr(102),Chr(103),Chr(104),;
			Chr(105),Chr(106),Chr(107),Chr(108),Chr(109),Chr(110),Chr(111),Chr(112),Chr(113),;
			Chr(114),Chr(115),Chr(116),Chr(117),Chr(118),Chr(120),Chr(122),Chr(119),Chr(121),;
			Chr(065),Chr(066),Chr(067),Chr(068),Chr(069),Chr(070),Chr(071),Chr(072),Chr(073),;
			Chr(074),Chr(075),Chr(076),Chr(077),Chr(078),Chr(079),Chr(080),Chr(081),Chr(082),;
			Chr(083),Chr(084),Chr(085),Chr(086),Chr(088),Chr(090),Chr(087),Chr(089),Chr(048),;
			Chr(049),Chr(050),Chr(051),Chr(052),Chr(053),Chr(054),Chr(055),Chr(056),Chr(057),;
			Chr(038),Chr(195),Chr(212),Chr(211),Chr(205),Chr(193),Chr(192),Chr(218),Chr(220),;
			Chr(213),Chr(245),Chr(227),Chr(252);
			}
			
aAcSubst :=	{;
			"C","c","A","A","a","a","a","a","a",;
			"E","e","e","i","o","o","o","o","o",;
			"u","a","b","c","d","e","f","g","h",;
			"i","j","k","l","m","n","o","p","q",;
			"r","s","t","u","v","x","z","w","y",;
			"A","B","C","D","E","F","G","H","I",;
			"J","K","L","M","N","O","P","Q","R",;
			"S","T","U","V","X","Z","W","Y","0",;
			"1","2","3","4","5","6","7","8","9",;
			"E","A","O","O","I","A","A","U","U",;
			"O","o","a","u";
			}

For j:=1 TO Len(AllTrim(cTexto))
	cImpCar	:=SubStr(cTexto,j,1)
	//-- Nao pode sair com 2 espacos em branco.
	cAux	:=Space(01)  
    nPos 	:= 0
	nPos 	:= Ascan(aAcentos,cImpCar)
	If nPos > 0
		cAux := aAcSubst[nPos]
	Elseif (cAux1 == Space(1) .And. cAux == space(1)) .Or. Len(cAux1) == 0
		cAux :=	""
	EndIf		
    cAux1 	:= 	cAux
	cImpCar	:=	cAux
	cImpLin	:=	cImpLin+cImpCar
 
Next j

//--Volta o texto no tamanho original
cImpLin := Left(cImpLin+Space(nTamTxt),nTamTxt)

Return cImpLin

 

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGrvHorTAF³ Autor ³ Alessandro Santos     ³ Data ³03/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de Horarios para o TAF            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGrvHorTAF()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ nOpc - Numero da acao Aitva (inc- alt- vis - apagar)       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fGrvHorTAF(cPar1,  cPar2)

Local aArea	    	:= GetArea()
Local aAreaSR6  	:= SR6->(GetArea())
Local aAreaSPA  	:= SPA->(GetArea())
Local aAreaSPJ  	:= SPJ->(GetArea())
Local cAliasTMP 	:= GetNextAlias()
Local cAliasSRA 	:= cPar1
Local cLayout		:= ""
Local cTpInterv		:= ""
Local cSeek			:= ""
Local cMsgLog		:= ""
Local cMenIni   	:= ""
Local cXml			:= ""
Local cFilEnv		:= cPar2
Local nHrSaida		:= 0
Local nDurInt		:= 0
Local nDuracao		:= 0
Local nDeltaE		:= 0
Local nDeltaS		:= 0
Local lConsolid		:= .T.
Local lSemFilial	:= .F. 
Local lContinua		:= .T.
Local aHorario 		:= {}
Local aErros		:= {} 
Local nPosH			:= 0  
Local nZ 			:= 0
Local aFilTAF := {}
Local aAreaSRA:= ""
Local cMesAnoP := ""
Local nOpcAP := 1               
Local aArrayP := {}
Local cChave := ""
Local cChaveSPA := ""
Local cChaveSR6 := ""
Local cChaveSPJ := ""
Local lRegra := .F.
Local lTurno := .F.



Default cPar1 := ""



aRet:= TafExisEsc( 'S1050' )
if aRet[2] <> '2.2'
	Aviso(OemToAnsi(STR0036), OemToAnsi(STR0144), {OemToAnsi(STR0059)}) //"Atencao"##"A versão do TAF está desatualizada, não será possivel efetuar o envio dos eventos."##"Ok"
	Return()
EndIf


aAreaSRA	:= GetArea()
lSemFilial := .F.								

if empty(SR6->R6_FILIAL)
	lSemFilial := .T. 
Endif
		
	//Procura Regra
lRegra := .F. 
dbSelectArea("SPA")
SPA->(dbGoTop()) //Posiciona no inicio da tabela de regras
if empty(spa->pa_filial) 
	cChaveSPA := xFilial("SPA")+(cAliasSRA)->RA_REGRA
else
	cChaveSPA := spa->pa_filial+(cAliasSRA)->RA_REGRA
Endif
if dbseek(cChaveSPA) // so gera se a regra for encontrada
	lRegra := .T.
Endif
		  
//Procura Turno
lTurno := .F.
dbSelectArea("SR6")
SR6->(dbGoTop()) //Posiciona no inicio da tabela de regras
IF empty(SR6->R6_FILIAL)
	cChaveSR6 := xFilial("SR6")+ (cAliasSRA)->RA_TNOTRAB
Else
	cChaveSR6 := SR6->R6_FILIAL+ (cAliasSRA)->RA_TNOTRAB
Endif
if dbseek(cChaveSR6) // so gera se o turno for encontrado
	lTurno := .T.
Endif

lErro := .F.
if lTurno .and. lRegra 
	dbSelectArea("SPJ")
	SPJ->(dbGoTop()) //Posiciona no inicio do arquivo temporario
	IF empty(spj->pj_filial)
		cChaveSPJ := xFilial("SPJ")+ (cAliasSRA)->RA_TNOTRAB + (cAliasSRA)->RA_SEQTURN + "2"
	else
		cChaveSPJ := spj->pj_filial + (cAliasSRA)->RA_TNOTRAB + (cAliasSRA)->RA_SEQTURN + "2"
	Endif			
	if dbseek(cChaveSPJ) // so gera se o turno for encontrado
		While SPJ->(!EOF()) .AND.;
	 	(( empty(spj->pj_filial) .AND. (cAliasSRA)->RA_TNOTRAB + (cAliasSRA)->RA_SEQTURN == spj->PJ_TURNO + SPJ->PJ_SEMANA) .or.;
	  	( !empty(spj->pj_filial) .AND. (cAliasSRA)->RA_FILIAL +(cAliasSRA)->RA_TNOTRAB + (cAliasSRA)->RA_SEQTURN == spj->pj_filial + spj->PJ_TURNO + SPJ->PJ_SEMANA))
			if (SPJ->PJ_SAIDA4 + SPJ->PJ_SAIDA3 + SPJ->PJ_SAIDA2 + SPJ->PJ_SAIDA1 == 0)  .or. (SPJ->PJ_TPDIA <> "S")
				lErro := .T.
			Endif
					
	//Horario de saida 
			nHrSaida := ""
			If SPJ->PJ_SAIDA4 <> 0 
				nHrSaida := SPJ->PJ_SAIDA4
			ElseIf SPJ->PJ_SAIDA3 <> 0
				nHrSaida := SPJ->PJ_SAIDA3				
			ElseIf SPJ->PJ_SAIDA2 <> 0
				nHrSaida := SPJ->PJ_SAIDA2 
			Else
				nHrSaida := SPJ->PJ_SAIDA1				
			EndIf
					
			//Tempo de durcao
			nDuracao := Int(SPJ->PJ_HRSTRAB) * 60 + ((SPJ->PJ_HRSTRAB - Int(SPJ->PJ_HRSTRAB)) * 100)        
			nDuracao += Int(SPJ->PJ_HRSTRA2) * 60 + ((SPJ->PJ_HRSTRA2 - Int(SPJ->PJ_HRSTRA2)) * 100)
			nDuracao += Int(SPJ->PJ_HRSTRA3) * 60 + ((SPJ->PJ_HRSTRA3 - Int(SPJ->PJ_HRSTRA3)) * 100) 
			nDuracao += Int(SPJ->PJ_HRSTRA4) * 60 + ((SPJ->PJ_HRSTRA4 - Int(SPJ->PJ_HRSTRA4)) * 100)
					
			//Tempo de Intervalo
			nDurInt := Int(SPJ->PJ_HRSINT1) * 60 + ((SPJ->PJ_HRSINT1 - Int(SPJ->PJ_HRSINT1)) * 100)
			nDurInt += Int(SPJ->PJ_HRSINT2) * 60 + ((SPJ->PJ_HRSINT2 - Int(SPJ->PJ_HRSINT2)) * 100)
			nDurInt += Int(SPJ->PJ_HRSINT3) * 60 + ((SPJ->PJ_HRSINT3 - Int(SPJ->PJ_HRSINT3)) * 100)
														
			//Delta de Entrada
			nDeltaE := Int(SR6->R6_HORMENO) * 60 + ((SR6->R6_HORMENO - Int(SR6->R6_HORMENO)) * 100)
				
			//Delta de Saida
			nDeltaS := Int(SR6->R6_HORMAIS) * 60 + ((SR6->R6_HORMAIS - Int(SR6->R6_HORMAIS)) * 100)																			
					
			//Tipo de Intervalo
			if SPA->PA_INMOVEL == "N" 
				cTpInterv := "1"
			Else
				cTpInterv := "2"
			Endif
																																		
			//Monta chave de busca									
			if Empty(SPJ->PJ_FILIAL)
				cSeek := SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + SPJ->PJ_DIA
			Else
				cSeek := SPJ->PJ_FILIAL + SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + SPJ->PJ_DIA
			Endif
										
			nPosH 	:= aScan( aHorario , { |x| x[19] == cSeek  } )
			if nPosH == 0 .AND. !lErro 
				if Empty(SPJ->PJ_FILIAL)
					cChave := SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + SPJ->PJ_DIA
				Else
					cChave := SPJ->PJ_FILIAL + SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->PJ_SEMANA + SPJ->PJ_DIA
				Endif
				cStatus := TAFGetStat("S-1050",cChave)
				if cStatus == "-1" 
					aAdd	( aHorario ,{cFilEnv,;                       
										cChave,;
										SPJ->PJ_ENTRA1,;
										nHrSaida,;
										nDuracao,;  
										SPA->PA_HRMOVEL,;
										cTpInterv,;
										IIF(SPJ->PJ_INTSREP == "1I".and. cTpInterv == "1" .and. SPJ->PJ_SAIDA1<>0 .and. SPJ->PJ_ENTRA2<>0, SPJ->PJ_SAIDA1, 0),;
										IIF(SPJ->PJ_INTSREP == "1I".and. cTpInterv == "1" .and. SPJ->PJ_SAIDA1<>0 .and. SPJ->PJ_ENTRA2<>0, SPJ->PJ_ENTRA2, 0),;
										IIF(SPJ->PJ_INTSREP == "1I", Int(SPJ->PJ_HRSINT1) * 60 + ((SPJ->PJ_HRSINT1 - Int(SPJ->PJ_HRSINT1)) * 100),0),;
										IIF(SPJ->PJ_INTSREP == "2I" .and. cTpInterv == "1" .and. SPJ->PJ_SAIDA2<>0 .and. SPJ->PJ_ENTRA3<>0, SPJ->PJ_SAIDA2, 0),;
										IIF(SPJ->PJ_INTSREP == "2I" .and. cTpInterv == "1" .and. SPJ->PJ_SAIDA2<>0 .and. SPJ->PJ_ENTRA3<>0, SPJ->PJ_ENTRA3, 0),;
										IIF(SPJ->PJ_INTSREP == "2I", Int(SPJ->PJ_HRSINT2) * 60 + ((SPJ->PJ_HRSINT2 - Int(SPJ->PJ_HRSINT2)) * 100),0),;
										IIF(SPJ->PJ_INTSREP == "3I" .and. cTpInterv == "1" .and. SPJ->PJ_SAIDA3<>0 .and. SPJ->PJ_ENTRA4<>0, SPJ->PJ_SAIDA3, 0),;
										IIF(SPJ->PJ_INTSREP == "3I" .and. cTpInterv == "1" .and. SPJ->PJ_SAIDA3<>0 .and. SPJ->PJ_ENTRA4<>0, SPJ->PJ_ENTRA4, 0),;
										IIF(SPJ->PJ_INTSREP == "3I", Int(SPJ->PJ_HRSINT3) * 60 + ((SPJ->PJ_HRSINT3 - Int(SPJ->PJ_HRSINT3)) * 100),0),;
										nDeltaE,;
										nDeltaS,;
										cChave,;						
										SR6->R6_FILIAL + SPA->PA_CODIGO})
				Endif
			Endif
			SPJ->(dbSkip())
				
		Enddo 
	Endif
Endif
		
//Inicializa regua de processamento
For nZ := 1 to len(aHorario)
		//Verifica filiais					 						
		
		aErros := {}
	 		cXml := '<eSocial>'
 			cXml += '	<evtTabHorTur>' 					 										
			cXml += '		<infoHorContratual>'
			cXml += '			<inclusao>' 
			cXml += '				<ideHorContratual>'
			cXml += '					<codHorContrat>'+ aHorario[nZ,2]			+ '</codHorContrat>'
			cXml += '					<iniValid>' 	+ substr(cMesAnoP,3,4)+substr(cMesAnoP,1,2)+ '</iniValid>'
			cXml += '					<fimValid>'	    + ''        				+ '</fimValid>' 
	     	cXml += '				</ideHorContratual>'
	     	cXml += '				<dadosHorContratual>'
	     	cXml += '					<hrEntr>'     	 + StrTran(StrZero(aHorario[nZ,3], 5, 2), ".", "") + '</hrEntr>'
	     	cXml += '					<hrSaida>'    	 + StrTran(StrZero(aHorario[nZ,4], 5, 2), ".", "") + '</hrSaida>'
	     	cXml += '					<durJornada>' 	 + Transform(aHorario[nZ,5], PesqPict("C90", "C90_DURJOR")) + '</durJornada>'
	     	cXml += '					<perHorFlexivel>'+ aHorario[nZ,6] 			+ '</perHorFlexivel>'

			if aHorario[nZ,7] == "2" .and. aHorario[nZ,8] == 0  // vai gravar o total de minutos 
				cXml += '				<horarioIntervalo>'
				cXml += '					<tpInterv>'		+ aHorario[nZ,7] 											+ '</tpInterv>'
				cXml += '					<durInterv>'	+ alltrim(STR(aHorario[nZ,10]+aHorario[nZ,13]+aHorario[nZ,16]))									+ '</durInterv>'
				cXml += '					<iniInterv>'	+ '' 	+ '</iniInterv>'
				cXml += '					<termInterv>'	+ ''	+ '</termInterv>'		 		
				
				cXml += '				</horarioIntervalo>'	
			Else 
				If aHorario[nZ,8] > 0	
					cXml += '				<horarioIntervalo>'
					cXml += '					<tpInterv>'		+ aHorario[nZ,7]										+ '</tpInterv>'
					cXml += '					<durInterv>'	+ alltrim(STR(aHorario[nZ,10]))									+ '</durInterv>'
					cXml += '					<iniInterv>'	+ StrTran(StrZero(aHorario[nZ,8], 5, 2), ".", "") 	+ '</iniInterv>'
					cXml += '					<termInterv>'	+ StrTran(StrZero(aHorario[nZ,9], 5, 2), ".", "")	+ '</termInterv>'		 		
					cXml += '				</horarioIntervalo>'			
				Endif
	
				If aHorario[nZ,11] > 0
					cXml += '				<horarioIntervalo>'
					cXml += '					<tpInterv>'		+ aHorario[nZ,7]											+ '</tpInterv>'
					cXml += '					<durInterv>'	+ alltrim(STR(aHorario[nZ,13]))									+ '</durInterv>'
		 			cXml += '					<iniInterv>'	+ StrTran(StrZero(aHorario[nZ,11], 5, 2), ".", "") 	+ '</iniInterv>'
					cXml += '					<termInterv>'	+ StrTran(StrZero(aHorario[nZ,12], 5, 2), ".", "")	+ '</termInterv>'		 		
					cXml += '				</horarioIntervalo>'	
				Endif		 			
					
				If aHorario[nZ,14] > 0
					cXml += '				<horarioIntervalo>'
					cXml += '					<tpInterv>'		+ aHorario[nZ,7]										+ '</tpInterv>'
					cXml += '					<durInterv>'	+ alltrim(STR(aHorario[nZ,16]))									+ '</durInterv>'
					cXml += '					<iniInterv>'	+ StrTran(StrZero(aHorario[nZ,14], 5, 2), ".", "") 	+ '</iniInterv>'
					cXml += '					<termInterv>'	+ StrTran(StrZero(aHorario[nZ,15], 5, 2), ".", "")	+ '</termInterv>'	
					cXml += '				</horarioIntervalo>'
				Endif
			Endif

			cXml += '				</dadosHorContratual>'
			cXml += '			</inclusao>'													 								 			
			cXml += '		</infoHorContratual>'
 			cXml += '	</evtTabHorTur>'						
 			cXml += '</eSocial>'	
 			
			//Enviar como parametro a filial do Protheus na posição 1 e o XML na posição 2	
			//GrvTxtArq(cXml)			 							 	
			aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1050")	
				
		 	If Len( aErros ) > 0
				cMsgLog := OemToAnsi(STR0065) + " " + aHorario[nZ,2] + " " + OemToAnsi(STR0029) + " " + OemToAnsi(STR0037) //##"Horário/Turno" ##"Não enviado ao TAF." ##"Reavaliar o cadastro."
				
  			EndIf
	IncProc(OemToAnsi(STR0069) + " " + aHorario[nZ,2]) //##"Gerando o registro de: "
Next nZ								

restarea(aAreaSra)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM23Fil    ºAutor  ³Glaucia Messina     º Data ³  13/06/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carga de string para uso em Query por taeblas envolvidas,  º±±
±±º          ³ a partir das empresas centralizadoras escolhidas na carga  º±±
±±º          ³ TAF                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- fCargVI                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fGM23Fil(aFilInTaf)

Local aArea		:= GetArea()
Local x			:= 0
Local y			:= 0
Local cFilTOP	:= "%'"
Local cFilDBF	:= ""

For x:=1 to len(aFilInTaf)
	For y:=1 to len(aFilInTaf[x,3])
		cFilTOP += aFilInTaf[x,3,y] 
		cFilDBF += aFilInTaf[x,3,y] + "|"
		cFilTOP += "','"
	Next y
Next x

If cFilTOP	=="%'"
	cFilTOP += "'%"
Else 
	cFilTOP := SUBSTR(cFilTOP,1,(LEN(cFilTOP)-3))
	cFilTOP += "'%"
EndIf

RestArea(aArea)
Return ({cFilTOP,cFilDBF})