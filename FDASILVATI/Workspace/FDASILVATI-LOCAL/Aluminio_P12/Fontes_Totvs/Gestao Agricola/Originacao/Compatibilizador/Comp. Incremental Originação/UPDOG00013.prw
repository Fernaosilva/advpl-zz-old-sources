#include 'protheus.ch'
#include 'parmtype.ch'

Function UPDOG00013()    
    Local   nx :=   0
    Local   cTCBuild  := "TCGetBuild"
	Local 	cUpdate	  := "UPD: UPDOG00013"
	    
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

/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao
/*/
Static Function FSAtuSXB()
	Local aEstrut   := {}
	Local aSXB      := {}
	Local cAlias    := ""
	Local nI        := 0
	Local nJ        := 0

	AutoGrLog( "Ínicio da Atualização" + " SXB" + CRLF )
	
	aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
		 
	Aadd(aSXB,{ "AGRBOX","1","01","RE","Consulta Pad. X3_BOX","Consulta Pad. X3_BOX","Consulta Pad. X3_BOX","SX5"}) 
	Aadd(aSXB,{ "AGRBOX","2","01","01","","","","AGRF3X3BOX()"})  
	Aadd(aSXB,{ "AGRBOX","5","01",""  ,"","","","AGRF3X3BRET()"})  	

 // Atualizando dicionário
	oProcess:SetRegua2( Len( aSXB ) )
	
	dbSelectArea( "SXB" )
	dbSetOrder( 1 )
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
				// Verifica todos os campos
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