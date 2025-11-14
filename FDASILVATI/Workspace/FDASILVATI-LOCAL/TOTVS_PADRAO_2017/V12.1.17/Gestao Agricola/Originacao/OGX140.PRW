#include "protheus.ch"
#include "fwmvcdef.ch"


/** {Protheus.doc} OGX140
Rotina chamada através do Ponto de Entrada no final da gravação do Documento de Entrada ( MATA103 )
Chamado após os PEs: MT100AGR (MATA100) e MT100AGR (MATA103)

@param:     lExec   - .T. força a rotina a ser executada independente de onde estiver sendo chamada.
@return:    Nil
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       SIGAAGR 
*/
// Função Original:ARMXPE05 
 
Function OGX140( lExec )
    Local aAreaAtu  := GetArea()
    Local aAreaSF1  := SF1->(GetArea())
    Local aAreaSF4  := SF4->(GetArea())
    Local aAreaSD1  := SD1->(GetArea())
    Local aAreaSE2  := SE2->(GetArea())
    Local lAtzValFin    := .F.
    Default lExec       := .F.
    
    If lExec .Or. ( INCLUI .Or. ALTERA ) 
        
        IF ! SF1->F1_TIPO == 'C'        // Se NÃO for nota de complemento
            
            dbSelectArea( "SD1" )
            dbSetOrder( 1 )
            If dbSeek( xFilial( "SD1" ) + SF1->( F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA ) )
                
                While .Not. SD1->( Eof() ) ;
                .And. SD1->( D1_FILIAL + D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA ) == xFilial( "SD1" ) + SF1->( F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA )
                    
                    If .Not. Empty( SD1->( D1_CTROG ) )
                        lAtzValFin := .F.
                        
                        dbSelectArea( "NJM" )
                        dbSetOrder( 1 )
                        If dbSeek( xFilial( "NJM" ) + SD1->( D1_CODROM ) + SD1->( D1_ITEROM ) )
                            
                            // Atualiza o item do romaneio (NJM)
                            RecLock( "NJM", .f. )
                            NJM->( NJM_DOCSER ) := SF1->( F1_SERIE )
                            NJM->( NJM_DOCNUM ) := SF1->( F1_DOC )
                            NJM->( NJM_DOCEMI ) := SF1->( F1_EMISSAO )
                            NJM->( NJM_DOCESP ) := SF1->( F1_ESPECIE )
                            NJM->( NJM_CHVNFE ) := SF1->( F1_CHVNFE )
                            NJM->( NJM_STAFIS ) := "2"
                            NJM->( NJM_DTRANS ) := dDatabase
                            msUnLock()
                            
                            If NJM->( NJM_TIPO ) $ "4|5|8|9"
                                
                                lAtzValFin := .T.
                                
                            EndIf
                            
                        EndIf
                        
                        /* Movido bloco para este ponto para tratar também os casos em que 
                           APENAS o contrato é informado via MATA103*/
                        SF4->( dbSetOrder( 1 ) )
                        SF4->( dbSeek( xFilial( "SF4" ) + SD1->( D1_TES ) ) )
                        If SF4->( F4_DUPLIC ) = "S"
                        
                            If lAtzValFin := .T.
                                // Atualiza valores financeiros provisorios do contrato
                                OGA250ATUF(NJM->( NJM_CODCTR ), NJM->( NJM_QTDFIS ), IIF(NJM->( NJM_TIPO ) $ "4|5","2","1"))
                            EndIf
                            
                            dbSelectArea( "SE2" )
                            dbSetOrder( 6 ) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
                            If dbSeek( xFilial( "SE2" ) + SF1->( F1_FORNECE + F1_LOJA + F1_PREFIXO + F1_DOC ) )
                                While .Not. SE2->( Eof() ) .And. SE2->( E2_FILIAL ) == xFilial( "SE2" ) ;
                                .And. SE2->( E2_FORNECE + E2_LOJA + E2_PREFIXO + E2_NUM ) == SF1->( F1_FORNECE + F1_LOJA + F1_PREFIXO + F1_DOC );
                                .And. Empty( SE2->( E2_CTROG ) )
                                    
                                    RecLock( "SE2", .f. )
                                    SE2->( E2_CODSAF )  := SD1->( D1_CODSAF )
                                    SE2->( E2_CTROG )   := SD1->( D1_CTROG )
                                    SE2->( E2_MOVIMEN )     := dDatabase
                                    /**** Emerson Testando ***
                                    NN7->( dbSetOrder( 1 ) )
                                    NN7->( dbSeek( xFilial( "NN7" ) + SD1->( D1_CTROG ) ) )
                                    While ! NN7->( Eof() ) .And. NN7->( NN7_FILIAL + NN7_CODCTR ) == xFilial( "NN7" ) + SD1->( D1_CTROG )
                                        If NN7->( NN7_DTVENC ) >= dDatabase
                                            If SE2->( E2_VENCTO ) < NN7->( NN7_DTVENC )
                                                SE2->( E2_VENCREA )     := DataValida(NN7->( NN7_DTVENC ),.T.)
                                                SE2->( E2_VENCTO )  := NN7->( NN7_DTVENC )
                                                SE2->( E2_VENCORI ) := NN7->( NN7_DTVENC ) 
                                            EndIf
                                            SE2->( E2_NATUREZ )     := NN7->( NN7_NATURE )
                                            SE2->( E2_CCD )         := NN7->( NN7_CCD )
                                            Exit
                                        EndIf
                                        NN7->( DbSkip() )
                                    EndDo
                                    ***/
                                    SE2->( MsUnLock() )
                                    
                                    SE2->( dbSkip() )
                                EndDo
                            EndIf
                        EndIf
                        
                    EndIf
                    
                    SD1->( dbSkip() )
                EndDo
                
                // Atualiza o registro de NJJ com o primeiro de NJM
                OGX140AtNJJ( xFilial( "NJJ" ), SF1->( F1_CODROM ) )
                
            EndIf
            
        ElseIF SF1->F1_TIPO == 'C'   //--Inc. Emerson 11/02/2015 Tratar Tits. das nfs. de Compl. de preço do originação --//
            
            dbSelectArea( "SD1" )
            SD1->( dbSetOrder( 1 ) )
            If SD1->( dbSeek( xFilial( "SD1" ) + SF1->( F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA ) ) )
                
                While SD1->(! Eof() ) .And. SD1->D1_FILIAL = xFilial( "SD1" ) ;
                .And. SD1->(D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA ) == SF1->( F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA )
                    
                    If .Not. Empty( SD1->( D1_CTROG ) )
                        SF4->( dbSetOrder( 1 ) )
                        SF4->( dbSeek( xFilial( "SF4" ) + SD1->( D1_TES ) ) )
                        If SF4->( F4_DUPLIC ) == "S"
                            
                            dbSelectArea( "SE2" )
                            SE2->( dbSetOrder( 6 ) ) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
                            If SE2->( dbSeek( xFilial( "SE2" ) + SF1->( F1_FORNECE + F1_LOJA + F1_PREFIXO + F1_DOC ) ) )
                                While SE2->( !Eof() )  .And. SE2->E2_FILIAL == xFilial( "SE2" );
                                .And. SE2->(E2_FORNECE + E2_LOJA + E2_PREFIXO + E2_NUM ) == SF1->( F1_FORNECE + F1_LOJA + F1_PREFIXO + F1_DOC )
                                    
                                    RecLock( "SE2", .f. )
                                    SE2->E2_CODSAF  := SD1->D1_CODSAF
                                    SE2->E2_CTROG   := SD1->D1_CTROG
                                    SE2->E2_CCD     := SD1->D1_CC
                                    
                                    /****
                                    NN7->( dbSetOrder( 1 ) )
                                    NN7->( dbSeek( xFilial( "NN7" ) + SD1->( D1_CTROG ) ) )
                                    While ! NN7->( Eof() ) .And. NN7->( NN7_FILIAL + NN7_CODCTR ) == xFilial( "NN7" ) + SD1->( D1_CTROG )
                                        If NN7->( NN7_DTVENC ) >= dDatabase
                                            If SE2->( E2_VENCTO ) < NN7->( NN7_DTVENC )
                                                SE2->( E2_VENCREA )     := DataValida(NN7->( NN7_DTVENC ),.T.)
                                                SE2->( E2_VENCTO )  := NN7->( NN7_DTVENC )
                                                SE2->( E2_VENCORI )  := NN7->( NN7_DTVENC )
                                            EndIf
                                            Exit
                                        EndIf
                                        NN7->( DbSkip() )
                                    EndDo
                                    ***/
                                    SE2->( MsUnLock() )
                                    
                                    SE2->( dbSkip() )
                                EndDo
                            EndIf
                        EndIf
                    EndIf
                    
                    SD1->( dbSkip() )
                EndDo
            EndIf
            
        EndIf
        
    EndIF
    
    RestArea( aAreaSE2 )
    RestArea( aAreaSD1 )
    RestArea( aAreaSF4 )
    RestArea( aAreaSF1 )
    RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGX140AtNJJ
Atualiza os dados da NJJ e Status com os dados do primeiro registro da NJM que tem fiscal. 

@param:     cCodRom - Código do romaneio
@return:    Nil
@author:    Marlon Richard Trettin
@since:     20/04/2015
@Uso:       SIGAAGR 
*/
Function OGX140AtNJJ( pcFilial, pcCodRom )
    Local aAreaNJM  := GetArea( "NJM" )
    Local aAreaNJJ  := GetArea( "NJJ" )
    
    // Posiciona no primeiro registro de comercialização do romaneio (NJM)
    dbSelectArea( "NJM" )
    dbSetOrder( 1 )
    If dbSeek( pcFilial + pcCodRom )
        While ! NJM->( Eof() ) .And. NJM->( NJM_FILIAL + NJM_CODROM ) == xFilial( "NJM" ) + pcCodRom
            
            // Posiciona no primeiro NJM com Fiscal para atualizar o NJJ
            If NJM->( NJM_STAFIS ) == "2" // 2=Com Fiscal
                
                // Posiciona no registro do romaneio (NJJ)
                dbSelectArea( "NJJ" )
                dbSetOrder( 1 )
                If dbSeek( pcFilial + pcCodRom )
                    If RecLock( "NJJ", .f. )
                        NJJ->( NJJ_DOCSER ) := NJM->( NJM_DOCSER )
                        NJJ->( NJJ_DOCNUM ) := NJM->( NJM_DOCNUM )
                        NJJ->( NJJ_DOCEMI ) := NJM->( NJM_DOCEMI )
                        NJJ->( NJJ_DOCESP ) := NJM->( NJM_DOCESP )
                        NJJ->( NJJ_CHVNFE ) := NJM->( NJM_CHVNFE )
                        NJJ->( NJJ_DTRANS ) := NJM->( NJM_DTRANS )
                        NJJ->( NJJ_STAFIS ) := "2" //1=Sem Fiscal;2=Com Fiscal;3=Gerencial
                        NJJ->( NJJ_STATUS ) := "3" //0=Pendente;1=Completo;2=Atualizado;3=Confirmado;4=Cancelado
                        NJJ->( NJJ_STACTR ) := "2" //1=Sem CTR;2=Com CTR
                        If NJJ->( NJJ_TPFORM ) == "1";      // Se Formulário Próprio = 1 ( SIM )
                        .Or. NJJ->( NJJ_TIPO ) $ "2|4|6|8" // ou Tipo do Romaneio = SAIDA
                            NJJ->( NJJ_QTDFIS ) := NJM->( NJM_QTDFIS )
                            NJJ->( NJJ_VLRUNI ) := NJM->( NJM_VLRUNI )
                            NJJ->( NJJ_VLRTOT ) := NJM->( NJM_VLRTOT )
                        EndIf
                        NJJ->( msUnLock() )
                    EndIf
                EndIf
                
                Exit // após achar o primeiro registro de NJM com fiscal, sai do loop
                
            EndIf
            
            NJM->( DbSkip() )
        EndDo
    EndIf
    
    RestArea( aAreaNJJ )
    RestArea( aAreaNJM )
Return( Nil )


#Include 'Protheus.ch'
/** {Protheus.doc} MT100GE2
__  Rotina para Ajustar, a Data de Vencto dos tits. de Nf. de Entrada Gerados Pelo originação;
__  Solução Provisoria , Ate que a função A103AtuSE2, do fonte padrão seja atualizada, com a integração do AGRO;  
@param:
    PARAMIXB[1] Array of Record         ACols dos títulos financeiro a pagar                                        
    PARAMIXB[2] Numérico                    1=inclusão de títulos   2=exclusão de títulos                                       
    PARAMIXB[3] Array of Record         AHeader dos titulos financeiros a pagar
    Atenção: Esta atualização deve ocorrer, aqui, pq se ocorrer depois da nf. gerada
    como o cliente utiliza o envio automatico de tranmissao de nfe, o sistema em alguns
    casos gerava o xml sem o ERP TER, Atualizado as datas dos titulos.
@author:    Equipe Agroindustria
@since:     23/06/2015
@Uso:       SIGAAGR - Originação de Grãos
@OBS : Inclusao titulo funcao no mata103 - 21/10/15 - Vanilda Moggio
*/
Function OGX140AtuE2
	Local lVencAprop  := .t.	
	 
    If .Not. Empty( SD1->( D1_CTROG ) ) 
    	//- Se TIPO for diferente de complemento
    	IF .not. SD1->(D1_TIPO) = "C"
	        SF4->( dbSetOrder( 1 ) )
	        SF4->( dbSeek( xFilial( "SF4" ) + SD1->( D1_TES ) ) )
	        If SF4->( F4_DUPLIC ) == "S"
	            NN7->( dbSetOrder( 1 ) )
	            NN7->( dbSeek( xFilial( "NN7" ) + SD1->( D1_CTROG ) ) )
	            While ! NN7->( Eof() ) .And. NN7->( NN7_FILIAL + NN7_CODCTR ) == xFilial( "NN7" ) + SD1->D1_CTROG
	                If NN7->( NN7_DTVENC ) >= dDatabase .and. lVencAprop /*Se já coloco uma data de vencimento - não sobrescrever*/
		                If SE2->( E2_VENCTO ) < NN7->( NN7_DTVENC ) .and. OGX140PRDS() /*verifica se ainda tem saldo*/
		                    SE2->( E2_VENCREA )  := DataValida(NN7->( NN7_DTVENC ),.T.)
		                    SE2->( E2_VENCTO  )  := NN7->( NN7_DTVENC )
		                    SE2->( E2_VENCORI )  := NN7->( NN7_DTVENC )
		                    lVencAprop  := .f.
	                   	EndIf
	                EndIf
	                
	                //Independente de data de vencimento sempre será atualizado 
	                SE2->( E2_NATUREZ )  := NN7->( NN7_NATURE )
	                SE2->( E2_CCD     )  := NN7->( NN7_CCD    )
	                
	                NN7->( DbSkip() )
	            EndDo
	        EndIf
	    //-- Tratamento para notas de complemento para utilizar outra data de vencimento
        ElseIf SD1->(D1_TIPO) = "C"
        	//- verifica se a variavel não existe para criar com data atual
        	If type("_dOgVctCpl") == "U" .or. !ValType(_dOgVctCpl) == "D"
        		_dOgVctCpl := dDatabase
        	EndIf
        
	        SF4->( dbSetOrder( 1 ) )
	        SF4->( dbSeek( xFilial( "SF4" ) + SD1->( D1_TES ) ) )
	        If SF4->( F4_DUPLIC ) == "S"
		        If SE2->( E2_VENCTO ) < _dOgVctCpl
				    SE2->( E2_VENCREA )  := DataValida( _dOgVctCpl ,.T.)
				    SE2->( E2_VENCTO  )  := _dOgVctCpl
				    SE2->( E2_VENCORI )  := _dOgVctCpl
		        EndIf
		        
		        NN7->( dbSetOrder( 1 ) )
	            NN7->( dbSeek( xFilial( "NN7" ) + SD1->( D1_CTROG ) ) )
	            While ! NN7->( Eof() ) .And. NN7->( NN7_FILIAL + NN7_CODCTR ) == xFilial( "NN7" ) + SD1->D1_CTROG	                               
			        //Independente de data de vencimento sempre será atualizado 
			        SE2->( E2_NATUREZ )  := NN7->( NN7_NATURE )
			        SE2->( E2_CCD     )  := NN7->( NN7_CCD    )
	                
	                NN7->( DbSkip() )
	            EndDo			    
	        EndIf
        EndIf 
    EndIF 
Return ( Nil )

/** {Protheus.doc} OGX140PRDS
Rotina para verificar se a previsão ainda está disponível.

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/

Static Function OGX140PRDS()
  Local aAreaSE2  := GetArea( "SE2" )
  Local lExistPR  := .f.	 
  
  BeginSql Alias "QrySE2"
        Select
        SE2.E2_NUM
        From
        %table:SE2% SE2
        Where
        SE2.E2_FILIAL = %xFilial:SE2% And
        SE2.E2_PREFIXO = 'CTR' And
        SE2.E2_NUM = %Exp:NN7->( NN7_CODCTR )% And
        SE2.E2_TIPO = 'PR' And
        SE2.E2_PARCELA = %Exp:NN7->( NN7_PARCEL )% And
        SE2.E2_FORNECE = %Exp:SD1->D1_FORNECE% And
        SE2.E2_LOJA = %Exp:SD1->D1_LOJA% And
        SE2.%NotDel%        
  EndSql

  if .Not. QrySE2->( Eof() )
  	 lExistPR := .t.           
  EndIf
  QrySE2->( dbCloseArea( ) )
  
  RestArea( aAreaSE2 )	
Return (lExistPR)  