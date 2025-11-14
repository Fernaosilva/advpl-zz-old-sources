#include "protheus.ch"

/** {Protheus.doc} OGX165
Rotina chamada através do Ponto de Entrada durante a exclusão do Documento de Saída ( MATA520 )
Chamado antes dos PEs: SF2520E (MATA520) e SF2520E (MATA521).

@param: 	Nil
@return:	Nil
@author: 	Bruna Rocio
@since: 	09/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
//Programa Original: ARMXPE04 

Function OGX165()

	Local aAreaAtu 	:= GetArea()
	Local aAreaSF2 	:= SF2->( GetArea() )
	Local aAreaSD2 	:= SD2->( GetArea() )
	Local nX			:= 0
	Local aNJM			:= { { "", "", 0, ""} } // Inicializa com a primeira linha em branco para não dar erro no aScan()
	Local lNfCmplPrc	:= iIf( SF2->F2_TIPO == 'C', .T., .F. )

	//-- Addicionado por emerson em 10/02/2015 --//
	IF lNfCmplPrc 								// -- Qdo estiver Excluindo uma nf. de complemento de Preço tenho q desvincular da NKC --/
		SD2->(DbSetOrder(3))  					//D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
		SD2->(DbSeek(xFilial("SD2")+SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)))
		While SD2->(!Eof()) .And. SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA) == SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)
			NKC->( DbSetOrder( 2 ) ) 			// NKC_FILIAL+NKC_CODCTR+NKC_CODROM+NKC_ITEROM+NKC_SERIE+NKC_DOCTO+NKC_DATA
			cChave := FWxFilial( "NKC" ) + SD2->(D2_CTROG + D2_CODROM + D2_ITEROM + D2_SERIE + D2_DOC ) + DtoS(SD2->D2_EMISSAO)
			IF NKC->( DbSeek(  cChave  ) )
												// Ajustando Vrs. da Tabela NNC Entregas da Fixação                          
				NNC->( DbSetOrder( 1 ) ) 		// NNC_FILIAL+NNC_CODCTR+NNC_ITEMFX+NNC_CODROM+NNC_ITEROM
				cChvNNC := FWxFilial( "NNC" ) + NKC->(NKC_CODCTR+NKC_ITEMFX+NKC_CODROM+NKC_ITEROM)
				IF NNC->( DbSeek(  cChvNNC  ) )
					RecLock('NNC',.F.)
					NNC->NNC_VLCMPL -= NKC->NKC_VRTOT
					NNC->NNC_VLIMPC -= NKC->NKC_VRIMP
					IF NKC->NKC_FORMUL == 'S' .and. NNC->NNC_VLFBAJ > 0 // Indica que o Vr. da Nf. emitida foi ajustado Para tentar Garantir Vlr. Liq. fix. no Financeiro 
						NNC->NNC_VLFBAJ := 0
					EndIF
					NNC->NNC_Status := ''
					NNC->( MsUnlock() )
					// -- Atualizando o Status de Forma Centralizada --
					Reclock("NNC",.f. )
					NNC->NNC_STATUS := OG430STAT( NNC->(Recno() )  ) 
					NNC->( MsUnlock() )
				EndIF
				// Fim Ajustando Vrs. Tabela Entregas

				RecLock('NKC',.F.)
				NKC->(dbDelete())
				NKC->(MsUnlock())
			EndIF
			SD2->( DbSkip() )
		EndDo
	EndIF
	//-------------------------------------------//

	dbselectArea( "SD2" )
	dbSetOrder( 3 ) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	If dbSeek( xFilial( "SD2" ) + SF2->( F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA ) ) 
		While ! SD2->( Eof() ) .And. SD2->( D2_FILIAL + D2_DOC + D2_SERIE + D2_CLIENTE + D2_LOJA ) == xFilial("SD2") + SF2->( F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA ) 

			dbSelectArea( "NJM" )
			dbSetOrder( 3 ) //NJM_FILIAL+NJM_PEDIDO
			If dbSeek( xFilial( "NJM" ) + SD2->( D2_PEDIDO ) )
				While ! NJM->( Eof() ) .And. NJM->( NJM_FILIAL + NJM_PEDIDO ) == xFilial( "NJM" ) + SD2->( D2_PEDIDO )

					// Se não achou a linha da NJM no array aNJM
					If aScan( aNJM, { |x| x[3] == NJM->( Recno() ) } ) == 0

						// Exclui primeira linha em branco do array aNJM
						If Len( aNJM ) > 0
							If aNJM[ 1, 3 ] == 0
								aNJM := {}
							EndIf
						EndIf

						aAdd( aNJM, { NJM->( NJM_FILIAL ), NJM->( NJM_CODROM ), NJM->( Recno() ), NJM->( NJM_PEDIDO ) } )

					EndIf

					NJM->( DbSkip() ) 
				EndDo

			Else

				//Prestação de serviço não possui tabela Itens de Comercialização - NJM	

				/*************************************************************************************************************************************/
				/**            EXCLUSÃO CÁLCULO SERVIÇO QUANDO GEROU NOTA FISCAL DE PRESTAÇÃO DE SERVIÇOS ** SEM ROMANEIO, SÓ NOTA FISCAL           **/
				/*************************************************************************************************************************************/
				dbSelectArea('NKG')
				dbSetOrder(5)
				dbSeek( xFilial('NKG') + SD2->( D2_DOC + D2_SERIE + D2_CLIENTE + D2_LOJA ) )
				While ! NKG->( Eof() ) .And. NKG->( NKG_FILIAL ) == xFilial('NKG');
				.And. NKG->( NKG_DOCNUM + NKG_DOCSER + NKG_CODENT + NKG_LOJENT ) == SD2->( D2_DOC + D2_SERIE + D2_CLIENTE + D2_LOJA )

					If RecLock('NKG',.f.)	
						NKG->(dbDelete())
						NKG->(MsUnlock())
					EndIf

					NKG->( dbSkip() )
				EndDo
				/*************************************************************************************************************************************/

			EndIf

			SD2->( DbSkip() )
		EndDo

		// Se o array só possui a primeira linha em branco, exclui a mesma
		If Len( aNJM ) > 0
			If aNJM[ 1, 3 ] == 0
				aNJM := {}
			EndIf
		EndIf

		// Atualiza o status do romaneio (NJJ)
		If Len( aNJM ) > 0
			For nX := 1 to Len( aNJM )

				// Reabre o romaneio que não possui documento fiscal relacionado
				OGX165Reabre( aNJM[ nX, 1 ], aNJM[ nX, 2 ], aNJM[ nX, 3 ], aNJM[ nX, 4 ] )

			Next nX	
		EndIf

	EndIf

	RestArea( aAreaSD2 )
	RestArea( aAreaSF2 )
	RestArea( aAreaAtu )
Return( )


/** {Protheus.doc} OGX165Reabre
Rotina que reabre o romaneio relacionado à nota que foi excluída ou não existe na base

@param: 	Nil
@author: 	Marlon Richard Trettin
@since: 	25/03/2015
@Uso: 		SIGAAGR
*/
Function OGX165Reabre( pcFilial, pcCodRom, pnNJMRecno, pcNumPV )
	Local aAreaAtu 	:= GetArea()
	Default pcNumPV 	:= ""

	dbSelectArea( "NJM" )
	DbGoTo( pnNJMRecno )

	// Atualiza o registro da NJM, reabrindo o mesmo
	OGX145ANJM( pcNumPV )

	If NJM->( NJM_TIPO ) == '6'

		/******************************************************************************************************/
		/**            EXCLUSÃO CÁLCULO SERVIÇO QUANDO FOR RETENÇÃO QUE GEROU ROMANEIO RETORNO SIMBOLICO     **/
		/******************************************************************************************************/
		dbSelectArea('NKG')
		dbSetOrder(2)
		dbSeek( xFilial('NKG') + NJM->( NJM_CODROM + NJM_ITEROM ) )
		While ! NKG->( Eof() ) .And. NKG->( NKG_FILIAL + NKG_CODROM + NKG_ITEROM ) == xFilial('NKG') + NJM->( NJM_CODROM + NJM_ITEROM )

			If RecLock( 'NKG', .f. )	
				NKG->( dbDelete() )
				NKG->( MsUnlock() )
			EndIf

			NKG->( dbSkip() )
		EndDo	
		/******************************************************************************************************/

	ElseIf NJM->( NJM_TIPO ) $ "4|5|8|9"

		// Rotina para atualização dos valores financeiros provisorios do contrato
		OGA250ATUF( NJM->( NJM_CODCTR ), NJM->( NJM_QTDFIS ), IIF( NJM->( NJM_TIPO ) $ "4|5", "1", "2" ) )

	EndIf		

	// Atualiza o registro de NJJ, reabrindo o romaneio
	OGX145AtNJJ( pcFilial, pcCodRom )

	RestArea( aAreaAtu )
Return( Nil )