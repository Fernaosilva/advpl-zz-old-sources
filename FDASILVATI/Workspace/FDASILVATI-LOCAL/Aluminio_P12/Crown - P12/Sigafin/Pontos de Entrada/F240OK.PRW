#INCLUDE "RWMAKE.CH"
#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ F240OK   ºAutor  ³Alex Borges         º Data ³  04/12/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ POnto de entrada para mostrar uma mensagem se o usuario    º±±
±±º          ³ deseja continuar ou nao cancelar o borderô.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN - Bordero de Pagamento                             º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³  Motivo da Alteracao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³19/05/15³Chamado 316543. Apresentar ao usuário se já foi  ³±±
±±³            ³        ³gerado o arquivo CNAB.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³27/04/16³ PROJETO A021/14 - INTEGRAC. FINNET - CHAM.346263³±±
±±³            ³        ³ Chamada de funcao para gerar arquivo    		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre MRC   ³14/09/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET     ³±±
±±³            ³        ³       ³ Ajuste para nao tirar titulo de bordero ³±±
±±³            ³        ³       ³ quando pagamento via VAN. Somente sera  ³±±
±±³            ³        ³       ³ retirado qdo do retorno do arq. remessa ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³16/02/17³360748 ³ Retira campo inexistente na base        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function F240OK()

Local _lRunF48 := .F.
Local _aAreaAtu := GetArea()
Local _aAreaSE2 := SE2->(GetArea())
Local _aAreaSEA := SEA->(GetArea())
Local cQuery	:= ""

lRet := .F.
nQtd := 0
nVlr := 0
cIdCNAB := "" //Alex Borges - 19/05/15 - Chamado 316543

DbSelectArea("SE2")
DbSetOrder(15)
If DbSeek(xFilial("SE2")+mv_par01)
	While !Eof() .AND. SE2->E2_NUMBOR = mv_par01
		nQtd ++
		nVlr += SE2->E2_VALOR
		cIdCNAB := SE2->E2_IDCNAB
		SE2->(DbSkip())
	EndDo
Else
	MsAlert("O Borderô "+mv_par01+" Não existe!")
	return .F.
EndIf

dDataBor := Posicione("SEA", 1, xFilial("SEA") + MV_PAR01, "EA_DATABOR")

IF MsgYesNo("Deseja Cancelar o Borderô "+mv_par01+"?"+CHR(13)+CHR(10)+CHR(13)+CHR(10)+;
	"Data Borderô: "+dToc(dDataBor)+CHR(13)+CHR(10)+;
	"Qtd Títulos: "+cValToChar(nQtd)+CHR(13)+CHR(10)+;
	"Valor Bordero: "+Transform(nVlr, PESQPICT('SE2',"E2_VALOR"))+CHR(13)+CHR(10),OemToAnsi('ATENÇÃO'))
	lRet := .T.
Endif

//Alex Borges - 19/05/15 - Chamado 316543
If lRet .AND. !Empty(cIdCNAB)

	cRespMail	:= GETMV("CE_MAILCNB")
	cCopia		:= Alltrim( UsrRetMail( __cUserId ) )
	_cMensag	:= "O Borderô " +MV_PAR01+ ", já foi gerado arquivo CNAB e possivelmente já enviado ao banco."
	
	If MsgYesNo("Este borderô já foi gerado arquivo CNAB e possivelmente já enviado ao banco. Deseja excluir o borderô mesmo assim?" ,"AVISO")
		Processa( { || U_EnviaEml(cRespMail, cCopia, "Exclusão do borderô " + MV_PAR01, _cMensag, "", .T. ) }, "Envio de E-Mail", "Preparando e-mail para envio")
		
		//Felipe - 27/04/16 - Chamado 346263 - Chamada da funcao para geracao de arquivo ao banco
		If SEA->EA_CART == "P" .AND. SEA->EA_TRANSF == "S" .AND. SEA->EA_TIPOPAG == "21"
			If Empty( GetAdvFVal("SE2", "E2_A_TPCAN", xFilial("SE2") + cIdCNAB, 11, "" ) ) 
				While !_lRunF48
					_lRunF48 := U_ALUFIN48("T")
				EndDo
				lRet := .F.
			Else			
				//Seleciona titulos com o numero do bordero para posterior limpeza de campos personalizado.
				cQuery := ""
				cQuery += " SELECT * FROM " + RetSQLName("SE2")
				cQuery += " WHERE "
				cQuery += "     E2_FILIAL  = '" + xFilial("SE2") + "'"
				cQuery += " AND E2_NUMBOR  = '" + MV_PAR01 + "'"
				cQuery += " AND D_E_L_E_T_ = ' ' "
				cQuery := ChangeQuery( cQuery )
				dbUseArea(.T.,  "TOPCONN", TCGenQry(, , cQuery ), "TMPQuery", .F., .T.)
				dbSelectArea("TMPQuery")
				dbGoTop()
				While !EOF()
					dbSelectArea("SE2")
					dbSetOrder( 1 )
					If dbSeek(xFilial("SE2") + TMPQuery->E2_PREFIXO + TMPQuery->E2_NUM + TMPQuery->E2_PARCELA + TMPQuery->E2_TIPO + TMPQuery->E2_FORNECE + TMPQuery->E2_LOJA )
						//Felipe - 30/03/2016 - Chamado 346263 - Limpa campos
						dbSelectArea("SE2")
						SE2->(RecLock("SE2",.F.))
						SE2->E2_NUMBOR	:= ""
						SE2->E2_A_DTBOR	:= STOD("")
						//SE2->E2_OCORREN := ""		//André (MRC) - 13/07/2016 - Chamado: 346263 - Solicitado que não fosse alterado a ocorrencia para controle interno do departamento
						SE2->E2_IDCNAB	:= ""
						//SE2->E2_A_STBCO := ""		//André (MRC) - 13/07/2016 - Chamado: 346263 - Solicitado que não fosse alterado a ocorrencia para controle interno do departamento
						SE2->E2_A_APRN1 := ""
						SE2->E2_A_DTAN1 := STOD("")
						SE2->E2_A_APRN2 := ""
						SE2->E2_A_DTAN2 := STOD("")
						SE2->E2_A_DTARQ	:= STOD("")	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para controle da dt de geracao do arquivo REMESSA
						// SE2->E2_A_APTRE := "" // Ricardo Lima - 16/02/17						
						SE2->E2_A_IDBCO := ""
						SE2->E2_A_TPCAN := ""
						SE2->(MsUnlock())
					Endif
					dbSelectArea("TMPQuery")
					dbSkip()
				Enddo
				dbSelectArea("TMPQuery")
				dbCloseArea()
			Endif
		Endif
		If SEA->EA_CART == "P" .AND. SEA->EA_TIPOPAG != "21"
			///Seleciona titulos com o numero do bordero para posterior limpeza de campos personalizado.
			cQuery := ""
			cQuery += " SELECT * FROM " + RetSQLName("SE2")
			cQuery += " WHERE "
			cQuery += "     E2_FILIAL  = '" + xFilial("SE2") + "'"
			cQuery += " AND E2_NUMBOR  = '" + MV_PAR01 + "'"
			cQuery += " AND D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery( cQuery )
			dbUseArea(.T.,  "TOPCONN", TCGenQry(, , cQuery ), "TMPQuery", .F., .T.)
			dbSelectArea("TMPQuery")
			dbGoTop()
			While !EOF()
				dbSelectArea("SE2")
				dbSetOrder( 1 )
				If dbSeek(xFilial("SE2") + TMPQuery->E2_PREFIXO + TMPQuery->E2_NUM + TMPQuery->E2_PARCELA + TMPQuery->E2_TIPO + TMPQuery->E2_FORNECE + TMPQuery->E2_LOJA )
					//Felipe - 30/03/2016 - Chamado 346263 - Limpa campos
					dbSelectArea("SE2")
					SE2->(RecLock("SE2",.F.))
					SE2->E2_NUMBOR	:= ""
					SE2->E2_A_DTBOR	:= STOD("")
					//SE2->E2_OCORREN := ""		//André (MRC) - 13/07/2016 - Chamado: 346263 - Solicitado que não fosse alterado a ocorrencia para controle interno do departamento
					SE2->E2_IDCNAB	:= ""
					//SE2->E2_A_STBCO := ""		//André (MRC) - 13/07/2016 - Chamado: 346263 - Solicitado que não fosse alterado a ocorrencia para controle interno do departamento
					SE2->E2_A_APRN1 := ""
					SE2->E2_A_DTAN1 := STOD("")
					SE2->E2_A_APRN2 := ""
					SE2->E2_A_DTAN2 := STOD("")
					SE2->E2_A_DTARQ	:= STOD("")	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para controle da dt de geracao do arquivo REMESSA
					//SE2->E2_A_APTRE := "" // Ricardo Lima - 16/02/17						
					SE2->E2_A_IDBCO := ""
					SE2->E2_A_TPCAN := ""
					SE2->(MsUnlock())
				Endif
				dbSelectArea("TMPQuery")
				dbSkip()
			Enddo
			dbSelectArea("TMPQuery")
			dbCloseArea()		
		Endif
	Else
		lRet := .F.
	EndIf	
EndIf

RestArea(_aAreaSE2)
RestArea(_aAreaSEA)
RestArea(_aAreaAtu)

Return lRet
