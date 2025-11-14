#include "protheus.ch"
#include "fwmvcdef.ch"

/** {Protheus.doc} OGX145
Rotina chamada através do Ponto de Entrada na exclusão do Documento de Entrada ( MATA103 )
Chamado após os PEs: MT100GRV (MATA100A) e MT100GRV (MATA103)

@param: 	lDeleta	-  
@return:	Nil
@author: 	Marlon Richard Trettin
@since: 	25/03/2015
@Uso: 		SIGAAGR
*/
// Função Original:ARMXPE10 
Function OGX145( lDeleta )
	Local aAreaAtu 		:= GetArea()
	Default lDeleta 	:= .f.
	
	If lDeleta
		
		// Exclusão do documento fiscal de entrada
		OGX145B() 
		
	EndIF
	
	RestArea( aAreaAtu )
Return( Nil )

/** {Protheus.doc} OGX145B
Rotina para exclusão do documento fiscal de entrada

@param: 	Nil
@return:	Nil
@author: 	Marlon Richard Trettin
@since: 	25/03/2015
@Uso: 		SIGAAGR
*/
Function OGX145B()
	Local aAreaAtu		:= GetArea()
	Local aAreaSD1 		:= SD1->( GetArea() )
	Local _F1FILIAL 	:= SF1->( F1_FILIAL )
	Local _F1CODROM		:= SF1->( F1_CODROM )
	Local _F1SERIE		:= SF1->( F1_SERIE )
	Local _F1DOC		:= SF1->( F1_DOC )
	Local _F1EMISSAO	:= SF1->( F1_EMISSAO )
	Local lNfCmplPrc	:= iIf( SF1->F1_TIPO == 'C', .T., .F. )
	Local cChave		:=''
	Local cChvNNC		:=''
	
	//-- Addicionado por emerson em 10/02/2015 --//
	IF lNfCmplPrc // -- Qdo estiver Excluindo uma nf. de complemento de Preço tenho q desvincular da NKC --/
		SD1->(DbSetOrder(1))
		SD1->(DbSeek(xFilial("SD1")+SF1->(F1_Doc+F1_Serie+F1_Fornece+F1_Loja)))
		While SD1->(!Eof()) .And. SD1->(D1_Filial+D1_Doc+D1_Serie+D1_Fornece+D1_Loja) == SF1->(F1_Filial+F1_Doc+F1_Serie+F1_Fornece+F1_Loja)
			//NKC->( DbSetOrder( 2 ) ) // NKC_FILIAL+NKC_CODCTR+NKC_CODROM+NKC_ITEROM+NKC_SERIE+NKC_DOCTO+NKC_DATA
			//cChave := FWxFilial( "NKC" ) + SD1->(D1_CTROG + D1_CODROM + D1_ITEROM + D1_SERIE + D1_DOC ) + DtoS(SD1->D1_EMISSAO)
			NKC->( DbSetOrder(3) )	//NKC_FILIAL+NKC_DOCTO+NKC_SERIE+NKC_FORCLI+NKC_LOJA+NKC_ITEM
			cChave := FWxFilial( "NKC" ) + SD1->(D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA ) 
			IF NKC->( DbSeek(  cChave  ) )
				
				While NKC->(!Eof()) .AND. NKC->(NKC_DOCTO + NKC_SERIE + NKC_FORCLI + NKC_LOJA ) == SD1->(D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA ) 

			    // Ajustando Vrs. da Tabela NNC Entregas da Fixação                          
			    NNC->( DbSetOrder( 1 ) ) // NNC_FILIAL+NNC_CODCTR+NNC_ITEMFX+NNC_CODROM+NNC_ITEROM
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
				
				NKC->( DbSkip() )
				EndDo
			EndIF
			SD1->( DbSkip() )
		EndDo
	EndIF
	//-------------------------------------------//
	// Reabre o romaneio relacionado à nota que foi excluída
	OGX145Reabre( xFilial("NJM"), _F1CODROM, _F1SERIE, _F1DOC )
	
	// Verifica se a NF excluída era uma Nota de Transito
	BeginSql Alias "QryNK2"
		Select
		R_E_C_N_O_ as NK2_RECNO
		From
		%Table:NK2% NK2
		Where
		NK2.NK2_FILIAL = %exp:_F1FILIAL% And
		NK2.NK2_SERNFT = %exp:_F1SERIE% And
		NK2.NK2_NUMNFT = %exp:_F1DOC% And
		NK2.NK2_DATNFT = %exp:DtoS( _F1EMISSAO )% And
		NK2.%NotDel%
	EndSql
	If .Not. QryNK2->( Eof() )
		
		NK2->( dbGoto( QryNK2->( NK2_RECNO ) ) )
		
		// Volta o status da Ordem de Transito para 1=Ordem de Transito 
		If NK2->( RecLock( "NK2", .f. ) )
			NK2->( NK2_STATUS )	:= "1"  // 1=Ordem de Transito
			NK2->( NK2_ROMANE )	:= Space( TamSX3( "NK2_ROMANE" )[1] )
			NK2->( NK2_SERNFT )	:= Space( TamSX3( "NK2_SERNFT" )[1] )
			NK2->( NK2_NUMNFT )	:= Space( TamSX3( "NK2_NUMNFT" )[1] )
			NK2->( NK2_DATNFT )	:= CtoD( "  /  /  " )
			NK2->( MsUnLock() )
		EndIf
	EndIf
	QryNK2->( dbCloseArea() )
	
	RestArea( aAreaSD1 )
	RestArea( aAreaAtu )
Return( NIL )

/** {Protheus.doc} OGX145Reabre
Rotina que reabre o romaneio relacionado à nota que foi excluída ou não existe na base

@param: 	Nil
@return:	Nil
@author: 	Marlon Richard Trettin
@since: 	25/03/2015
@Uso: 		SIGAAGR
*/
Function OGX145Reabre( pcFILIAL, pcCODROM, pcSERIE, pcDOC )
	Local aAreaAtu 	:= GetArea()
	Local aAreaNJJ	:= NJM->( GetArea() )
	Local aAreaNJM	:= NJM->( GetArea() )
	
	// Seleciona os registros de NJM (itens do romaneio) que possuem status fiscal = SIM (NJM_STAFIS = '2')
	BeginSql Alias "QryNJM"
		Select NJM.R_E_C_N_O_ as NJM_RECNO
		  From %Table:NJM% NJM
		 Where NJM.NJM_FILIAL = %exp:pcFILIAL% 
		   And	NJM.NJM_CODROM = %exp:pcCODROM% 
		   And	NJM.NJM_DOCSER = %exp:pcSERIE% 
		   And	NJM.NJM_DOCNUM = %exp:pcDOC% 
		   And NJM.NJM_STAFIS = %exp:"2"% 
		   And	NJM.%NotDel%
	EndSql
	While .Not. QryNJM->( Eof() )
			
		DbSelectArea( "NJM" )
		NJM->( dbGoto( QryNJM->( NJM_RECNO ) ) )
		
		// Atualiza o registro da NJM, reabrindo o mesmo
		OGX145ANJM()
		
		If NJM->( NJM_TIPO ) $ "4|5|8|9"
			
			// Atualiza valores financeiros provisorios do contrato
			OGA250ATUF( NJM->( NJM_CODCTR ), NJM->( NJM_QTDFIS ), IIF(NJM->( NJM_TIPO ) $ "4|5","1","2" ) )
			
		ElseIf NJM->( NJM_TIPO ) = '3' //Entrada para Depósito
			
			/******************************************************************************************************/
			/**            EXCLUSÃO CÁLCULO SERVIÇO QUANDO FOR RETENÇÃO QUE GEROU ROMANEIO RETORNO SIMBOLICO     **/
			/******************************************************************************************************/
			dbSelectArea( 'NKG' )
			dbSetOrder( 2 )
			dbSeek( xFilial( 'NKG' ) + NJM->( NJM_CODROM + NJM_ITEROM ) ) 
			While ! NKG->( Eof() ) .And. NKG->( NKG_FILIAL + NKG_CODROM + NKG_ITEROM ) == xFilial('NKG') + NJM->( NJM_CODROM + NJM_ITEROM )
					
				If RecLock( 'NKG', .f. )
					NKG->( dbDelete() )
					NKG->( MsUnlock() )
				EndIf
				
				NKG->( dbSkip() )
			EndDo
			/******************************************************************************************************/
			
		EndIf
		
		QryNJM->( dbSkip() )
	EndDo
	QryNJM->( dbCloseArea() )
	
	// Atualiza o registro de NJJ, reabrindo o romaneio
	OGX145AtNJJ( pcFILIAL, pcCODROM )
	
	RestArea( aAreaNJM )
	RestArea( aAreaNJJ )
	RestArea( aAreaAtu )
	
Return( Nil )


/** {Protheus.doc} OGX145ANJM
Atualiza o registro de NJM reabrindo. 

@param: 	pcNumPed - Numero do PV
@return:	Nil
@author: 	Marlon Richard Trettin
@since: 	20/04/2015
@Uso: 		SIGAAGR 
*/
Function OGX145ANJM( pcNumPV )
	Local aAreaNJM	:= GetArea( "NJM" )
	
	// Volta o status fiscal do romaneio para NAO (NJM_STAFIS = '1')
	If NJM->( RecLock( "NJM", .f. ) )
		NJM->( NJM_STAFIS )	:= "1"  //1=Sem Fiscal;2=Com Fiscal;3=Gerencial
		NJM->( NJM_DTRANS )	:= CtoD( "//" )
		If NJM->NJM_TPFORM == "1" ;			// Se Formulário Próprio = 1 ( SIM )
		.Or. NJM->( NJM_TIPO ) $ "2|4|6|8" // ou Tipo do Romaneio = SAIDA
			NJM->( NJM_DOCSER )	:= Space( TamSX3( "NJM_DOCSER" )[1] )
			NJM->( NJM_DOCNUM )	:= Space( TamSX3( "NJM_DOCNUM" )[1] )
			NJM->( NJM_DOCEMI )	:= CtoD( "//" )
			NJM->( NJM_DOCESP ) := Space( TamSX3( "NJM_DOCESP" )[1] )
			NJM->( NJM_CHVNFE ) := Space( TamSX3( "NJM_CHVNFE" )[1] )
		EndIf
		If Empty( pcNumPV )
			NJM->( NJM_PEDIDO ) := Space( TamSX3( "NJM_PEDIDO" )[1] )
		EndIf
		
		NJM->( MsUnLock() )
	EndIf
	
	RestArea( aAreaNJM )
Return( Nil )

/** {Protheus.doc} OGX145AtNJJ
Atualiza o registro de NJJ reabrindo o romaneio. 

@param: 	pcFilial - Filial do romaneio
@param: 	pcCodRom - Código do romaneio
@return:	Nil
@author: 	Marlon Richard Trettin
@since: 	20/04/2015
@Uso: 		SIGAAGR 
*/
Function OGX145AtNJJ( pcFilial, pcCodRom )
	Local aAreaNJJ	:= GetArea( "NJJ" )
	
	NJJ->( DbSetOrder( 1 ) )
	If NJJ->( dbSeek( pcFilial + pcCodRom ) )
		
		// Atualiza o status do romaneio (NJJ)
		If RecLock( "NJJ", .f. )
			NJJ->( NJJ_STATUS ) := "2"  // 2=Atualizado
			NJJ->( NJJ_STAFIS ) := "1"  // 1=Sem Fiscal
			NJJ->( NJJ_DTRANS ) := CtoD( "//" )
			If NJJ->( NJJ_TPFORM ) == "1"; 		// Se Formulário Próprio = 1 ( SIM )
			.Or. NJJ->( NJJ_TIPO ) $ "2|4|6|8" // ou Tipo do Romaneio = SAIDA
				NJJ->( NJJ_DOCSER ) := Space( TamSX3( "NJJ_DOCSER" )[1] )
				NJJ->( NJJ_DOCNUM ) := Space( TamSX3( "NJJ_DOCNUM" )[1] )
				NJJ->( NJJ_DOCEMI ) := CtoD( "//" )
				NJJ->( NJJ_DOCESP ) := Space( TamSX3( "NJJ_DOCESP" )[1] )
				NJJ->( NJJ_CHVNFE ) := Space( TamSX3( "NJJ_CHVNFE" )[1] )
			EndIf
			NJJ->( msUnLock() )
		EndIf
		
	EndIf
	
	RestArea( aAreaNJJ )
Return( Nil )