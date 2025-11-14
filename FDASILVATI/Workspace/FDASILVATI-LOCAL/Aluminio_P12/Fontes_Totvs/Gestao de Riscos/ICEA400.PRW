
#INCLUDE "ICEA400.CH"
#INCLUDE "PROTHEUS.CH"

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  Ё ICEA400  ╨Autor  Ё Lucas		     	 ╨ Data Ё  25/11/04   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Rotina para processar as respostas da pesquisa desejada e  ╨╠╠
╠╠╨          Ё iniciar a gravacao dos eventos para posterir avaliacao de  ╨╠╠
╠╠╨          Ё riscos...                                                  ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё  SIGAICE/ICEA400                                           ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function MenuDef()

Local lIC400Rot := FindFunction("U_IC400ROT")

Local aRotAdic	:= {} 			// Retorno do P.E. IC400ROT

Local aRotina := {{ STR0001,	"AxPesqui", 0, 1},;	   				//"Pesquisar"
	 			  { STR0002,	"ICEA400PRO", 0, 2}}	   			//"Processar"

If lIC400Rot
	aRotAdic := U_IC400ROT()
	If ValType(aRotAdic) == "A"
		AEval(aRotAdic,{|x| AAdd(aRotina,x)})
	Endif
Endif

Return aRotina


Function ICEA400(aRotAuto,nOpc)


Private aRotina := MenuDef()

Private cCadastro := STR0003 //"Processar Respostas"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Definicao de variaveis para rotina de inclusao automatica    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private lIC400Auto := ( aRotAuto <> NIL )


//зддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁNao permite a abertura simultanea para o modelo MDIЁ
//юддддддддддддддддддддддддддддддддддддддддддддддддддды
If !ExcProcess("ICEICC")
	Help("  ",1,"ICEEXCICC")
	Return(.F.)
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada - Adiciona rotinas ao aRotina               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


If lIC400Auto
	MsRotAuto(nOpc,aRotAuto,"IC5")
Else
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Endereca a funcao de BROWSE                                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	mBrowse(,,,,"IC5")
Endif

Return(.T.)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  Ё ICEA400PRO  ╨Autor  Ё Lucas              Data Ё  26/11/04   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁUtiliza este recurso para montar a regua de progresso.      ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP8                                                        ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function ICEA400Pro(lFirst)

Local lExiste	:= .F.												// Flag para indicar se o usuario esta no cadastro de Operadores
Local cUltimo	:= GetNewPar("MV_ICERESP","  ")		// Data e hora da ultima atualizacao
Local lRet		:= .T.										 			// Retorno da funcao

If ( Type("lIC400Auto") == "U" )
	lIC400Auto := .F.
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verificar se a pesquisa esta encerrada ou desativada.       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(IC5->IC5_DATINA) .OR. IC5->IC5_STATUS == "2"
	Help("",1,"ICEA40001")
	lRet := .F.
EndIf	

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se for entrada automatica ou estiver no SCHEDULE.			Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lRet 
	If lIC400Auto  .OR. IsBlind()
		BatchProcess(,,, { || ICE400Proces() } )
	Else
		Processa( {|| lRet := ICE400Proces() }, STR0004) 		//"Processando respostas..."
	Endif

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁAtualiza o parametro MV_ICERESP que indica quando foi feita a ultima atualizacaoЁ
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DbSelectarea("SX6")
	DbSetOrder(1)
	If MsSeek(xFilial("SX6") + "MV_ICERESP")
		RecLock("SX6",.F.)
		PutMv("MV_ICERESP",DtoC(dDatabase)+"-"+Time())
		MsUnLock()
	Endif
EndIf	
Return( lRet )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  Ё ICE400Proces  ╨Autor  Ё Lucas              Data Ё  26/11/04   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁUtiliza este recurso para montar a regua de progresso.      ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё ICEA400                                                        ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function ICE400Proces()
Local aArea := GetArea()
Local nUsrNoResp := 0
Local aUsersPesq := {}
Local nK := 0
Local cCodCRO := CriaVar("IC2_MAT")"
Local cEvento := CriaVar("ICH_EVENTO")
Local nRisco := 0
Local cRisco := ""
Local nPesos := 0
Local aPesos := {}
Local lAppend := .F.
Local cCodPQ := IC5->IC5_CODPQ
Local oFont
Local oDlgProc
Local oMemoPQ 
Local cMemoPQ := MSMM(IC5->IC5_CODOBJ)
Local oMemoTxt 
Local cMemoTxt := STR0010+STR0011+STR0012+STR0013
Local nOpcProc := 0

If ( Type("lIC400Auto") == "U" )
	lIC400Auto := .F.
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pegar todos os destinatarios executaroes do Pesquisa           													
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aUsersPesq := ICEXDestPQ(cCodPQ)

nUsrNoResp := 0
For nK := 1 To Len(aUsersPesq)

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se ha algum usuario/participante que nao respondeu a pesquisa...                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    DbSelectArea("ICC")
    DbSetOrder(2)
    If DbSeek(xFilial("ICC")+cCodPQ+aUsersPesq[nK][1])
       DbSelectArea("ICD")
	   DbSetOrder(1)
	   If ! DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ)
	          nUsrNoResp ++
	   EndIf
	EndIf   
Next nK

If nUsrNoResp > 0
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ha destinatarios sem responder a pesquisa, imprimir relatorio de Abstinencia...		                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If MsgYesNo(STR0005,{STR0006,STR0007})
		ICER130(cCodPQ)
	Endif	
Else	 
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Todos responderam a Pesquisa, iniciar gravacao dos Eventos para Avalicao...                             Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If ! lIC400Auto

		DEFINE FONT oFont NAME "Arial" SIZE 10,12 BOLD

		DEFINE MSDIALOG oDlgProc TITLE cCadastro FROM 80,80 TO 380,714 PIXEL

			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Exibe Dados da Pesquisa (Codigo,Descricao e objetivo).        Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			@ 08,002 SAY STR0008 OF oDlgProc PIXEL SIZE 45,09 
			@ 08,039 MSGET IC5->IC5_CODPQ		 PICT 	 "@!" F3 "IC5" OF oDlgProc PIXEL SIZE 40,09 	WHEN .F.	
			@ 08,085 MSGET IC5->IC5_DESC  		 PICT     "@!" OF oDlgProc PIXEL SIZE 207,09 	WHEN .F.	
	 		
			@ 28,002 SAY STR0009 OF oDlgProc PIXEL SIZE 45,18 
			@ 28,039 GET oMemoPQ VAR cMemoPQ MEMO SIZE 252,40 PIXEL OF oDlgProc VALID oMemoPQ:Refresh() WHEN .F.

			@ 78,005 GET oMemoTxt VAR cMemoTxt MEMO SIZE 286,40 PIXEL OF oDlgProc VALID oMemoTxt:Refresh() WHEN .F.
                                
			DEFINE SBUTTON FROM 132, 240 TYPE 1 ACTION ( nOpcProc := 1, oDlgProc:End()) ENABLE OF oDlgProc
			DEFINE SBUTTON FROM 132, 278 TYPE 2 ACTION ( nOpcProc := 2, oDlgProc:End()) ENABLE OF oDlgProc

		ACTIVATE MSDIALOG oDlgProc
	Else
		nOpcProc := 1
	EndIf	

    If nOpcProc <> 1
    	RestArea(aArea)
    	Return
    EndIf
	     
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pegar codigo do CRO-Gestor de Riscos para gravar no cabecalho de eventos...							 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cCodCRO := ICEA120Cro(cCodPQ)       
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posicionar na resposta da Pesquisa, Questionario e Processos...                                              Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    ICC->(DbSetOrder(2))
    ICC->(DbSeek(xFilial("ICC")+IC5->IC5_CODPQ))

    ICD->(DbSetOrder(1))
    ICD->(DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ))

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Criar campo ICC_CODQT e incluir campo no chave do indice 1 da tabeka ICD. Ё
	//Ё Apos criacao subsitituir indice abaixo por: 								    Ё 
	//Ё   DbSetOrder(1) 														  Ё 
	//Ё   DbSeek(xFilial("IC4")+ICD->ICD_CODQT+ICD->ICD_PROCES)                   Ё      
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
	If ICD->(FieldPos("ICD_CODQT")) > 0
	    IC4->(DbSetOrder(1))
    	IC4->(DbSeek(xFilial("IC4")+ICD->ICD_CODQT+ICD->ICD_PROCES))
	Else
	    IC4->(DbSetOrder(2))
    	IC4->(DbSeek(xFilial("IC4")+ICD->ICD_PROCES))
    EndIf

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicio da Transacao                                         Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
	BEGIN TRANSACTION	

	DbSelectArea("ICH")
	DbSetOrder(2)		//FILIAL+PESQUISA+QUESTIONARIO+PROCESSO
	If ICD->(FieldPos("ICD_CODQT")) > 0
		cKeyICH := xFilial("ICH")+IC5->IC5_CODPQ+ICD->ICD_CODQT+ICD->ICD_PROCES
	Else
		cKeyICH := xFilial("ICH")+IC5->IC5_CODPQ+IC4->IC4_CODQT+ICD->ICD_PROCES
	EndIf
		
	If DbSeek(cKeyICH)
		cEvento := ICH->ICH_EVENTO
	Else
		cEvento := GetSxeNum("ICH","ICH_EVENTO")
	EndIf

	DbSelectArea("ICH")
	DbSetOrder(1)
	If ! DbSeek(xFilial("ICH")+cEvento)
   		lAppend := .T.
	Else
   		lAppend := .F.
	EndIf
	RecLock("ICH",lAppend)
	Replace ICH_FILIAL		With xFilial("ICH")
	Replace ICH_EVENTO 	With cEvento
	Replace ICH_CODPQ		With ICC->ICC_CODPQ
	Replace ICH_CODQT		With IC4->IC4_CODQT
	Replace ICH_PROCES	With IC4->IC4_PROCES
	Replace ICH_MAT   		With cCodCRO
	
	ConfirmSX8()
	MsUnlock()
  	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Gravar Itens dos Eventos...		                             Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DbSelectArea("ICD")
	DbSetOrder(1)
	DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ)

	nRisco := 0	
	While !Eof() .AND. ICD_FILIAL == xFilial("ICD") .AND. ICD_RESPPQ == ICC->ICC_RESPPQ

	    nRisco ++
	    cRisco := StrZero(nRisco,2)

	    IC5->(DbSetOrder(1))
    	IC5->(DbSeek(xFilial("IC5")+ICC->ICC_CODPQ))
	    
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Gravar Eventos de Riscos com base no conceito e respostas... Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If IC5->IC5_GESTAO == "1" //Projetos...

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Posicionar no aqruivo de perguntas para pegar alguns dados...    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			IC9->(DbSetOrder(1))
			IC9->(DbSeek(xFilial("IC9")+ICH->ICH_CODQT+ICH->ICH_PROCES+ICD->ICD_CODQST))
				
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pegar descricao das alternativas e colunas da pergunta.          Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aLinhas := ICEA120GAlt(IC9->IC9_CODQT,ICD->ICD_CODQST,3)
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pegar pontuacao da pergunta.                                     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aPesos  := ICEA120GAlt(IC9->IC9_CODQT,ICD->ICD_CODQST,4)

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pegar descricao da pergunta.                                     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aColunas := ICEA120GCol(IC9->IC9_CODQT,IC9->IC9_CODQST)

			cMemo := MSMM(IC9->IC9_CODCOM)
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Gravando Metodo conforme Gestao Definida...                  Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			DbSelectArea("ICI")
			DbSetOrder(1)
			If ! DbSeek(xFilial("ICI")+ICH->ICH_EVENTO+cRisco)
			   	lAppend := .T.
			Else
				lAppend := .F.
			EndIf	
			RecLock("ICI",lAppend)
			Replace ICI_FILIAL	With xFilial("ICI")
			Replace ICI_EVENTO	With ICH->ICH_EVENTO
			Replace ICI_ITEM	With cRisco
			Replace ICI_DESC 	With Subs(cMemo,1,80)
			Replace ICI_CODALT	With ICD->ICD_CODALT
			Replace ICI_COMALT	With ICD->ICD_COMALT
			Replace ICI_CODCOL	With ICD->ICD_CODCOL
			If Len(aLinhas) > 0 .and. !Empty(ICI_CODALT)
				Replace ICI_DESALT	With aLinhas[Val(ICI_CODALT)]
				If aPesos[Val(ICI_CODALT)] >= 1 .AND. aPesos[Val(ICI_CODALT)] <= 6
					Replace ICI_PESO	With aPesos[Val(ICI_CODALT)]
				Else
					Replace ICI_VALOR	With aPesos[Val(ICI_CODALT)]
				EndIf
			EndIf		
			If Len(aColunas) > 0 .and. !Empty(ICI_CODCOL)
				Replace ICI_DESCOL	With aLinhas[Val(ICI_CODCOL)]
			EndIf
		    MsUnLock()
		    
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Soma os pesos para obter a pontuacao...                      Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		    nPesos := nPesos + ICI->ICI_PESO
	    
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pto de entrada apos gravacao do gestao definida...           Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	 		If ExistBlock("ICE12001")
	 			ExecBlock("ICE12001",.F.,.F.)
		 	EndIf
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Gravar Eventos de Riscos com base no conceito Sarbanes-Oxley...Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		ElseIf IC5->IC5_GESTAO == "2"    

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Gravar eventos de riscos somente para a pergunta 1 (Risk?)...    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	           
            If ICD->ICD_CODQST == "000001"
   				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Posicionar no aqruivo de perguntas para pegar alguns dados...    Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
				IC9->(DbSetOrder(1))
				IC9->(DbSeek(xFilial("IC9")+ICH->ICH_CODQT+ICH->ICH_PROCES+ICD->ICD_CODQST))
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Pegar descricao das alternativas e colunas da pergunta.          Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aLinhas := ICEA120GAlt(IC9->IC9_CODQT,ICD->ICD_CODQST,3)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Pegar pontuacao da pergunta.                                     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aPesos  := ICEA120GAlt(IC9->IC9_CODQT,ICD->ICD_CODQST,4)
    
    			SX3->(DbSetOrder(2))
				If SX3->(DbSeek("ICP_RISCO")) .AND. ICP->(FieldPos("ICP_RISCO"))>0
				   nItem := 0
				   DbSelectArea("ICP")	
				   DbSetOrder(1)
				   DbSeek(xFilial("ICP")+ICC->ICC_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES+ICD->ICD_CODQST)
				   While !Eof() .AND. ICP_FILIAL == xFilial("ICP") .AND.;
						ICP_CODPQ == ICC->ICC_CODPQ .AND. ICP_CODQT == ICD->ICD_CODQT .AND.;
						ICP_PROCES == IC4->IC4_PROCES .AND.;
						ICP_CODQST == ICD->ICD_CODQST 
						nItem ++					              
						cItem := StrZero(nItem,2)
						DbSelectArea("ICI")
						DbSetOrder(1)		
						If ! DbSeek(xFilial("ICI")+ICH->ICH_EVENTO+ICP->ICP_RISCO)
						   	lAppend := .T.
						Else
							lAppend := .F.
						EndIf
						RecLock("ICI",lAppend)
						Replace ICI_FILIAL	With xFilial("ICJ")
						Replace ICI_EVENTO	With ICH->ICH_EVENTO
						Replace ICI_RISCO	With ICP->ICP_RISCO
						Replace ICI_ITEM	With cItem
						Replace ICI_DESC	With ICP->ICP_DESCRI
				        MsUnLock()
   						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Pto de entrada apos gravacao da Gestao Sarbanes-Oxley...     Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	 					If ExistBlock("ICE12002")
	 						ExecBlock("ICE12002",.F.,.F.)
			 			EndIf
				        DbSelectArea("ICP")
				        DbSkip()
					End    
			    EndIf   
 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Correr tabela de Risco Standard-ICI e gravar demais metodos... Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				DbSelectArea("ICI")
				DbSetOrder(1)
				If DbSeek(xFilial("ICI")+ICH->ICH_EVENTO)

		   			While !Eof() .and. ICI_FILIAL == xFilial("ICI");
		   		 		.and. ICI_EVENTO == ICH->ICH_EVENTO

						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Gravar Metodo Mosler...                                    Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   				DbSelectArea("ICJ")
						DbSetOrder(1)
						If ! DbSeek(xFilial("ICJ")+ICI->ICI_EVENTO+ICI->ICI_ITEM)
				   			lAppend := .T.
						Else
							lAppend := .F.
						EndIf		
						RecLock("ICJ",lAppend)
						Replace ICJ_FILIAL	With xFilial("ICJ")
						Replace ICJ_EVENTO	With ICI->ICI_EVENTO
						Replace ICJ_ITEM	With ICI->ICI_ITEM
						Replace ICJ_RISCO 	With ICI->ICI_RISCO
						If ICJ->(FieldPos("ICJ_DESC")) > 0
							Replace ICJ_DESC 	With ICI->ICI_DESC
						EndIf	
						MsUnLock()
			 		
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Pto de entrada apos gravacao do conceito Metodologia Mosler... Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	 					If ExistBlock("ICE12005")
			 				ExecBlock("ICE12005",.F.,.F.)
	 					EndIf
		
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Gravando Metodo Willian T. Fine...                           Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						DbSelectArea("ICK")
						DbSetOrder(1)
						If ! DbSeek(xFilial("ICK")+ICI->ICI_EVENTO+ICI->ICI_ITEM)
						   	lAppend := .T.
						Else
							lAppend := .F.
						EndIf
						RecLock("ICK",lAppend)
						Replace ICK_FILIAL	With xFilial("ICK")
						Replace ICK_EVENTO	With ICI->ICI_EVENTO
						Replace ICK_ITEM	With ICI->ICI_ITEM
						Replace ICK_RISCO 	With ICI->ICI_RISCO
						If ICK->(FieldPos("ICK_DESC")) > 0
							Replace ICK_DESC 	With ICI->ICI_DESC
						EndIf
						MsUnLock()
			 		
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Pto de entrada apos gravacao do conceito Metodologia T Fine... Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	 					If ExistBlock("ICE12006")
					 		ExecBlock("ICE12006",.F.,.F.)
	 					EndIf
	
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Gravando Metodo Estatistico...                               Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						DbSelectArea("ICL")
						DbSetOrder(1)
						If ! DbSeek(xFilial("ICL")+ICI->ICI_EVENTO+ICI->ICI_ITEM)
						   	lAppend := .T.
						Else
							lAppend := .F.
						EndIf
						RecLock("ICL",lAppend)
						Replace ICL_FILIAL	With xFilial("ICL")
						Replace ICL_EVENTO	With ICI->ICI_EVENTO
						Replace ICL_ITEM	With ICI->ICI_ITEM 
						Replace ICL_RISCO 	With ICI->ICI_RISCO
						If ICL->(FieldPos("ICL_DESC")) > 0
							Replace ICL_DESC 	With ICI->ICI_DESC
						EndIf	
						MsUnLock()
			 		
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Pto de entrada apos gravacao do conceito Metodologia T Fine... Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					 	If ExistBlock("ICE12007")
	 						ExecBlock("ICE12007",.F.,.F.)
					 	EndIf
						ConfirmSX8()
				
						DbSelectArea("ICI")
						DbSkip()
        			End
       		 	EndIf	
  			EndIf	        
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Gravar Eventos de Riscos com base no Gestao Basileia II...     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		ElseIf IC5->IC5_GESTAO == "3" 
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pto de entrada apos gravacao do conceito Basileia II...      Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	 		If ExistBlock("ICE12003")
	 			ExecBlock("ICE12003",.F.,.F.)
		 	EndIf
  	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Gravar Eventos de Riscos com base no conceito definido pelo    Ё
		//Ё Usuario...                                                     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Else
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pto de entrada apos gravacao do conceito do Usuario...         Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 	If ExistBlock("ICE12004")
		 		ExecBlock("ICE12004",.F.,.F.)
	 		EndIf
		EndIf 
		
		
		DbSelectArea("ICD")
	 	DbSkip()
  	End
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Grava pontuacao e Classe para o Eventp/Processo...           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nPesos > 0
		RecLock("ICH",.F.)
		Replace ICH_PONTOS	With nPesos
		Replace ICH_CLASSE	With ICEXClasse(ICH_PONTOS)[1]
		MsUnLock()
	EndIf	
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fim da Transacao...                                          Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	END TRANSACTION

EndIf
RestArea(aArea)
Return
