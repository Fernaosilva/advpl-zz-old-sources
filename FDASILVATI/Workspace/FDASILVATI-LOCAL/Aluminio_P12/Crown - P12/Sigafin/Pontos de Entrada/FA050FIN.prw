#INCLUDE "rwmake.ch"
#Include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ FA050FIN ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 03/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de Entrada no final da inclusao do contas a pagar com³±±
±±³          ³ o objetivo de gerar o formulario de fechamento de cambio   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio								          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Criado pelo Projeto de Fechamento Cambio	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³23/09/13³ Chamado 280528: Inclusao de campos p/ digita-³±±  
±±³               ³        ³cao para posteriormente ser impresso no formu-³±±
±±³               ³        ³lario de fechamento de cambio				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³23/05/14³ Chamado 297336: Inclusao do envio do WF que  ³±±
±±³               ³        ³antes estava no PE FA050GRV, para ficar fora  ³±±
±±³               ³        ³da transacao (habilitada pelo padrao) 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³17/12/15³ch: 335798 ³ EXIBE OPCAO DE IMPRIMIR RELATORIO³±±
±±³               ³        ³ NA INCLUSAO DO TITULO DE FECHAMENTO DE CAMBIO³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function FA050FIN()

//Variaveis locais
Local _aAreaAtu := {}
Local _aAreaSW6 := {}
Local _aAreaSW9 := {}
Local _aAreaSA2 := {}
Local _aAreaSZD := {}
Local _cInvoice := SPACE(15)
Local _cMotAnt  := SPACE(75)
Local _cPerAdt  := SPACE(75)
Local _cTipo    := ""
Local _dDataReg := StoD("")
Local _aTipos   := {}

Local _cGrpSX6  := GetNewPar("MV_PCAPROV","000001")
Local _lContAlc := GetNewPar("CE_CONTALC",.T.)
Local _lEnvSoli := GetNewPar("CE_PARWF03",.T.)

//Atualiza o array
aAdd( _aTipos , "Ativo Imobilizado" )
aAdd( _aTipos , "Insumo" )
aAdd( _aTipos , "Spare Parts" )
aAdd( _aTipos , "Projeto" )

If ( Alltrim(FUNNAME()) == "FINA050" .AND. INCLUI .AND. SA2->A2_EST == "EX" .AND. !Empty(SE2->E2_A_PREIC) ) .OR. ;
   ( Alltrim(FUNNAME()) == "EICDI502" .AND. (INCLUI .OR. ALTERA) .AND. SA2->A2_EST == "EX" .AND. !Empty(SE2->E2_A_PREIC) )
	If MsgYesNo("Deseja gerar o Formulário de Fechamento de Câmbio?" ,"Pergunta")
		_aAreaAtu := GetArea()
		_aAreaSW6 := SW6->(GetArea())
		_aAreaSW9 := SW9->(GetArea())
		_aAreaSA2 := SA2->(GetArea())
		If Alltrim(FUNNAME()) == "FINA050"
			//Felipe - 23/09/13 - Inclusao de campos p/ digitacao p/ posteriormente ser impresso no formulario de fechamento de cambio
			DEFINE DIALOG _oDlg TITLE "Dados da Invoice" FROM 100,100 TO 300,400 PIXEL
			@ 001,001 SAY "Número da Invoice:"
			@ 011,060 MSGET _cInvoice SIZE 50,2 PIXEL OF _oDlg
			@ 002,001 SAY "Tipo:"
			@ 025,060 COMBOBOX _cTipo ITEMS _aTipos SIZE 50,2 PIXEL OF _oDlg
			@ 003,001 SAY "Motivo Antecipação:"
			@ 038,060 MSGET _cMotAnt SIZE 80,2 PIXEL OF _oDlg
			@ 004,001 SAY "% Adiantado:"
			@ 051,060 MSGET _cPerAdt SIZE 80,2 PIXEL OF _oDlg
			@ 005,001 SAY "Dt. Regularização:"
			@ 064,060 MSGET _dDataReg SIZE 35,2 PIXEL OF _oDlg
			@ 080,113 BMPBUTTON TYPE 1 ACTION _oDlg:End()
			ACTIVATE DIALOG _oDlg CENTERED
		Else
			_cInvoice := SW9->W9_INVOICE
		EndIf
		U_ALUFIN23(.T.,_cInvoice,_cTipo,Alltrim(_cMotAnt),Alltrim(_cPerAdt),_dDataReg)
		RestArea(_aAreaSW6)
		RestArea(_aAreaSW9)
		RestArea(_aAreaSA2)
		RestArea(_aAreaAtu)
	EndIf
	
EndIf

//Felipe - 23/05/14 - Inclusao do envio do WF
If SE2->E2_DIVERG = "S" //Se o titulo gerou divergencia
	
	//Salva as areas
	_aAreaAtu := GetArea()
	_aAreaSZD := SZD->(GetArea())
	
	//Posiciona na divergencia
	dbSelectArea("SZD")
	dbSetOrder(2)
	If dbSeek( xFilial("SZD") + SE2->E2_NUM + SE2->E2_PREFIXO + SE2->E2_FORNECE + SE2->E2_LOJA )
		If _lContAlc .AND. Alltrim(_cGrpSX6) <> Alltrim(SZD->ZD_A_GAPR) .AND. Empty(SZD->ZD_A_MID)
			If _lEnvSoli //Se habilitado o envio para solicitante
				U_ALUCOM46(1)
			Else
				U_COM46APR(1,"01",,,,,.F.) //Envia WF direto ao aprovador
			EndIf
		EndIf
	EndIf

	//Restaura as areas
	RestArea(_aAreaSZD)
	RestArea(_aAreaAtu)

EndIf

 	// Ricardo Lima - 17/12/15  	
  	IF M->E2_NATUREZ = "353"
	 if MsgYesNo("Deseja Imprimir o Fechamento de Cambio ?" ,"AVISO")
		U_ALUFATA8(.F.)
	 endif	
  	ENDIF

Return
