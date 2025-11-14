#include 'protheus.ch'
#include 'parmtype.ch'

#DEFINE X3_USADO_EMUSO          "€€€€€€€€€€€€€€ "   //TORNA USADO POR TODOS OS MODULOS
#DEFINE X3_USADO_USADOKEY       "€€€€€€€€€€€€€€°"   //PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_USADO_NAOUSADO       "€€€€€€€€€€€€€€€"   //TORNA NAO USADO PELOS MODULOS
#DEFINE X3_RES                  "€€"                //PERMITE ALTERAR OBRIGATORIO, BROWSE E FORMATO
#DEFINE X3_RESER                "þÀ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS
#DEFINE X3_RESER_ALTERA_TAM     "–À"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO
#DEFINE X3_RESER_ALT_TAM_DEC    "Ü+"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESER_NUMERICO       "øÇ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESERKEY             "ƒ€"                //PERMITE ALTERAR SOMENTE O BROWSE DO USO
#DEFINE X3_RESNAO               "›€"                //PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_OBRIGATORIO          "Á€"                //TORNA OBRIGATORIO
#DEFINE X3_NAOOBRIGAT           "šÀ"                //TORNA NAO OBRIGATORIO

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

Function UPDOG00009()       //INFORMAR O NOME NO LOG DO UPD
    Local   nx :=   0
    Local   cTCBuild  := "TCGetBuild"
 	Local 	cUpdate	  := "UPD: UPDOG00009"
 	   
    //------------------------------------
    // ***********************************
    // #### INFORMAR O NOME DO UPDATE ####
    // ***********************************
    //------------------------------------  
    AutoGrLog( cUpdate )
       
    oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + "..." )
    oProcess:IncRegua2( "Atualizando campos/índices" )

    // Alteração física dos arquivos
    __SetX31Mode( .F. )

    If FindFunction(cTCBuild)
        cTopBuild := &cTCBuild.()
    EndIf

    For nX := 1 To Len( aArqUpd )

        If Select( aArqUpd[nX] ) > 0
            dbSelectArea( aArqUpd[nX] )
            dbCloseArea()
        EndIf

        X31UpdTable( aArqUpd[nX] )

        If __GetX31Error()
            Alert( __GetX31Trace() )
            MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
            AutoGrLog( "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] )
        EndIf

        If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
            TcInternal( 25, "OFF" )
        EndIf

    Next nX

    //------------------------------------
    // Atualiza consultas SXB
    //------------------------------------
    oProcess:IncRegua1( "Consultas Padrões" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + "..." )
    FSAtuSXB()

  
    AutoGrLog( Replicate( "-", 128 ) )
    AutoGrLog( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time() )
    AutoGrLog( Replicate( "-", 128 ) )
     
return

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  03/07/14
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.17.8 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
	Local aEstrut   := {}
	Local aSXB      := {}
	Local cAlias    := ""
	Local nI        := 0
	Local nJ        := 0
	
	
	AutoGrLog( "Ínicio da Atualização" + " SXB" + CRLF )
	
	aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }
	  
		 
	Aadd(aSXB,{ "NNI","1","01","DB","Tab.Classificacao"	,"Tab.Classificacao","Tab.Classificacao","NNI"		 			}) 
	Aadd(aSXB,{ "NNI","2","01","01","Código"           	,"Código"           ,"Código"           ,""			 			})  
	Aadd(aSXB,{ "NNI","4","01","01","Código"           	,"Código"           ,"Código"           ,"NNI_CODIGO"	 		})  
	Aadd(aSXB,{ "NNI","4","01","02","Descricao"      	,"Descricao"        ,"Descricao"        ,"NNI_DESCRI"	 		})
	Aadd(aSXB,{ "NNI","5","01",""  ,""             	    ,""                 ,""                 ,"NNI->NNI_CODIGO"		})  	

				 
	//
	// Atualizando dicionário
	//
	oProcess:SetRegua2( Len( aSXB ) )
	
	dbSelectArea( "SXB" )
	dbSetOrder( 1 )
	
	//===========================================================================   
	//Para deletar consulta ----- TRAVAR QUANDO NAO USADO	
	cACons := 'NNI'
	cTCons := '3'
	cCond  := "SXB->XB_ALIAS = 'NNI'"
	If SXB->(dbSeek(cACons))
		AGRDELWHILE("SXB",cACons,1,.F.,.T.,cCond)
        AutoGrLog( "Foi deletado a consulta " + cACons )	
	EndIf
	//===========================================================================
	
	For nI := 1 To Len( aSXB )
	
		If !Empty( aSXB[nI][1] )
	
			If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )
	
				If !( aSXB[nI][1] $ cAlias )
					cAlias += aSXB[nI][1] + "/"
					AutoGrLog( "Foi incluída a consulta padrão " + aSXB[nI][1] + CRLF )
				EndIf
	
				RecLock( "SXB", .T. )
	
				For nJ := 1 To Len( aSXB[nI] )
					If !Empty( FieldName( FieldPos( aEstrut[nJ] ) ) )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
					EndIf
				Next nJ
	
				dbCommit()
				MsUnLock()
	
			Else
	
				//
				// Verifica todos os campos
				//
				For nJ := 1 To Len( aSXB[nI] )
	
					RecLock( "SXB", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
					dbCommit()
					MsUnLock()
	
					If !( aSXB[nI][1] $ cAlias )
						cAlias += aSXB[nI][1] + "/"
						AutoGrLog( "Foi alterada a consulta padrão " + aSXB[nI][1] + CRLF )
					EndIf
	
				Next
	
			EndIf
	
		EndIf
	
		oProcess:IncRegua2( "Atualizando Consultas Padrões (SXB)..." )
	
	Next nI
	
	AutoGrLog( CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF )

Return NIL