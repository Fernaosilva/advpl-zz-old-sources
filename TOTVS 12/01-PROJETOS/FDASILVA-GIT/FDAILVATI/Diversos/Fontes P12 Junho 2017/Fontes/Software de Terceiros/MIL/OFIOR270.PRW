// ษออออออออหออออออออป
// บ Versao บ 31     บ
// ศออออออออสออออออออผ

#include "ofior270.ch"
#Include "protheus.ch"
#Include "Fileio.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ OFIOR270 ณ Autor ณ Fabio                 ณ Data ณ 27/11/00 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Analise do Mecanico                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function OFIOR270

Local cDesc1	  := STR0001 //"Analise do Produtivo"
Local cDesc2 	  := ""
Local cDesc3 	  := ""
Local cAlias	  := "VO4"
Local aRegistros := {}

Private nLin     := 1
Private aPag     := 1
Private nIte     := 1
Private aReturn  := { STR0002, 1,STR0003, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cTamanho := "G"           // P/M/G
Private Limite   := 220           // 80/132/220
//Private m_Pag    := 1
Private aOrdem   := {}           // Ordem do Relatorio
Private cTitulo  := STR0001 //"Analise do Produtivo"
//Private ctamanho := "P"
Private cNomProg := "OFIOR270"
Private cNomeRel := "OFIOR270"
Private nLastKey := 0
Private cPerg    := "OFR270" 
Private cAliasVAI:= "SQLVAI"
Private cAliasVOE:= "SQLVOE"
Private nCont := 1
Private nHrsDisp := 0
Private nAprov   := 0 
Private nProdut := 0
Private nTmpDisp := 0
Private nHrsExt  := 0
Private nHEfTot  := 0
Private nTmpTra  := 0
Private nTmpVen  := 0
Private nTmpPed  := 0
Private nTmpHExt:= 0
Private nEfic   := 0
Private aExpXLS  := {}
Private aExpXLST := {}

ValidPerga()
//if !PERGUNTE("OFR270")
//   Return
//Endif

cNomeRel:=SetPrint(cAlias,cNomeRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,,cTamanho)

If nLastKey == 27
	Return
Endif

PERGUNTE("OFR270",.f.)

SetDefault(aReturn,cAlias)

RptStatus( { |lEnd| ImpOR270(@lEnd,cNomeRel,cAlias) } , cTitulo )

if mv_par12 <> 3
	If aReturn[5] == 1
		
		OurSpool( cNomeRel )
		
	EndIf
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpOR270  บAutor  ณFabio               บ Data ณ  11/13/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime Analise do Mecanico                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ImpOR270(lEnd,wNRel,cAlias)

Local nLin := 1, nPos := 0 , nTotTra := 0 , nTotpad := 0 , nTotVen := 0 , nPosC := 0, nPosL := 0, nPosN := 0
Local cStatus   := ""
Local aNumSer   := {}
Local aCodSer   := {}
Local aTotal    := {}
Local dDatRef   := {}
Local cNosNum   := "", cTipTem := "", cCodSer := "", cCodPro := "", nTpoTraUni := 0, nTpoTraTot := 0, nTpoExt := 0, nPercPad := 0, nRecVO4 := 0
Local lFilEscala:= .f.
Local nIniHora  := 0
Local nFinHora  := 0
Local lSomaHDisp:=.t.
Local nTp       := 0
Local cAliasVO4 := "SQLVO4"
Local cAreaVO4  := "TMPVO4"
Local lContinua := .f.
Local nCont   := 0
Local aFilAtu := FWArrFilAtu()
Local aSM0    := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. )
Local cBkpFilAnt := cFilAnt
Local	cX2ModoVAI := ""       
Local lProFil := VAI->(FieldPos("VAI_PROFIL")) > 0

Private cTamanho := "G"           // P/M/G
Private Limite   := 220           // 80/132/220
Private m_Pag    := 1
Private aOrdem   := {}           // Ordem do Relatorio
Private cTitulo  := STR0001 //"Analise do Mecanico"
//Private ctamanho := "P"

Private aDadosMec := {}

SX2->(DBSetOrder(1))
If SX2->(DBSeek("VAI"))
	cX2ModoVAI := SX2->X2_MODO
Endif

Set Printer to &cNomeRel
Set Printer On
Set Device  to Printer

&& Inicio do levantamento e impressao
If FunName() == "OFIOR270"
	SetRegua( VAI->(RecCount()) * (MV_PAR03 - MV_PAR02) )
Endif

aTotal := {}
aAdd( aTotal , { 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )

For nCont := 1 to Len(aSM0)
	cFilAnt := aSM0[nCont]

	if aSM0[nCont] < MV_PAR10 .OR. aSM0[nCont] > MV_PAR11
		Loop
	Endif
	
	cQuery := "SELECT VAI.VAI_CODTEC,VAI.VAI_DATDEM,VAI.VAI_FUNCAO,"
	if lProFil 
		cQuery += "VAI.VAI_PROFIL,"
	Endif	
	cQuery += "VAI.VAI_NOMTEC,VAI.VAI_FUNPRO,VAI.VAI_FILPRO FROM "+RetSqlName("VAI")+" VAI "
	cQuery += "WHERE VAI.VAI_FILIAL='"+xFilial("VAI")+"'"
	If !Empty(MV_PAR04)
		cQuery += " AND VAI.VAI_CODTEC = '"+MV_PAR04+"'"
	Endif
	cQuery += " AND VAI.VAI_FUNPRO = '1' AND (VAI.VAI_DATDEM = '        ' OR VAI.VAI_DATDEM >= '"+dtos(MV_PAR02)+"')"
	cQuery += " AND VAI.D_E_L_E_T_=' ' ORDER BY VAI.VAI_CODTEC"
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasVAI,.T.,.T.)
	

	Do While !( cAliasVAI )->( Eof() )

		if lProFil
			If !Empty(MV_PAR10) .or. !Empty(MV_PAR11)
				if ( cAliasVAI )->VAI_PROFIL = "1" 
					if ( cAliasVAI )->VAI_FILPRO < MV_PAR10 .OR. ( cAliasVAI )->VAI_FILPRO > MV_PAR11
						dbSelectArea(cAliasVAI)
						( cAliasVAI )->(dbSkip())
						Loop
					Endif					
				Elseif ( cAliasVAI )->VAI_FILPRO <> cFilAnt       
					dbSelectArea(cAliasVAI)
					( cAliasVAI )->(dbSkip())
					Loop
				Endif
			Endif
		Else
			If !Empty(MV_PAR10) .or. !Empty(MV_PAR11)
				if ( cAliasVAI )->VAI_FILPRO <= MV_PAR10 .OR. ( cAliasVAI )->VAI_FILPRO >= MV_PAR11
					dbSelectArea(cAliasVAI)
					( cAliasVAI )->(dbSkip())
					Loop
				Endif					
			Endif
		Endif
		
		aDadosMec := {}
		aNumSer   := {}
		nTotPad   := 0
		nTotVen   := 0
		nTotTra   := 0
		lFilEscala:= .f.
		
		aAdd( aDadosMec , { "T" , ( cAliasVAI )->VAI_CODTEC , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , CtoD ("  /  /  ") , 0 , 0 } )
		
		For dDatRef := MV_PAR02 to MV_PAR03
		
			&& Filtra relatorio por escala do produtivo
         If Select( cAliasVOE ) > 0
         	( cAliasVOE )->(DbCloseArea())
         EndIf
			cQuery := " SELECT VOE_CODPER "
			cQuery += " FROM " + RetSqlName("VOE") + " VOE "
			cQuery += " WHERE  VOE.VOE_FILIAL = '" + xFilial("VOE") + "' AND VOE.VOE_CODPRO = '" + ( cAliasVAI )->VAI_CODTEC + "' AND "
			cQuery += "		    VOE.VOE_DATESC <= '"+ Dtos(dDatRef)  + "' " 
			If !Empty(MV_PAR09)
				cQuery += " AND VOE.VOE_CODPER = '" + MV_PAR09 + "' "
			EndIf		
			cQuery += "AND VOE.D_E_L_E_T_=' ' ORDER BY VOE.VOE_DATESC DESC "
			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery),cAliasVOE,.T.,.T.)		
      

			If ( cAliasVOE )->(Eof())
				( cAliasVOE )->(DbCloseArea())
				Loop
			Else
				lFilEscala := .t.
			EndIf		


			&& Monta esquema para periodo noturno.
			nIniHora := 0
			nFinHora := 2359
			if (dDatRef == dDatabase)
				nFinHora := VAL(Left(TIME(),2)+Subs(TIME(),4,2))
			endif
			lSomaHDisp:=.t.
		
			DbSelectArea("VOH")
			DbSetOrder(1)
			If DbSeek(xFilial("VOH")+( cAliasVOE )->VOE_CODPER)
			
				If VOH->VOH_INIPER > VOH->VOH_FINPER
				
					If dDatRef == MV_PAR02
						nIniHora := VOH->VOH_INIPER
						nFinHora := 2359
					ElseIf dDatRef == MV_PAR03
						nIniHora := 0
						nFinHora := VOH->VOH_FINPER
						//						If (MV_PAR02+1) == MV_PAR03
						//							lSomaHDisp:=.f.
						//						EndIf
					EndIf
				
				EndIf
			
			EndIf
		
			If lSomaHDisp 
				aDadosMec[1,03] += FS_OR270CALTEM(( cAliasVAI )->VAI_CODTEC,dDatRef,"0",nIniHora,nFinHora)      // Horas Disponiveis
			EndIf
			aDadosMec[1,04] += FS_OR270CALTEM(( cAliasVAI )->VAI_CODTEC,dDatRef,"4",nIniHora,nFinHora)      // Horas Ausentes
			aDadosMec[1,23] += FS_OR270CALTEM(( cAliasVAI )->VAI_CODTEC,dDatRef,"9",nIniHora,nFinHora)     // Estoque de Horas Nao Liberadas
			aDadosMec[1,24] += FS_OR270CALTEM(( cAliasVAI )->VAI_CODTEC,dDatRef,"A",nIniHora,nFinHora)     // Estoque de Horas Liberadas
			
			cQuery := "SELECT VO4.R_E_C_N_O_ VO4RECNO FROM "+RetSqlName("VO4")+" VO4 "
			cQuery += "WHERE VO4.VO4_FILIAL='"+xFilial("VO4")+"' AND VO4.VO4_CODPRO  = '"+( cAliasVAI )->VAI_CODTEC+"'"
			If MV_PAR15 == 1 // Considera Data de Apontamento
				cQuery += " AND VO4.VO4_DATINI = '"+Dtos(dDatRef)+"'"
				If !Empty( ( cAliasVAI )->VAI_DATDEM )
					cQuery += " AND VO4.VO4_DATINI <= '"+( cAliasVAI )->VAI_DATDEM+"'"
				Endif
			ElseIf MV_PAR15 == 2 // Considera Data de Fechamento
				cQuery += " AND VO4.VO4_DATFEC = '"+Dtos(dDatRef)+"'"
			Endif
			If ( MV_PAR08 == 2 ) // Status de OS Aberta
				cQuery += " AND VO4.VO4_DATDIS = ' '"
				cQuery += " AND VO4.VO4_DATFEC = ' '"
				cQuery += " AND VO4.VO4_DATCAN = ' '"
			ElseIf ( MV_PAR08 == 3 ) // Status de OS Liberada
				cQuery += " AND VO4.VO4_DATDIS <> ' '"
				cQuery += " AND VO4.VO4_DATFEC = ' '"
				cQuery += " AND VO4.VO4_DATCAN = ' '"
			ElseIf ( MV_PAR08 == 4 ) // Status de OS Fechada
				cQuery += " AND VO4.VO4_DATFEC <> ' '"
				cQuery += " AND VO4.VO4_DATCAN = ' '"
			ElseIf ( MV_PAR08 == 5 ) // Status de OS Cancelada
				cQuery += " AND VO4.VO4_DATCAN <> ' '"
			Endif
			
			cQuery += " AND VO4.D_E_L_E_T_=' ' ORDER BY VO4.VO4_CODPRO"
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasVO4,.T.,.T.)

			Do While !( cAliasVO4 )->( Eof() )
		         
				DbSelectArea("VO4")
				dbgoto( ( cAliasVO4 )->( VO4RECNO ) )

				If MV_PAR15 == 2 // Considera Data de Fechamento
					lContinua := .t.
				ElseIf MV_PAR15 == 1 // Considera Data de Apontamento
					lContinua := ( VO4->VO4_HORINI >= nIniHora .And. VO4->VO4_HORINI <= nFinHora )
				Endif
			
				If lContinua
				
					cStatus := FS_VERSTA()
					If ( MV_PAR08 == 2 .and. cStatus != "A" ) ;
						.Or. ( MV_PAR08 == 3 .and. cStatus != "D" ) ;
						.Or. ( MV_PAR08 == 4 .and. cStatus != "F" ) ;
						.Or. ( MV_PAR08 == 5 .and. cStatus != "C" )
						DbSelectArea("VO4")
						DbSetOrder(2)
						DbSkip()
						Loop
					EndIf
				
					DbSelectArea("VO2")
					DbSetOrder(2)
					DbSeek( xFilial("VO2") + VO4->VO4_NOSNUM )
					
					DbSelectArea("VO1")
					DbSetOrder(1)
					DbSeek( xFilial("VO1") + VO2->VO2_NUMOSV )
					
					DbSelectArea("VV1")
					DbSetOrder(1)
					DbSeek(xFilial("VV1") + VO1->VO1_CHAINT )
					
					DbSelectArea("VO6")
					DbSetOrder(2)
					DbSeek( xFilial("VO6") + VV1->VV1_CODMAR + VO4->VO4_CODSER )
					
					// Levanta Totais por Tipo de Servico
					nPos := 0
					If MV_PAR06 == 1
						If Empty(VO4->VO4_DATCAN)
							dbSelectArea( "VOK" )
							dbSetOrder(1)
							dbSeek( xFilial("VOK") + VO4->VO4_TIPSER )
							nPos := aScan(aNumSer, {|x| x[1] == VO4->VO4_TIPSER})
							If nPos == 0
								aAdd(aNumSer,{VO4->VO4_TIPSER,VOK->VOK_DESSER,VO4->VO4_TEMPAD,VO4->VO4_TEMTRA,.f.})
								IF VO4->VO4_HOREXT $ "OE"
									nTotTra += VO4->VO4_TEMTRA 
								ENDIF
							Else
								aNumSer[nPos,04] += VO4->VO4_TEMTRA
								IF VO4->VO4_HOREXT $ "OE"
									nTotTra          += VO4->VO4_TEMTRA
								ENDIF
							EndIf
							
						EndIf
						
					EndIf
				
					If ( Len(aCodSer) == 0 .Or. ( nPosC := aScan(aCodSer, {|x| x[1]+x[2]+x[3]+x[4]+x[5] == VO1->VO1_NUMOSV+VO4->VO4_TIPTEM+VO4->VO4_TIPSER+VO4->VO4_CODSER+VO4->VO4_CODPRO}) ) == 0 )
					
						If VO4->VO4_NOSNUM != "99999999" //Ausencias
					
							&& Levanta a quantidade de produtivo que trabalho no servico.
							cNosNum    := VO4->VO4_NOSNUM
							cTipTem    := VO4->VO4_TIPTEM
							cCodSer    := VO4->VO4_CODSER
							cCodPro    := VO4->VO4_CODPRO
							nTpoTraTot := 0
							nTpoTraUni := 0
							nTpoTraFor := 0
						   
							cQuery := " SELECT VO4_TEMTRA, VO4_DATFIN, VO4_CODPRO "
							cQuery += " FROM " + RetSqlName("VO4") + " VO4 "
							cQuery += " WHERE VO4_FILIAL = '" + xFilial("VO4") + "' AND VO4_NOSNUM = '" + cNosNum + "' AND "
							cQuery += "			VO4_TIPTEM = '" + cTipTem + "' AND VO4_CODSER = '" + cCodSer + "' AND "
							cQuery += "			VO4.D_E_L_E_T_ = ' ' "
							dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAreaVO4,.T.,.T.)
							
							Do While !( cAreaVO4 )->( Eof() )							
							
								&& Tempo trabalhado de todos os produtivos
								nTpoTraTot += ( cAreaVO4 )->VO4_TEMTRA
						
								&& Tempo trabalhado do produtivo
								If ( cAreaVO4 )->VO4_CODPRO == cCodPro
															
									If MV_PAR15 == 1 // Considera Data de Apontamento
										if Stod( ( cAreaVO4 )->VO4_DATFIN ) < MV_PAR02 .OR. Stod( ( cAreaVO4 )->VO4_DATFIN ) > MV_PAR03
											nTpoTraFor +=( cAreaVO4 )->VO4_TEMTRA
										endif
										nTpoTraUni += ( cAreaVO4 )->VO4_TEMTRA
									Elseif MV_PAR15 == 2 // Considera Data de Fechamento
										nTpoTraUni += ( cAreaVO4 )->VO4_TEMTRA
									Endif
						   	EndIf 							

								(cAreaVO4)->(DbSkip())

							EndDo
							( cAreaVO4 )->(DbCloseArea())
							DbSelectArea("VO4")
							

							nPercPad := ( (nTpoTraUni-nTpoTraFor) / nTpoTraTot )
					
							aAdd(aCodSer,{VO1->VO1_NUMOSV,VO4->VO4_TIPTEM,VO4->VO4_TIPSER,VO4->VO4_CODSER,VO4->VO4_CODPRO, nPercPad,  })
							nPosC := Len(aCodSer)
						
							If nPos # 0 .And. nPos <= Len(aNumSer)
								aNumSer[nPos,03] += ( VO4->VO4_TEMPAD * aCodSer[nPosC,6] )
							EndIf
							if nPos == 0 .and. Len(aNumSer) > 0 .and. aNumSer[Len(aNumSer),5] == .f.
								aNumSer[Len(aNumSer),03] = aNumSer[Len(aNumSer),03] * aCodSer[nPosC,6]
								aNumSer[Len(aNumSer),5] = .t.
							endif
						
							nTotPad           += ( VO4->VO4_TEMPAD * aCodSer[nPosC,6] )
							nTotVen           += VO4->VO4_TEMVEN
						Else
							aAdd(aCodSer,{VO1->VO1_NUMOSV,VO4->VO4_TIPTEM,VO4->VO4_TIPSER,VO4->VO4_CODSER,VO4->VO4_CODPRO, VO4->VO4_TEMTRA,  })
							nPosC := Len(aCodSer)
						EndIf
					EndIf
				
					DbSelectArea("VOB")
					DbSetOrder(1)
					DbSeek( xFilial("VOB") + VO4->VO4_CODPRO + Dtos( VO4->VO4_DATINI ) )
				
					DbSelectArea("VO6")
					DbSetOrder(2)
					DbSeek( xFilial("VO6") + VV1->VV1_CODMAR + VO4->VO4_CODSER )
				
					DbSelectArea("VO4")
					
					aAdd( aDadosMec , { "A" , VO4->VO4_CODPRO , VO1->VO1_NUMOSV , cStatus , VO4->VO4_TIPTEM , VO4->VO4_CODSER ,;
											  Substr( VO6->VO6_DESSER , 1, 23 ) , VO4->VO4_DATINI , VO4->VO4_HORINI , VO4->VO4_DATFIN , VO4->VO4_HORFIN ,;
											  ( VO4->VO4_TEMPAD * aCodSer[nPosC,6] ) , VO4->VO4_TEMTRA , VO4->VO4_TEMCOB , VO4->VO4_TEMVEN , VO4->VO4_HOREXT ,;
											  VO4->VO4_TIPAUS , VO4->VO4_TEMAUS ,;
											   (VO4->VO4_TEMTRA / Iif(VO4->VO4_NOSNUM == "99999999",VO4->VO4_TEMTRA,FS_VERPER(VO4->VO4_NOSNUM,VO4->VO4_TIPTEM,VO4->VO4_CODSER,VO4->VO4_TEMTRA))) * 100 } )//Ausencias: VO4->VO4_NOSNUM == "99999999"
				
				EndIf
			
				( cAliasVO4 )->( DbSkip() )
			
			EndDo
			(cAliasVO4)->(DbCloseArea())
			DbSelectarea("VO4")
		
			If FunName() == "OFIOR270"
				IncRegua()
			Endif
		
		Next
	
		If lFilEscala
			aDadosMec[1,07] := 0
			aDadosMec[1,08] := 0
			For nTp:=1 to Len(aDadosMec)
				
				If aDadosMec[nTp,01] # "T" .and. aDadosMec[nTp,01] # "R"
				
					If aDadosMec[nTp,16] == "O"
						aDadosMec[1,07] += INT(FS_VLSERTP(aDadosMec[nTp,08],aDadosMec[nTp,09],aDadosMec[nTp,10],aDadosMec[nTp,11],30))    // Horas Trabalhadas
					EndIf
					
					If aDadosMec[nTp,16] == "E"
						aDadosMec[1,08] += INT(FS_VLSERTP(aDadosMec[nTp,08],aDadosMec[nTp,09],aDadosMec[nTp,10],aDadosMec[nTp,11],30))    // Horas Extras
					EndIf
					
					aDadosMec[1,11] += aDadosMec[nTp,14]    // Horas Cobrada
					
				EndIf
				
			Next
		
			aDadosMec[1,10] := nTotPad    // Horas Padrao
			aDadosMec[1,12] += nTotVen    // Horas Vendida
			aDadosMec[1,05] := aDadosMec[1,03] - aDadosMec[1,04]           // Horas Efetivas = Tempo Disponivel - Tempo Ausente
			aDadosMec[1,06] := aDadosMec[1,05] - aDadosMec[1,07]           // Horas Paradas
			If aDadosMec[1,06] <= 0
				aDadosMec[1,06] := 0
			EndIf
		
			If ( nTpoExt := ( (aDadosMec[1,07]+aDadosMec[1,08]) - aDadosMec[1,10] ) ) > 0
				aDadosMec[1,09] := nTpoExt         									  // Horas Estourado
			EndIf
		
			aDadosMec[1,13] := FG_CALTEM(,,"B",,MV_PAR07)                 // Estoque de Horas Liberadas
		
			If ( MV_PAR08 # 1 .And. MV_PAR08 # 2 )  && Se contiver status aberto nao mostra eficiencia
			
				// % Eficiencia sobre Tempo Padrao 
				aDadosMec[1,14] := ( aDadosMec[1,10] / aDadosMec[1,7] ) * 100                      // (Tempo Aplicado/Tempo Padrao) * 100
				aDadosMec[1,15] := ( aDadosMec[1,10] / ( aDadosMec[1,7] + aDadosMec[1,8] ) ) * 100 // (Tempo Padrao/(Tempo Aplicado+Tempo Extra)) * 100
			
				// % Eficiencia sobre Tempo Cobrado 
				aDadosMec[1,16] := ( aDadosMec[1,11] / aDadosMec[1,7] ) * 100                      // (Tempo Aplicado/Tempo Cobrado) * 100
				aDadosMec[1,17] := ( aDadosMec[1,11] / ( aDadosMec[1,7] + aDadosMec[1,8] ) ) * 100 // ((Tempo Aplicado+Tempo Extra)/Tempo Cobrado) * 100

				// % Eficiencia sobre Tempo Vendido 
				aDadosMec[1,18] := ( aDadosMec[1,12] / aDadosMec[1,7] ) * 100                      // (Tempo Aplicado/Tempo Vendido) * 100
				aDadosMec[1,19] := ( aDadosMec[1,12] / ( aDadosMec[1,7] + aDadosMec[1,8] ) )* 100 // ((Tempo Aplicado+Tempo Extra)/Tempo Vendido) * 100
			
				// % Produtividade sobre Tempo Efetivo (Tempo Aplicado/Tempo Efetivo)
				aDadosMec[1,20] :=  ( aDadosMec[1,7] / aDadosMec[1,5] ) * 100
				// % Produtividade sobre Tempo Efetivo ((Tempo Aplicado+Tempo Extra)/Tempo Efetivo)
				aDadosMec[1,21] := ( ( aDadosMec[1,7] + aDadosMec[1,8] ) / aDadosMec[1,5] ) * 100
				// % Produtividade (Tempo Cobrado/Tempo Padrao) * 100
				aDadosMec[1,22] := ( aDadosMec[1,11] / aDadosMec[1,10] ) * 100
			
			EndIf
			
			//Teste, impressao estava aqui

		EndIf

		If (  aDadosMec[1,07] + aDadosMec[1,08] + aDadosMec[1,09] + aDadosMec[1,10] +;
				aDadosMec[1,11] + aDadosMec[1,12] > 0 ) .or. ( cAliasVAI )->VAI_FILPRO == xFilial("VO4")
		
				nLin := FS_IMPVET( aDadosMec , nLin, aNumSer, nTotPad, nTotTra , aTotal )
		EndIf
	
		If FunName() == "OFIOR270"
			IncRegua()
		Endif
	
		DbSelectArea(cAliasVAI)
		( cAliasVAI )->(DbSkip())
	
	EndDo  
	(cAliasVAI)->(dbCloseArea())
Next	                  
cFilAnt := cBkpFilAnt

if mv_par12 == 3
    nProdut := ((nTmpTra+nHrsExt)/(nTmpDisp+nHrsExt)*100)       
    nEficie := nEfic/ Len(aExpXLS)
	nAprov := (nProdut*nEfic)/100
	nAprov := 	100 * nTmpTra / nHrsDisp
	AADD(aExpXLST,{,,,STR0056 , RetHora(nHrsDisp, "@R 9999:99" ), RetHora(nHrsDisp-nHEfTot,"@R 9999:99" ) , RetHora(nHrsExt, "@R 9999:99" )      ,RetHora(nHEfTot, "@R 9999:99" ) ,RetHora(nTmpTra, "@R 9999:99" ) ,RetHora(nTmpPed , "@R 9999:99" ) , RetHora(nTmpHExt , "@R 9999:99" ) ,Transform( nProdut , "@E 9999.99" )+ "%" ,Transform(nEficie , "@E 9999.99" ) + "%"  ,Transform( nAprov , "@E 9999.99" )+ "%" ,, RetHora(nTmpVen , "@R 9999:99" )})
Endif

if mv_par12 == 3
	OF270XLS()
Endif
If nLin > 55
	nLin := 1
EndIf

if mv_par12 == 1
	If FunName() == "OFIOR270"
		@ nLin++ , 00 psay ""
		@ nLin++ , 15 psay STR0038
		@ nLin++ , 00 psay Repl("*",220)
		//@ nLin++ , 01 psay STR0004 + Transform( aTotal[1,1] , "@R 999999:99" ) + Space(1) + Transform( aTotal[1,2] , "@R 999999:99" ) + Space(1) + Transform( aTotal[1,3] , "@R 999999:99" ) + Space(1) + Transform( aTotal[1,4] , "@R 999999:99" ) + Space(1) + Transform( aTotal[1,5] , "@R 999999:99" ) + Space(1) + Transform( aTotal[1,6] , "@R 999999:99" ) + Space(1) + Transform( aTotal[1,7] , "@R 999999:99" ) + Space(1) + Transform( aTotal[1,8] , "@R 999999:99" ) + Space(1) + Transform( aTotal[1,9] , "@R 999999:99" ) + Space(1) + Transform( aTotal[1,10] , "@R 999999:99" ) + Space(1) + Transform( aTotal[1,11]/aTotal[1,23] , "@E 99999.99" ) + "%" ;  //"T    O    T    A    L               "
		@ nLin++ , 01 psay STR0004 +space(10)+ RetHora(aTotal[1,1] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,2], "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,3], "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,4] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,5] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,6] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,7] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,8], "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,9] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,10] , "@R 9999:99" ) + Space(1) + Transform( NoRound( aTotal[1,11],2) , "@E 9999.99" )  ;  //"T    O    T    A    L               "
		+ Space(1) + Transform( aTotal[1,12]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(2) + Transform( aTotal[1,13]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,14]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,15]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,16]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,17]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,18]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,19]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,20]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( 100 * aTotal[1,5]/aTotal[1,1] , "@E 9999.99" ) + "%" + Space(1) + RetHora(aTotal[1,21] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,22], "@R 9999:99" )
		@ nLin++ , 00 psay Repl("*",220)
	Else
		
		fwrite(outputfile,""+CHR(13)+CHR(10))
		fwrite(outputfile,STR0038+CHR(13)+CHR(10))
		fwrite(outputfile,Repl("*",220)+CHR(13)+CHR(10))
		fwrite(outputfile,STR0004 +space(10)+ RetHora(aTotal[1,1] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,2] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,3] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,4] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,5] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,6] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,7] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,8] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,9] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,10] , "@R 9999:99" ) + Space(1) + Transform( NoRound( aTotal[1,11],2) , "@E 9999.99" )  ;  //"T    O    T    A    L               "
		+ Space(1) + Transform( aTotal[1,12]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(2) + Transform( aTotal[1,13]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,14]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,15]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,16]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,17]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,18]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( aTotal[1,19]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + Transform( 100 * aTotal[1,20]/aTotal[1,23] , "@E 9999.99" ) + "%" + Space(1) + RetHora(aTotal[1,21] , "@R 9999:99" ) + Space(1) + RetHora(aTotal[1,22] , "@R 9999:99" )+CHR(13)+CHR(10))
		fwrite(outputfile,Repl("*",220)+CHR(13)+CHR(10))
	Endif
Else
	nLin++
	@ nLin++,00 psay Repl("*",220)
	@ nLin++ , 043 psay STR0004 + "   " + RetHora(nHrsDisp , "@R 999999:99" ) + Space(3) + RetHora(nTmpDisp, "@R 999999:99" ) + Space(3) + RetHora(nHrsExt , "@R 999999:99" ) + Space(5) + RetHora(nHEfTot, "@R 999999:99" ) + Space(5) + RetHora(nTmpTra, "@R 999999:99" ) + Space(5) + RetHora(nTmpPed, "@R 999999:99" ) + Space(5) + RetHora(nTmpHExt, "@R 999999:99" )+space(7)+RetHora(nProdut, "@R 999999:99" )+space(7)+Transform(nEfic , "@E 9999.99" ) + "%"+space(7)+RetHora(nAprov, "@R 999999:99" )  //"T    O    T    A    L               "
	@ nLin++,00 psay Repl("*",220)
Endif
If MV_PAR05 == 1
	
	if nLin > 20
		nLin := 1
	Else
		If FunName() == "OFIOR270"
			nLin ++
			nLin ++
			nLin ++
			nLin ++
		Else
			fwrite(outputfile,""+CHR(13)+CHR(10))
			fwrite(outputfile,""+CHR(13)+CHR(10))
			fwrite(outputfile,""+CHR(13)+CHR(10))
			fwrite(outputfile,""+CHR(13)+CHR(10))
		Endif
	EndIf
	
	If FunName() == "OFIOR270"
		@ nLin++ , 00 psay ""
		@ nLin++ , 00 psay STR0005 //"Legenda -"
		@ nLin++ , 00 psay ""
		@ nLin++ , 00 psay STR0006 //"01 - Tempo Disponivel, de acordo com a escala"
		@ nLin++ , 00 psay STR0007 //"02 - Tempo Ausente"
		@ nLin++ , 00 psay STR0008 //"03 - Tempo Efetivo = Tempo Disponivel - Tempo Ausente"
		@ nLin++ , 00 psay STR0009 //"04 - Tempo Sem Aplicacao ou parado"
		@ nLin++ , 00 psay STR0010 //"05 - Tempo Aplicado ou Trabalhado"
		@ nLin++ , 00 psay STR0011 //"06 - Tempo Extra, ou Tempo Aplicado FORA da escala normal"
		@ nLin++ , 00 psay STR0012 //"07 - Tempo Estourado, ou total do tempo de execucao fora da tabela"
		@ nLin++ , 00 psay STR0013 //"08 - Tempo Padrao"
		@ nLin++ , 00 psay STR0014 //"09 - Tempo Cobrado, ou Tempo Padrao com Acrescimos ou Descontos"
		@ nLin++ , 00 psay STR0015 //"10 - Tempo que realmente foi Vendido"
		@ nLin++ , 00 psay STR0016 //"11 - Criterio a escolha do usuario, cujo resultado ser  obtido atraves do uso de formula criada pelo mesmo"
		@ nLin++ , 00 psay STR0017 //"12 - % Eficiencia sobre Tempo Padrao ( Tempo Padrao / Tempo Aplicado ) * 100"
		@ nLin++ , 00 psay STR0018 //"13 - % Eficiencia sobre Tempo Padrao ( Tempo Padrao / ( Tempo Aplicado + Tempo Extra ) ) * 100"
		@ nLin++ , 00 psay STR0019 //"14 - % Eficiencia sobre Tempo Cobrado ( Tempo Cobrado / Tempo Aplicado) * 100"
		@ nLin++ , 00 psay STR0020 //"15 - % Eficiencia sobre Tempo Cobrado ( Tempo Cobrado / ( Tempo Aplicado + Tempo Extra ) ) * 100"
		@ nLin++ , 00 psay STR0021 //"16 - % Eficiencia sobre Tempo Vendido ( Tempo Vendido / Tempo Aplicado) * 100"
		@ nLin++ , 00 psay STR0022 //"17 - % Eficiencia sobre Tempo Vendido ( Tempo Vendido / ( Tempo Aplicado + Tempo Extra ) ) * 100"
		@ nLin++ , 00 psay STR0023 //"18 - % Produtividade sobre Tempo Efetivo (Tempo Aplicado/Tempo Efetivo)"
		@ nLin++ , 00 psay STR0024 //"19 - % Produtividade sobre Tempo Efetivo ((Tempo Aplicado+Tempo Extra)/Tempo Efetivo)"
		@ nLin++ , 00 psay STR0025 //"20 - % Produtividade (Tempo Cobrado/Tempo Padrao) * 100"
		@ nLin++ , 00 psay STR0026 //"21 - % aproveitamento (tempo trabalhado/tempo disponํvel) * 100"
		@ nLin++ , 00 psay STR0027 //"22 - Horas Aplicadas e nao Liberadas"
		@ nLin++ , 00 psay STR0076 //"23 - Horas Aplicadas e Liberadas"

	Else
		fwrite(outputfile,""+CHR(13)+CHR(10))
		fwrite(outputfile,STR0005+CHR(13)+CHR(10)) //"Legenda -"
		fwrite(outputfile,""+CHR(13)+CHR(10))
		fwrite(outputfile,STR0006+CHR(13)+CHR(10)) //"01 - Tempo Disponivel, de acordo com a escala"
		fwrite(outputfile,STR0007+CHR(13)+CHR(10)) //"02 - Tempo Ausente"
		fwrite(outputfile,STR0008+CHR(13)+CHR(10)) //"03 - Tempo Efetivo = Tempo Disponivel - Tempo Ausente"
		fwrite(outputfile,STR0009+CHR(13)+CHR(10)) //"04 - Tempo Sem Aplicacao ou parado"
		fwrite(outputfile,STR0010+CHR(13)+CHR(10)) //"05 - Tempo Aplicado ou Trabalhado"
		fwrite(outputfile,STR0011+CHR(13)+CHR(10)) //"06 - Tempo Extra, ou Tempo Aplicado FORA da escala normal"
		fwrite(outputfile,STR0012+CHR(13)+CHR(10)) //"07 - Tempo Estourado, ou total do tempo de execucao fora da tabela"
		fwrite(outputfile,STR0013+CHR(13)+CHR(10)) //"08 - Tempo Padrao"
		fwrite(outputfile,STR0014+CHR(13)+CHR(10)) //"09 - Tempo Cobrado, ou Tempo Padrao com Acrescimos ou Descontos"
		fwrite(outputfile,STR0015+CHR(13)+CHR(10)) //"10 - Tempo que realmente foi Vendido"
		fwrite(outputfile,STR0016+CHR(13)+CHR(10)) //"11 - Criterio a escolha do usuario, cujo resultado ser  obtido atraves do uso de formula criada pelo mesmo"
		fwrite(outputfile,STR0017+CHR(13)+CHR(10)) //"12 - % Eficiencia sobre Tempo Padrao ( Tempo Padrao / Tempo Aplicado ) * 100"
		fwrite(outputfile,STR0018+CHR(13)+CHR(10)) //"13 - % Eficiencia sobre Tempo Padrao ( Tempo Padrao / ( Tempo Aplicado + Tempo Extra ) ) * 100"
		fwrite(outputfile,STR0019+CHR(13)+CHR(10)) //"14 - % Eficiencia sobre Tempo Cobrado ( Tempo Cobrado / Tempo Aplicado) * 100"
		fwrite(outputfile,STR0020+CHR(13)+CHR(10)) //"15 - % Eficiencia sobre Tempo Cobrado ( Tempo Cobrado / ( Tempo Aplicado + Tempo Extra ) ) * 100"
		fwrite(outputfile,STR0021+CHR(13)+CHR(10)) //"16 - % Eficiencia sobre Tempo Vendido ( Tempo Vendido / Tempo Aplicado) * 100"
		fwrite(outputfile,STR0022+CHR(13)+CHR(10)) //"17 - % Eficiencia sobre Tempo Vendido ( Tempo Vendido / ( Tempo Aplicado + Tempo Extra ) ) * 100"
		fwrite(outputfile,STR0023+CHR(13)+CHR(10)) //"18 - % Produtividade sobre Tempo Efetivo (Tempo Aplicado/Tempo Efetivo)"
		fwrite(outputfile,STR0024+CHR(13)+CHR(10)) //"19 - % Produtividade sobre Tempo Efetivo ((Tempo Aplicado+Tempo Extra)/Tempo Efetivo)"
		fwrite(outputfile,STR0025+CHR(13)+CHR(10)) //"20 - % Produtividade (Tempo Cobrado/Tempo Padrao) * 100"
		fwrite(outputfile,STR0026+CHR(13)+CHR(10)) //"21 - Horas Aplicadas e nao Liberadas"
		fwrite(outputfile,STR0027+CHR(13)+CHR(10)) //"22 - Horas Aplicadas e Liberadas"
	Endif
	
EndIf

Ms_Flush()

Set Printer to
Set Device  to Screen

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_IMPVET บAutor  ณFabio               บ Data ณ  11/27/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime veto                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_IMPVET( aImpVet , nLin, aImpSer, ntotpad, ntottra , aTotal )

Local ni := 0

Private cbTxt    := Space(10)
Private cbCont   := 0
Private cString  := "VO4"
Private Li       := 80
Private wnRel    := "OFIOR270"

cTitulo:= STR0001 //"Analise do Produtivo"
cabec1 := ""
cabec2 := ""

nomeprog:="OFIOR270"
tamanho:="G"
nCaracter:=15

If nLin == 1
	
	If FunName() == "OFIOR270"
		nLin := cabec(ctitulo,cabec1,cabec2,nomeprog,tamanho,nCaracter) + 1
		@ nLin++,00 psay Repl("*",220)
	Else
		fwrite(outputfile," "+CHR(15)+CHR(13)+CHR(10))
		fwrite(outputfile,"*** "+cTitulo+" ***"+CHR(13)+CHR(10))
		fwrite(outputfile," "+CHR(13)+CHR(10))
		fwrite(outputfile,STR0039+cEmpr+STR0040+cFil+CHR(13)+CHR(10))
		fwrite(outputfile," "+CHR(13)+CHR(10))
		fwrite(outputfile,Repl("*",220)+CHR(13)+CHR(10))
	EndIf
EndIf
if mv_par12 == 1
	For ni := 1 to Len( aImpVet )
		
		If nLin > 58
			nLin := 1
		EndIf
		
		If nLin == 1
			
			If FunName() == "OFIOR270"
				nLin := cabec(ctitulo,cabec1,cabec2,nomeprog,tamanho,nCaracter) + 1
				@ nLin++,00 psay Repl("*",220)
			Else
				fwrite(outputfile," "+CHR(15)+CHR(13)+CHR(10))
				fwrite(outputfile,"*** "+cTitulo+" ***"+CHR(13)+CHR(10))
				fwrite(outputfile," "+CHR(13)+CHR(10))
				fwrite(outputfile,STR0039+cEmpr+STR0040+cFil+CHR(13)+CHR(10))
				fwrite(outputfile," "+CHR(13)+CHR(10))
				fwrite(outputfile,Repl("*",220)+CHR(13)+CHR(10))
			EndIf
			
		EndIf
		
		If aImpVet[ni,1] == "T"
			aTotal[1,01] += aImpVet[ni,3]
			aTotal[1,02] += aImpVet[ni,4]
			aTotal[1,03] += aImpVet[ni,5]
			aTotal[1,04] += aImpVet[ni,6]
			aTotal[1,05] += aImpVet[ni,7]
			aTotal[1,06] += aImpVet[ni,8]
			aTotal[1,07] += aImpVet[ni,9]
			aTotal[1,08] += aImpVet[ni,10]
			aTotal[1,09] += aImpVet[ni,11]
			aTotal[1,10] += aImpVet[ni,12]
			
			aTotal[1,11] += aImpVet[ni,13]
			//      aTotal[1,11] := ( ( (aTotal[ni,5]+aTotal[ni,6])/(aTotal[ni,3]+aTotal[ni,6]) ) * 100 )   && Solicitacao de Araraquara
			aTotal[1,12] += aImpVet[ni,14]
			aTotal[1,13] += aImpVet[ni,15]
			aTotal[1,14] += aImpVet[ni,16]
			aTotal[1,15] += aImpVet[ni,17]
			aTotal[1,16] += aImpVet[ni,18]
			aTotal[1,17] += aImpVet[ni,19]
			aTotal[1,18] += aImpVet[ni,20]
			aTotal[1,19] += aImpVet[ni,21]
			aTotal[1,20] += aImpVet[ni,22]
			aTotal[1,21] += aImpVet[ni,23]
			aTotal[1,22] += aImpVet[ni,24]
			
			If !( Empty(aImpVet[ni,07]) .And. !Empty(aImpVet[ni,04]) )
				aTotal[1,23] += 1
			EndIf
			
		EndIf
		
		&& Imprime o Total
		
		If aImpVet[ni,1] == "T"
			
			dbSelectArea("VAI")
			dbSetOrder(1)
			dbSeek( xFilial("VAI") + aImpVet[ni,2] )
			dbSelectArea("SRJ")
			dbSetOrder(1)
			dbSeek( xFilial("SRJ") + ( cAliasVAI )->VAI_FUNCAO )

			If MV_PAR01 > 1 .Or. nLin <= 7
				
				If FunName() == "OFIOR270"
					nLin++
					nLin++
					@ nLin++,00 psay Space(36)+STR0041
					@ nLin++,00 psay Space(36)+STR0028 //                                  " Tempo   Tempo   Tempo   Tempo   Tempo   Tempo   Tempo   Tempo   Tempo   Tempo  --------------- E f i c i e n c i a -------------------- ---- Produtividade ---- Estoque  Horas"
					@ nLin++,00 psay STR0029 //"Produtivo---------------- Funcao----------- Dispon. Ausente Efetivo -Parado Trabalh  Extra  Estour. -Padrao Cobrado Vendido T Efet. Padr.SE -Padr.CE Cobr.SE Cobr.CE Vend.SE Vend.CE Efet SE Efet CE Cob/Pad Nao Lib Liberad"
					
					@ nLin++ , 00 psay aImpVet[ni,2] + Space(1) + Substr( ( cAliasVAI )->VAI_NOMTEC ,1 ,14 ) + Space(1) + Substr( SRJ->RJ_DESC ,1 ,13 ) + Space(1) + RetHora(aImpVet[ni,3], "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,4] , "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,5], "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,6], "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,7], "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,8] , "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,9] , "@R 9999:99" )  + Space(1) + RetHora(aImpVet[ni,10] , "@R 9999:99" )  + Space(1) + RetHora(aImpVet[ni,11] , "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,12] , "@R 9999:99" ) ;
					+ space(1) + Transform( NoRound( aImpVet[ni,13] ,2) , "@E 9999.99" ) + space(1) + Transform(aImpVet[ni,14], "@E 999.99" ) + "%" + space(1) + Transform(aImpVet[ni,15] , "@E 9999.99" ) + "%" + space(1) + Transform(aImpVet[ni,16] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,17] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,18] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,19] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,20] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,21] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,22] , "@E 999.99" ) + "%" + Space(1) + Transform(100 * aImpVet[ni,7]/aImpVet[ni,3] , "@E 999.99" ) + "%" + Space(1)                        + RetHora(aImpVet[ni,23] , "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,24] , "@R 9999:99" )
				Else
					fwrite(outputfile,""+CHR(13)+CHR(10))
					fwrite(outputfile,""+CHR(13)+CHR(10))
					fwrite(outputfile,Space(44)+STR0041+CHR(13)+CHR(10))
					fwrite(outputfile,Space(44)+STR0028+CHR(13)+CHR(10)) //                                  " Tempo   Tempo   Tempo   Tempo   Tempo   Tempo   Tempo   Tempo   Tempo   Tempo  --------------- E f i c i e n c i a -------------------- ---- Produtividade ---- Estoque  Horas"
					fwrite(outputfile,STR0029+CHR(13)+CHR(10)) //"Produtivo---------------- Funcao----------- Dispon. Ausente Efetivo -Parado Trabalh  Extra  Estour. -Padrao Cobrado Vendido T Efet. Padr.SE -Padr.CE Cobr.SE Cobr.CE Vend.SE Vend.CE Efet SE Efet CE Cob/Pad Nao Lib Liberad"
					fwrite(outputfile,aImpVet[ni,2] + Space(1) + Substr( ( cAliasVAI )->VAI_NOMTEC ,1 ,14 ) + Space(1) + Substr( SRJ->RJ_DESC ,1 ,13 ) + Space(1) + RetHora(aImpVet[ni,3], "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,4] , "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,5], "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,6], "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,7], "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,8] , "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,9] , "@R 9999:99" )  + Space(1) + RetHora(aImpVet[ni,10] , "@R 9999:99" )  + Space(1) + RetHora(aImpVet[ni,11] , "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,12] , "@R 9999:99" ) ;
					+ space(1) + Transform( NoRound( aImpVet[ni,13] ,2) , "@E 9999.99" ) + space(1) + Transform(aImpVet[ni,14], "@E 999.99" ) + "%" + space(1) + Transform(aImpVet[ni,15] , "@E 9999.99" ) + "%" + space(1) + Transform(aImpVet[ni,16] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,17] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,18] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,19] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,20] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,21] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,22] , "@E 999.99" ) + "%" + Space(1) + Transform(100 * aImpVet[ni,7]/aImpVet[ni,3] , "@E 999.99" ) + "%" + Space(1)                        + RetHora(aImpVet[ni,23] , "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,24] , "@R 9999:99" )+CHR(13)+CHR(10))
				EndIf
				
			Elseif MV_PAR01 == 1 .and. nLin > 7
					@ nLin++ , 00 psay aImpVet[ni,2] + Space(1) + Substr( ( cAliasVAI )->VAI_NOMTEC ,1 ,14 ) + Space(1) + Substr( SRJ->RJ_DESC ,1 ,13 ) + Space(1) + RetHora(aImpVet[ni,3], "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,4] , "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,5], "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,6], "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,7], "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,8] , "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,9] , "@R 9999:99" )  + Space(1) + RetHora(aImpVet[ni,10] , "@R 9999:99" )  + Space(1) + RetHora(aImpVet[ni,11] , "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,12] , "@R 9999:99" ) ;
					+ space(1) + Transform( NoRound( aImpVet[ni,13] ,2) , "@E 9999.99" ) + space(1) + Transform(aImpVet[ni,14], "@E 999.99" ) + "%" + space(1) + Transform(aImpVet[ni,15] , "@E 9999.99" ) + "%" + space(1) + Transform(aImpVet[ni,16] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,17] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,18] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,19] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,20] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,21] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,22] , "@E 999.99" ) + "%" + Space(1) + Transform(100 * aImpVet[ni,7]/aImpVet[ni,3] , "@E 999.99" ) + "%" + Space(1)                        + RetHora(aImpVet[ni,23] , "@R 9999:99" ) + Space(1) + RetHora(aImpVet[ni,24] , "@R 9999:99" )


			EndIf
			
			If MV_PAR01 > 2
				If FunName() == "OFIOR270"
					nLin++
					@ nLin++ , 00 psay STR0030 //" Nro OS  S T Inicio Servico Term.  Servico Tipo de Registro--- Servico Executado----------------------- Padrao Aplic. Cobrad Vendid Ausenc"
				Else
					fwrite(outputfile,""+CHR(13)+CHR(10))
					fwrite(outputfile,""+STR0030+CHR(13)+CHR(10))
				EndIf
			EndIf
		Else
			If MV_PAR01 > 2
				If FunName() == "OFIOR270"
					@ nLin++ , 00 psay aImpVet[ni,3] + Space(1) + aImpVet[ni,4] + Space(1) + aImpVet[ni,5] + Space(1) + OR270FDATA(Dtoc( aImpVet[ni,8] )) + Space(1) + RetHora(aImpVet[ni,9],"@R 99:99") + Space(1) + OR270FDATA(Dtoc( aImpVet[ni,10] )) + Space(1) + RetHora(aImpVet[ni,11], "@R 99:99" ) + Space(1) + If( Empty( aImpVet[ni,17] ) , aImpVet[ni,16]+ " - " + If( aImpVet[ni,16] == "E" , STR0031+Space(5) ,STR0032 ) , aImpVet[ni,17] + "- " + Substr( Posicione("SX5",1,xFilial("SX5")+"TA"+aImpVet[ni,17] , "X5_DESCRI" ) ,1,15 ) ) + Space(1) + aImpVet[ni,6] + Space(1) + aImpVet[ni,7] + Space(2) + RetHora(aImpVet[ni,12], "@R 999:99" ) + Space(1) + RetHora(aImpVet[ni,13], "@R 999:99" ) + Space(1) + RetHora(aImpVet[ni,14], "@R 999:99" ) + Space(1) + RetHora(aImpVet[ni,15], "@R 999:99" ) + Space(1) + RetHora(aImpVet[ni,18],"@R 999:99" ) //"Hora Extra"###"Trabalho Normal"
				Else
					fwrite(outputfile,aImpVet[ni,3] + Space(1) + aImpVet[ni,4] + Space(1) + aImpVet[ni,5] + Space(1) + OR270FDATA(Dtoc( aImpVet[ni,8] )) + Space(1) + RetHora(aImpVet[ni,9],"@R 99:99") + Space(1) + OR270FDATA(Dtoc( aImpVet[ni,10] )) + Space(1) + RetHora(aImpVet[ni,11], "@R 99:99" ) + Space(1) + If( Empty( aImpVet[ni,17] ) , aImpVet[ni,16]+ " - " + If( aImpVet[ni,16] == "E" , STR0031+Space(5) ,STR0032 ) , aImpVet[ni,17] + "- " + Substr( Posicione("SX5",1,xFilial("SX5")+"TA"+aImpVet[ni,17] , "X5_DESCRI" ) ,1,15 ) ) + Space(1) + aImpVet[ni,6] + Space(1) + aImpVet[ni,7] + Space(2) + RetHora(aImpVet[ni,12], "@R 999:99" ) + Space(1) + RetHora(aImpVet[ni,13], "@R 999:99" ) + Space(1) + RetHora(aImpVet[ni,14], "@R 999:99" ) + Space(1) + RetHora(aImpVet[ni,15], "@R 999:99" ) + Space(1) + RetHora(aImpVet[ni,18],"@R 999:99" )+CHR(13)+CHR(10)) //"Hora Extra"###"Trabalho Normal"
				Endif
			EndIf
		EndIf
		
	Next
Elseif mv_par12 == 2
	if nCont == 1
		@ nLin++,00 psay STR0042
		@ nLin++,00 psay STR0043
		@ nLin++,00 psay STR0044
		nLin++
	Endif
	For ni := 1 to Len( aImpVet )
		
		If nLin > 58
			nLin := 1
		EndIf
		
		If nLin == 1
			
			nLin := cabec(ctitulo,cabec1,cabec2,nomeprog,tamanho,nCaracter) + 1
			@ nLin++,00 psay Repl("*",220)
			
		EndIf
		
		&& Imprime o Total
		
		dbSelectArea("VAI")
		dbSetOrder(1)
		dbSeek( xFilial("VAI") + aImpVet[ni,2] )
		dbSelectArea("SRJ")
		dbSetOrder(1)
		dbSeek( xFilial("SRJ") + ( cAliasVAI )->VAI_FUNCAO )
		
		if ni == 1  
		    nProd := ((aImpVet[ni,7]+aImpVet[ni,8])/(aImpVet[ni,5]+aImpVet[ni,8])*100)
			nApro := (nProd*aImpVet[ni,15])/100
			@ nLin++ , 00 psay aImpVet[ni,2] + Space(2) + transform(nCont,"9999")+space(3)+Substr( ( cAliasVAI )->VAI_NOMTEC ,1 ,18 ) + Space(4) + ( cAliasVAI )->VAI_FUNCAO + Space(1) + Substr( SRJ->RJ_DESC ,1 ,20 ) + space(8) + RetHora(aImpVet[ni,3], "@R 9999:99" ) + Space(5) + RetHora(aImpVet[ni,5], "@R 9999:99" ) + Space(5) + RetHora(aImpVet[ni,8], "@R 9999:99" ) + Space(7) + RetHora(aImpVet[ni,5]+aImpVet[ni,8], "@R 9999:99" )+ Space(7) + RetHora(aImpVet[ni,7], "@R 9999:99" )+ Space(7) + RetHora(aImpVet[ni,6], "@R 9999:99" ) + Space(7) + RetHora(aImpVet[ni,7]+aImpVet[ni,8], "@R 9999:99" )+ Space(9) + RetHora(nProd, "@R 9999:99" )+space(7)+Transform(aImpVet[ni,15] , "@R 9999.99" ) + "%"+ Space(8) + RetHora(nApro, "@R 9999:99" )
			//	                          + space(1) + Transform( NoRound( aImpVet[ni,13] ,2) , "@E 9999.99" ) + space(1) + Transform(aImpVet[ni,14], "@E 999.99" ) + "%" + space(1) + Transform(aImpVet[ni,15] , "@R 9999.99" ) + "%" + space(1) + Transform(aImpVet[ni,16] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,17] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,18] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,19] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,20] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,21] , "@E 999.99" ) + "%" + space(1) + Transform( aImpVet[ni,22] , "@E 999.99" ) + "%" + Space(1) + Transform(strzero( aImpVet[ni,23],6) , "@R 9999:99" ) + Space(1) + Transform(strzero( aImpVet[ni,24],6) , "@R 9999:99" )
			nHrsDisp += aImpVet[ni,3]
			nTmpDisp += aImpVet[ni,5]
			nHrsExt  += aImpVet[ni,8]
			nHEfTot  += aImpVet[ni,5]+aImpVet[ni,8]
			nTmpTra  += aImpVet[ni,7]
			nTmpPed  += aImpVet[ni,6]
			nTmpHExt += aImpVet[ni,7]+aImpVet[ni,8]
			nProdut  += nProd
			nEfic    += aImpVet[ni,15]
			nAprov   += nApro
		Endif
		nCont += 1
	Next
Else
	For ni := 1 to Len( aImpVet )
		dbSelectArea("VAI")
		dbSetOrder(1)
		dbSeek( xFilial("VAI") + aImpVet[ni,2] )
		dbSelectArea("SRJ")
		dbSetOrder(1)
		dbSeek( xFilial("SRJ") + ( cAliasVAI )->VAI_FUNCAO )
		
		if ni == 1   
		    nProd := (aImpVet[ni,7]+aImpVet[ni,8])/(aImpVet[ni,5]+aImpVet[ni,8])*100   
		    // nAro  := nProd*aImpVet[ni,15]/100
		    nAro := 100 * aImpVet[ni,7] / aImpVet[ni,3]
			AADD(aExpXLS,{aImpVet[ni,2] , transform(nCont,"9999"),Substr( ( cAliasVAI )->VAI_NOMTEC ,1 ,18 ), ( cAliasVAI )->VAI_FUNCAO+ " - " + Substr( SRJ->RJ_DESC ,1 ,20 ), RetHora(aImpVet[ni,3], "@R 9999:99" ) , RetHora(aImpVet[ni,3]-aImpVet[ni,5] , "@R 9999:99" ), RetHora(aImpVet[ni,8], "@R 9999:99" ),RetHora(aImpVet[ni,5]+aImpVet[ni,8], "@R 9999:99" ),RetHora(aImpVet[ni,7], "@R 9999:99" ),RetHora(aImpVet[ni,6] , "@R 9999:99" ), RetHora(aImpVet[ni,7]+aImpVet[ni,8], "@R 9999:99" ),Transform( nProd , "@E 9999.99" )+ "%",Transform(aImpVet[ni,15] , "@E 9999.99" ) + "%",Transform( nAro , "@E 9999.99" )+ "%" , RetHora(aImpVet[ni,12] , "@R 9999:99" )})
			nHrsDisp += aImpVet[ni,3]
			nTmpDisp += aImpVet[ni,5]
			nHrsExt  += aImpVet[ni,8]
			nHEfTot  += aImpVet[ni,5]+aImpVet[ni,8]
			nTmpTra  += aImpVet[ni,7]
			nTmpVen  += aImpVet[ni,12]
			nTmpPed  += aImpVet[ni,6]
			nTmpHExt += aImpVet[ni,7]+aImpVet[ni,8]
			nProdut  += nProd
			nEfic    += aImpVet[ni,15]
			nAprov   += nAro
		Endif
		nCont += 1
	Next
Endif

If MV_PAR06 == 1 .And. MV_PAR01 # 1 .And. MV_PAR12 == 1
	
	nLin++
	
	If Len ( aImpSer ) # 0
		
		
		For ni := 1 to Len( aImpSer )
			If ni == 1
				If FunName() == "OFIOR270"
					@ nLin++ , 00 psay STR0033 //"TOTAL POR TIPO DE SERVICO"
					nLin++
					@ nLin++ , 00 psay STR0034 //"TP.  Descricao             Padrao  Trabalh"
				Else
					fwrite(outputfile,STR0033+CHR(13)+CHR(10)) //"TOTAL POR TIPO DE SERVICO"
					fwrite(outputfile,""+CHR(13)+CHR(10))
					fwrite(outputfile,STR0034+CHR(13)+CHR(10)) //"TP.  Descricao             Padrao  Trabalh"
				Endif
			EndIf
			If FunName() == "OFIOR270"
				@ nLin++ , 00 psay aImpSer[ni,01] +Space(2)+ aImpSer[ni,02] +Space(1)+ RetHora(aImpSer[ni,03],"@R 9999:99") +Space(2)+RetHora(aImpSer[ni,04],"@R 9999:99")
			Else
				fwrite(outputfile,aImpSer[ni,01] +Space(2)+ aImpSer[ni,02] +Space(1)+ RetHora(aImpSer[ni,03],"@R 9999:99") +Space(2)+RetHora(aImpSer[ni,04],"@R 9999:99")+CHR(13)+CHR(10))
			Endif
			If ni == Len ( aImpSer )
				If FunName() == "OFIOR270"
					@ nLin++ , 00 psay STR0035 + RetHora(nTotPad,"@R 9999:99")+ Space(2) + RetHora(nTotTra,"@R 9999:99") //"T O T A L................ "
				Else
					fwrite(outputfile,STR0035 + RetHora(nTotPad,"@R 9999:99")+ Space(2) + RetHora(nTotTra,"@R 9999:99")+CHR(13)+CHR(10)) //"T O T A L................ "
				EndIf
			EndIf
		Next
	EndIf
	
	nLin++
	
Endif

Return( nLin )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VERPER บAutor  ณEmilton             บ Data ณ  08/21/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula percentual de participacao no servico               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_VERPER(cNosNum,cTipTem,cCodSer,nTemTra)

Local nTotTra := 0
Local nPosReg := VO4->(recno())
Local nNOrdem := VO4->(IndexOrd())

VO4->(dbSetOrder(1))

VO4->(dbSeek( xFilial("VO4") + cNosNum + cTipTem + cCodSer ))

While cNosNum == VO4->VO4_NOSNUM .And. cTipTem == VO4->VO4_TIPTEM .And. cCodSer == VO4->VO4_CODSER;
	.And. VO4->VO4_FILIAL == xFilial("VO4") .And. !VO4->(Eof())
	
	nTotTra += VO4->VO4_TEMTRA
	VO4->(dbSkip())
	
EndDo

VO4->(dbSetOrder(nNOrdem))
VO4->(dbGoTo(nPosReg))

Return nTotTra

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VERSTA บAutor  ณEmilton             บ Data ณ  01/15/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica Status da Ordem de Servico                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_VERSTA()

Local cStatus := "A"

Do Case
	Case !Empty(VO4->VO4_DATCAN)
		cStatus := "C"
	Case !Empty(VO4->VO4_DATFEC)
		cStatus := "F"
	Case !Empty(VO4->VO4_DATDIS)
		cStatus := "D"
EndCase

Return cStatus

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun็ใo    ณ FS_OR270Cณ Autor ณ  Fabio                ณ Data ณ 17/02/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri็ใo ณ Calcula tempo e valores dos produtivos                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ cCodPro - C๓digo do Produtivo                              ณฑฑ
ฑฑณ          ณ dDatRef - Data de Refer๊ncia para o Levantamento           ณฑฑ
ฑฑณ          ณ cAssunto- Assunto que a fun็ใo irแ levantar                ณฑฑ
ฑฑณ          ณ           0 - Horas Disponํvel                             ณฑฑ
ฑฑณ          ณ           1 - Horas Padrใo                                 ณฑฑ
ฑฑณ          ณ           2 - Horas Trabalhadas                            ณฑฑ
ฑฑณ          ณ           3 - Horas Extras                                 ณฑฑ
ฑฑณ          ณ           4 - Horas Ausentes                               ณฑฑ
ฑฑณ          ณ           5 - Horas Vendidas                               ณฑฑ
ฑฑณ          ณ           6 - Horas Cobradas - Requisicao                  ณฑฑ
ฑฑณ          ณ           7 - Valor de Venda do Servi็o                    ณฑฑ
ฑฑณ          ณ           8 - Quantidade Requisitada de Pe็as              ณฑฑ
ฑฑณ          ณ           9 - Estoque de Horas Liberadas                   ณฑฑ
ฑฑณ          ณ           A - Estoque de Horas Nao Liberadas               ณฑฑ
ฑฑณ          ณ           B - Formula do Usuario                           ณฑฑ
ฑฑณ          ณ           C - Horas Cobradas - Venda                       ณฑฑ
ฑฑณ          ณ           D - Totalizador de Pecas (Balcao/Oficina)        ณฑฑ
ฑฑณ          ณ               com o parametro cTipTot                      ณฑฑ
ฑฑณ          ณ           E - Totalizador de Pecas por Situacao de Tipo de ณฑฑ
ฑฑณ          ณ               Tempo ou por Tipo de Tempo                   ณฑฑ
ฑฑณ          ณ           F - Total de Passagens                           ณฑฑ
ฑฑณ          ณ           G - Horas Trabalhadas e Fechadas (Audi)          ณฑฑ
ฑฑณ          ณ           I - Horas Vendidas                               ณฑฑ
ฑฑณ          ณ dDatFin - Data Final                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Generico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_OR270CALTEM(cCodPro,dDatRef,cAssunto,nIniHora,nFinHora)

Local nRet       := 0
Local aVerPad    := {}
Local aVetTra    := {}
Local aArea      := {}
Local ix1        := 0
Local cSele      := Alias()
Local dDatIni    := dDatRef
Local ix1_       := 0
Local cAliasVO4  := "SQLVO4"
Local cAliasVO4a := "SQLVO4"

aArea := sGetArea(aArea , Alias())

Do Case
	Case cAssunto == "0"  // Horas Disponiveis
		
		dDatFin := dDatRef
		
		dbSelectArea("VAI")
		dbSetOrder(1)
		If dbSeek(xFilial("VAI")+cCodPro,.f.) .and. ( cAliasVAI )->VAI_FUNPRO == "1"
			For dDatRef := dDatIni to dDatFin
				
				If !Empty(stod(( cAliasVAI )->VAI_DATDEM)) .and. dDatRef > stod(( cAliasVAI )->VAI_DATDEM)
					Loop
				EndIf
				
				//               nRet += FG_TEMPTRA(cCodPro,dDatRef,0,dDatRef,2359,"N",.f.,"D/O")
				
				DbSelectArea("VOE")
				DbSetOrder(1)
				If !DbSeek(xFilial("VOE")+cCodPro+Dtos(dDatRef),.t.)
					
					If eof()
						dbskip(-1)
					Endif
					while xFilial("VOE") == VOE->VOE_FILIAL .and. !bof()
						
						if( VOE->VOE_FILIAL+VOE->VOE_CODPRO # xFilial("VOE")+cCodPro .Or. ;
							( VOE->VOE_FILIAL+VOE->VOE_CODPRO == xFilial("VOE")+cCodPro  .and. VOE->VOE_DATESC > (dDatRef) ))
							DbSkip(-1)
							loop
						EndIf
						Exit
						
					EndDo
					
				EndIf
				
				If VOE->VOE_CODPRO == cCodPro
					
					DbSelectArea("VOH")
					DbSetOrder(1)
					If DbSeek(xFilial("VOH")+VOE->VOE_CODPER)
						
						aVetDis := {}
						Aadd( aVetDis ,VOH->VOH_INIPER)
						Aadd( aVetDis ,VOH->VOH_INICF1)
						Aadd( aVetDis ,VOH->VOH_FINCF1)
						Aadd( aVetDis ,VOH->VOH_INIREF)
						Aadd( aVetDis ,VOH->VOH_FINREF)
						Aadd( aVetDis ,VOH->VOH_INICF2)
						Aadd( aVetDis ,VOH->VOH_FINCF2)
						Aadd( aVetDis ,VOH->VOH_FINPER)
						
						For ix1:=1 to (Len(aVetDis)-1)
							For ix1_:=(ix1+1) to Len(aVetDis)
								If !Empty(aVetDis[ix1]) .And. !Empty(aVetDis[ix1_])
									
									If VOH->VOH_INIPER > VOH->VOH_FINPER
										If aVetDis[ix1] >= nIniHora .And. aVetDis[ix1] <= nFinHora ;
											.And. aVetDis[ix1_] >= nIniHora .And. aVetDis[ix1_] <= nFinHora
											
											nRet += FS_VLSERTP(dDatRef,aVetDis[ix1],dDatRef,(aVetDis[ix1_]+If(aVetDis[ix1_]<aVetDis[ix1],2400,0)))
											ix1:=ix1_
											Exit
											
										EndIf
									Else
										nRet += FS_VLSERTP(dDatRef,aVetDis[ix1],dDatRef,(aVetDis[ix1_]+If(aVetDis[ix1_]<aVetDis[ix1],2400,0)))
										ix1:=ix1_
										Exit
									EndIf
								EndIf
							Next
						Next
						
					EndIf
					
				EndIf
				
			Next
			
		EndIf
		
	Case cAssunto == "4"  // Horas Ausentes
		
		cQuery := "SELECT SUM(VO4.VO4_TEMAUS) FROM "+RetSqlName("VO4")+" VO4 "
		cQuery += "WHERE VO4.VO4_FILIAL='"+xFilial("VO4")+"' AND "
		cQuery += "VO4.VO4_CODPRO = '"+cCodPro+"' AND VO4.VO4_DATINI = '"+dtos(dDatRef)+"' AND VO4.VO4_HORINI >= '"+str(nIniHora)+"' AND VO4.VO4_HORINI <= '"+str(nFinHora)+"' AND "
		cQuery += "VO4.D_E_L_E_T_=' '"
		
		nRet += FM_SQL(cQuery)
		
	Case cAssunto $ "9/A"  // Estoque de Horas
		
		cQuery := "SELECT VO4.VO4_TIPSER,VO4.VO4_NOSNUM,VO4.VO4_TIPTEM,VO4.VO4_CODSER,VO4.VO4_TEMVEN,VO4.VO4_TEMTRA FROM "+RetSqlName("VO4")+" VO4 "
		cQuery += "WHERE VO4.VO4_FILIAL='"+xFilial("VO4")+"' AND "
		cQuery += "VO4.VO4_CODPRO = '"+cCodPro+"' AND VO4.VO4_DATINI = '"+dtos(dDatRef)+"' AND VO4.VO4_HORINI >= '"+str(nIniHora)+"' AND VO4.VO4_HORINI <= '"+str(nFinHora)+"' AND "
		if cAssunto == "9"
			cQuery += "VO4.VO4_DATDIS = '        ' AND "
		Else
			cQuery += "VO4.VO4_DATDIS <> '        ' AND "
		Endif
		cQuery += "VO4.VO4_DATFEC = '        ' AND "
		cQuery += "VO4.VO4_DATCAN = '        ' AND "
		cQuery += "VO4.D_E_L_E_T_=' '
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasVO4a,.T.,.T.)
		
		Do While !( cAliasVO4a )->( Eof() )
			
			dbSelectArea("VOK")
			dbSetOrder(1)
			If dbSeek(xFilial("VOK")+( cAliasVO4a )->VO4_TIPSER)
				If VOK->VOK_INCTEM == "3"
					nRet += ( cAliasVO4a )->VO4_TEMTRA
				Else
					ix1 := aScan(aVerPad, {|x| x[1]+x[2]+x[3] == ( cAliasVO4a )->VO4_NOSNUM+( cAliasVO4a )->VO4_TIPTEM+( cAliasVO4a )->VO4_CODSER})
					If ix1 == 0
						aAdd(aVerPad,{( cAliasVO4a )->VO4_NOSNUM,( cAliasVO4a )->VO4_TIPTEM,( cAliasVO4a )->VO4_CODSER})
						nRet += ( cAliasVO4a )->VO4_TEMVEN
					EndIf
				EndIf
			EndIf
			
			dbSelectArea(cAliasVO4a)
			( cAliasVO4a )->(dbSkip())
			
		EndDo
		( cAliasVO4a )->(dbCloseArea())
		
		
EndCase

DbSelectArea("VOH")
sRestArea(aArea)
dbSelectArea(cSele)

Return nRet
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Funo    | OF270XLS   | Autor |  Thiago               | Data | 21/08/12 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrio | Exporta Informa็๕es para Planilha                            |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OF270XLS()
Local nCntFor
Local oExcel := FWMSEXCEL():New()

                             
oExcel:AddWorkSheet(STR0080)
oExcel:AddTable(STR0080,STR0080)

oExcel:AddColumn( STR0080 , STR0080 ,STR0081 , 1 , 1 ) // Codigo
oExcel:AddColumn( STR0080 , STR0080 ,STR0082 , 1 , 1 ) // Seq
oExcel:AddColumn( STR0080 , STR0080 ,STR0083 , 1 , 1 ) // Produtivo
oExcel:AddColumn( STR0080 , STR0080 ,STR0084 , 1 , 1 ) // Fun็ใo
oExcel:AddColumn( STR0080 , STR0080 ,STR0085 , 1 , 1 ) // Tpo Disponํvel
oExcel:AddColumn( STR0080 , STR0080 ,STR0086 , 1 , 1 ) // Tpo Ausente
oExcel:AddColumn( STR0080 , STR0080 ,STR0087 , 1 , 1 ) // Tpo Extra
oExcel:AddColumn( STR0080 , STR0080 ,STR0088 , 1 , 1 ) // Tpo Efetivo
oExcel:AddColumn( STR0080 , STR0080 ,STR0089 , 1 , 1 ) // Tpo Trabalhado
oExcel:AddColumn( STR0080 , STR0080 ,STR0096 , 1 , 1 ) // Tpo Vendido
oExcel:AddColumn( STR0080 , STR0080 ,STR0090 , 1 , 1 ) // Tpo Parado
oExcel:AddColumn( STR0080 , STR0080 ,STR0091 , 1 , 1 ) // Tpo Trab + Extra
oExcel:AddColumn( STR0080 , STR0080 ,STR0092 , 1 , 1 ) // Produtividade
oExcel:AddColumn( STR0080 , STR0080 ,STR0093 , 1 , 1 ) // Efici๊ncia
oExcel:AddColumn( STR0080 , STR0080 ,STR0094 , 1 , 1 ) // Aproveitamento

for nCntFor := 1 to Len(aExpXLST)
	oExcel:AddRow( STR0080 , STR0080 , ;
					{ aExpXLST[nCntFor,1] , aExpXLST[nCntFor,2] , aExpXLST[nCntFor,3] , aExpXLST[nCntFor,4] , aExpXLST[nCntFor,5] , aExpXLST[nCntFor,6] ,;
					  aExpXLST[nCntFor,7] , aExpXLST[nCntFor,8] , aExpXLST[nCntFor,9] , aExpXLST[nCntFor,16] , aExpXLST[nCntFor,10] , aExpXLST[nCntFor,11] , aExpXLST[nCntFor,12],;
					  aExpXLST[nCntFor,13] , aExpXLST[nCntFor,14] } )
Next
for nCntFor := 1 to Len(aExpXLS)
	oExcel:AddRow( STR0080 , STR0080 , ;
					{ aExpXLS[nCntFor,1] , aExpXLS[nCntFor,2] , aExpXLS[nCntFor,3] , aExpXLS[nCntFor,4] , aExpXLS[nCntFor,5] , aExpXLS[nCntFor,6] ,;
					  aExpXLS[nCntFor,7] , aExpXLS[nCntFor,8] , aExpXLS[nCntFor,9] , aExpXLS[nCntFor,15] , aExpXLS[nCntFor,10] , aExpXLS[nCntFor,11] , aExpXLS[nCntFor,12],;
					  aExpXLS[nCntFor,13] , aExpXLS[nCntFor,14] } )

Next
 
cNomeArq := Alltrim(mv_par14)+"OFIOR270.xls"   
 
MsgInfo(STR0095+CHR(13)+CHR(10)+Alltrim(mv_par14)+"OFIOR270.xls")

oExcel:Activate()

oExcel:GetXMLFile(cNomeArq)
oExcel:DeActivate()
 
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Funo    | RetHora    | Autor |  Luis Delorme         | Data | 21/05/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrio | Retorna a Hora conforme a op็ใo de pictire escolhida         |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function RetHora(nHora,cPicture)
//	nValInt = INT(nHora/100)
//	nValResto = nHora % 100
//	nMin = Round(60 * nValResto / 100,0) 
//	nHora = nValInt * 100 + nMin 

if MV_PAR13 == 2
	cPicture := STUFF(cPicture, AT(":",cPicture),1, ".")
	cPicture := STUFF(cPicture, AT("R",cPicture),1, "E")
	return Transform(nHora/100,cPicture)
endif

return Transform(nHora,cPicture)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg    บAutor  ณFabio               บ Data ณ  11/13/00   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCriacao das perguntes.					                     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                       บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
/*
Static Function ValidPerg

local _sAlias := Alias()
local aRegs := {}
local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,Len(SX1->X1_GRUPO))

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aAdd(aRegs,{cPerg,"01",STR0046,"","","mv_ch1","D",8,0,0,"G","","mv_par1","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02",STR0047,"","","mv_ch2","D",8,0,0,"G","","mv_par2","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03",STR0048,"","","mv_ch3","C",6,0,0,"G","","mv_par3","","","","","","","","","","","","","","","","","","","","","","","","","VAI",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)

Return
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPergA   บAutor  ณFabio               บ Data ณ  11/13/00   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCriacao das perguntes.					                     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                       บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidPergA

local _sAlias := Alias()
local aRegs := {}
local i,j
Local nOpcGetFil := GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_RETDIRECTORY

dbSelectArea("SX1")                              
dbSetOrder(1)                                   
cPerg := PADR(cPerg,Len(SX1->X1_GRUPO))

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05

aAdd(aRegs,{cPerg,"09",STR0049,"","","mv_ch9","C",6,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","VOH",""})
aAdd(aRegs,{cPerg,"10",STR0050,"","","mv_chA","C",FwSizeFilial(),0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"11",STR0051,"","","mv_chB","C",FwSizeFilial(),0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"12",STR0052,"","","mv_chC","N",1,0,0,"C","","mv_par12",STR0053,"","","","",STR0054,"","","","",STR0055,"","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"13",STR0057,"","","mv_chD","N",1,0,0,"C","","mv_par13",STR0058,"","","","",STR0059,"","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"14",STR0060,"","","mv_chE","C",40,0,0,"G","!Vazio().or.(mv_par14:=cGetFile('Arquivos |*.*','',,,,"+AllTrim(Str(nOpcGetFil))+"))","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"15",STR0077,"","","mv_chF","N",1,0,0,"C","","mv_par15",STR0078,"","","","",STR0079,"","","","","","","","","","","","","","","","","","","",""})
                     
For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ OR270FDATA บAutor  ณ Thiago             บ Data ณ  25/04/17 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Formata data para impressใo do relatorio                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ dData - Data a ser formatada                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออฯอออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OR270FDATA( dData )

Local cRetorno := ""

If Empty(ctod(dData))
	cRetorno := "  /  /  "
Else
	cRetorno := StrZero(Day(ctod(dData)),2) + "/" + StrZero(Month(ctod(dData)),2) + "/" + Right(Str(Year(ctod(dData)),4),2)
EndIf

Return cRetorno
