#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WSDESPFAT   ³ Autor ³Adilson Soeiro       ³ Data ³27.05.2008  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Web Service responsavel pela exclusao NFS de saida faturadas ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao Protheus com SisJuri                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function _WSDespFatDummy()

Return .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Web Service                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

WSSTRUCT DESPFATStruct
	WSDATA	 AUserCode		AS String  //codigo do usuário
    WSDATA	 BDataFatura    As String  //Data da Fatura (8X)
	WSDATA	 BIdentDesp		As String  //Serie do documento
    WSDATA	 BPreFatura     As String  //Codigo da Pre-Fatura
    WSDATA   BFilDespesa    As String  //Filial da Despesa
ENDWSSTRUCT 

// ESTRUTURA CONTENDO RETORNO DO WS (T OU F) E MENSAGEM - Classe STRUCSUCESSVIEW encontrada em WSBILL.PRW
WSSTRUCT StructSucessView
	WSDATA OK               AS Boolean          // F ou T caso o webservice funcione ou de algum erro
	WSDATA MessageText      AS String  OPTIONAL // Msg de erro caso ocorra
ENDWSSTRUCT  

WSSERVICE WSDESPFAT   	DESCRIPTION 'Integração Protheus com SisJuri'
	WSDATA	 SucessView		As StructSucessView	 OPTIONAL	// Retorno de erro
	WSDATA	 StructDESPFAT	As DESPFATStruct      			// Exclusao de NFS        
	WSDATA	 Header         As Array Of BrwHeader
	WSDATA	 HeaderType     As String
	WSMETHOD DESPFATBCS		DESCRIPTION 'Status em Despesa faturada'
ENDWSSERVICE 	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³METODO DO WEBSERVICE WSTITULOSBCS  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Method    ³DESPFATBCS     ³                          ³ Data ³29.12.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Despesa Faturada no sistema Sisjuri/BCS                      ³±±
±±³          |                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
±±³          ³.T.-Atualizado .F.-Nao atualizado                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao Protheus com SisJuri                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD DESPFATBCS WSRECEIVE StructDESPFAT WSSEND SucessView WSSERVICE WSDESPFAT  // WSSEND SucessView

Local aArea     := GetArea()
Local lRet      := .T.
Local cCodIdent := ""
Local cMsg      := ""
Local cGravaStat:= " "
Local lCanc     := .T.
Local lFat      := .T.
Local lCancFat  := .F.
Local cGRUPO    := ""
Local cAche     := ""

Local cMsgCon   := ""
Local nTam      := 0

dbselectArea("FTI")
FTI->(DbSetOrder(1))

dbselectArea("FSI")
FSI->(DbSetOrder(9))

cMsgCon := "[" + DtoC(Date())+ " - " + Time() + "]" + " ===Integracao Protheus x Sisjuri (WS: WSDespFat, Metodo: DespFatBCS)===" 
ConOut(cMsgCon)
nTam := Len(cMsgCon)

cMsgCon := "Input parameters" + CRLF
cMsgCon += "AUserCode   = " + ::StructDESPFAT:AUserCode   + CRLF
cMsgCon += "BDataFatura = " + ::StructDESPFAT:BDataFatura + CRLF
cMsgCon += "BIdentDesp  = " + ::StructDESPFAT:BIdentDesp  + CRLF
cMsgCon += "BPreFatura  = " + ::StructDESPFAT:BPreFatura  + CRLF
cMsgCon += "BFilDespesa = " + ::StructDESPFAT:BFilDespesa + CRLF

ConOut(cMsgCon)

If PrtChkUser(::StructDESPFAT:AUserCode,"WSDESPFAT","DESPFATBCS") //Verificar com Denis a publicacao para associar ao usuario 

	cCodIdent	:= ::StructDESPFAT:BidentDesp
	cCodFilial  := IIf(Empty(::StructDESPFAT:BFilDespesa),xFilial("FTI"),::StructDESPFAT:BFilDespesa)
    
	cAche	:= cCodFilial + cCodIdent
	If !FSI->( dbseek( cAche ) )
		
		cMsgCon := "Cod. apontamento de despesas inexistente no movimento de despesa. MsIden: " + cCodIdent + " - Filial: " + cCodFilial
		ConOut(cMsgCon)
		
		::SucessView:OK := .F.
		::SucessView:MessageText := "Cod. apontamento de despesas inexistente no movimento de despesa " + cCodIdent

    Else
    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravacao de Status FSI e FTI                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		cGRUPO := FSI->FSI_REFER

        DbselectArea("FTI")
		If !FTI->( Dbseek(cCodFilial + FSI->FSI_REFER) ) // Posiciona FTI
		
			cMsgCon := "Cod. do grupo de Despesa não encontrado. Contatar analista resp. Grupo: " + cGRUPO + " - Filial: " + cCodFilial
			ConOut(cMsgCon)
		
			::SucessView:OK := .F.
			::SucessView:MessageText := "Cod. do grupo de Despesa não encontrado. Contatar analista resp. Grupo: " + cGRUPO
        Else
   			DbselectArea("FSI")
            lCancFat := Empty(::StructDESPFAT:BDataFatura)
        	
            If lCancFat
				cMsgCon := "Efetuando cancelamento da Pre/Fatura, retornando status para '2' da despesa - MsIden: " + cCodIdent + " - Filial: " + cCodFilial
				ConOut(cMsgCon)
            
	        	FSI->(RecLock("FSI", .F.))
				FSI->FSI_FFATU  := "2"  // Retrocede o Status para "2" do Grupo como "Nao Faturado"
        		FSI->FSI_DATFAT := CtoD("  /  /  ")
        		FSI->FSI_IDPFAT := Space( TamSx3("FSI_IDPFAT")[1] ) 
				FSI->(MsUnlock())
	
                FSI->( DbSetOrder(8) )
                If FSI->( dbseek(cCodFilial+cGRUPO) )

					lCanc := .T.
					FSI->(DbEval(	{ || lCanc := .F. }, ;
									{ || FSI->FSI_FFATU=="1" } , ;
									{ || FSI->FSI_FILIAL == cCodFilial .and. FSI->FSI_REFER == cGRUPO .and. lCanc }, ;
									Nil, Nil, .T.) ) // Avalia se todas as despesas do grupo já estão faturadas

				EndIf
			Else
				cMsgCon := "Geracao da Pre/Fatura, alterando status para '1' da despesas - MsIden: " + cCodIdent + " - Filial: " + cCodFilial
				ConOut(cMsgCon)
			
	        	FSI->(RecLock("FSI", .F.))
				FSI->FSI_FFATU  := "1" // Atualiza Status do Grupo para "Faturado"
        		FSI->FSI_DATFAT := u_AtDateFormat(::StructDESPFAT:BDataFatura)
        		FSI->FSI_IDPFAT := ::StructDESPFAT:BPreFatura
				FSI->(MsUnlock())

                FSI->( DbSetOrder(8) )                 
                If FSI->( dbseek(cCodFilial+cGRUPO) )

					lFat := .T.
					FSI->(DbEval( 	{ || lFat := .F. }, ;
									{ || FSI->FSI_FFATU=="2" } , ;
									{ || FSI->FSI_FILIAL == cCodFilial .and. FSI->FSI_REFER == cGRUPO .and. lFat }, ;
									Nil, Nil, .T.) ) // Avalia se todas as despesas do grupo já estão faturadas
				EndIf
            EndIf

            If lCancFat   // Cancelamento da Despesa Faturada
				If lCanc // Existe despesas com o do grupo estão faturadas 
					cGravaStat := "2" // Atualiza Status do Grupo para Encerrado"
				Else
					cGravaStat := "4" // Atualiza Status do Grupo para "Parcialmente Faturado"
				EndIf
                cMsg := "Cancelamento da fatura da despesa "
			Else
				If lFat // Todas as despesas do grupo estão faturadas
					cGravaStat := "5" // Atualiza Status do Grupo para "Faturado"
				Else
					cGravaStat := "4" // Atualiza Status do Grupo para "Parcialmente Faturado"
				EndIf
                cMsg := "Baixa realizada na fatura da despesa "
            EndIf
            
			cMsgCon := "Gravando status '" + cGravaStat + "' do grupo de despesas. Cod.: " + cGRUPO + " - Filial: " + cCodFilial
			ConOut(cMsgCon)
	
			//If cGravaStat == "2" //Grupo encerrado
			//	If GAVD2BCS(cCodFilial,FTI->FTI_CODIGO,FTI->FTI_STATUS)
			//		::SucessView:OK := .T.
			//		::SucessView:MessageText := cMsg + trim(cCodIdent) + "."
			//	Else
			//		::SucessView:OK := .F.
			//		::SucessView:MessageText := "Erro ao excluir as despesas ref. ao grupo: " + AllTrim(cGRUPO) + "."
			//	EndIf
			//Else
				::SucessView:OK := .T.
				::SucessView:MessageText := cMsg + trim(cCodIdent) + "."
			//EndIf

			If ::SucessView:OK
				FTI->(RecLock("FTI", .F.))
				FTI->FTI_STATUS := cGravaStat
				FTI->(MsUnlock())
			EndIf

		EndIf
    EndIf
Else 
//	lRet := .F.	
//	SetSoapFault("DELFATBCS","Usuário sem permissao de acesso.")		
	cMsgCon := "Usuario sem permissao de acesso."
	ConOut(cMsgCon)


	::SucessView:OK := .F.
	::SucessView:MessageText := "Usuario sem permissao de acesso."
EndIf	


cMsgCon := Replicate( "=", nTam )
ConOut(cMsgCon)


//Restaura area
RestArea(aArea)

Return lRet