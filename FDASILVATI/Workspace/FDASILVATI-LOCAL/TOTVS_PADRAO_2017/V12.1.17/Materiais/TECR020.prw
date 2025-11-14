#Include "Rwmake.ch"
#Include "Protheus.ch"      
#Include "TOPCONN.ch"
#Include "TECR020.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} TECR020
Monta as definiçoes do relatorio de Recursos (Atendentes) Não-Alocados.

@author filipe.goncalves
@since 21/01/2016
@version P12.1.11
/*/
//-------------------------------------------------------------------
Function TECR020()
Local oReport := Nil
Private cPerg	:= "TECR020" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Data de ?                                                   ³
//³ MV_PAR02 : Data ate?                                                   ³
//³ MV_PAR03 : Atendente de ?                                              ³
//³ MV_PAR04 : Atendente ate ?                                             ³
//³ MV_PAR05 : Centro de custo de ?                                        ³
//³ MV_PAR06 : Centro de custo ate ?                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

//Exibe dialog de perguntes ao usuario
If !Pergunte(cPerg,.T.)
	Return nil
EndIf

//Pinta o relatorio a partir das perguntas escolhidas
oReport := ReportDef()   
oReport:PrintDialog()  
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} reportDef
Monta as definiçoes do relatorio de Recursos (Atendentes) Não-Alocados.

@author filipe.goncalves
@since 21/01/2016
@version P12.1.11
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Static Function ReportDef()

Local cTitulo 	:= STR0002
Local oReport 	:= TReport():New(cPerg, cTitulo, cPerg , {|oReport| PrintReport(oReport)},STR0001)
Local oSection1 := TRSection():New(oReport,"Atendentes",{"AA1","SRA","TGY"})

oReport:ShowHeader()
oReport:SetPortrait()
oReport:SetTotalInLine(.F.)
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1, STR0009 , "SRA", STR0016 ,PesqPict('SRA',"RA_MAT")		,TamSX3("RA_MAT")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1, STR0010 , "AA1", STR0017 ,PesqPict('AA1',"AA1_CODTEC")	,TamSX3("AA1_CODTEC")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1, STR0011 , "AA1", STR0018 ,PesqPict('AA1',"AA1_NOMTEC")	,TamSX3("AA1_NOMTEC")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1, STR0012 , "SRA", STR0019 ,PesqPict('SRA',"RA_SEXO")		,TamSX3("RA_SEXO")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1, STR0013 , "TGY", STR0020 ,PesqPict('TGY',"TGY_DTINI")	,TamSX3("TGY_DTINI")[1],/*lPixel*/,/*{|| code-block de impressao }*/)  
TRCell():New(oSection1, STR0014 , "AA1", STR0021 ,PesqPict('AA1',"AA1_NOMTEC")	,TamSX3("AA1_NOMTEC")[1],/*lPixel*/,/*{|| code-block de impressao }*/)

oSection1:Cell(STR0009):SetAlign("LEFT")
oSection1:Cell(STR0010):SetAlign("LEFT")
oSection1:Cell(STR0011):SetAlign("LEFT")
oSection1:Cell(STR0012):SetAlign("LEFT")
oSection1:Cell(STR0013):SetAlign("LEFT")
oSection1:Cell(STR0014):SetAlign("LEFT")

Return (oReport) 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintReport
Gera o relatorio de Recursos (Atendentes) Não-Alocados.

@author filipe.goncalves
@since 21/01/2016
@version P12.1.11
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Static Function PrintReport(oReport)

Local aArea		:= GetArea() 

#IFDEF TOP
	Local oSection1	:= oReport:Section(1)
	Local cAlias		:= GetNextAlias()
	Local aCalend		:= {}
	Local aHorPad		:= {}
	Local nI			:= 0
	Local nX
	Local dDataAnt	:= Date()
	Local cMatAnt 	:= ""
	Local cSql			:= ""
	Local cTcq			:= ""
	Local cDtIni	 	:= ""
	Local cDtFim	 	:= ""
	Local lContinua
	Local aAusencias := {}
	Local lAusente
	
	MakeSqlExp("TECR020")

	cSql += "AND AA1.AA1_CODTEC BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
	cSql += "AND AA1.AA1_CC BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
	cSql := "%"+cSql+"%" 

	BEGIN REPORT QUERY oReport:Section(1)

		BeginSql alias "QRY"

			SELECT AA1.AA1_CODTEC, AA1.AA1_NOMTEC, SRA.RA_SEXO, RA_MAT, RA_NOME 
			  FROM %table:AA1% AA1
			  INNER JOIN %table:SRA% SRA ON AA1.AA1_CDFUNC = SRA.RA_MAT
			 WHERE AA1.AA1_FILIAL = %xfilial:AA1%
			   AND SRA.RA_FILIAL = %xfilial:SRA%
			   AND AA1.%notDel%
			   AND SRA.%notDel% 
			   %exp:cSql%
			ORDER BY SRA.RA_NOME 

		EndSql

	END REPORT QUERY oReport:Section(1)

	//Define tamanho da regua de processamento
	oReport:SetMeter(QRY->(RecCount()))

	//Monta a primeira secao do relatorio
	oSection1:Init()
	oSection1:SetHeaderSection(.T.)

	dbSelectArea('QRY')

	//Pinta cada registro da query de busca no relatorio
	While QRY->(!Eof())
		For nX := 1 to LEN(aAusencias)
			ASIZE(aAusencias[nX],0)
		Next
		aAusencias := {}
		lContinua := .T.
		
		dbSelectArea('SRA')
		SRA->(dbSetOrder(1))
		SRA->(dbSeek(xFilial('SRA')+QRY->RA_MAT ))

		//Elimina funcionários demitidos
		If At570ChkDm(xFilial('SRA'), QRY->RA_MAT, MV_PAR01, MV_PAR02)
			lContinua := .F.
		EndIf
		
		If lContinua
			//Obtem a tabela de horarios padrao
			fTabTurno(@aHorPad)
			
			At570ChkAf(xFilial('SRA'), QRY->RA_MAT, MV_PAR01, MV_PAR02, .T., aAusencias)
			
			//Obtem o calendario RH do Atendente
			CriaCalend(	MV_PAR01		,; //01 -> Data Inicial do Periodo
				 			MV_PAR02		,; //02 -> Data Final do Periodo
				 			SRA->RA_TNOTRAB	,; //03 -> Turno Para a Montagem do Calendario
				 			SRA->RA_SEQTURN	,; //04 -> Sequencia Inicial para a Montagem Calendario
				 			aHorPad			,; //05 -> Array Tabela de Horario Padrao
				 			@aCalend		,; //06 -> Array com o Calendario de Marcacoes
				 			xFilial('SRA')	)  //07 -> Filial para a Montagem da Tabela de Horario
	
			//Para cada dia trabalhado do calendario, procuro evidencias na ABB			
			For nI := 1 to len(aCalend)
				lAusente := .F.
				
				//Controle para nao consultar a mesma Matricula e Data mais de 1 vez    	
				If cMatAnt == QRY->RA_MAT .and. dDataAnt == aCalend[nI,1]
					Loop
				Else
					cMatAnt := QRY->RA_MAT
					dDataAnt := aCalend[nI][1]
				EndIf
				 
				For nX := 1 to LEN(aAusencias)
					If ( aCalend[nI][1] >= STOD(aAusencias[nX][1]) .AND. aCalend[nI][1] <= STOD(aAusencias[nX][2]) )
						lAusente := .T.
						Exit
					EndIf
				Next
				
				If aCalend[nI][6] == 'S' .AND. !lAusente //Dia Trabalhado
					cQuery := " SELECT COUNT(*) AS TOTAL FROM " + RetSqlName("ABB") + " ABB "
					cQuery += " WHERE ABB.ABB_FILIAL = '" + xFilial('ABB') + "' "
					cQuery += " AND ABB.ABB_CODTEC = '" + QRY->AA1_CODTEC + "' "
					cQuery += " AND (ABB.ABB_DTINI = '" + DTOS(aCalend[nI,1]) + "' "
					cQuery += " OR ABB.ABB_DTFIM = '" + DTOS(aCalend[nI,1]) + "') "
					cQuery += " AND ABB.D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery( cQuery )                                  
					IIF(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
					TCQUERY cQuery NEW ALIAS ("TCQ")
					dbSelectArea('TCQ')
	
					If TCQ->TOTAL > 0
						//Tem Alocacao. Desconsidera!
						loop
					Else
						//Esta Ocioso!
						oSection1:Cell(STR0009):SetValue(QRY->RA_MAT)
						oSection1:Cell(STR0010):SetValue(QRY->AA1_CODTEC)
						oSection1:Cell(STR0011):SetValue(QRY->AA1_NOMTEC)
						oSection1:Cell(STR0012):SetValue(QRY->RA_SEXO)
						oSection1:Cell(STR0013):SetValue(aCalend[nI,1])
						oSection1:Cell(STR0014):SetValue(STR0015)
						oSection1:PrintLine()
					EndIf
	
					//botao cancelar
					If oReport:Cancel()
						Exit
					EndIf
				EndIf
				ASIZE(aCalend[nI],0) 
			Next nI
		EndIf
		
		//botao cancelar
		If oReport:Cancel()
			Exit
		EndIf

		//Incremento da regua
		oReport:IncMeter()

		//Proximo registro
		QRY->(dbSkip())
	EndDo

	QRY->(dbCloseArea())
	oSection1:Finish()
#ENDIF
RestArea(aArea)
Return
