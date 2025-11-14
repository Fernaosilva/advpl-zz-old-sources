#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    	³ GPATUCOP   ³ Autor ³ Marcelo Silveira        	      ³ Data ³19/02/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o 	³ Atualização de registros das tabelas RHO e RHP               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPATUCOP( )                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      	³ Generico                                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                  ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL         			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data     ³ Chamado		³ Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³M. Silveira  ³23/02/2015³TRQH50          ³Tratamento para funcionarios transferidos e³±±  
±±³             ³          ³                ³pequenas correcoes.                        ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function GPATUCOP()

	Local cCadastro		:= ""
	Local cDescricao	:= ""
	Local cPerg 		:= "GPECOP"
	Local nOpca			:= 0
	Local aSays			:= {}
	Local aButtons		:= {}
	Local bProcesso		:= { |oSelf| GPMProcessa(oSelf) }

	Private aTitle		:= {}
	Private aLog		:= {}
	Private aRoteiro 	:= {}
	Private lAbortPrint := .F.
	    
	cCadastro  := OemToAnsi("Atualização de dados das tabelas RHO e RHP ")
	cDescricao := OemToAnsi("Este Programa atualiza os registros das tabelas: ") + CRLF	+ ;
					OemToAnsi("RHO - Co-Participação e Reembolso e ") + CRLF + ;
					OemToAnsi("RHP - Histório de Co-participação e Reeembolso ") 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica existencia das tabelas RHO e RHP                      		    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cPaisLoc == 'BRA')

		lHasPlan := Sx2ChkTable( "RHR" ) .and. Sx2ChkTable( "RHO" )
		
		If !lHasPlan 		
			Aviso( "Atenção", "Não existem a(s) tabela(s): Co-Participação e Reembolso (RHO) e/ou Histórico de Co-Participação e Reembolso (RHP)" )
			Return
		EndIf

		gpAtuSX1(cPerg)
		
		Pergunte(cPerg,.F.)

		tNewProcess():New( "GPATUCOP", cCadastro, bProcesso, cDescricao, cPerg, , , , , .T., .T. )
		
	EndIf
	
Return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GPMProcessa	³Autor³  Marcelo Silveira ³ Data ³19/02/2015³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Rotina de Processamento.                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPATUCOP                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GPMProcessa(oSelf)

	Local cFilDe
	Local cFilAte
	Local cMatrDe
	Local cMatrAte
	Local cSituacao      
	Local nExistFld
	Local cField
	Local cDestField	
	Local cLog			:= ""
	Local cChave		:= ""
	Local cFil			:= ""
	Local cMat			:= ""
	Local nX			:= 0
	Local nT			:= 0
	Local nEsp1			:= 0
	Local nTamTransf	:= 0
	Local lFirst		:= .T.
	Local aTransf 		:= {}
	Local aStruRHO 		:= {}
	Local aStruRHP 		:= {}
	Local cAcessaSRA	:= &( " { || " + IF( Empty( cAcessaSRA := ChkRH( "GPATUCOP" , "SRA" , "2" ) ) , ".T." , cAcessaSRA ) + " } " )
	Local cAliasSRA		:= "SRA"
	Local cMesAno		:= GetMv("MV_FOLMES") 

	cFilDe		:=	mv_par01	//	Filial De
	cFilAte 	:=	mv_par02	//	Filial Ate
	cMatrDe 	:=	mv_par03	//	Matricula De
	cMatrAte	:=	mv_par04	//	Matricula Ate
	cSituacao	:=  mv_par05	//  Situacoes a serem Atualizadas

	DbSelectArea( "RHO" )
	DbSelectArea( "RHP" )
	aStruRHO := RHO->( dbStruct() )
	aStruRHP := RHP->( dbStruct() )

	oSelf:SetRegua1(SRA->(RecCount()))
	oSelf:SaveLog( "Atualização das tabelas: Co-Participação (RHO) e Histórico (RHP)" + " - " + "Inicio do processamento")

	// Filtrar os funcionarios que serao processados //
	dbSelectArea( "SRA" )
	dbSetOrder( 1 )
	dbSeek( cFilDe + cMatrDe , .T. )

	While (cAliasSRA)->( !Eof() )

		If oSelf:lEnd
			Break
		EndIf

		If Eof() .Or. ( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT > cFilAte + cMatrAte )
			Exit
		Endif

   		If ( (cAliasSRA)->RA_MAT < cMatrDe .or. (cAliasSRA)->RA_MAT > cMatrAte ) .or. !( (cAliasSRA)->RA_SITFOLH $ cSituacao )
			dbSelectArea(cAliasSRA)
			dbSkip()
			Loop
		EndIf
		
		oSelf:IncRegua1(OemToAnsi("Atualizando Dados...") + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME) //

		Begin Transaction

			DbSelectArea("RHO")
			DbSetOrder(1)
			If DbSeek( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT )
	
				While !Eof() .and. RHO->(RHO_FILIAL + RHO_MAT) == (cAliasSRA)->(RA_FILIAL + RA_MAT)
			
					//Atualiza periodos iguais ou menores que 01/2015, que foi a data que a rotina GPEM120 foi corrigida
					If !Empty(RHO->RHO_COMPPG) .And. ( RHO->RHO_COMPPG <= "201501" .And. RHO->RHO_COMPPG < cMesAno )

						//Filial e Matricula atual
						cFil := (cAliasSRA)->RA_FILIAL
						cMat := (cAliasSRA)->RA_MAT	
						
						//Verifica se o funcionario teve transferencias 
						If Empty( aTransf )
							fTransfAll(@aTransf,,Nil,.T.)
							nTamTransf	:= Len(aTransf)
						EndIf

						If nTamTransf > 0
							For nX := 1 To 	nTamTransf

								//Se houver transferencia considera o primeiro registro superior a competencia do pagamento
								//pois isso indica que ate aquele momento ele estava em outra filial ou matricula.
								If aTransf[nX, 12] > RHO->RHO_COMPPG
									cFil := aTransf[nX, 8]
									cMat := aTransf[nX, 9]

									//Se tiver mais de uma transferencia no mes considera a ultima
									If nX < nTamTransf .And. aTransf[nX, 12] <> aTransf[nX+1, 12]
										Exit
									EndIf
									
								EndIf
							Next nX	
						EndIf

						dDtPag := fBuscaDtPg( RHO->RHO_COMPPG, RHO_PD, cFil+cMat )
						                      
						If !Empty( dDtPag )
							
							DbSelectArea( "RHP" )
							RHP->( RecLock( "RHP" , .T. ) )
				
							RHP->RHP_DATPGT:= dDtPag
				
							For nT := 1 To Len( aStruRHO )
								cField := aStruRHO[nT, 1]
								cDestField 	:= "RHP" + Substr(cField, At("_", cField) )
								nExistFld 	:= aScan( aStruRHP, { |x| x[1] == cDestField }  )
								If nExistFld > 0  
									If cField == "RHO_FILIAL"
										RHP->( &cDestField ) := cFil
									ElseIf cField == "RHO_MAT"
										RHP->( &cDestField ) := cMat
									Else									
										RHP->( &cDestField ) := RHO->( &cField )
									EndIf									
								EndIf
							Next nT 
							RHP->( MsUnlock() )
							
							DbSelectArea( "RHO" )
							RHO->( RecLock( "RHO" , .F. ) )
							RHO->( dbDelete() )
							RHO->( MsUnlock() )

	    					If lFirst
		    					aAdd( aLog, "Filial        Matricula    Verba        Valor Func.       Valor Emp.      Compet. Pagto." )
								nEsp1  := 10-Len(SRA->RA_FILIAL)
		    					lFirst := .F.    						
	    					EndIf
		
							cLog := cFil + Space(nEsp1) + Space(4) + cMat + Space(8) + RHO->RHO_PD + Space(5) + Transform(RHO->RHO_VLRFUN,"999,999,999.99") + Space(3) + Transform(RHO->RHO_VLREMP,"999,999,999.99")  + Space(7) +  Right(RHO->RHO_COMPPG,2)+"/"+Left(RHO->RHO_COMPPG,4)
							aAdd( aLog, cLog )

						EndIF

					EndIf 
			
					RHO->( DbSkip() )
					
				EndDo
			
			EndIf
				
		End Transaction
		
		aTransf := Array(0)
       
    	dbSelectArea(cAliasSRA)
		(cAliasSRA)->(DbSkip())
	EndDo

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Apresenta o Log dos registros atualizados               ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aTitle := { "Registros atualizados na tabela RHP - Histórico de Co-Participação e Reeembolsos" }
	fMakeLog({aLog},aTitle,"GPATUCOP")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fBuscaDtPg     ºAutor  ³M. Silveira     º Data ³ 19/02/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca a data de pagamento de uma verba na tabela SRD        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fBuscaDtPg(cDtComp,cPD,cChave)

Local dDtPag	:= CtoD("//")
Local nUltDia	:= f_UltDia(CTOD("01/"+Right(cDtComp,2)+"/"+Left(cDtComp,4),"DDMMYY" ))
Local _aArea	:= GetArea()

DbSelectArea( "SRD" )
DbSetOrder( 1 )

If dbSeek( cChave + cDtComp + cPD )
	If Empty(SRD->RD_DATPGT)
		dDtPag	:= CtoD(StrZero(nUltDia,2)+"/"+Right(cDtComp,2)+"/"+Left(cDtComp,4), "DDMMYY" )
	Else
		dDtPag	:= SRD->RD_DATPGT
	Endif
EndIf

RestArea( _aArea )

Return(dDtPag)


/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³gpAtuSX1  ³ Autor ³M. Silveira            ³ Data ³19/02/2015³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Ajusta Perguntas 											³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function gpAtuSX1(cPerg)

Local aArea	:= GetArea()
Local aRegs	:= {}
Local i     := 0
Local j	    := 0

cPerg		:= PADR(cPerg, 6)

// Grupo/Ordem/Pergunta/Perg.SPA/Perg.ENG/Variavel/Tipo/Tamanho/Decimal/Presel														/GSC/Valid				/ Var01		/Def01/Def1.SPA/Def1.ENG	/Cnt01/ Var02/Def02/Def1.SPA/Def1.ENG/Cnt02/ Var03/Def03/Def1.SPA/Def1.ENG/Cnt03/ Var04/Def04/Def1.SPA/Def1.ENG/Cnt04/ Var05/Def05/Def1.SPA/Def1.ENG/Cnt05/ F3/PYME/GRPSXG/HELP/PICTURE/IDFIL
aAdd(aRegs, {cPerg, "01", "Filial De                ", "Filial De                		", ".", "mv_ch1", "C", FWGETTAMFILIAL, 0, 0, "G", ""				, "mv_par01", "", "", "", "01"			, ""	, ""	, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "XM0"	, "S", "033", ".RHFILDE.", "", ""})
aAdd(aRegs, {cPerg, "02", "Filial Ate               ", "Filial Ate               		", ".", "mv_ch2", "C", FWGETTAMFILIAL, 0, 0, "G", "NaoVazio()"		, "mv_par02", "", "", "", "01"			, ""	, ""	, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "XM0"	, "S", "033", ".RHFILAT.", "", ""})
aAdd(aRegs, {cPerg, "03", "Matricula De             ", "Matricula De             		", ".", "mv_ch3", "C", 06, 				0, 0, "G", ""				, "mv_par03", "", "", "", "0"			, ""	, ""	, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "SRA"	, "S", ""	, ".RHMATD.", "", ""})
aAdd(aRegs, {cPerg, "04", "Matricula Ate            ", "Matricula Ate            		", ".", "mv_ch4", "C", 06, 				0, 0, "G", "NaoVazio()"		, "mv_par04", "", "", "", "Z"			, ""	, ""	, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "SRA"	, "S", ""	, ".RHMATA.", "", ""})
aAdd(aRegs, {cPerg, "05", "Situação 	            ", "Situação                  		", ".", "mv_ch5", "C", 15, 				0, 0, "G", "fSituacao()"	, "mv_par05", "", "", "", " "			, ""	, ""	, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""		, "S", ""	, ".RHSITUA.", "", ""})

dbSelectArea("SX1")
SX1->( DbSetorder(1) )

If !SX1->(dbSeek(cPerg))
	For i := 1 to Len(aRegs)
		If	!SX1->(dbSeek(cPerg + aRegs[i, 2]))
			RecLock("SX1", .T.)
			For j := 1 to FCount()
				FieldPut(j, aRegs[i, j])
			Next
			MsUnlock("SX1")
		endif
	Next
EndIf
	
RestArea( aArea )

Return
