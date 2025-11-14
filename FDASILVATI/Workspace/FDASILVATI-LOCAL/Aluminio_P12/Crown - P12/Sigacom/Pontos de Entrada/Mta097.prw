#include "rwmake.ch"
#include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ MTA097   ³ Autor ³ Adriano Marion        ³ Data ³ 12/04/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de entadra disparado apos a liberacao do pedido de   ³±±
±±³          ³ compra utilizado para validar a liberacao com base nos     ³±±
±±³          ³ Solicitantes.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaCon   Chamado                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Ewerton     ³02/07/02³      ³ Conversão AP6.          	    	  	  ³±±
±±³Felipe      ³21/05/03³      ³ Gravação do nome do usuario que liberou  ³±±
±±³            ³        ³      ³  nivel 1 no campo CR_CRWLIB1    	  	  ³±±
±±³Joaquim Nov.³13/08/03³      ³ Liberacao de fatura gerada a partir de   ³±±
±±³            ³        ³      ³ autorizacao de entrega.                  ³±±
±±³Ricardo Bal.³14/03/05³      ³ Limpeza da rotina e melhora de performanc³±±
±±³Katia       ³13/06/08³      ³ Alterada a variavel cusuario p/cusername,³±±
±±³            ³        ³      ³ devido a conversao para o P10.           ³±±
±±³Fernando    ³07/11/12³256491³ Substit. funcao CUSUARIO por CUSERNAME   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³05/07/13³275364³PROJETO A009/13 SEA - Envia WF ao aprova- ³±±
±±³            ³        ³      ³dor N2 e solicitante em caso de aprovac N1³±±
±±³            ³        ³      ³via Protheus ou ao solicitante e comprador³±±
±±³            ³        ³      ³em caso de aprovacao N2 via Protheus	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³09/09/13³279428³Verifica parametros p/ enviar emails de   ³±±
±±³			   ³        ³      ³aviso a solicitante, comprador e aprovador³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes³05/03/14³291549³gravar DATA liberacao N1 campo CR_A_LIBN1±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³08/07/14³301935³Projeto A025/13 - SEA II. Validação de     ±±
±±³            ³        ³      ³hierarquia dos aprovadores ao aprovar N2. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³15/05/15³321345³Quando for aprovação N2 independentemente ³±±
±±³            ³        ³      ³do grupo de aprovação terá que enviar WF  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MTA097()

Local _cGrpPC   := Alltrim(SC7->C7_APROV)
Local _cProcWF	:= SC7->C7_A_WFID
Local _cCodProc := Iif(SC7->C7_TIPO= 1,"100001","100002")
Local _cGrpSX6  := Alltrim(GetNewPar("MV_PCAPROV","000001"))
Local _lContAlc := GetNewPar("CE_CONTALC",.T.)
Local _lEnvSoli := GetNewPar("CE_PARWF03",.T.)
Local _lEnvComp := GetNewPar("CE_PARWF04",.T.)
Local _lEnvApro := GetNewPar("CE_PARWF05",.T.)

Private _cNumFat := ""       //Numero da fatura com titulos aglutinados

cSolicit:=""

aArea 	:= GetArea()
aAreaSC1:= SC1->(GetArea())
aAreaSC3:= SC3->(GetArea())

aAreaSCR := SCR->(GetArea())
aAreaSC7 := SC7->(GetArea())
aAreaSE2 := SE2->(GetArea())
aAreaSAL := SAL->(GetArea())

lCRWRet := .T.
cCRWNumPC := SC7->C7_NUM
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona tabelas                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF1")
dbSetNickName("SF1","SC_SF11")  //AUTORIZACAO DE ENTREGA1
dbOrderNickName("SC_SF11")      //Ordem 6

dbSelectArea("SE2")
dbSetOrder(6)                     //FORNECEDOR+LOJA+PREFIXO+NUMERO+PARCELA+TIPO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processo de Liberacao de Fatura                              ³
//³ Incluido por Joaquim Novaes - Microsiga/Campinas - 13/08/03  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF1")
If dbSeek(xFilial("SF1")+cCRWNumPC)
	//Busca numero da fatura com a primeira autorizacao de entrega
	dbSelectArea("SE2")
	If dbSeek(xFilial("SE2")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_SERIE+SF1->F1_DOC)
		//		_cNumFat := SF1->F1_FORNECE+SF1->F1_LOJA+"000"+SE2->E2_NUM
		_cNumFat := SF1->F1_FORNECE+SF1->F1_LOJA + SPACE(3) + SE2->E2_FATURA
	EndIF
Else
	//Busca numero da fatura com a segunda autorizacao de entrega
	dbSetNickName("SF1","SC_SF12")  //AUTORIZACAO DE ENTREGA 2
	dbOrderNickName("SC_SF12")      //Ordem 7
	If dbSeek(xFilial("SF1")+cCRWNumPC)
		//	If Found()
		dbSelectArea("SE2")
		If dbSeek(xFilial("SE2")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_SERIE+SF1->F1_DOC)
			//			_cNumFat := SF1->F1_FORNECE+SF1->F1_LOJA+"000"+SE2->E2_NUM
			_cNumFat := SF1->F1_FORNECE+SF1->F1_LOJA + SPACE(3) + SE2->E2_FATURA
		EndIF
	EndIf
EndIf

// Alex Borges - 08/07/2014 - Chamado 301935
If SCR->CR_NIVEL = "02" // Se for liberação N2, valida a hierarquia do aprovador
	cHierarquiaAprovador := SAK->AK_A_HIERA
	PswOrder(2)
	// Busca o id do usuario do aprovador N1
	If PswSeek(SCR->CR_CRWLIB1)  
		_aUser:= PswRet(1)
		_Id := _aUser[1][1]
		aAreaSAK := SAK->(GetArea())
		dbSelectArea("SAK")
	    dbSetOrder(2)
	    // Verifica se existe o aprovador N1 como aprovador.
	    If dbSeek(xFilial("SAK")+_Id)  
	    	// Verifica se a hierarquia do aprovador N2 é menor ou igual a hierarquia do aprovador N1
	    	IF cHierarquiaAprovador <= SAK->AK_A_HIERA
	    		cCRWMens := " O aprovador N1 possui maior hierarquia ou é de mesmo nível que o aprovador N2."
				MsgBox(cCRWMens,"Alerta","Alert")
				lCRWRet := .F.
				Return(lCRWRet)
	    	End IF
	    EndIf
	    RestArea(aAreaSAK)
	Endif
EndIf  

// Alex Borges - 29/10/2014 - Chamado 301935
//Verifica se o aprovador esta ausente
If u_ChkAusen()
	lCRWRet := .F.
	Return(lCRWRet)
EndIf

//Libera Fatura
If !Empty(_cNumFat) .AND. SAL->AL_NIVEL == "02"
	dbSelectArea("SE2")
	dbSetOrder(6)
	If dbSeek(xFilial("SE2")+_cNumFat) .AND. AllTrim(SE2->E2_ORIGEM) == "CRWINAUT"
		RecLock("SE2",.F.)
		SE2->E2_DIVERG := ""
		MsUnlock()
	EndIf
EndIf
// Fim processo de liberacao de fatura

// *** Inicio da troca do While por Select para deixar rotina mais rapida - Felipe Geraldo

cCmdOra := "SELECT * FROM " + RetSqlName("SC7") + " WHERE C7_FILIAL  = '" + xFilial("SC7") + "'"
cCmdOra := cCmdOra +                    " AND   C7_NUM = '" + cCRWNumPC + "'"
cCmdOra := cCmdOra +                    " AND   D_E_L_E_T_ = ' '"  //MARION 17/12/03

TcQuery cCmdOra New Alias "MOV"
dbSelectArea("MOV")
dbGoTop()

Do While !Eof()
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1") + MOV->C7_PRODUTO)
	
	If SB1->B1_CONTRAT == "S"
		
		//Trata contrato de parceria - autorizacao de entrega
		
		DbSelectArea("SC3")
		DbSetOrder(1)
		If DbSeek(xFilial("SC3") + MOV->C7_NUMSC + MOV->C7_ITEMSC)
			//If UPPER(SUBSTR(CUSUARIO,7,5)) == UPPER(MOV->C7_CRWUSUL)
			If UPPER(ALLTRIM(SUBSTR(CUSERNAME,1,5))) == UPPER(MOV->C7_CRWUSUL) //Fernando Avelar - CH 256491 - 07/11/12			
				cCRWMens := "Usuario <" + UPPER(AllTrim(cUserName)) + "> sem permissao para liberar os 2 niveis do PC. Favor verificar."
				MsgBox(cCRWMens,"Alerta","Alert")
				lCRWRet := .F.
				Exit
			Endif
		Else
			cCRWMens := "Contrato de Parceria nao encontrado : " + MOV->C7_NUMSC
			MsgBox(cCRWMens,"Alerta","Alert")
			lCRWRet := .F.
		Endif
		
	Else
		
		DbSelectArea("SC1")
		DbSetOrder(1)
		If DbSeek(xFilial("SC1") + MOV->C7_NUMSC + MOV->C7_ITEMSC)
			cSolicit:=alltrim(SC1->C1_SOLICIT)
			//If UPPER(SUBSTR(CUSUARIO,7,5)) == UPPER(MOV->C7_CRWUSUL)
			If UPPER(ALLTRIM(SUBSTR(CUSERNAME,1,5))) == UPPER(MOV->C7_CRWUSUL) //Fernando Avelar - CH 256491 - 07/11/12		
				cCRWMens := "Usuario <" + UPPER(AllTrim(cUserName)) + "> sem permissao para liberar os 2 niveis do PC. Favor verificar."
				MsgBox(cCRWMens,"Alerta","Alert")
				lCRWRet := .F.
				Exit
			Else
				If UPPER(ALLTRIM(SC1->C1_SOLICIT)) $ UPPER(SAK->AK_CRWSTR) .or. ALLTRIM(SAK->AK_CRWSTR) == "**"
					lCRWRet := .T.
					exit
				Endif
			Endif
		Else
			If SUBSTR(MOV->C7_PRODUTO,1,4) <> "9000" // TRATA PC DE FRETE
				cCRWMens := "SC nao encontrada : " + MOV->C7_NUMSC
				MsgBox(cCRWMens,"Alerta","Alert")
				lCRWRet := .F.
			Else
				lCRWRet := .T.
			Endif
		Endif
		
	Endif
	
	DbSelectArea("MOV")
	DbSkip()
	
Enddo
DbSelectArea("MOV")
DbCloseArea()

If lCRWRet  

  DbSelectArea("SC7")
	DbSetOrder(1)
	DbGoTop()
	DbSeek(xFilial("SC7") + cCRWNumPC)
	Do While !Eof() .and. SC7->C7_NUM == cCRWNumPC
		If RecLock("SC7",.f.)
			//SC7->C7_CRWUSUL := SUBSTR(CUSUARIO,7,5)
			SC7->C7_CRWUSUL := ALLTRIM(SUBSTR(CUSERNAME,1,5)) //Fernando Avelar - CH 256491 - 07/11/12
			MsUnlock()
		Endif
		DbSelectArea("SC7")
		DbSkip()
	Enddo


	DbSelectArea("SCR")
	DbSetOrder(4)
	DbGoTop()
	If DbSeek(xFilial("SCR") + cCRWNumPC + Space(44) + SAL->AL_NIVEL)
		If SAL->AL_NIVEL == "01"
			Do While !Eof() .and. ALLTRIM(SCR->CR_NUM) == cCRWNumPC
				If RecLock("SCR",.f.)
					SCR->CR_CRWLIB1 := Alltrim(cUserName)
					SCR->CR_A_LIBN1 := DDATABASE    // Adriano Guedes 05/03/2014 GRAVACAO DA DATA DE LIBERACAO N1  CHAMADO 291549
					MsUnlock()
				Endif
				DbSelectArea("SCR")
				DbSkip()
			Enddo
		Endif
	Endif
	
Endif                            

//Felipe - 05/07/13 - Se habilitado WF envia os emails
//If lCRWRet .AND. _lContAlc .AND. _cGrpPC <> _cGrpSX6 // Alex Borges - 15/05/15 - Chamdo 321345
If lCRWRet .AND. _lContAlc

	//Valida se ja existe o alias
	If Select("SALTMP") > 0
		SALTMP->(dbCloseArea())
	EndIf
		
	//Executa a seleção dos registros
	_cQuery	:= " SELECT * "
	_cQuery	+= " FROM " + RetSqlName("SAL") + " SAL "
	_cQuery	+= " WHERE SAL.D_E_L_E_T_ = ' ' "
	_cQuery	+= " AND AL_FILIAL = '" + xFilial("SAL") + "' "
	_cQuery	+= " AND AL_COD = '" + _cGrpPC + "' "
	_cQuery	+= " AND AL_USER = '" + __cUserID + "' 
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"SALTMP",.T.,.T.)
	
	dbSelectArea("SALTMP")
	SALTMP->(dbGoTop())
	If SALTMP->(!Eof())
		If SALTMP->AL_NIVEL == "01"
			//Reposiciona SC7
			RestArea(aAreaSC7)
			//Workflow para Aprovador N2
			U_ALUCOM44(2,cCRWNumPC,_cGrpPC ,, SALTMP->AL_APROV,SALTMP->AL_USER)
			If _lEnvSoli .OR. _lEnvComp
				//Workflow para Solicitante
				MsgRun("Processando Workflow ao Solicitante. Aguarde...","",{|| CursorWait(), U_COM44ALT(4, U_GetValor(xFilial("SC7")+cCRWNumPC ),.F.,SALTMP->AL_APROV,.F.,"","01","L",SALTMP->AL_USER,_lEnvSoli,_lEnvComp) ,CursorArrow()}) //Felipe Geraldo - 09/09/13 - Passa parametros se envia email aos solicitantes e compradores
			EndIf
		Else
			//Reposiciona SC7
			RestArea(aAreaSC7)
			If _lEnvSoli .OR. _lEnvComp
				//Workflow para Solicitante
				MsgRun("Processando Workflow ao Solicitante. Aguarde...","",{|| CursorWait(), U_COM45ALT(U_GetValor(xFilial("SC7")+cCRWNumPC ),.F.,SALTMP->AL_APROV,.F.,"","02","L",SALTMP->AL_USER,_lEnvSoli,_lEnvComp) ,CursorArrow()}) //Felipe Geraldo - 09/09/13 - Passa parametros se envia email aos solicitantes e compradores
			EndIf
			//Encerra os processos anteriores
			If !Empty(Alltrim(_cProcWF))
				U_COM44ENC(_cCodProc,_cProcWF)
			EndIf			
		EndIf
	EndIf

	If Select("SALTMP") > 0
		SALTMP->(dbCloseArea())
	EndIf

EndIf

RestArea(aAreaSCR)
RestArea(aAreaSC1)
RestArea(aAreaSC3)
RestArea(aAreaSC7)
RestARea(aAReaSE2)
RestARea(aAreaSAL)
RestArea(aArea)

Return(lCRWRet)



User Function ChkAusen()

lAusente := .f.

cQuery := " SELECT DISTINCT 1 EXISTE "
cQuery += "  FROM " + RetSqlName("PCG") + " " 
cQuery += " WHERE PCG_APROV  = '"+__cUserID+"' "
cQuery += "   AND PCG_STATUS = '2' "
cQuery += "   AND D_E_L_E_T_ <> '*' "

cQuery  := ChangeQuery(cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRBPCG", .F., .F. )
	
Do While TRBPCG->(!Eof())
	lAusente := .T.
	TRBPCG->(dbSkip())
EndDo
TRBPCG->(dbCloseArea()) 

If lAusente
	cCRWMens := " Nao é possivel realizar esta aprovação. O seu usuário está com o status 'Ausente' no cadastro de ausencia. "
	MsgBox(cCRWMens,"Alerta","Alert")
	Return(lAusente)
EndIF
                   
Return lAusente
