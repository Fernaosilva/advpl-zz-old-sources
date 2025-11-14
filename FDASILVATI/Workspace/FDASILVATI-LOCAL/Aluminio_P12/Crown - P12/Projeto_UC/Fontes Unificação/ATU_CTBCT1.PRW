#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ATU_CTBCT1³AUTOR: ³ Felipe Geraldo        ³DATA: ³ 25/22/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Programa que atualiza o plano de contas no CT1 criando novas ³±±
±±³          ³ contas analiticas para os grupos 3 em diante                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³PROGRAMADOR³  DATA  ³ ALTERACAO OCORRIDA 				                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³   			                                     	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±  
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ATU_CTBCT1()

//Variaveis Privadas
Private _aCmpMan := {}
Private _aCmpCbv := {}
Private _aCmpPtg := {}
Private _aCmpEst := {}
Private _aCmpIsa := {}
Private _aCmpTer := {}
Private _aCmp09  := {}
Private _aCmp12  := {}
Private _aCmp20  := {}
Private _aCmp25  := {}
Private _aCmp26  := {}
Private _aCmp27  := {}
Private _aHeader := {}
Private _lComita := .T.
Private _cEnter  := Chr(13)

//Soh pode ser executado na empresa CEMA CBV
If SM0->M0_CODIGO + SM0->M0_CODFIL == "0102"

	//Confirma execucao da rotina
	If MsgYesNo("Esse programa irá atualizar o cadastro de plano de contas. Deseja realmente contiuar?")


		// *** ETAPA 1 - Carrega array com os campos que serao atualizados
		GET_FIELDS()
        

        // *** ETAPA 2 - Carrega array com os campos do aheader da tabela SX3 referente ao plano de contas CT1
        GET_AHEAD()


        // *** ETAPA 3 - Cria os novos registros no plano de contas CT1
		If MsgYesNo("ATUALIZA O PLANO DE CONTAS? ATENÇÃO: SE O PLANO JÁ FOI ATUALIZADO NUMA EXECUÇÃO ANTERIOR E AGORA " + ; 
					"DESEJA APENAS ATUALIZAR AS MOVIMENTAÇÕES, CLIQUE EM NÃO. CASO QUEIRA ATUALIZA O PLANO CLIQUE EM SIM." )

			BeginTran() //Abre a transacao
			Processa({||ATU_PLAN()}, "Aguarde, atualizando plano de contas!!!" )
			If _lComita
				If (TcSqlExec( "COMMIT" ) < 0)
					DisarmTransaction() //Aborta a transacao
					MsUnlockAll() //Libera todos os registros lockados
					Return MsgStop("TCSQLError() " + TCSQLError())
				Else 
					EndTran() //Finaliza a transacao e grava os registros
					MsUnlockAll() //Libera todos os registros lockados  
				EndIf				
			Else
				DisarmTransaction() //Aborta a transacao
				MsUnlockAll() //Libera todos os registros lockados
				Return MsgStop("Falha na atualização do plano de contas")
			Endif			

		EndIf
				

		// *** ETAPA 4 - ATUALIZA A BASE DE DADOS DE CADA FILIAL
		
		
		If Len(_aCmpMan) > 0
			//If MsgYesNo("Atualiza movimentos da empresa CEMA Manaus?")		
				conout("INICIOU MANAUS: " + Time() )
				Processa({||ATU_BASE('01','01',_aCmpMan)}, "Aguarde, alterando movimento empr.: 01/01") //Cema Manaus
				If !_lComita
					Return MsgStop("Falha na atualizazao da base de Manaus")
				Else
					conout("FINALIZOU MANAUS: " + Time() )
				EndIf
			//EndIf
		EndIf

		If Len(_aCmpCbv) > 0
			//If MsgYesNo("Atualiza movimentos da empresa CEMA Cabreuva?")		
				conout("INICIOU CABREUVA: " + Time() )
				Processa({||ATU_BASE('01','02',_aCmpCbv)}, "Aguarde, alterando movimento empr.: 01/02") //Cema Cabreuva
				If !_lComita
					Return MsgStop("Falha na atualizazao da base de Cabreuva")
				Else
					conout("FINALIZOU CABREUVA: " + Time() )
				EndIf
			//EndIf
		EndIf			

		If Len(_aCmpPtg) > 0
			//If MsgYesNo("Atualiza movimentos da empresa CEMA Pta Grossa?")		
				conout("INICIOU PONTA GROSSA: " + Time() )
				Processa({||ATU_BASE('01','04',_aCmpPtg)}, "Aguarde, alterando movimento empr.: 01/04") //Cema Pta Grossa
				If !_lComita
					Return MsgStop("Falha na atualizazao da base de Pta Grossa")
				Else
					conout("FINALIZOU PONTA GROSSA: " + Time() )				
				EndIf
			//EndIf
		EndIf			

		If Len(_aCmpEst) > 0
			//If MsgYesNo("Atualiza movimentos da empresa ARUMA Estancia?")
				conout("INICIOU ESTANCIA: " + Time() )
				Processa({||ATU_BASE('03','01',_aCmpEst)}, "Aguarde, alterando movimento empr.: 03/01") //Aruma Estancia
				If !_lComita
					Return MsgStop("Falha na atualizazao da base de Estancia")			
				Else
					conout("FINALIZOU ESTANCIA: " + Time() )					
				EndIf
			//EndIf
		EndIf
        
		If Len(_aCmpIsa) > 0
			//If MsgYesNo("Atualiza movimentos da empresa ARUMA Sta Isabel?")		
				conout("INICIOU STA ISABEL: " + Time() )
				Processa({||ATU_BASE('03','02',_aCmpIsa)}, "Aguarde, alterando movimento empr.: 03/02") //Aruma Sta Isabel
				If !_lComita
					Return MsgStop("Falha na atualizazao da base de Sta Isabel")			
				Else
					conout("FINALIZOU STA ISABEL: " + Time() )					
				EndIf
			//EndIf
		EndIf			

		If Len(_aCmpTer) > 0
			//If MsgYesNo("Atualiza movimentos da empresa ARUMA Teresina?")		
				conout("INICIOU TERESINA: " + Time() )
				Processa({||ATU_BASE('03','03',_aCmpTer)}, "Aguarde, alterando movimento empr.: 03/03") //Aruma Teresina
				If !_lComita
					Return MsgStop("Falha na atualizazao da base de Teresina")			
				Else
					conout("FINALIZOU TERESINA: " + Time() )
				EndIf
			//EndIf
		EndIf			
		
		If Len(_aCmp09) > 0
			//If MsgYesNo("Atualiza movimentos da empresa DISTRIBUIDORA?")		
				conout("INICIOU DISTRIBUIDORA: " + Time() )
				Processa({||ATU_BASE('09','01',_aCmp09)}, "Aguarde, alterando movimento empr.: 09/01") //Distribuidora
				If !_lComita
					Return MsgStop("Falha na atualizazao da base da Distribuidora - Empresa 09" )
				Else
					conout("FINALIZOU DISTRIBUIDORA: " + Time() )
				EndIf
			//EndIf
		EndIf			

		If Len(_aCmp12) > 0
			//If MsgYesNo("Atualiza movimentos da empresa CROWN Holding?")		
				conout("INICIOU EMP12: " + Time() )
				Processa({||ATU_BASE('12','01',_aCmp12)}, "Aguarde, alterando movimento empr.: 12/01") //Holding
				If !_lComita
					Return MsgStop("Falha na atualizazao da base da Holding - Empresa 12" )
				Else
					conout("FINALIZOU EMP12: " + Time() )
				EndIf
			//EndIf
		EndIf			

		If Len(_aCmp20) > 0
			//If MsgYesNo("Atualiza movimentos da empresa CROWN Brasil?")		
				conout("INICIOU EMP20: " + Time() )
				Processa({||ATU_BASE('20','01',_aCmp20)}, "Aguarde, alterando movimento empr.: 20/01") //Crown Brasil
				If !_lComita
					Return MsgStop("Falha na atualizazao da base da Crown Brasil - Empresa 20" )
				Else
					conout("FINALIZOU EMP20: " + Time() )				
				EndIf
			//EndIf
		EndIf			

		If Len(_aCmp25) > 0
			//If MsgYesNo("Atualiza movimentos da empresa CROWN Patrimonial?")		
				conout("INICIOU EMP25: " + Time() )
				Processa({||ATU_BASE('25','01',_aCmp25)}, "Aguarde, alterando movimento empr.: 25/01") //Crown Patrimonial
				If !_lComita
					Return MsgStop("Falha na atualizazao da base da Crown Patrimonial - Empresa 25" )
				Else
					conout("FINALIZOU EMP25: " + Time() )
				EndIf
			//EndIf
		EndIf			
		
		If Len(_aCmp26) > 0
			//If MsgYesNo("Atualiza movimentos da empresa CEMA Consolidado?")		
				conout("INICIOU EMP26: " + Time() )
				Processa({||ATU_BASE('26','01',_aCmp26)}, "Aguarde, alterando movimento empr.: 26/01") //Cema Consolidado
				If !_lComita
					Return MsgStop("Falha na atualizazao da base da Cema Consolidado - Empresa 26" )
				Else
					conout("FINALIZOU EMP26: " + Time() )
				EndIf
			//EndIf
		EndIf

		If Len(_aCmp27) > 0
			//If MsgYesNo("Atualiza movimentos da empresa ARUMA Consolidado?")		
				conout("INICIOU EMP27: " + Time() )
				Processa({||ATU_BASE('27','01',_aCmp27)}, "Aguarde, alterando movimento empr.: 27/01") //Aruma Consolidado
				If !_lComita
					Return MsgStop("Falha na atualizazao da base da Aruma Consolidado - Empresa 27" )
				Else
					conout("FINALIZOU EMP27: " + Time() )
				EndIf
			//EndIf		
		EndIf

	EndIf

Else
	Alert("Para executar essa rotina deve estar conectado a empresa CEMA CABREÚVA")
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³GET_EMPRES³ Autor ³ Luis Alberto          ³ Data ³ 27/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta array com as empresas que serao atualizadas		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GET_FIELDS()

//ADICIONA OS CAMPOS A SEREM ATUALIZADOS
dbSelectArea("ZZZ")
dbSetOrder(1)
dbSeek( xFilial("ZZZ") + "G" )
While ZZZ->(!Eof() .AND. ZZZ->ZZZ_TIPO == "G" )

	If Empty(ZZZ->ZZZ_MAN)
		aAdd( _aCmpMan , { Alltrim(ZZZ->ZZZ_TABELA) , Alltrim(ZZZ->ZZZ_ALIAS) , ZZZ->ZZZ_COL3 , Alltrim(ZZZ->ZZZ_COL4) , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf

	If Empty(ZZZ->ZZZ_ARJ)
		aAdd( _aCmpCbv , { Alltrim(ZZZ->ZZZ_TABELA) , Alltrim(ZZZ->ZZZ_ALIAS) , ZZZ->ZZZ_COL3 , Alltrim(ZZZ->ZZZ_COL4) , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf

	If Empty(ZZZ->ZZZ_PTG)
		aAdd( _aCmpPtg , { Alltrim(ZZZ->ZZZ_TABELA) , Alltrim(ZZZ->ZZZ_ALIAS) , ZZZ->ZZZ_COL3 , Alltrim(ZZZ->ZZZ_COL4) , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf	

	If Empty(ZZZ->ZZZ_EST)
		aAdd( _aCmpEst , { Alltrim(ZZZ->ZZZ_TABELA) , Alltrim(ZZZ->ZZZ_ALIAS) , ZZZ->ZZZ_COL3 , Alltrim(ZZZ->ZZZ_COL4) , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf

	If Empty(ZZZ->ZZZ_ISABEL)
		aAdd( _aCmpIsa , { Alltrim(ZZZ->ZZZ_TABELA) , Alltrim(ZZZ->ZZZ_ALIAS) , ZZZ->ZZZ_COL3 , Alltrim(ZZZ->ZZZ_COL4) , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf	

	If Empty(ZZZ->ZZZ_TER)
		aAdd( _aCmpTer , { Alltrim(ZZZ->ZZZ_TABELA) , Alltrim(ZZZ->ZZZ_ALIAS) , ZZZ->ZZZ_COL3 , Alltrim(ZZZ->ZZZ_COL4) , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf	

	If Empty(ZZZ->ZZZ_EMP09)
		aAdd( _aCmp09 , { Alltrim(ZZZ->ZZZ_TABELA) , Alltrim(ZZZ->ZZZ_ALIAS) , ZZZ->ZZZ_COL3 , Alltrim(ZZZ->ZZZ_COL4) , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf	

	If Empty(ZZZ->ZZZ_EMP12)
		aAdd( _aCmp12 , { Alltrim(ZZZ->ZZZ_TABELA) , Alltrim(ZZZ->ZZZ_ALIAS) , ZZZ->ZZZ_COL3 , Alltrim(ZZZ->ZZZ_COL4) , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf		

	If Empty(ZZZ->ZZZ_EMP20)
		aAdd( _aCmp20 , { Alltrim(ZZZ->ZZZ_TABELA) , Alltrim(ZZZ->ZZZ_ALIAS) , ZZZ->ZZZ_COL3 , Alltrim(ZZZ->ZZZ_COL4) , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf		

	If Empty(ZZZ->ZZZ_EMP25)
		aAdd( _aCmp25 , { Alltrim(ZZZ->ZZZ_TABELA) , Alltrim(ZZZ->ZZZ_ALIAS) , ZZZ->ZZZ_COL3 , Alltrim(ZZZ->ZZZ_COL4) , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf		

	If Empty(ZZZ->ZZZ_EMP26)
		aAdd( _aCmp26 , { Alltrim(ZZZ->ZZZ_TABELA) , Alltrim(ZZZ->ZZZ_ALIAS) , ZZZ->ZZZ_COL3 , Alltrim(ZZZ->ZZZ_COL4) , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf		

	If Empty(ZZZ->ZZZ_EMP27)
		aAdd( _aCmp27 , { Alltrim(ZZZ->ZZZ_TABELA) , Alltrim(ZZZ->ZZZ_ALIAS) , ZZZ->ZZZ_COL3 , Alltrim(ZZZ->ZZZ_COL4) , ZZZ->ZZZ_COL5 , ZZZ->ZZZ_COL6 , ZZZ->ZZZ_COL7 , ZZZ->ZZZ_COL8 , ZZZ->ZZZ_COL9 , ZZZ->ZZZ_COL10 , ZZZ->ZZZ_COL11 , ZZZ->ZZZ_COL12 , ZZZ->ZZZ_COL13 , ZZZ->ZZZ_COL14 , ZZZ->ZZZ_COL15 , ZZZ->ZZZ_COL16 , ZZZ->ZZZ_COL17 })
	EndIf	

	ZZZ->(dbSkip())

End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³GET_HEAD  ³ Autor ³ Luis Alberto          ³ Data ³ 28/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria aHeader do SA1                           	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GET_AHEAD()

Local _aFora := {}

//Montagem da matriz aHeader
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("CT1")
While !Eof() .And. (x3_arquivo == "CT1")
	If x3Uso(x3_usado) 
		If Ascan(_aFora,Trim(X3_CAMPO)) <= 0 .AND. SX3->X3_CONTEXT <> "V"
			AADD(_aHeader,{ TRIM(X3Titulo()),X3_CAMPO,X3_TIPO,})
		EndIf
	EndIf
	dbSkip()
End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ATU_PLAN ³ Autor ³ Luis Alberto          ³ Data ³ 27/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aglutina o cadastro de clientes na filial Cabreuva         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ATU_PLAN()

//Variaveis locais
Local _nQtdReg := 0
Local _cQuery  := ""
Local _cConta  := ""

//Valida se o alias esta em uso
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

//Query para buscar os dados
_cQuery := " SELECT CT1.* "
_cQuery += " FROM CT1010 CT1 "
_cQuery += " WHERE CT1_FILIAL = ' ' "
_cQuery += " AND SUBSTR(CT1_CONTA,1,1) >= '3' "
_cQuery += " AND CT1_CLASSE = '2' "
_cQuery += " AND CT1.D_E_L_E_T_ = ' ' "
_cQuery += " ORDER BY CT1.CT1_CONTA "
MemoWrite("\SYSTEM\QUERY\ATU_CTBCT1_1.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"DADOS",.T.,.T.)

//Abre o resultado da query
dbSelectArea("DADOS")
DADOS->(dbGotop())
dbEval( {|| _nQtdReg++ }) 
DADOS->(dbGoTop())

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

//Percorre o retorno da query
While DADOS->(!Eof())

	//Atualiza variaveis
	_cConta := Alltrim(DADOS->CT1_CONTA)
	
	//Posiciona na conta que sera copiada
	dbSelectArea("CT1")
	dbSetOrder(1)
	If dbSeek( xFilial("CT1") + _cConta ) 
		
		//Conta passa a ser sintetica
		Reclock("CT1",.F.)
		CT1->CT1_RES    := ""
		CT1->CT1_CLASSE := "1"
		CT1->CT1_X_FLAG := _cConta + "01"
		CT1->(msUnlock())
		
		//Cria nova conta com 01 a mais no codigo
		Reclock("CT1",.T.)
		For _nCont := 1 To Len(_aHeader)
			_nPos := FieldPos(_aHeader[_nCont][2])
			_TrbCampo := _aHeader[_nCont][2]
			If Alltrim(_aHeader[_nCont][2]) == "CT1_CONTA" .OR. Alltrim(_aHeader[_nCont][2]) == "CT1_RES"
				CT1->&_TrbCampo := _cConta + "01"
			ElseIf Alltrim(_aHeader[_nCont][2]) == "CT1_CTASUP"
				CT1->&_TrbCampo := _cConta
			ElseIf Alltrim(_aHeader[_nCont][3]) == "D"
				CT1->&_TrbCampo := StoD(DADOS->&_TrbCampo)
			Else
				CT1->&_TrbCampo := DADOS->&_TrbCampo
			Endif
		Next _nCont
		CT1->(msUnlock())

	EndIf
			
	//Proximo cliente	
	dbSelectArea("DADOS")
	DADOS->(dbSkip())
	
End

//Valida se o alias esta em uso
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

Return

/*/
¶ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ATU_BASE ³ Autor ³ Luis Alberto          ³ Data ³ 11/12/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza as contas no historico de movimentacao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ATU_BASE(_cEmpr,_cFil,_aCampos)

//Variaveis locais
Local _cQuery   := ""
Local _cUpdate  := ""
Local _cAlias   := ""
Local _cFldCod  := ""
Local _cFldLoj  := ""
Local _cFldFil  := ""
Local _cFldCon  := ""
Local _cFldCon2 := ""
Local _cFldFlg  := ""
Local _cChave1  := ""
Local _cChave2  := ""
Local _cChave3  := ""
Local _cChave4  := ""
Local _cChave5  := ""
Local _cChave6  := ""
Local _cChave7  := ""
Local _cChave8  := ""
Local _cChave9  := ""
Local _cChaveA  := ""
Local _cCT1Campo:= ""
Local _aPerCT2 := {}
Local _aPerCTK := {}
Local _nQtdReg := Len(_aCampos)

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

//Adiciona os periodos para quebrar a query no CT2
Aadd(_aPerCT2," AND CT2_DATA <= '20041231'")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20050101' AND '20050631' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20050701' AND '20051231' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20060101' AND '20060631' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20060701' AND '20061231' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20070101' AND '20070631' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20070701' AND '20071231' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20080101' AND '20080631' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20080701' AND '20081231' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20090101' AND '20090631' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20090701' AND '20091231' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20100101' AND '20100631' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20100701' AND '20101231' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20110101' AND '20110631' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20110701' AND '20111231' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20120101' AND '20120631' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20120701' AND '20121231' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20130101' AND '20130631' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20130701' AND '20131231' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20140101' AND '20140631' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20140701' AND '20141231' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20150101' AND '20150631' ")
Aadd(_aPerCT2," AND CT2_DATA BETWEEN '20150701' AND '20151231' ")
Aadd(_aPerCT2," AND CT2_DATA >= '20160101'")

//Adiciona os periodos para quebrar a query no CTK

Aadd(_aPerCTK," AND CTK_DATA <= '20041231'")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20050101' AND '20050131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20050201' AND '20050231' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20050301' AND '20050331' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20050401' AND '20050431' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20050501' AND '20050531' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20050601' AND '20050631' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20050701' AND '20050731' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20050801' AND '20050831' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20050901' AND '20050931' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20051001' AND '20051031' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20051101' AND '20051131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20051201' AND '20051231' ")

Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20060101' AND '20060131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20060201' AND '20060231' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20060301' AND '20060331' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20060401' AND '20060431' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20060501' AND '20060531' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20060601' AND '20060631' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20060701' AND '20060731' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20060801' AND '20060831' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20060901' AND '20060931' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20061001' AND '20061031' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20061101' AND '20061131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20061201' AND '20061231' ")

Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20070101' AND '20070131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20070201' AND '20070231' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20070301' AND '20070331' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20070401' AND '20070431' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20070501' AND '20070531' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20070601' AND '20070631' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20070701' AND '20070731' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20070801' AND '20070831' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20070901' AND '20070931' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20071001' AND '20071031' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20071101' AND '20071131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20071201' AND '20071231' ")

Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20080101' AND '20080131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20080201' AND '20080231' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20080301' AND '20080331' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20080401' AND '20080431' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20080501' AND '20080531' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20080601' AND '20080631' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20080701' AND '20080731' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20080801' AND '20080831' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20080901' AND '20080931' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20081001' AND '20081031' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20081101' AND '20081131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20081201' AND '20081231' ")

Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20090101' AND '20090131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20090201' AND '20090231' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20090301' AND '20090331' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20090401' AND '20090431' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20090501' AND '20090531' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20090601' AND '20090631' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20090701' AND '20090731' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20090801' AND '20090831' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20090901' AND '20090931' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20091001' AND '20091031' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20091101' AND '20091131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20091201' AND '20091231' ")

Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20100101' AND '20100131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20100201' AND '20100231' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20100301' AND '20100331' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20100401' AND '20100431' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20100501' AND '20100531' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20100601' AND '20100631' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20100701' AND '20100731' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20100801' AND '20100831' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20100901' AND '20100931' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20101001' AND '20101031' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20101101' AND '20101131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20101201' AND '20101231' ")

Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20110101' AND '20110131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20110201' AND '20110231' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20110301' AND '20110331' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20110401' AND '20110431' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20110501' AND '20110531' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20110601' AND '20110631' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20110701' AND '20110731' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20110801' AND '20110831' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20110901' AND '20110931' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20111001' AND '20111031' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20111101' AND '20111131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20111201' AND '20111231' ")

Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20120101' AND '20120131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20120201' AND '20120231' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20120301' AND '20120331' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20120401' AND '20120431' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20120501' AND '20120531' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20120601' AND '20120631' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20120701' AND '20120731' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20120801' AND '20120831' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20120901' AND '20120931' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20121001' AND '20121031' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20121101' AND '20121131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20121201' AND '20121231' ")

Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20130101' AND '20130131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20130201' AND '20130231' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20130301' AND '20130331' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20130401' AND '20130431' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20130501' AND '20130531' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20130601' AND '20130631' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20130701' AND '20130731' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20130801' AND '20130831' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20130901' AND '20130931' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20131001' AND '20131031' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20131101' AND '20131131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20131201' AND '20131231' ")

Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20140101' AND '20140131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20140201' AND '20140231' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20140301' AND '20140331' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20140401' AND '20140431' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20140501' AND '20140531' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20140601' AND '20140631' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20140701' AND '20140731' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20140801' AND '20140831' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20140901' AND '20140931' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20141001' AND '20141031' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20141101' AND '20141131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20141201' AND '20141231' ")

Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20150101' AND '20150131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20150201' AND '20150231' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20150301' AND '20150331' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20150401' AND '20150431' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20150501' AND '20150531' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20150601' AND '20150631' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20150701' AND '20150731' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20150801' AND '20150831' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20150901' AND '20150931' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20151001' AND '20151031' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20151101' AND '20151131' ")
Aadd(_aPerCTK," AND CTK_DATA BETWEEN '20151201' AND '20151231' ")

Aadd(_aPerCTK," AND CTK_DATA >= '20160101' ")


For _nI:=1 To _nQtdReg
	
	//Regua Processamento
	IncProc( "Atualizando: " + _aCampos[_nI,1] + " / " + _aCampos[_nI,2] )
	
	//Alias da tabela a ser atualizada
	_cAlias := _aCampos[_nI,1]   //Tabela 
	
	//Campos da tabela a serem ataulizados
	_cFldCod  := Alltrim(_aCampos[_nI,2])  //Conta contabil
	_cFldFil  := Alltrim(_aCampos[_nI,4])  //Campo filial da tabela
    _cAliasA  := _cAlias + "A"
   	_cChave1  := Alltrim(_aCampos[_nI,8])   //Chave tabela
	_cChave2  := Alltrim(_aCampos[_nI,9])   //Chave tabela
	_cChave3  := Alltrim(_aCampos[_nI,10])  //Chave tabela
	_cChave4  := Alltrim(_aCampos[_nI,11])  //Chave tabela
	_cChave5  := Alltrim(_aCampos[_nI,12])  //Chave tabela
	_cChave6  := Alltrim(_aCampos[_nI,13])  //Chave tabela
	_cChave7  := Alltrim(_aCampos[_nI,14])  //Chave tabela
	_cChave8  := Alltrim(_aCampos[_nI,15])  //Chave tabela
	_cChave9  := Alltrim(_aCampos[_nI,16])  //Chave tabela
	_cChaveA  := Alltrim(_aCampos[_nI,17])  //Chave tabela

	If _cAlias == "CT2"

		For _nJ:=1 To Len(_aPerCT2)
		
			_cUpdate := " BEGIN FOR R IN (SELECT * FROM  " + _cAlias + _cEmpr + "0 " + " " + _cAliasA + _cEnter
			_cUpdate += " INNER JOIN CT1010 CT1 ON " + _cEnter
			_cUpdate += " ( TRIM(" + _cAliasA + "." + _cFldCod + ") = TRIM(CT1.CT1_CONTA)" + _cEnter
			_cUpdate += "  AND CT1.CT1_FILIAL = ' ' " + _cEnter
			_cUpdate += "  AND CT1.CT1_CONTA  <> ' ' " + _cEnter
			_cUpdate += "  AND CT1.CT1_X_FLAG <> ' ' " + _cEnter
			_cUpdate += "  AND CT1.D_E_L_E_T_=' ') " + _cEnter
			_cUpdate += "  WHERE ("+_cEnter		
			_cUpdate += "  " + _cFldFil + " = '" + _cFil + "' " + _cEnter
			_cUpdate += " AND TRIM(" + _cFldCod + ") = TRIM(CT1.CT1_CONTA)" + _cEnter
			_cUpdate += " AND "  + _cFldCod + " <> ' ' " + _cEnter
			_cUpdate += _aPerCT2[_nJ] + _cEnter //Periodo
			_cUpdate += " AND "  + _cAliasA + ".D_E_L_E_T_ =' ')) " + _cEnter
			_cUpdate += " LOOP " +_cEnter
			_cUpdate += " UPDATE  " + _cAlias + _cEmpr + "0 " + _cAlias + " " + _cEnter
			_cUpdate += " SET " + _cFldCod + " = TRIM(R.CT1_X_FLAG) " 
			_cUpdate += " WHERE " + _cEnter
			_cUpdate += " R." + _cFldFil + " = '" + _cFil + "' " + _cEnter
			_cUpdate += " AND R." + _cFldFil + " = " + _cAlias + "." + _cFldFil +_cEnter     //Chave da tabela - Campo Filial		
		    If !empty(_cChave1)
				_cUpdate += " AND R."+_cChave1+" = "+_cAlias+"."+_cChave1  +_cEnter      //Chave da tabela
			EndIf
		    If !empty(_cChave2)
				_cUpdate += " AND R."+_cChave2+" = "+_cAlias+"."+_cChave2  +_cEnter      //Chave da tabela
			EndIf
		    If !empty(_cChave3)
				_cUpdate += " AND R."+_cChave3+" = "+_cAlias+"."+_cChave3  +_cEnter      //Chave da tabela
		    Endif
		    If !empty(_cChave4)
				_cUpdate += " AND R."+_cChave4+" = "+_cAlias+"."+_cChave4  +_cEnter      //Chave da tabela
			Endif
		    If !empty(_cChave5)
				_cUpdate += " AND R."+_cChave5+" = "+_cAlias+"."+_cChave5  +_cEnter      //Chave da tabela
		    Endif
		    If !empty(_cChave6)
				_cUpdate += " AND R."+_cChave6+" = "+_cAlias+"."+_cChave6  +_cEnter      //Chave da tabela
		    Endif
		    If !empty(_cChave7)
				_cUpdate += " AND R."+_cChave7+" = "+_cAlias+"."+_cChave7  +_cEnter      //Chave da tabela
		    Endif
		    If !empty(_cChave8)
				_cUpdate += " AND R."+_cChave8+" = "+_cAlias+"."+_cChave8  +_cEnter      //Chave da tabela
		    Endif
		    If !empty(_cChave9)
				_cUpdate += " AND R."+_cChave9+" = "+_cAlias+"."+_cChave9  +_cEnter      //Chave da tabela
		    Endif
		    If !empty(_cChaveA)
				_cUpdate += " AND R."+_cChaveA+" = "+_cAlias+"."+_cChaveA  +_cEnter      //Chave da tabela
		    Endif	
			_cUpdate += " AND " + _cAlias + ".D_E_L_E_T_=' '; " + _cEnter
			_cUpdate += " END LOOP; " +_cEnter
			_cUpdate += " END; " +_cEnter
			
			MemoWrite("\SYSTEM\QUERY\ATU_CTB1_UPD_" + _cEmpr+"_"+_cFil+"_"+ _cFldCod + "_" + Alltrim(Str(_nJ)) + ".SQL",_cUpdate)
			
			BeginTran() //Abre o controle de transacao
		
			If (TCSQLExec(_cUpdate) < 0)
				_lComita :=.F.
				DisarmTransaction() //Aborta a transacao
				MsUnlockAll() //Libera todos os registros lockados
		    	Return MsgStop("TCSQLError() " + TCSQLError())
			EndIf
		
			If (TcSqlExec( "COMMIT" ) < 0)
				_lComita :=.F.
				DisarmTransaction() //Aborta a transacao
				MsUnlockAll() //Libera todos os registros lockados
				Return MsgStop("TCSQLError() " + TCSQLError())
			Else 
			   EndTran() //Finaliza a transacao e grava os registros
			   MsUnlockAll() //Libera todos os registros lockados  
			EndIf
        
		Next _nJ
		
	ElseIf _cAlias == "CTK"
    
		For _nJ:=1 To Len(_aPerCTK)
		
			//_cUpdate := " BEGIN FOR R IN (SELECT * FROM  " + _cAlias + _cEmpr + "0 " + " " + _cAliasA + _cEnter
			_cUpdate := " BEGIN FOR R IN (SELECT CT1.CT1_FILIAL,CT1.CT1_CONTA,CT1.CT1_X_FLAG,CTKA.CTK_FILIAL,CTKA.CTK_CREDIT,CTKA.CTK_DATA,CTKA.CTK_SEQUEN,CTKA.R_E_C_N_O_ FROM  " + _cAlias + _cEmpr + "0 " + " " + _cAliasA + _cEnter
			_cUpdate += " INNER JOIN CT1010 CT1 ON " + _cEnter
			_cUpdate += " ( TRIM(" + _cAliasA + "." + _cFldCod + ") = TRIM(CT1.CT1_CONTA)" + _cEnter
			_cUpdate += "  AND CT1.CT1_FILIAL = ' ' " + _cEnter
			_cUpdate += "  AND CT1.CT1_CONTA  <> ' ' " + _cEnter
			_cUpdate += "  AND CT1.CT1_X_FLAG <> ' ' " + _cEnter
			_cUpdate += "  AND CT1.D_E_L_E_T_=' ') " + _cEnter
			_cUpdate += "  WHERE ("+_cEnter		
			_cUpdate += "  " + _cFldFil + " = '" + _cFil + "' " + _cEnter
			_cUpdate += " AND TRIM(" + _cFldCod + ") = TRIM(CT1.CT1_CONTA)" + _cEnter
			_cUpdate += " AND " + _cFldCod + " <> ' ' " + _cEnter
			_cUpdate += " AND SUBSTR(" + _cFldCod + ",1,1) >= '3' " + _cEnter
			_cUpdate += " AND Length(Trim(" + _cFldCod + ")) = 7 " + _cEnter
			_cUpdate += _aPerCTK[_nJ] + _cEnter //Periodo
			_cUpdate += " AND "  + _cAliasA + ".D_E_L_E_T_ =' ')) " + _cEnter
			_cUpdate += " LOOP " +_cEnter
			_cUpdate += " UPDATE  " + _cAlias + _cEmpr + "0 " + _cAlias + " " + _cEnter
			_cUpdate += " SET " + _cFldCod + " = TRIM(R.CT1_X_FLAG) " 
			_cUpdate += " WHERE " + _cEnter
			//_cUpdate += " R." + _cFldFil + " = '" + _cFil + "' " + _cEnter
			_cUpdate += " R." + _cFldFil + " = " + _cAlias + "." + _cFldFil +_cEnter     //Chave da tabela - Campo Filial		
		    If !empty(_cChave1)
				_cUpdate += " AND R."+_cChave1+" = "+_cAlias+"."+_cChave1  +_cEnter      //Chave da tabela
			EndIf
		    If !empty(_cChave2)
				_cUpdate += " AND R."+_cChave2+" = "+_cAlias+"."+_cChave2  +_cEnter      //Chave da tabela
			EndIf
		    If !empty(_cChave3)
				_cUpdate += " AND R."+_cChave3+" = "+_cAlias+"."+_cChave3  +_cEnter      //Chave da tabela
		    Endif
		    If !empty(_cChave4)
				_cUpdate += " AND R."+_cChave4+" = "+_cAlias+"."+_cChave4  +_cEnter      //Chave da tabela
			Endif
		    If !empty(_cChave5)
				_cUpdate += " AND R."+_cChave5+" = "+_cAlias+"."+_cChave5  +_cEnter      //Chave da tabela
		    Endif
		    If !empty(_cChave6)
				_cUpdate += " AND R."+_cChave6+" = "+_cAlias+"."+_cChave6  +_cEnter      //Chave da tabela
		    Endif
		    If !empty(_cChave7)
				_cUpdate += " AND R."+_cChave7+" = "+_cAlias+"."+_cChave7  +_cEnter      //Chave da tabela
		    Endif
		    If !empty(_cChave8)
				_cUpdate += " AND R."+_cChave8+" = "+_cAlias+"."+_cChave8  +_cEnter      //Chave da tabela
		    Endif
		    If !empty(_cChave9)
				_cUpdate += " AND R."+_cChave9+" = "+_cAlias+"."+_cChave9  +_cEnter      //Chave da tabela
		    Endif
		    If !empty(_cChaveA)
				_cUpdate += " AND R."+_cChaveA+" = "+_cAlias+"."+_cChaveA  +_cEnter      //Chave da tabela
		    Endif	
			_cUpdate += " AND " + _cAlias + ".D_E_L_E_T_=' '; " + _cEnter
			_cUpdate += " END LOOP; " +_cEnter
			_cUpdate += " END; " +_cEnter
			
			MemoWrite("\SYSTEM\QUERY\ATU_CTB1_UPD_" + _cEmpr+"_"+_cFil+"_"+ _cFldCod + "_" + Alltrim(Str(_nJ)) + ".SQL",_cUpdate)
			
			BeginTran() //Abre o controle de transacao
		
			If (TCSQLExec(_cUpdate) < 0)
				_lComita :=.F.
				DisarmTransaction() //Aborta a transacao
				MsUnlockAll() //Libera todos os registros lockados
		    	Return MsgStop("TCSQLError() " + TCSQLError())
			EndIf
		
			If (TcSqlExec( "COMMIT" ) < 0)
				_lComita :=.F.
				DisarmTransaction() //Aborta a transacao
				MsUnlockAll() //Libera todos os registros lockados
				Return MsgStop("TCSQLError() " + TCSQLError())
			Else 
			   EndTran() //Finaliza a transacao e grava os registros
			   MsUnlockAll() //Libera todos os registros lockados  
			EndIf
        
		Next _nJ

	Else

		If _cAlias $ ("CT1/CVD/SA1/SA2") //Tabela compartilhada
			_cUpdate := " BEGIN FOR R IN (SELECT * FROM  " + _cAlias + "010 " + _cAliasA  + _cEnter
		Else
			_cUpdate := " BEGIN FOR R IN (SELECT * FROM  " + _cAlias + _cEmpr + "0 " + " " + _cAliasA + _cEnter
		EndIf
		_cUpdate += " INNER JOIN CT1010 CT1 ON " + _cEnter
		_cUpdate += " ( TRIM(" + _cAliasA + "." + _cFldCod + ") = TRIM(CT1.CT1_CONTA)" + _cEnter
		_cUpdate += "  AND CT1.CT1_FILIAL = ' ' " + _cEnter
		_cUpdate += "  AND CT1.CT1_CONTA  <> ' ' " + _cEnter
		_cUpdate += "  AND CT1.CT1_X_FLAG <> ' ' " + _cEnter
		_cUpdate += "  AND CT1.D_E_L_E_T_=' ') " + _cEnter
		_cUpdate += "  WHERE ("+_cEnter		
	    If _cAlias $ ('CT1/CVD/SA1/SA2/CT9/CTJ')
			_cUpdate += "  " + _cFldFil + " = ' ' " + _cEnter    
	    Else
			_cUpdate += "  " + _cFldFil + " = '" + _cFil + "' " + _cEnter
	    Endif
		_cUpdate += " AND TRIM(" + _cFldCod + ") = TRIM(CT1.CT1_CONTA)" + _cEnter
		_cUpdate += " AND "  + _cFldCod + " <> ' ' " + _cEnter
		_cUpdate += " AND "  + _cAliasA + ".D_E_L_E_T_ =' ')) " + _cEnter
		_cUpdate += " LOOP " +_cEnter
		If _cAlias $ ('CT1/CVD/SA1/SA2/CT9/CTJ') //Tabela compartilhada. Aruma estah utilizando a tabela da CEMA
			_cUpdate += " UPDATE  " + _cAlias + "010 " + _cAlias + " " + _cEnter
		Else
			_cUpdate += " UPDATE  " + _cAlias + _cEmpr + "0 " + _cAlias + " " + _cEnter
	    Endif
		_cUpdate += " SET " + _cFldCod + " = TRIM(R.CT1_X_FLAG) " 
		_cUpdate += " WHERE " + _cEnter
		_cUpdate += " R." + _cFldFil + " = " + _cAlias + "." + _cFldFil +_cEnter     //Chave da tabela - Campo Filial
	    If !empty(_cChave1)
			_cUpdate += " AND R."+_cChave1+" = "+_cAlias+"."+_cChave1  +_cEnter      //Chave da tabela
		EndIf
	    If !empty(_cChave2)
			_cUpdate += " AND R."+_cChave2+" = "+_cAlias+"."+_cChave2  +_cEnter      //Chave da tabela
		EndIf
	    If !empty(_cChave3)
			_cUpdate += " AND R."+_cChave3+" = "+_cAlias+"."+_cChave3  +_cEnter      //Chave da tabela
	    Endif
	    If !empty(_cChave4)
			_cUpdate += " AND R."+_cChave4+" = "+_cAlias+"."+_cChave4  +_cEnter      //Chave da tabela
		Endif
	    If !empty(_cChave5)
			_cUpdate += " AND R."+_cChave5+" = "+_cAlias+"."+_cChave5  +_cEnter      //Chave da tabela
	    Endif
	    If !empty(_cChave6)
			_cUpdate += " AND R."+_cChave6+" = "+_cAlias+"."+_cChave6  +_cEnter      //Chave da tabela
	    Endif
	    If !empty(_cChave7)
			_cUpdate += " AND R."+_cChave7+" = "+_cAlias+"."+_cChave7  +_cEnter      //Chave da tabela
	    Endif
	    If !empty(_cChave8)
			_cUpdate += " AND R."+_cChave8+" = "+_cAlias+"."+_cChave8  +_cEnter      //Chave da tabela
	    Endif
	    If !empty(_cChave9)
			_cUpdate += " AND R."+_cChave9+" = "+_cAlias+"."+_cChave9  +_cEnter      //Chave da tabela
	    Endif
	    If !empty(_cChaveA)
			_cUpdate += " AND R."+_cChaveA+" = "+_cAlias+"."+_cChaveA  +_cEnter      //Chave da tabela
	    Endif	
		_cUpdate += " AND " + _cAlias + ".D_E_L_E_T_=' '; " + _cEnter
		_cUpdate += " END LOOP; " +_cEnter
		_cUpdate += " END; " +_cEnter

		MemoWrite("\SYSTEM\QUERY\ATU_CTB1_UPD_" + _cEmpr+"_"+_cFil+"_"+ _cFldCod + ".SQL",_cUpdate)    

		BeginTran() //Abre o controle de transacao
	
		If (TCSQLExec(_cUpdate) < 0)
			_lComita :=.F.
			DisarmTransaction() //Aborta a transacao
			MsUnlockAll() //Libera todos os registros lockados
	    	Return MsgStop("TCSQLError() " + TCSQLError())
		EndIf
	
		If (TcSqlExec( "COMMIT" ) < 0)
			_lComita :=.F.
			DisarmTransaction() //Aborta a transacao
			MsUnlockAll() //Libera todos os registros lockados
			Return MsgStop("TCSQLError() " + TCSQLError())
		Else 
		   EndTran() //Finaliza a transacao e grava os registros
		   MsUnlockAll() //Libera todos os registros lockados  
		EndIf

	EndIf
	
	dbSelectArea("ZZZ")
	dbSetOrder(2)
	If dbSeek( xFilial("ZZZ") + "G" + _aCampos[_nI,2] )
		Reclock("ZZZ",.F.)
		If _cEmpr + _cFil == "0101"
			ZZZ->ZZZ_MAN := "X"
		ElseIf _cEmpr + _cFil == "0102"
			ZZZ->ZZZ_ARJ := "X"
		ElseIf _cEmpr + _cFil == "0104"
			ZZZ->ZZZ_PTG := "X"
		ElseIf _cEmpr + _cFil == "0301"
			ZZZ->ZZZ_EST := "X"
		ElseIf _cEmpr + _cFil == "0302"
			ZZZ->ZZZ_ISABEL := "X"
		ElseIf _cEmpr + _cFil == "0303"
			ZZZ->ZZZ_TER := "X"
		Else
			_cCT1Campo := "ZZZ_EMP" + _cEmpr
			ZZZ->&_cCT1Campo := "X"
		EndIf
		ZZZ->(MsUnlock())

	EndIf
	
Next _nI

Return