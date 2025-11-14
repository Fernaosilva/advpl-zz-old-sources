#include 'Protheus.ch'
#include 'MDTA640A.ch'
#include 'FWMVCDEF.ch'
#include 'Totvs.Ch'

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MDT640EVEN
Classe de evento do MVC Acidentes de Trabalho.

@author  Guilherme Freudenburg
@since   19/10/2017
@type    Class
@version 12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Class MDT640EVEN FROM FWModelEvent

    Method New()
	Method GridLinePosVld() //Validação LinOk da Grid
	Method GridPosVld() //Validação Pós-Valid da Grid
    Method ModelPosVld() //Validação Pós-Valid do Modelo
    Method InTTS() //Method executado durante o Commit

End Class

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} New
Mehtod New para criação da estancia entre o evento e as classes.

@author  Guilherme Freudenburg
@since   19/10/2017
@type    Class
@version 12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Method New() Class MDT640EVEN

Return


//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelPosVld
Method para pós-validação do Modelo.

@param oModel - Objeto - Modelo utilizado.
@param cModelId - Caracter - Id do modelo utilizado.

@class MDT640EVEN - Classe origem.

@author  Guilherme Freudenburg
@since   19/10/2017
@type    Class
@version 12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Method ModelPosVld(oModel, cModelId) Class MDT640EVEN

	Local lRet		:= .T.
	Local aAreaTNC	:= TNC->( GetArea() ) //Salva área posicionada.
	Local nOpca		:= oModel:GetOperation() // Operação de ação sobre o Modelo
	Local aCampos 	:= {}
	Local cHelpTAF	:= ""
	Local nX		:= 0
	Local cNumMat	:= ""
	Local cCPF		:= ""
	Local cNIS		:= ""
	Local aOldTNY	:= {}
	Local o685Model

	Private aCHKSQL 	:= {} // Variável para consistência na exclusão (via SX9)
	Private aCHKDEL 	:= {} // Variável para consistência na exclusão (via Cadastro)

	// Recebe SX9 - Formato:
	// 1 - Domínio (tabela)
	// 2 - Campo do Domínio
	// 3 - Contra-Domínio (tabela)
	// 4 - Campo do Contra-Domínio
	// 5 - Condição SQL
	// 6 - Comparação da Filial do Domínio
	// 7 - Comparação da Filial do Contra-Domínio
	aCHKSQL := NGRETSX9( "TNC" )

	//Caso seja exclusão.
	If nOpca == MODEL_OPERATION_DELETE //Exclusão

		If !NGCHKDEL( "TNC" ) //Verifica a integridade da tabela.
			lRet := .F.
		EndIf

	EndIf

	If lRet .And. nOpca == MODEL_OPERATION_INSERT .Or. nOpca == MODEL_OPERATION_UPDATE
		If ( nOpca == MODEL_OPERATION_INSERT .Or. ;
			( nOpca == MODEL_OPERATION_UPDATE .And. oModel:GetValue( 'TNCMASTER', 'TNC_OCOPLA' ) <> TNC->TNC_OCOPLA )  )
			dbSelectArea( "TBV" )
			dbSetOrder( 1 )
			If dbSeek( xFilial( "TBV" ) + oModel:GetValue( 'TNCMASTER', 'TNC_OCOPLA' ) )
				dbSelectArea( "TBB" )
				dbSetOrder( 1 )
				If dbSeek( xFilial( "TBB" ) + TBV->TBV_CODPLA ) .And. MsgYesNo( STR0001 )//"Devido ao acidente estar vinculado a uma ocorrência, o plano emergencial precisa ser reavaliado, deseja alterar o seu status?"
					RecLock( "TBB" , .F. )
					TBB->TBB_INDAVA := "2"
					TBB->( MsUnLock() )
				EndIf
			EndIf
		EndIf

		//-----------------------------------------------------------------------------
		// Atualiza o Afastamento vinculado
		//-----------------------------------------------------------------------------
		If nOpca == MODEL_OPERATION_UPDATE
			aArea 		:= GetArea()
			aAreaTNC 	:= TNC->( GetArea() )
			dbSelectArea( "TNY" )
			dbSetOrder( 5 )//TNY_FILIAL+TNY_ACIDEN+TNY_NUMFIC+DTOS(TNY_DTINIC)+TNY_HRINIC
			If dbSeek( xFilial( "TNY" ) + oModel:GetValue( 'TNCMASTER', 'TNC_ACIDEN' ) )
				//Chamado para manter a compatibilidade
				aOldTNY := MDT685TNYA()
				o685Model := FwLoadModel( "MDTA685" )
				o685Model:SetOperation( MODEL_OPERATION_UPDATE )
				o685Model:Activate()
				lCpoSr8 := .F.
				A685UPDATE( nOpca , o685Model )
				o685Model:DeActivate()
			EndIf
			RestArea( aAreaTNC )
			RestArea( aArea )
		EndIf

		//-----------------------------------------------------------------------------
		// Verifica consistencia de CID em Diagnostico e Atestado médico
		//-----------------------------------------------------------------------------
		If !Empty( oModel:GetValue( 'TNCMASTER', 'TNC_NUMFIC' ) )
			fConsisCID( oModel:GetValue( 'TNCMASTER', 'TNC_ACIDEN' ) , oModel:GetValue( 'TNCMASTER', 'TNC_NUMFIC' ) , oModel:GetValue( 'TNCMASTER', 'TNC_CID' ) )
		EndIf
	EndIf

	RestArea( aAreaTNC )//Retorna área.

Return lRet

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} InTTS
Method para integração com TAF durante o Commit.

@param oModel - Objeto - Modelo utilizado.
@param cModelId - Caracter - Id do modelo utilizado.

@class MDT640EVEN - Classe origem.

@author  Guilherme Freudenburg
@since   19/10/2017
@type    Class
@version 12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Method InTTS(oModel, cModelId) Class MDT640EVEN

	Local lRet 	:= .T.
	Local nOpcx := oModel:GetOperation() //Opção realizada.
	//Verica se será necessário mandar e-mail.
	Local lSendMail	:= SuperGetMv( "MV_NG2EMAC" , .F. , "N" ) == "S"
	Local cNumMat 	:= NGSEEK( "TM0", oModel:GetValue( 'TNCMASTER', 'TNC_NUMFIC' ) , 1, "TM0_MAT" ) // Matricula para encontrar chave do funcionario
	Local cCPF    	:= NGSEEK( "SRA", cNumMat, 1, "RA_CIC" ) // CPF para encontrar chave do funcionario
	Local cNIS   	:= NGSEEK( "SRA", cNumMat, 1, "RA_PIS" ) // PIS para encontrar chave do funcionario
	Local aFilInTaf := {}
	Local aArrayFil := {}
	Local cFilEnv	:= {}

	If lRet .And. ( nOpcx == MODEL_OPERATION_DELETE .Or. ( nOpcx == MODEL_OPERATION_UPDATE .And. oModel:GetValue( 'TNCMASTER', 'TNC_OCOPLA' ) <> TNC->TNC_OCOPLA ) ) .And. lRet
		dbSelectArea( "TBV" )
		dbSetOrder( 1 )
		If dbSeek( xFilial( "TBV" ) + oModel:GetValue( 'TNCMASTER', 'TNC_OCOPLA' ) )
			dbSelectArea( "TBB" )
			dbSetOrder( 1 )
			If dbSeek( xFilial( "TBB" ) + TBV->TBV_CODPLA ) .And. MsgYesNo( STR0005 )//"Devido ao acidente estar vinculado a uma ocorrência, o plano emergencial precisa ser reavaliado, deseja alterar o seu status?"
				RecLock( "TBB" , .F. )
				TBB->TBB_INDAVA := "2"
				TBB->( MsUnLock() )
			EndIf
		EndIf
	EndIf

	If lSendMail .And. ( nOpcx == MODEL_OPERATION_DELETE .OR. nOpcx = MODEL_OPERATION_UPDATE ) .And. lRet//Caso Inclusão ou Alteração
		fSendMail()
	EndIf

Return lRet
//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GridLinePosVld
Method para Pós-Validação da linha da GRID.

@param oModel - Objeto - Modelo utilizado.
@param cModelId - Caracter - Id do modelo utilizado.
@param nLine - Numérico - Numero da linha.

@class MDT640EVEN - Classe origem.

@author  Guilherme Freudenburg
@since   19/10/2017
@type    Class
@version 12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Method GridLinePosVld(oSubModel, cModelId, nLina) Class MDT640EVEN

	Local lRet 		 := .T.
	Local nLenCompl  := oSubModel:Length()
	Local lCompDel   := !( oSubModel:IsDeleted() )
	Local nX  		 := 0
	Local cCid		 := ""
	Local cGrCid	 := ""
	Local lValid	 := .T.

	If cModelId == "TNMDCOMPL" //Verifica se é a Grid desejada.

		cCid 	 := oSubModel:GetValue( "TKK_CID" ) //CID
		cGrCid	 := oSubModel:GetValue( "TKK_GRPCID" ) //Grupo CID

		If  Empty( oSubModel:GetValue( "TKK_GRPCID" ))
			lValid := .F.
		EndIf

		If lValid
			For nX := 1 To nLenCompl
				oSubModel:GoLine(nX)
				If nLenCompl > 1 .And. Empty( oSubModel:GetValue( "TKK_GRPCID" ) ) .And. !( oSubModel:IsDeleted() ) .And. Empty( oSubModel:GetValue( "TKK_CID" ) )
					Help( , , STR0002 , , STR0006 , 5 , 5 )//"Informe um Grupo de CID ou um CID ."
					lRet := .F.
				EndIf
				If lRet .And. !Empty( oSubModel:GetValue( "TKK_GRPCID" ) )
					If oSubModel:GetValue( "TKK_GRPCID" ) == cGrCid .And. Empty( cCid )
						Help( , , STR0002 , , STR0007 + " ' " + NGRETTITULO( "TKK_CID" ) +" ' " + STR0008 , 5 , 5 )//"O campo" ## "deve ser preenchido quando já existir outro CID do mesmo grupo."
						lRet := .F.
						Exit
					EndIf
				EndIf
				If  lRet .And. nX <> 1 .And. Empty( cCid ) .And. Empty( cGrCid )
					//Mostra mensagem de Help
					Help( 1 , " " , "OBRIGAT2" , , , 3 , 0 )
					lRet := .F.
					Exit
				EndIf
			Next nX
		EndIf
	EndIf

Return lRet
//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GridPosVld
Method para Pós-Validação da GRID

@param oModel - Objeto - Modelo utilizado.
@param cModelId - Caracter - Id do modelo utilizado.

@class MDT640EVEN - Classe origem.

@author  Guilherme Freudenburg
@since   19/10/2017
@type    Class
@version 12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Method GridPosVld(oSubModel, cModelID) Class MDT640EVEN

	Local lRet 		 := .T.
	Local nLenCompl  := oSubModel:Length()
	Local nX  		 := 0
	Local cCid 		 := ""
	Local cGrCid	 := ""
	Local lCompDel   := !( oSubModel:IsDeleted() )
	Local lValid	 := .T.

	If cModelID == "TNMDCOMPL"

		cCid 		 := oSubModel:GetValue( "TKK_CID" ) //CID
		cGrCid	 := oSubModel:GetValue( "TKK_GRPCID" ) //Grupo CID

		If  Empty( oSubModel:GetValue( "TKK_GRPCID" ))
			lValid := .F.
		EndIf

		If lValid
			For nX := 1 To nLenCompl
				oSubModel:GoLine(nX)
				If !( oSubModel:IsDeleted() ) //Verifica se registro está deletado.
					If lRet .And. !Empty( oSubModel:GetValue( "TKK_GRPCID" ) )
						If oSubModel:GetValue( "TKK_GRPCID" ) == M->TNC_GRPCID .And. ;
						( Empty( oSubModel:GetValue( "TKK_CID" ) ) .Or. Empty( M->TNC_CID ) ) .And. lCompDel
							Help( , , STR0002 , , STR0007 + " ' " + NGRETTITULO( "TKK_CID" ) + " ' " + STR0008 , 5 , 5 ) //"o campo" ## "deve ser preenchido quando já existir outro CID do mesmo grupo."
							lRet := .F.
							Exit
						EndIf
					EndIf
					If lRet .And. !Empty( oSubModel:GetValue( "TKK_GRPCID" ) )
						If oSubModel:GetValue( "TKK_GRPCID" ) == cGrCid .And. Empty( cCid )
							Help( , , STR0002 , , STR0007 + " ' " + NGRETTITULO( "TKK_CID" ) + " ' " + STR0008 , 5 , 5 ) //"o campo" ## "deve ser preenchido quando já existir outro CID do mesmo grupo."
							lRet := .F.
							Exit
						EndIf
					EndIf
				EndIf
				If  lRet .And. nX <> 1 .And. Empty( cCid ) .And. Empty( cGrCid )
					//Mostra mensagem de Help
					Help( 1 , " " , "OBRIGAT2" , , , 3 , 0 )
					lRet := .F.
					Exit
				EndIf
			Next nX
		EndIf
	EndIf

Return lRet