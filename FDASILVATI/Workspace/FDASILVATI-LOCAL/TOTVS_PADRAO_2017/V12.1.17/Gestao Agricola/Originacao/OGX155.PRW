#INCLUDE "OGX155.ch"
#include "protheus.ch"


/** {Protheus.doc} OGX155
Rotina chamada através do Ponto de Entrada no final da gravação do Documento de Saída ( MATA460 )
Chamado dos antes dos PEs: M460FIM (MATA460) e M460FIM (MATA461)

@param: 	Nil
@return:	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
//Programa Original: ARMXPE02 
Function OGX155()
	Local aAreaAtu 	:= GetArea()
	Local aAreaSC5 	:= SC5->( GetArea() )
	Local aAreaSC6 	:= SC6->( GetArea() )
	Local aAreaSD2 	:= SD2->( GetArea() )
	Local aAreaNJJ 	:= NJJ->( GetArea() )
	Local aAreaNJR 	:= NJR->( GetArea() )
	Local aAreaADA 	:= ADA->( GetArea() )
	Local aAreaSE1 	:= SE1->( GetArea() )

	Local lPrimeiro	:= .t.
	Local cCodCtr		:= ""
	Local cCodRom		:= ""
	Local aVlrTot       := {}
	Local nPos          := 0
	Local nVlrNJM       := 0
	local nx			:= 0

	dbselectArea( "SD2" ) // Item da NF de Saída
	dbSetOrder( 3 )
	If dbSeek( xFilial( "SD2" ) + SF2->( F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA ) )
		While .Not. SD2->( Eof() ) ;
				.And. SD2->( D2_FILIAL + D2_DOC + D2_SERIE + D2_CLIENTE + D2_LOJA) == xFilial("SD2") + SF2->( F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA )
		
			dbSelectArea( "SC5" ) // Cabecalho do PV
			dbSetOrder( 1 )
			If dbSeek( xFilial( "SC5" ) + SD2->( D2_PEDIDO ) )
			
				dbSelectArea( "SC6" ) // Item do PV
				dbSetOrder( 1 )
				If dbSeek( xFilial( "SC6" ) + SD2->( D2_PEDIDO ) + SD2->( D2_ITEMPV ) )
				
					dbSelectArea( "NJJ" ) // Romaneio
					NJJ->( dbSetOrder(1) )
					If dbSeek( xFilial( "NJJ" ) + SC6->( C6_CODROM ) )
					
						If .Not. Empty( SC6->( C6_CTROG ) )
						
						// Vincula a NF ao Romaneio
							RecLock( "SF2", .f. )
							SF2->( F2_CODROM ) 	:= NJJ->( NJJ_CODROM )
							SF2->( msUnLock() )
						
						// Vincula o Item da NF ao Romaneio
							RecLock( "SD2", .f. )
							SD2->( D2_CTROG ) 	:= SC6->( C6_CTROG )
							SD2->( D2_CODSAF ) 	:= SC6->( C6_CODSAF )
							SD2->( D2_CODROM ) 	:= SC6->( C6_CODROM )
							SD2->( D2_ITEROM )	:= SC6->( C6_ITEROM )
							cCodRom				:= SC6->( C6_CODROM )
							msUnLock("SD2")
					
							dbSelectArea( "NJM" ) // Item do romaneio
							dbSetOrder( 1 )
							If dbSeek( xFilial( "NJM" ) + SC6->( C6_CODROM ) + SC6->( C6_ITEROM ) )
							
							// Atualiza o item do romaneio (NJM)
								RecLock( "NJM", .f. )
								NJM->( NJM_DOCSER ) := SF2->( F2_SERIE   )
								NJM->( NJM_DOCNUM ) := SF2->( F2_DOC     )
								NJM->( NJM_DOCEMI ) := SF2->( F2_EMISSAO )
								NJM->( NJM_DOCESP ) := SF2->( F2_ESPECIE )
								NJM->( NJM_CHVNFE ) := SF2->( F2_CHVNFE )
								NJM->( NJM_STAFIS ) := "2"
								NJM->( NJM_DTRANS ) := dDatabase
								msUnLock("NJM")
							
								If NJJ->( NJJ_TIPO ) $ "6|8"
								//criar os totais
									nPos  := aScan(aVlrTot,{|x| x[1] == NJM->( Recno() )  })
									If nPos > 0
										aVlrTot[nPos][2] += SD2->( D2_TOTAL )
									else
										aadd (aVlrTot, {NJM->( Recno() ),  SD2->( D2_TOTAL )} )
									endif
								endif
							
							// Atualiza o registro de NJJ com o primeiro de NJM
								OGX140AtNJJ( xFilial( "NJJ" ), NJJ->( NJJ_CODROM ) )
							
								If NJM->( NJM_TIPO ) $ "4|5|8|9"
									If Empty(cCodCtr) .and. NJM->( NJM_TIPO ) = "4"
										cCodCtr := SC6->( C6_CTROG )
									EndiF
								
									SF4->( dbSetOrder( 1 ) )
									SF4->( dbSeek( xFilial( "SF4" ) + SD2->( D2_TES ) ) )
									If SF4->( F4_DUPLIC ) = "S"
									
									// Atualiza valores financeiros provisorios do contrato
										OGA250ATUF(NJM->( NJM_CODCTR ), NJM->( NJM_QTDFIS ), IIF(NJM->( NJM_TIPO ) $ "4|5","2","1" ))
									
										dbSelectArea( "SE1" ) // Titulo a Receber
										dbSetOrder( 2 )  //E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
										dbSeek( xFilial( "SE1" ) + SF2->( F2_CLIENTE + F2_LOJA + F2_PREFIXO + F2_DUPL ) )
										While .Not. SE1->( Eof() ) .And. SE1->( E1_FILIAL ) == xFilial( "SE1" );
												.And. SE1->( E1_CLIENTE + E1_LOJA + E1_PREFIXO + E1_NUM ) ==  SF2->( F2_CLIENTE + F2_LOJA + F2_PREFIXO + F2_DUPL ) ;
												.And. Empty( SE1->( E1_CTROG ) )
											
											If	RecLock( "SE1", .f. )
												SE1->( E1_MOVIMEN ) 	:= dDatabase
												SE1->( E1_CTROG )		:= cCodCtr
												SE1->( E1_CODSAF )	:= NJM->( NJM_CODSAF )
											
											/*NN7->( dbSetOrder( 1 ) )
											NN7->( dbSeek( xFilial( "NN7" ) + cCodCtr ) )
											
											While !NN7->( Eof() ) .And. xFilial( "NN7" ) = NN7->( NN7_FILIAL ) .And. cCodCtr = NN7->( NN7_CODCTR ) .And. NN7->( NN7_DTVENC ) >= dDatabase
												SE1->( E1_VENCREA ) 	:= DataValida(NN7->( NN7_DTVENC ),.T.)
												SE1->( E1_VENCTO ) 	:= NN7->( NN7_DTVENC )
												SE1->( E1_NATUREZ ) 	:= NN7->( NN7_NATURE )
												SE1->( E1_CCD ) 		:= NN7->( NN7_CCD )
												Exit
											EndDo
											*/
											
												msUnLock("SE1")
											EndIf
										
											SE1->( DbSkip() )
										EndDo
									EndIf
								EndIf
							
								If NJM->( NJM_TIPO ) = "6" .and. NJM->NJM_TRSERV $ '1|2'   // retorno depósito terceiros e transfere serviços
								
									dbSelectArea( "SD1" )  // ITENS DA NOTA DE ENTRADA ORIGINAL
									dbSetOrder( 1 )
									dbSeek( xFilial( "SD1" ) + SD2->D2_NFORI + SD2->D2_SERIORI + SD2->D2_CLIENTE + SD2->D2_LOJA + SD2->D2_COD + SD2->D2_ITEMORI)
									While ! SD1->( Eof() ) ;
											.And. SD1->D1_FILIAL  = xFilial('SD1') ;
											.And. SD1->D1_DOC     = SD2->D2_NFORI  ;
											.And. SD1->D1_SERIE   = SD2->D2_SERIORI;
											.And. SD1->D1_FORNECE = SD2->D2_CLIENTE;
											.And. SD1->D1_LOJA    = SD2->D2_LOJA   ;
											.And. SD1->D1_COD     = SD2->D2_COD    ;
											.And. SD1->D1_ITEM    = SD2->D2_ITEMORI
									
										dbSelectArea('NKG')
										dbSetOrder(2)
										dbSeek( xFilial('NKG') + NJM->( NJM_CODROM + NJM_ITEROM ) )
										While ! NKG->( Eof() );
												.And. NKG->( NKG_FILIAL + NKG_CODROM + NKG_ITEROM ) == xFilial('NKG') + NJM->( NJM_CODROM + NJM_ITEROM )
											
											If Empty(NKG->NKG_FECSER) .Or. NKG->NKG_FECSER = ''
											
												AGRDELEREG('NKG',(cAliasQuery)->NKG_CODCTR+(cAliasQuery)->NKG_ITEMOV,1,.f.)
											
											Endif
											
											NKG->( DbSkip() )
										EndDo
									
										SD1->( DbSkip() )
									EndDo
								Endif
							EndIf
						Endif
					EndIf
				Endif
			EndIf
				
			dbSelectArea( "SD2" )
			SD2->( dbSkip() )
		EndDo
	
		for nx := 1 to len(aVlrTot) //atualização de valores totais
		
			dbSelectArea( "NJM" )
			NJM->( DbGoTo( aVlrTot[nx][1] ) )	//posiciona conforme recno
		
			If RecLock( "NJM", .F. )
				nVlrNJM := NJM->( NJM_VLRTOT )		//atualiza a NJR primeiro, revertendo a soma, corrigindo o valor informado ao atualizar o contrato
			
			//atualiza a NJM com o valor total e unitário
				NJM->( NJM_VLRUNI ) := aVlrTot[nx][2] / NJM->( NJM_QTDFIS )
				NJM->( NJM_VLRTOT ) := aVlrTot[nx][2]
				msUnLock("NJM")
			
			//atualiza os dados da NJJ
				OGX140AtNJJ( xFilial( "NJJ" ), NJM->( NJM_CODROM ) )
			
				dbSelectArea( "NJR" )
				NJR->( dbSetOrder( 1 ) )
			
				if NJR->( dbSeek( FWxFilial( "NJR" ) + NJM->( NJM_CODCTR ) ) ) //atualiza a NJR com o novo valor da NJM
					RecLock( "NJR", .F. )
					NJR->( NJR_VLSFIS ) = (NJR->( NJR_VLSFIS ) - nVlrNJM) + NJM->( NJM_VLRTOT )
					If NJR->( NJR_TIPO ) = "3"
						NJR->( NJR_SLDTOT ) := NJR->( NJR_VLEFIS ) - NJR->( NJR_VLSFIS )
					endif
					msUnLock("NJR")
				endif
		
			endif
	
				
		end
	
		If !Empty(cCodCtr) .And. .Not. Empty( NJJ->NJJ_CHVNFE )
		
			RecLock( "SF2", .f. )
			SF2->( F2_CHVNFE ) := NJJ->( NJJ_CHVNFE )
			SF2->( msUnLock() )
		EndIf
	EndIf
/*
	If !Empty(cCodCtr)
		dbSelectArea( "NJJ" )
		dbSetOrder( 1 )
		If dbSeek( xFilial( "NJJ" ) + cCodRom )
		
			If !Empty(AllTrim(Posicione( "NJ0", 1, FWxFilial( "NJ0" ) + NJJ->( NJJ_CODENT ) + NJJ->( NJJ_LOJENT ), "NJ0_CODCRP" )))
			
				BeginSql Alias 'QryNJM'
					Select *
					From %table:NJM% NJM
					Where NJM.NJM_FILIAL = %xFilial:NJJ%
					And NJM.NJM_CODROM = %Exp:NJJ->( NJJ_CODROM )%
					And NJM.NJM_CODENT = %Exp:NJJ->( NJJ_CODENT )%
					And NJM.NJM_LOJENT = %Exp:NJJ->( NJJ_LOJENT )%
					And NJM.NJM_STAFIS = '1'
					And NJM.%NotDel%
				EndSql
				dbGotop()
			
				If QryNJM->( Eof() )
					GeraDestNJJ ()
				EndIf
				QryNJM->( dbCloseArea( ) )
			EndIf
		EndIf
	EndIf
*/
	ftroca()

	RestArea( aAreaSE1 )
	RestArea( aAreaADA )
	RestArea( aAreaNJR )
	RestArea( aAreaNJJ )
	RestArea( aAreaSC5 )
	RestArea( aAreaSC6 )
	RestArea( aAreaSD2 )
	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} GeraDestNJJ
Função auxiliar para transferência entre filiais
@param:		Nil
@author: 	Fernando Pereira Leite
@since: 	18/03/2014
@Uso: 		OGA250 - Rotina de Romaneios
*/

Static Function GeraDestNJJ()

	Local aAreaAtu := GetArea()
	Local cNewNJJ	 := ""
//Local nX		 := 0
	Local cCodFil  := Posicione( "NJ0", 1, FWxFilial( "NJ0" ) + NJJ->( NJJ_CODENT ) + NJJ->( NJJ_LOJENT ), "NJ0_CODCRP" )

//Posiciona na Entidade da Filial para geração do Romaneio de entrada na outra Filial						
	dbSelectArea( "NJ0" )
	dbSetOrder( 5 )
	If .Not. dbSeek( FWxFilial( "NJ0" ) + NJJ->( NJJ_FILIAL ) )
		Return( Nil )
	EndIf

	BeginSql Alias "QryNJJ"
		column NJJ_DATA	As Date
		Select *
		From %table:NJJ% NJJ
		Where NJJ.NJJ_FILIAL = %xFilial:NJJ%
		And NJJ.NJJ_CODROM = %Exp:NJJ->( NJJ_CODROM )%
		And NJJ.%NotDel%
	EndSql
	dbGoTop()

	cNewNJJ := GETSXENUM("NJJ","NJJ_CODROM",cCodFil+x2path("NJJ")); ConfirmSX8()

	dbSelectArea( "NJJ" )
	RecLock( "NJJ", .t. )
	NJJ->( NJJ_FILIAL ) 	:= cCodFil
	NJJ->( NJJ_CODROM ) 	:= cNewNJJ
	NJJ->( NJJ_FILREL ) 	:= QryNJJ->( NJJ_FILIAL )
	NJJ->( NJJ_ROMREL ) 	:= QryNJJ->( NJJ_CODROM )
	NJJ->( NJJ_TIPO ) 	:= "5"
	NJJ->( NJJ_CODENT ) 	:= NJ0->( NJ0_CODENT )
	NJJ->( NJJ_LOJENT ) 	:= NJ0->( NJ0_LOJENT )
	NJJ->( NJJ_ENTENT ) 	:= NJ0->( NJ0_CODENT )
	NJJ->( NJJ_ENTLOJ ) 	:= NJ0->( NJ0_LOJENT )
	NJJ->( NJJ_STATUS )	:= "0"
	NJJ->( NJJ_STSPES )  := "0"
	NJJ->( NJJ_STSCLA )  := "0"
	NJJ->( NJJ_TPFORM ) 	:= "2"
	NJJ->( NJJ_STAFIS ) 	:= "1"
	NJJ->( NJJ_DATA ) 	:= QryNJJ->( NJJ_DATA )
	NJJ->( NJJ_PLACA ) 	:= QryNJJ->( NJJ_PLACA )
	NJJ->( NJJ_CODTRA )  := QryNJJ->( NJJ_CODTRA )
	NJJ->( NJJ_CODMOT )	:= QryNJJ->( NJJ_CODMOT )
	NJJ->( NJJ_CODSAF ) 	:= QryNJJ->( NJJ_CODSAF )
	NJJ->( NJJ_CODPRO )	:= QryNJJ->( NJJ_CODPRO )
	NJJ->( NJJ_UM1PRO )	:= QryNJJ->( NJJ_UM1PRO )
	NJJ->( NJJ_TABELA )	:= QryNJJ->( NJJ_TABELA )
	NJJ->( NJJ_DOCSER ) 	:= QryNJJ->( NJJ_DOCSER )
	NJJ->( NJJ_DOCNUM ) 	:= QryNJJ->( NJJ_DOCNUM )
	NJJ->( NJJ_DOCEMI ) 	:= QryNJJ->( NJJ_DOCEMI )
	NJJ->( NJJ_DOCESP ) 	:= QryNJJ->( NJJ_DOCESP )
	NJJ->( NJJ_CHVNFE ) 	:= QryNJJ->( NJJ_CHVNFE )
	NJJ->( NJJ_QTDFIS ) 	:= QryNJJ->( NJJ_QTDFIS )
	NJJ->( NJJ_VLRUNI ) 	:= QryNJJ->( NJJ_VLRUNI )
	NJJ->( NJJ_VLRTOT ) 	:= QryNJJ->( NJJ_VLRTOT )
	NJJ->( NJJ_OBS )		:= STR0001 + QryNJJ->( NJJ_FILIAL ) + STR0002 + QryNJJ->( NJJ_CODROM ) //"Origem Filial:"###" Romaneio: "
	msUnLock("NJJ")

	dbSelectArea( "NJJ" )
	dbSetOrder( 1 )
	If dbSeek( xFilial( "NJJ" ) + QryNJJ->( NJJ_CODROM ))
		RecLock( "NJJ", .f. )
		NJJ->( NJJ_FILREL ) 	:= cCodFil
		NJJ->( NJJ_ROMREL ) 	:= cNewNJJ
		NJJ->( NJJ_OBS )		:= AllTrim(NJJ->( NJJ_OBS )) + STR0003 + cCodFil + STR0002 + cNewNJJ //"Destino Filial:"###" Romaneio: "
		msUnLock("NJJ")
	EndIf

	BeginSql Alias "QryNJM"
		column NJM_DOCEMI As Date
		Select *
		From %table:NJM% NJM
		Where NJM.NJM_FILIAL = %xFilial:NJM%
		And NJM.NJM_CODROM = %Exp:NJJ->( NJJ_CODROM )%
		And NJM.NJM_CODENT = %Exp:NJJ->( NJJ_CODENT )%
		And NJM.NJM_LOJENT = %Exp:NJJ->( NJJ_LOJENT )%
		And NJM.%NotDel%
	EndSql
	dbGoTop()

	While .Not. QryNJM->( Eof() )
		dbSelectArea( "NJM" )
		RecLock( "NJM", .t. )
		NJM->( NJM_FILIAL ) := cCodFil
		NJM->( NJM_CODROM ) := cNewNJJ
		NJM->( NJM_ITEROM ) := QryNJM->( NJM_ITEROM )
		NJM->( NJM_CODCTR ) := ""
		NJM->( NJM_CODENT ) := NJ0->( NJ0_CODENT )
		NJM->( NJM_LOJENT ) := NJ0->( NJ0_LOJENT )
		NJM->( NJM_PERDIV ) := QryNJM->( NJM_PERDIV )
		NJM->( NJM_TPFORM ) := "2"
		NJM->( NJM_STAFIS ) := "1"
		NJM->( NJM_DTRANS ) := dDatabase
		NJM->( NJM_DOCSER ) := QryNJM->( NJM_DOCSER )
		NJM->( NJM_DOCNUM ) := QryNJM->( NJM_DOCNUM )
		NJM->( NJM_DOCEMI ) := QryNJM->( NJM_DOCEMI )
		NJM->( NJM_DOCESP ) := QryNJM->( NJM_DOCESP )
		NJM->( NJM_CHVNFE ) := QryNJM->( NJM_CHVNFE )
		NJM->( NJM_QTDFIS ) := QryNJM->( NJM_QTDFIS )
		NJM->( NJM_VLRUNI ) := QryNJM->( NJM_VLRUNI )
		NJM->( NJM_VLRTOT ) := QryNJM->( NJM_VLRTOT )
		msUnLock("NJM")
	
		QryNJM->( dbSkip() )
	Enddo

	QryNJM->( dbCloseArea( ) )

	BeginSql Alias "QryNJK"
		Select *
		From %table:NJK% NJK
		Where NJK.NJK_FILIAL = %xFilial:NJK%
		And NJK.NJK_CODROM = %Exp:NJJ->( NJJ_CODROM )%
		And NJK.%NotDel%
	EndSql
	dbGoTop()

	While .Not. QryNJK->( Eof() )
		dbSelectArea( "NJK" )
		RecLock( "NJK", .t. )
		NJK->( NJK_FILIAL ) 	:= cCodFil
		NJK->( NJK_CODROM ) 	:= cNewNJJ
		NJK->( NJK_ITEM )	  	:= QryNJK->( NJK_ITEM )
		NJK->( NJK_CODDES )	:= QryNJK->( NJK_CODDES )
			
		msUnLock("NJK")
	
		QryNJK->( dbSkip() )
	Enddo

	QryNJK->( dbCloseArea( ) )

	QryNJJ->( dbCloseArea( ) )

Return( Nil )


//--<< Grava o contrato de Compra na Se1 >>--

/** {Protheus.doc} fTroca
Definido por Vanilda
Rotina ref. ao processo de troca , verifica se a Nf Refere-se a UM PV , de contrato de parceria, e se o contrato
de parceria possui um relacionamento de troca.

@param: 	Nil
@return:	Nil
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		SIGAAGR - Agro Industria
*/
 
Static Function FTroca()

	Local aAreaAtu 	:= GetArea()
	Local aAreaSC6 	:= SC6->( GetArea() )
	Local aAreaSD2 	:= SD2->( GetArea() )
	Local aAreaADA 	:= ADA->( GetArea() )
	Local aAreaSE1 	:= SE1->( GetArea() )	
	
//É imprescIndivel que em acordos de troca n. se tenha dois contratos, na mesma nf, isso ja foi tratado no AGRA900
	
	dbSelectArea( "SD2" )
	SD2->( dbSetOrder(3) ) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	IF SD2->(dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE))
		
		dbSelectArea( "SC6" )
		SC6->( dbSetOrder( 1 ) ) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
		If dbSeek( xFilial( "SC6" ) + SD2->( D2_PEDIDO+ D2_ITEMPV ) )
			
			dbSelectArea( "ADA" )
			ADA->( dbSetOrder( 1 ) ) //ADA_FILIAL+ADA_NUMCTR
			
			If dbSeek( xFilial( "ADA" ) + SC6->C6_CONTRAT )
				nTxaMoeda := 0
				cNktTrcNum := ''
				IF ADA->(FieldPos('ADA_TRCNUM')) >0
					cNktTrcNum:= Posicione("ADA", 1, xFilial("ADA")+SC6->C6_CONTRAT, "ADA_TRCNUM")
							
					dbSelectArea( "NKT" ) //--Tab. Acordo de Trocas --//
					NKT->( dbSetOrder( 1 ) )
					IF NKT->( dbSeek( xFilial( "NKT" ) + cNktTrcNum ) )
						nTxaMoeda	:= NKT->NKT_VRPAUT
					EndIF
					
				EndIF
			
				
				SE1->(dbSetOrder(2)) 	//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
				SE1->(dbSeek(xFilial("SE1")+SF2->(F2_CLIENTE+F2_LOJA+F2_PREFIXO+F2_DUPL)))
				
				While SE1->(!EOF()) .And. SE1->E1_FILIAL == xFilial("SE1") ;
						.And. SE1->(E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM) == SF2->(F2_CLIENTE+F2_LOJA+F2_PREFIXO+F2_DUPL)
					IF nTxaMoeda > 0
						RecLock("SE1",.F.)
						SE1->E1_TXMOEDA := nTxaMoeda
						SE1->(MsUnLock())
					EndIF
					SE1->(dbSkip())
				EndDo
			EndIF
		EndIF
	EndIf
	
	
	RestArea( aAreaSE1 )
	RestArea( aAreaADA )
	RestArea( aAreaSD2 )
	RestArea( aAreaSC6 )
	RestArea( aAreaAtu )
	
Return( Nil )
