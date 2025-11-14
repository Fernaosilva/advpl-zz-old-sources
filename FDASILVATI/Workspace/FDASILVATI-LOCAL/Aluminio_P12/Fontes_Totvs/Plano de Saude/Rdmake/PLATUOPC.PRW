#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLATUOPC ³ Autor ³Geraldo Felix Junior    ³ Data ³ 16.02.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Atualiza os opc. dos   sub-contratos nas familias migradas.³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLBBUBAT()                                                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function PLATUOPC()                                       

LOCAL aRet := {}

If  ! msgyesno("Este programa ira copiar do subcontrato ou produto para a familia o opcionail informado no parametro!")
    return()
Endif    

AJUSTASX1()
If !Pergunte("PLOPCN")
    Return(.F.)
Endif

If MsgYesNo("Tem certeza que quer levar o opcional "+mv_par07+" do sub contrato / produto para as familias ?")		
	Processa( {|| aRet := PLOPCMOV() }, "Atualizando Opcionais...","",.T. )
Else
	MsgAlert("Precesso abortado")
Endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLOPCMOV  ºAutor  ³Geraldo Felix Juniorº Data ³  16/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/           
Static Function PLOPCMOV()
Local nCodFai	:= 0
Local aRet		:= {}
Local cSql		:= ''  
Local cMv_Par01	:= ".T."
Local cMv_Par02	:= ".T."

If !Empty(Mv_Par01)
	cMv_Par01 := "BA3->BA3_CODINT == mv_par01"
Endif
If !Empty(Mv_Par02)
	cMv_Par02 := "BA3->BA3_CODEMP == mv_par02"
Endif

ProcRegua( BA3->( RecCount() ) )
         
BA3->( dbSetorder(07) )
BA3->(DbSeek(xFilial("BA3") + AllTrim(mv_par01 + mv_par02 )))
While	BA3->( !Eof() ) .and.;
	BA3->BA3_FILIAL == xFilial("BA3") .and.;
	&cMv_Par01 .and.;
	&cMv_Par02
	
	IncProc("Atualizando Familia Empresa "+BA3->BA3_CODEMP + " - Matricula "+ BA3->BA3_MATRIC)
	
	If BA3->BA3_TIPOUS == '2' // Pessoa juridica
		If ! ( ( BA3->BA3_CONEMP >= mv_par03 .And. BA3->BA3_CONEMP <= mv_par04 ) .And. ;
			( BA3->BA3_SUBCON >= mv_par05 .And. BA3->BA3_SUBCON <= mv_par06 ) )
			BA3->(DbSkip())
			Loop
		Endif

		BHS->( dbSetorder(01) )
		If !BHS->( dbSeek(xFilial("BHS")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+;
			BA3_VERCON+BA3_SUBCON+BA3_VERSUB+;
			BA3_CODPLA+BA3_VERSAO)) )
			BA3->( dbSkip() )
			Loop
		Endif
	
		While !BHS->( Eof() ) .and. BHS->(BHS_CODINT+BHS_CODIGO+BHS_NUMCON+BHS_VERCON+BHS_SUBCON+BHS_VERSUB+BHS_CODPRO+BHS_VERPRO)==;
			BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+BA3_CODPLA+BA3_VERSAO)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Compara o codigo do opcional                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If !Empty(MV_PAR07) .and. BHS->BHS_CODPRO <> MV_PAR07
				BHS->( dbSkip() )
				Loop
			Endif
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o opcional...                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BF1->( dbSetorder(01) )
			If !BF1->( dbSeek(xFilial("BF1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+BHS->BHS_CODPLA) )
				BF1->( RecLock("BF1",.T.) )
					BF1->BF1_FILIAL := xFilial("BF1")
					BF1->BF1_CODEMP := BA3->BA3_CODEMP
					BF1->BF1_CODINT := BA3->BA3_CODINT
					BF1->BF1_MATRIC := BA3->BA3_MATRIC
					BF1->BF1_CODPRO := BHS->BHS_CODPLA
					BF1->BF1_VERSAO := BHS->BHS_VERPLA
					BF1->BF1_DATBAS	:= BA3->BA3_DATBAS
				BF1->( msUnlock() )
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava suas formas de cobranca...                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BHS->BHS_TIPVIN <> 'S'
					BJW->( dbSetorder(01) )
					If BJW->( dbSeek(xFilial("BK0")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+;
						BA3_VERCON+BA3_SUBCON+BA3_VERSUB+;
						BA3_CODPLA+BA3_VERSAO)          +;
						BHS->BHS_CODPLA+BHS->BHS_VERPLA ) )
			
						BK0->( dbSetorder(01) )
						If !BK0->( dbSeek(xFilial("BK0")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+;
							BHS->BHS_CODPLA+BHS->BHS_VERPLA ) )
						
							BK0->( RecLock("BK0", .T.) )
								BK0->BK0_FILIAL := xFilial("BK0")
								BK0->BK0_CODOPE := BA3->BA3_CODINT
								BK0->BK0_CODEMP := BA3->BA3_CODEMP
								BK0->BK0_MATRIC := BA3->BA3_MATRIC
								BK0->BK0_CODOPC := BJW->BJW_CODOPC
								BK0->BK0_VEROPC := BJW->BJW_VEROPC
								BK0->BK0_CODFOR := BJW->BJW_CODFOR
							BK0->( MsUnlock() )
							
							BA3->( RecLock("BA3", .F.) )
								BA3->BA3_FORCOP := BJW->BJW_CODFOR
							BA3->( MsUnlock() )
						Endif
			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Grava suas faixas de valores de cobranca...                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cSql := "SELECT * FROM "+RetSqlName("BBX")+" WHERE BBX_FILIAL = '"+xFilial("BBX")+"' "
						cSql += "AND BBX_CODIGO = '"+BA3->BA3_CODINT+BA3->BA3_CODEMP+"' "
						cSql += "AND BBX_NUMCON = '"+BA3->BA3_CONEMP+"' "
						cSql += "AND BBX_VERCON = '"+BA3->BA3_VERCON+"' "
						cSql += "AND BBX_SUBCON = '"+BA3->BA3_SUBCON+"' "
						cSql += "AND BBX_VERSUB = '"+BA3->BA3_VERSUB+"' "
						cSql += "AND BBX_CODPRO = '"+BA3->BA3_CODPLA+"' "
						cSql += "AND BBX_VERPRO = '"+BA3->BA3_VERSAO+"' "
						cSql += "AND BBX_CODOPC = '"+BJW->BJW_CODOPC+"' "
						cSql += "AND BBX_VEROPC = '"+BJW->BJW_VEROPC+"' "
						cSql += "AND BBX_CODFOR = '"+BJW->BJW_CODFOR+"' "
						cSql += "AND D_E_L_E_T_ <> '*' "
						PlsQuery(cSql, "TRB1")
			
						TRB1->( dbGotop())
						While !TRB1->( Eof() )
							If ! BBY->( dbSeek(xFilial("BBY")+BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_MATRIC+TRB1->BBX_CODOPC+TRB1->BBX_VEROPC+;
								TRB1->BBX_CODFOR+TRB1->BBX_CODFAI) )
								BBY->( RecLock("BBY", .T.) )
									BBY->BBY_FILIAL := xFilial("BBY")
									BBY->BBY_CODOPE := BA3->BA3_CODINT
									BBY->BBY_CODEMP := BA3->BA3_CODEMP
									BBY->BBY_MATRIC := BA3->BA3_MATRIC
									BBY->BBY_CODOPC := TRB1->BBX_CODOPC
									BBY->BBY_VEROPC := TRB1->BBX_VEROPC
									BBY->BBY_CODFOR := TRB1->BBX_CODFOR
									BBY->BBY_CODFAI	:= TRB1->BBX_CODFAI
									BBY->BBY_TIPUSR := TRB1->BBX_TIPUSR
									BBY->BBY_GRAUPA := TRB1->BBX_GRAUPA
									BBY->BBY_SEXO	:= TRB1->BBX_SEXO
									BBY->BBY_IDAINI	:= TRB1->BBX_IDAINI
									BBY->BBY_IDAFIN := TRB1->BBX_IDAFIN
									BBY->BBY_VALFAI := TRB1->BBX_VALFAI
									BBY->BBY_FAIFAM := TRB1->BBX_FAIFAM
									BBY->BBY_QTDMIN := TRB1->BBX_QTDMAX
									BBY->BBY_QTDMAX := TRB1->BBX_QTDMAX
									BBY->BBY_AUTOMA := '1'
									BBY->BBY_ANOMES	:= TRB1->BBX_ANOMES
									BBY->BBY_VLRANT := TRB1->BBX_VLRANT
								BBY->( msUnlock() )
							Endif
							TRB1->( dbSkip() )
						Enddo
						TRB1->( dbClosearea() )
			    	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Grava suas faixas de descontos de cobranca...                       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cSql := "SELECT * FROM "+RetSqlName("BGW")+" WHERE BGW_FILIAL = '"+xFilial("BGW")+"' "
						cSql += "AND BGW_CODIGO = '"+BA3->BA3_CODINT+BA3->BA3_CODEMP+"' "
						cSql += "AND BGW_NUMCON = '"+BA3->BA3_CONEMP+"' "
						cSql += "AND BGW_VERCON = '"+BA3->BA3_VERCON+"' "
						cSql += "AND BGW_SUBCON = '"+BA3->BA3_SUBCON+"' "
						cSql += "AND BGW_VERSUB = '"+BA3->BA3_VERSUB+"' "
						cSql += "AND BGW_CODPRO = '"+BA3->BA3_CODPLA+"' "
						cSql += "AND BGW_VERPRO = '"+BA3->BA3_VERSAO+"' "
						cSql += "AND BGW_CODOPC = '"+BJW->BJW_CODOPC+"' "
						cSql += "AND BGW_VEROPC = '"+BJW->BJW_VEROPC+"' "
						cSql += "AND BGW_CODFOR = '"+BJW->BJW_CODFOR+"' "
						cSql += "AND D_E_L_E_T_ <> '*' "
						PlsQuery(cSql, "TRB1")
					
						TRB1->( dbGotop())
						If ! BG0->( dbSeek(xFilial("BG0")+BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_MATRIC+TRB1->BGW_CODOPC+TRB1->BGW_VEROPC+;
							TRB1->BGW_CODFOR+TRB1->BGW_CODFAI) )
							While !TRB1->( Eof() )
								BG0->( RecLock("BG0", .T.) )
									BG0->BG0_FILIAL := xFilial("BG0")
									BG0->BG0_CODOPE := BA3->BA3_CODINT
									BG0->BG0_CODEMP := BA3->BA3_CODEMP
									BG0->BG0_MATRIC := BA3->BA3_MATRIC
									BG0->BG0_CODOPC := TRB1->BGW_CODOPC
									BG0->BG0_VEROPC := TRB1->BGW_VEROPC
									BG0->BG0_CODFOR := TRB1->BGW_CODFOR
									BG0->BG0_CODFAI	:= TRB1->BGW_CODFAI
									BG0->BG0_TIPUSR := TRB1->BGW_TIPUSR
									BG0->BG0_GRAUPA := TRB1->BGW_GRAUPA
									BG0->BG0_PERCEN := TRB1->BGW_PERCEN
									BG0->BG0_VALOR  := TRB1->BGW_VALOR
									BG0->BG0_QTDDE	:= TRB1->BGW_QTDDE
									BG0->BG0_QTDATE := TRB1->BGW_QTDATE
									BG0->BG0_TIPO	:= TRB1->BGW_TIPO
									BG0->BG0_AUTOMA := '1'
								BG0->( msUnlock() )
								TRB1->( dbSkip() )
							Enddo
						Endif
						TRB1->( dbClosearea() )
					Endif
				Endif
			Endif
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicia atualizacoes do usuario...                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BA1->( dbSetorder(02) )
			If BA1->(dbSeek(xFilial("BA1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC+GETMV("MV_PLCDTGP"))) )
				
				While !BA1->( Eof() ) .and. BA1->BA1_FILIAL == xFilial("BA1")  .and.;
					BA1->BA1_CODINT == BA3->BA3_CODINT .and.;
					BA1->BA1_CODEMP == BA3->BA3_CODEMP .and.;
					BA1->BA1_MATRIC == BA3->BA3_MATRIC
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Opcionais...                                                        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !BF4->( dbSeek(xFilial("BF4")+BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG+BHS->BHS_CODPLA) )
						
						BF4->( RecLock("BF4", .T.) )
							BF4->BF4_FILIAL := xFilial("BF1")
							BF4->BF4_CODEMP := BA3->BA3_CODEMP
							BF4->BF4_CODINT := BA3->BA3_CODINT
							BF4->BF4_MATRIC := BA3->BA3_MATRIC
							BF4->BF4_TIPREG := BA1->BA1_TIPREG
												
							BF4->BF4_DATBAS	:= BA3->BA3_DATBAS
							BF4->BF4_MOTBLO := BA3->BA3_MOTBLO
							BF4->BF4_DATBLO := BA3->BA3_DATBLO
            	        	
							BF4->BF4_CODPRO := BHS->BHS_CODPLA
							BF4->BF4_VERSAO := BHS->BHS_VERPLA
						
						BF4->( MsUnlock() )
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Suas formas de cobranca...                                          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If BHS->BHS_TIPVIN <> '1'
							BK0->( dbSetorder(01) )
							If BK0->( dbSeek(xFilial("BK0")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+;
							   BHS->BHS_CODPLA+BHS->BHS_VERPLA ) )					
						   
								BYX->( RecLock("BYX", .T.) )
									BYX->BYX_FILIAL := xFilial("BK0")
									BYX->BYX_CODOPE := BA3->BA3_CODINT
									BYX->BYX_CODEMP := BA3->BA3_CODEMP
									BYX->BYX_MATRIC := BA3->BA3_MATRIC
									BYX->BYX_CODOPC := BK0->BK0_CODOPC
									BYX->BYX_VEROPC := BK0->BK0_VEROPC
									BYX->BYX_CODFOR := BK0->BK0_CODFOR
									BYX->BYX_TIPREG := BA1->BA1_TIPREG
									BYX->BYX_RGIMP  := '1'
								BYX->( MsUnlock() )
					        		
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ A tabela de precos...                                               ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								cSql := "SELECT * FROM "+RetSqlName("BBY")+" WHERE BBY_FILIAL = '"+xFilial("BBY")+"' "
								cSql += "AND BBY_CODOPE = '"+BA1->BA1_CODINT+"' "
								cSql += "AND BBY_CODEMP = '"+BA1->BA1_CODEMP+"' "
								cSql += "AND BBY_MATRIC = '"+BA1->BA1_MATRIC+"' "
								cSql += "AND BBY_CODOPC = '"+BHS->BHS_CODPLA+"' "
								cSql += "AND BBY_VEROPC = '"+BHS->BHS_VERPLA+"' "
								cSql += "AND D_E_L_E_T_ <> '*' "
								PlsQuery(cSql, "TRB1")
							
								TRB1->( dbGotop() )
								While !TRB1->( Eof() )
									BZX->( RecLock("BZX", .T.) )
										BZX->BZX_FILIAL := xFilial("BK0")
										BZX->BZX_CODOPE := BA3->BA3_CODINT
										BZX->BZX_CODEMP := BA3->BA3_CODEMP
										BZX->BZX_MATRIC := BA3->BA3_MATRIC
										BZX->BZX_TIPREG := BA1->BA1_TIPREG
										BZX->BZX_CODOPC := TRB1->BBY_CODOPC
										BZX->BZX_VEROPC := TRB1->BBY_VEROPC
										BZX->BZX_CODFOR := TRB1->BBY_CODFOR
										BZX->BZX_VALFAI := TRB1->BBY_VALFAI
										BZX->BZX_IDAINI := TRB1->BBY_IDAINI
										BZX->BZX_IDAFIN := TRB1->BBY_IDAFIN
										BZX->BZX_RGIMP := '1'
										BZX->BZX_ANOMES := TRB1->BBY_ANOMES
										BZX->BZX_VLRANT := TRB1->BBY_VLRANT
										BZX->BZX_CODFAI := TRB1->BBY_CODFAI
									BZX->( MsUnlock() )
									TRB1->( dbSkip() )
								Enddo
								TRB1->( dbCloseArea() )
							Endif
						Endif
					Endif
					BA1->( dbSkip() )
				Enddo			
			Endif
			BHS->( dbSkip() )
		Enddo
	Elseif BA3->BA3_TIPOUS == '1' // Pessoa fisica
		If !( BA3->BA3_CONEMP >= mv_par03 .And. BA3->BA3_CONEMP <= mv_par04 )
			BA3->(DbSkip())
			Loop
		Endif	
		
		BT3->( dbSetorder(01) )
		If !BT3->( dbSeek(xFilial("BT3")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)) )
			BA3->( dbSkip() )
			Loop
		Endif
		
		While !BT3->( Eof() ) .and. BT3->(BT3_CODIGO+BT3_VERSAO) ==;
						 			 BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)
						 			 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Compara o codigo do opcional                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If !Empty(MV_PAR07) .and. BT3->BT3_CODPLA <> MV_PAR07
				BT3->( dbSkip() )
				Loop
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o opcional...                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BF1->( dbSetorder(01) )
			If !BF1->( dbSeek(xFilial("BF1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+BT3->BT3_CODPLA) )
				BF1->( RecLock("BF1",.T.) )
					BF1->BF1_FILIAL := xFilial("BF1")
					BF1->BF1_CODEMP := BA3->BA3_CODEMP
					BF1->BF1_CODINT := BA3->BA3_CODINT
					BF1->BF1_MATRIC := BA3->BA3_MATRIC
					BF1->BF1_CODPRO := BT3->BT3_CODPLA
					BF1->BF1_VERSAO := BT3->BT3_VERPLA
					BF1->BF1_DATBAS	:= BA3->BA3_DATBAS
				BF1->( msUnlock() )
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava suas formas de cobranca...                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BT3->BT3_TIPVIN <> '1' 
					BT3->( dbSetorder(01) )
					If BJY->( dbSeek(xFilial("BJY")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)+;
						BT3->BT3_CODPLA+BT3->BT3_VERPLA) )
						
						BK0->( dbSetorder(01) )
						If !BK0->( dbSeek(xFilial("BK0")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+;
							BT3->BT3_CODPLA+BT3->BT3_VERPLA ) )
						
							BK0->( RecLock("BK0", .T.) )
								BK0->BK0_FILIAL := xFilial("BK0")
								BK0->BK0_CODOPE := BA3->BA3_CODINT
								BK0->BK0_CODEMP := BA3->BA3_CODEMP
								BK0->BK0_MATRIC := BA3->BA3_MATRIC
								BK0->BK0_CODOPC := BJY->BJY_CODOPC
								BK0->BK0_VEROPC := BJY->BJY_VEROPC
								BK0->BK0_CODFOR := BJY->BJY_CODFOR
							BK0->( MsUnlock() )
							
							BA3->( RecLock("BA3", .F.) )
								BA3->BA3_FORCOP := BJY->BJY_CODFOR
							BA3->( MsUnlock() )
						Endif
			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Grava suas faixas de valores de cobranca...                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cSql := "SELECT * FROM "+RetSqlName("BBV")+" WHERE BBV_FILIAL = '"+xFilial("BBV")+"' "
						cSql += "AND BBV_CODIGO = '"+BA3->BA3_CODINT+BA3->BA3_CODPLA+"' "
						cSql += "AND BBV_VERSAO = '"+BA3->BA3_VERSAO+"' "
						cSql += "AND BBV_CODOPC = '"+BJY->BJY_CODOPC+"' "
						cSql += "AND BBV_VEROPC = '"+BJY->BJY_VEROPC+"' "
						cSql += "AND BBV_CODFOR = '"+BJY->BJY_CODFOR+"' "
						cSql += "AND D_E_L_E_T_ <> '*' "
						PlsQuery(cSql, "TRB1")
			
						TRB1->( dbGotop())
						While !TRB1->( Eof() )
							If ! BBY->( dbSeek(xFilial("BBY")+BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_MATRIC+TRB1->BBV_CODOPC+TRB1->BBV_VEROPC+;
								TRB1->BBV_CODFOR+TRB1->BBV_CODFAI) )
								BBY->( RecLock("BBY", .T.) )
									BBY->BBY_FILIAL := xFilial("BBY")
									BBY->BBY_CODOPE := BA3->BA3_CODINT
									BBY->BBY_CODEMP := BA3->BA3_CODEMP
									BBY->BBY_MATRIC := BA3->BA3_MATRIC
									BBY->BBY_CODOPC := TRB1->BBV_CODOPC
									BBY->BBY_VEROPC := TRB1->BBV_VEROPC
									BBY->BBY_CODFOR := TRB1->BBV_CODFOR
									BBY->BBY_CODFAI	:= TRB1->BBV_CODFAI
									BBY->BBY_TIPUSR := TRB1->BBV_TIPUSR
									BBY->BBY_GRAUPA := TRB1->BBV_GRAUPA
									BBY->BBY_SEXO	:= TRB1->BBV_SEXO
									BBY->BBY_IDAINI	:= TRB1->BBV_IDAINI
									BBY->BBY_IDAFIN := TRB1->BBV_IDAFIN
									BBY->BBY_VALFAI := TRB1->BBV_VALFAI
									BBY->BBY_FAIFAM := TRB1->BBV_FAIFAM
									BBY->BBY_QTDMIN := TRB1->BBV_QTDMAX
									BBY->BBY_QTDMAX := TRB1->BBV_QTDMAX
									BBY->BBY_AUTOMA := '1'
									BBY->BBY_ANOMES	:= TRB1->BBV_ANOMES
									BBY->BBY_VLRANT := TRB1->BBV_VLRANT
								BBY->( msUnlock() )
							Endif
							TRB1->( dbSkip() )
						Enddo
						TRB1->( dbClosearea() )
			    	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Grava suas faixas de descontos de cobranca...                       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cSql := "SELECT * FROM "+RetSqlName("BFW")+" WHERE BFW_FILIAL = '"+xFilial("BFW")+"' "
						cSql += "AND BFW_CODIGO = '"+BA3->BA3_CODINT+BA3->BA3_CODPLA+"' "
						cSql += "AND BFW_VERSAO = '"+BA3->BA3_VERSAO+"' "
						cSql += "AND BFW_CODOPC = '"+BJY->BJY_CODOPC+"' "
						cSql += "AND BFW_VEROPC = '"+BJY->BJY_VEROPC+"' "
						cSql += "AND BFW_CODFOR = '"+BJY->BJY_CODFOR+"' "
						cSql += "AND D_E_L_E_T_ <> '*' "
						PlsQuery(cSql, "TRB1")
					
						TRB1->( dbGotop())
						If ! BG0->( dbSeek(xFilial("BG0")+BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_MATRIC+TRB1->BFW_CODOPC+TRB1->BFW_VEROPC+;
							TRB1->BFW_CODFOR+TRB1->BFW_CODFAI) )
							While !TRB1->( Eof() )
								BG0->( RecLock("BG0", .T.) )
									BG0->BG0_FILIAL := xFilial("BG0")
									BG0->BG0_CODOPE := BA3->BA3_CODINT
									BG0->BG0_CODEMP := BA3->BA3_CODEMP
									BG0->BG0_MATRIC := BA3->BA3_MATRIC
									BG0->BG0_CODOPC := TRB1->BFW_CODOPC
									BG0->BG0_VEROPC := TRB1->BFW_VEROPC
									BG0->BG0_CODFOR := TRB1->BFW_CODFOR
									BG0->BG0_CODFAI	:= TRB1->BFW_CODFAI
									BG0->BG0_TIPUSR := TRB1->BFW_TIPUSR
									BG0->BG0_GRAUPA := TRB1->BFW_GRAUPA
									BG0->BG0_PERCEN := TRB1->BFW_PERCEN
									BG0->BG0_VALOR  := TRB1->BFW_VALOR
									BG0->BG0_QTDDE	:= TRB1->BFW_QTDDE
									BG0->BG0_QTDATE := TRB1->BFW_QTDATE
									BG0->BG0_TIPO	:= TRB1->BFW_TIPO
									BG0->BG0_AUTOMA := '1'
								BG0->( msUnlock() )
								TRB1->( dbSkip() )
							Enddo
						Endif
						TRB1->( dbClosearea() )
					Endif
				Endif
			Endif
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicia atualizacoes do usuario...                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BA1->( dbSetorder(02) )
			If BA1->(dbSeek(xFilial("BA1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC+"00")) )
				
				While !BA1->( Eof() ) .and. BA1->BA1_FILIAL == xFilial("BA1")  .and.;
					BA1->BA1_CODINT == BA3->BA3_CODINT .and.;
					BA1->BA1_CODEMP == BA3->BA3_CODEMP .and.;
					BA1->BA1_MATRIC == BA3->BA3_MATRIC
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Opcionais...                                                        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !BF4->( dbSeek(xFilial("BF4")+BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG+BT3->BT3_CODPLA) )
						
						BF4->( RecLock("BF4", .T.) )
							BF4->BF4_FILIAL := xFilial("BF1")
							BF4->BF4_CODEMP := BA3->BA3_CODEMP
							BF4->BF4_CODINT := BA3->BA3_CODINT
							BF4->BF4_MATRIC := BA3->BA3_MATRIC
							BF4->BF4_TIPREG := BA1->BA1_TIPREG
												
							BF4->BF4_DATBAS	:= BA3->BA3_DATBAS
							BF4->BF4_MOTBLO := BA3->BA3_MOTBLO
							BF4->BF4_DATBLO := BA3->BA3_DATBLO
            	        	
							BF4->BF4_CODPRO := BT3->BT3_CODPLA
							BF4->BF4_VERSAO := BT3->BT3_VERPLA
						
						BF4->( MsUnlock() )
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Suas formas de cobranca...                                          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If BT3->BT3_TIPVIN <> '1'
							BK0->( dbSetorder(01) )
							If BK0->( dbSeek(xFilial("BK0")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+;
							   BT3->BT3_CODPLA+BT3->BT3_VERPLA) )
						   
								BYX->( RecLock("BYX", .T.) )
									BYX->BYX_FILIAL := xFilial("BK0")
									BYX->BYX_CODOPE := BA3->BA3_CODINT
									BYX->BYX_CODEMP := BA3->BA3_CODEMP
									BYX->BYX_MATRIC := BA3->BA3_MATRIC
									BYX->BYX_CODOPC := BK0->BK0_CODOPC
									BYX->BYX_VEROPC := BK0->BK0_VEROPC
									BYX->BYX_CODFOR := BK0->BK0_CODFOR
									BYX->BYX_TIPREG := BA1->BA1_TIPREG
									BYX->BYX_RGIMP  := '1'
								BYX->( MsUnlock() )
					        		
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ A tabela de precos...                                               ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								cSql := "SELECT * FROM "+RetSqlName("BBY")+" WHERE BBY_FILIAL = '"+xFilial("BBY")+"' "
								cSql += "AND BBY_CODOPE = '"+BA1->BA1_CODINT+"' "
								cSql += "AND BBY_CODEMP = '"+BA1->BA1_CODEMP+"' "
								cSql += "AND BBY_MATRIC = '"+BA1->BA1_MATRIC+"' "
								cSql += "AND BBY_CODOPC = '"+BT3->BT3_CODPLA+"' "
								cSql += "AND BBY_VEROPC = '"+BT3->BT3_VERPLA+"' "
								cSql += "AND D_E_L_E_T_ <> '*' "
								PlsQuery(cSql, "TRB1")
							
								TRB1->( dbGotop() )
								While !TRB1->( Eof() )
									BZX->( RecLock("BZX", .T.) )
										BZX->BZX_FILIAL := xFilial("BK0")
										BZX->BZX_CODOPE := BA3->BA3_CODINT
										BZX->BZX_CODEMP := BA3->BA3_CODEMP
										BZX->BZX_MATRIC := BA3->BA3_MATRIC
										BZX->BZX_TIPREG := BA1->BA1_TIPREG
										BZX->BZX_CODOPC := TRB1->BBY_CODOPC
										BZX->BZX_VEROPC := TRB1->BBY_VEROPC
										BZX->BZX_CODFOR := TRB1->BBY_CODFOR
										BZX->BZX_VALFAI := TRB1->BBY_VALFAI
										BZX->BZX_IDAINI := TRB1->BBY_IDAINI
										BZX->BZX_IDAFIN := TRB1->BBY_IDAFIN
										BZX->BZX_RGIMP := '1'
										BZX->BZX_ANOMES := TRB1->BBY_ANOMES
										BZX->BZX_VLRANT := TRB1->BBY_VLRANT
										BZX->BZX_CODFAI := TRB1->BBY_CODFAI
									BZX->( MsUnlock() )
									TRB1->( dbSkip() )
								Enddo
								TRB1->( dbCloseArea() )
							Endif
						Endif
					Endif
					BA1->( dbSkip() )
				Enddo			
			Endif
			BT3->( dbSkip() )
		Enddo
	Endif
	BA3->( dbSkip() )
Enddo

Return(aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASX1 ºAutor  ³Geraldo Felix Juniorº Data ³  05/27/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o pergunte padrao                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AJUSTASX1()
Local aRegs	:=	{}
Local cPerg	:=	'PL775'

aadd(aRegs,{"PLOPCN","01","Oper. (branco todos)","","","mv_ch1","C", 4,0,0,"G","","mv_par01","","","","001","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLOPCN","02","Grupo (branco todos)","","","mv_ch2","C", 4,0,0,"G","","mv_par02","","","","001","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLOPCN","03","Contrato de         ","","","mv_ch3","C",12,0,0,"G","","mv_par03","","","","001","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLOPCN","04","Contrato ate        ","","","mv_ch4","C",12,0,0,"G","","mv_par04","","","","001","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLOPCN","05","Subcontrato de      ","","","mv_ch5","C", 9,0,0,"G","","mv_par05","","","","001","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLOPCN","06","Subcontrato Ate     ","","","mv_ch6","C", 9,0,0,"G","","mv_par06","","","","001","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLOPCN","07","Codigo do Opcional  ","","","mv_ch7","C", 4,0,0,"G","","mv_par07","","","","001","","","","","","","","","","","","","","","","","","","","","",""})

SX1->( dbSetorder(01) )
If !SX1->( dbSeek('PLOPCN07') )
	SX1->( dbSeek('PLOPCN') )
	While !SX1->( Eof() ) .and. SX1->X1_GRUPO == 'PLOPCN'
		SX1->( RecLock("SX1", .F.) )
			SX1->( dbDelete() )
		SX1->( MsUnlock() )
		SX1->( dbSKip() )
	Enddo
Endif

PlsVldPerg( aRegs )

Return()


