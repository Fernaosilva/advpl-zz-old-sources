#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUCOM54a ³ AUTOR ³ Adriano Guedes        ³DATA: ³ 07/04/14 ³±±
±±³CHAMADO : 293070 e 293069                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ CHAMADO : 293070 e 293069 - Validacao do campo A2_MSBLQL,  ³±±
±±³          ³ com os dadaos bancarios. Somente libera o desbloqueio uma  ³±±
±±³          ³ vez que for informado os dados de bancarios				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Cadastro fornecedores   - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR   ³  DATA  ³ ALTERACAO OCORRIDA 			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA    ³02/07/14³ ATUALIZA VARIAVEL DE CONTROLE DE LOG        ³±±
±±³                ³        ³ Chamado:   306237                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo  ³23/09/15³ Chamado 325189 - Ajustes no fonte	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo  ³02/12/15³ Chamado 325189 - Abre janela para informar o³±±
±±³                ³        ³ detalhamento do desbloqueio do fornecedor   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³02/06/16³ CHAMADO:348446. Antigo CH 325189 PRJ A001/16 ³±±
±±³               ³        ³ Abre janela para informar o detalhamento do  ³±±
±±³               ³        ³  do fornecedor.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³26/08/16³ CHAMADO: 352707. Excessao a regra de         ³±±
±±³               ³        ³ desbloqueio de fornecedor somente com dados  ³±±
±±³               ³        ³ bancarios preenchido.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³22/06/17³ CHAMADO:362811. Revisão Protheus 12.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/

User function  ALUCOM54()

Local _lRet := .F.

Private _cMsgDesbloq := ""

If M->A2_EST <> 'EX'   // Nao verifica banco para fornecedor  Exterior

	If M->A2_MSBLQL = '2'    // alterou para desbloqueado

		If !empty(M->A2_BANCO) .and. !empty(M->A2_AGENCIA) .and. !empty(M->A2_NUMCON) .AND. !empty(M->A2_A_DTAN)
			_lRet := COM54MOT() //Felipe - 02/12/15 - Chamado 325189 - Abre janela para informar o detalhamento do desbloqueio
		Else
			// Ricardo Lima - 26/08/16
			if  M->A2_A_NBCO <> '1'
			  MsgInfo("Dados bancarios não estao completos. Informe Banco, Agencia, Nro da Conta e Data de Analise!")
			  Return .f.
			else
			  _lRet := COM54MOT()
			endif
		Endif

		// RICARDO LIMA - 02/07/14
		If _lRet
			M->A2_A_MDESB := _cMsgDesbloq //Felipe - 02/12/15 - Chamado 325189 - Grava a mensagem de detalhamento no SA2
			__CtrBlqSA2 := 1
		EndIf
        
		// Alex Borges - 17/06/16 Chamado 348446
		//Só ira verificar se realmente for desbloquear 
		If M->A2_A_RISCO = "S"
			If M->A2_MSBLQL <> SA2->A2_MSBLQL
				cPermRisco := Alltrim(GETMV("CE_USRRISC"))
				_cNomes     := ""
				If !(__cUserID $ cPermRisco)
					
					aUsrs := CTBSplit(cPermRisco, "/")
				
					For i:= 1 To Len(aUsrs)
									
						If !Empty(aUsrs[i])
							PswOrder(1) //por Cód usuario
							If PswSeek( aUsrs[i], .T. )
								_aArray   := PSWRET() // Retorna vetor com informações do usuário
								_cNomes    += Alltrim(_aArray[1][4])+CHR(13)+CHR(10)
							EndIf	
						EndIf				
					Next
					
					If !Empty(_cNomes)
						MsgAlert("** FORNECEDOR - RISCO **"+CHR(13)+CHR(10)+"Somente o(os) seguinte(s) usuário(s) possui permissao para desbloquear este fornecedor:"+CHR(13)+CHR(10)+_cNomes)
						Return .f.                 
					Else
						MsgAlert("Nao existe nenhum usuário cadastrado no parametro CE_USRRISC para liberar este fornecedor de risco")
						Return .f.	
					EndIf
				EndIf
			EndIf
		EndIf
	Else
		
		// RICARDO LIMA - 02/07/14
		//__CtrBlqSA2 := 2
		//_lRet := .T.
		
		_lRet := COM54MOT() // Alex Borges - 17/06/16 Chamado 348446
	   
		If _lRet
			M->A2_A_MDESB := _cMsgDesbloq 
			__CtrBlqSA2 := 2
		EndIf
        
	Endif

Else

	_lRet := .T.

Endif

Return(_lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM54MOT ³ Autor ³ Felipe Geraldo        ³ Data ³ 02/12/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe janela para informar detalhes do desbloqueio 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM54MOT()

//VARIAVEIS LOCAIS
Local _lRet    := .F.
Local _nOpc    := 0
/*Local _cMsgDb1 := SPACE(50)
Local _cMsgDb2 := SPACE(50)
Local _cMsgDb3 := SPACE(50)*/
Local _cMsgDb1 := Substr(M->A2_A_MDESB,1,50)
Local _cMsgDb2 := Substr(M->A2_A_MDESB,51,50)
Local _cMsgDb3 := Substr(M->A2_A_MDESB,101,50)

//VARIAVEIS PRIVADAS
Private oDlgDesblq

// Alex Borges - 22/06/17 - CHAMADO 362811 - Posicionamento de tela
DEFINE MSDIALOG oDlgDesblq FROM 10,10 TO 20,100 TITLE OemToAnsi("Observacao do cad. de Fornecedor")
@ 032,010 SAY    'DETALHAMENTO DA OBSERVACAO:' OF oDlgDesblq PIXEL
@ 042,010 MSGET _cMsgDb1 PICTURE "@!" SIZE 200,07 OF oDlgDesblq PIXEL WHEN .T. VALID !Empty(_cMsgDb1)
@ 052,010 MSGET _cMsgDb2 PICTURE "@!" SIZE 200,07 OF oDlgDesblq PIXEL WHEN !Empty(_cMsgDb1) VALID !Empty(_cMsgDb1)
@ 062,010 MSGET _cMsgDb3 PICTURE "@!" SIZE 200,07 OF oDlgDesblq PIXEL WHEN !Empty(_cMsgDb1) .AND. !Empty(_cMsgDb2) VALID !Empty(_cMsgDb1) .AND. !Empty(_cMsgDb2)
_bOk     := { || _nOpc:=1,oDlgDesblq:End() }
_bCancel := { || _nOpc:=0,oDlgDesblq:End() }
ACTIVATE MSDIALOG oDlgDesblq CENTERED ON INIT EnchoiceBar(oDlgDesblq,_bOk,_bCancel)

If _nOpc = 1
	_lRet := .T.
	_cMsgDesbloq := Alltrim(_cMsgDb1) + Alltrim(_cMsgDb2) + Alltrim(_cMsgDb3)
EndIf

Return _lRet