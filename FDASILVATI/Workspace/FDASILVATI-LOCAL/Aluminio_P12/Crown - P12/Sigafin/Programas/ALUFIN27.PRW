#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIN27 ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 05/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Abre janela com os registros disponiveis da PBV para conci-³±±
±±³          ³ liacao DDA (Importa codigo de barras)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio - Chamado pelo Ponto Entrada F050BUT	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro					         	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe (MRC)  ³23/01/12³ CHAMADO 236179: Substitui o campo E2_VALOR   ³±±  
±±³               ³        ³ pelo campo E2_SALDO					      ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³15/04/14³ CHAMADO 294490: Carregar informação no       ³±±  
±±³               ³        ³ historico do titulo a pagar.   		      ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³26/08/15³ CHAMADO 327323: Validação do código de barra ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIN27()

//Variaveis Locais
Local _aAreaAtu  := GetArea()
Local _aAreaSA2  := SA2->(GetArea())
Local _cMensagem := "Aguarde, buscando registros a conciliar..."

//Variaveis Privadas
Private oDlg     := Nil
Private oLbx     := Nil
Private lChk     := .F.
Private _aVetor  := {}

Processa({|| Fin27Con() }, _cMensagem )

If Select("PBVTMP") > 0
	PBVTMP->(dbCloseArea())
EndIf

RestArea(_aAreaSA2)
RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin27Con ³ Autor ³ Felipe Geraldo        ³ Data ³ 05.07.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de conciliacao dos titulos						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Fin27Con()

Local _nValMin := GetNewPar("CE_DDAVLMN",0.05)
Local _nValMax := GetNewPar("CE_DDAVLMX",0.10)
Local _nQtdReg := 0
Local _cQuery  := ""
Local _cTitulo := "Conciliação DDA - Contas a Pagar"
//Felipe - 23/01/12 - Substitui o campo E2_VALOR pelo campo E2_SALDO
//Local _cValMin := Alltrim(Str( SE2->E2_VALOR - (SE2->E2_VALOR * _nValMin) ))
//Local _cValMax := Alltrim(Str( SE2->E2_VALOR + _nValMax ))
Local _cValMin := Alltrim(Str( SE2->E2_SALDO - (SE2->E2_SALDO * _nValMin) ))
Local _cValMax := Alltrim(Str( SE2->E2_SALDO + _nValMax ))
Local _cVar    := Nil
Local _lMark   := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
_aVetor := {}

If !Empty(SE2->E2_CODBAR) .OR. !Empty(SE2->E2_CRWBARR)
	Aviso( "Conciliado","Esse título já possui código de barras informado. Favor verificar !", {"Ok"} )
	Return
EndIf

If Select("SE2TMP") > 0
	SE2TMP->(dbCloseArea())
EndIf

dbSelectArea("SA2")
dbSetOrder(1)
dbSeek( xFilial("SA2") + SE2->E2_FORNECE + SE2->E2_LOJA )

_cQuery := " SELECT PBV_CNPJ , PBV_VENCTO , PBV_VALOR , PBV_LAYOUT , PBV_CODBAR , PBV_TITULO , PBV.R_E_C_N_O_ REC"
_cQuery += " FROM " + RetSqlName("PBV") + " PBV "
_cQuery += " WHERE PBV_FILIAL = '" + xFilial("PBV") + "' AND "
_cQuery += " PBV_CONCIL = 'N' AND "
If Len(Alltrim(PBV->PBV_CNPJ)) = 14
	_cQuery += " SUBSTR(TRIM(PBV_CNPJ),1,8) = '" + Substr(Alltrim(SA2->A2_CGC),1,8) + "' AND "
Else
	_cQuery += " SUBSTR(TRIM(PBV_CNPJ),1,11) = '" + Substr(Alltrim(SA2->A2_CGC),1,11) + "' AND "
EndIf
_cQuery += " PBV_CODBAR <> ' ' AND "
_cQuery += " PBV_VALOR BETWEEN " + _cValMin + " AND " + _cValMax + " AND "
_cQuery += " PBV.D_E_L_E_T_ = ' ' "
_cQuery += " ORDER BY PBV_VENCTO "
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUFIN27.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"PBVTMP",.T.,.T.)

dbSelectArea("PBVTMP")
PBVTMP->(dbGoTop())
dbEval( {|| _nQtdReg++ }) 
PBVTMP->(dbGoTop())
ProcRegua(_nQtdReg)
While PBVTMP->(!Eof())
	IncProc("Aguarde, Verificando Registros a Conciliar...")
	aAdd( _aVetor, { _lMark, PBV_CNPJ, Substr(PBV_VENCTO,7,2) +"/"+ Substr(PBV_VENCTO,5,2) +"/"+ Substr(PBV_VENCTO,1,4), PBV_VALOR ,; 
					Iif(PBV_LAYOUT=="1","Bradesco","Hsbc"), PBV_TITULO ,REC })
	PBVTMP->(dbSkip())
End

If Len( _aVetor ) == 0
   Aviso( _cTitulo, "Não foram encontrados registros para conciliação desse título. Favor verificar !", {"Ok"} )
   Return
Endif

DEFINE MSDIALOG oDlg TITLE _cTitulo FROM 0,0 TO 240,500 PIXEL
@ 10,10 LISTBOX oLbx VAR _cVar FIELDS HEADER ;
   " ", "Cnpj/Cpf", "Vencimento", "Valor", "Layout", "Título", "Nº Registro" ;
   SIZE 230,095 OF oDlg PIXEL ON dblClick(_aVetor[oLbx:nAt,1] := !_aVetor[oLbx:nAt,1],oLbx:Refresh(),Fin27Des(@_lMark,@_aVetor,@oLbx,_aVetor[oLbx:nAt,7]) )

oLbx:SetArray( _aVetor )
oLbx:bLine := {|| {Iif(_aVetor[oLbx:nAt,1],oOk,oNo),;
                       _aVetor[oLbx:nAt,2],;
                       _aVetor[oLbx:nAt,3],;
                       _aVetor[oLbx:nAt,4],;
                       _aVetor[oLbx:nAt,5],;
                       _aVetor[oLbx:nAt,6],;
                       _aVetor[oLbx:nAt,7]}}
                       	 
DEFINE SBUTTON FROM 107,147 TYPE 15 ACTION Fin27Vis(_aVetor[oLbx:nAt,7]) ENABLE OF oDlg
DEFINE SBUTTON FROM 107,180 TYPE 2  ACTION oDlg:End() ENABLE OF oDlg
DEFINE SBUTTON FROM 107,213 TYPE 1  ACTION Fin27Grv() ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTER

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin27Des ³ Autor ³ Felipe Geraldo        ³ Data ³ 21.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Desmarca as outras linhas apos a marcacao de uma			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Fin27Des(_lChkTudo,_aAlias,_oLbx,_nMark)

Local _nI               
Local _nCount := 0   
Local _nSize  := Len(_aAlias)

For _nI := 1 to _nSize
	If !_aAlias[_nI,1] 
		_nCount++
	EndIf
	If _aAlias[_nI,7] <> _nMark
		_aAlias[_nI,1] := .F.
	EndIf
Next

If _nCount > 0
	_lChkTudo := .F.
Else
	_lChkTudo := .T.
EndIf
_oLbx:Refresh()

Return _lChkTudo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin27Vis ³ Autor ³ Felipe Geraldo        ³ Data ³ 22.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualiza o registro completo do PBV						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static FunctIon Fin27Vis(_nRegistro)

Local _aAreaAtu := GetArea()
Local _aAreaPBV := PBV->(GetArea())

dbSelectArea("PBV")
PBV->(dbGoTo(_nRegistro))
AxVisual("PBV",_nRegistro,2)

RestArea(_aAreaPBV)
RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin27Grv ³ Autor ³ Felipe Geraldo        ³ Data ³ 22.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o codigo de barras da PBV no titulo SE2			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static FunctIon Fin27Grv()

Local _aAreaAtu  := GetArea()
Local _aAreaPBV  := PBV->(GetArea())
Local _nRegistro := 0
Local _cCodBar   := ""
Local _lContinua := .T.

For _Ix:=1 To Len(_aVetor)
	If _aVetor[_Ix,1]
		_nRegistro := _aVetor[_Ix,7]
		Exit
	EndIf
Next

If _nRegistro = 0
	Aviso( "Não Marcado","Marque um registro da janela antes de confirmar !", {"Ok"} )
	RestArea(_aAreaAtu)
	Return
EndIf

dbSelectArea("PBV")
PBV->(dbGoTo(_nRegistro))
If PBV->(Recno()) = _nRegistro

	/*If PBV->PBV_VENCTO <> SE2->E2_VENCREA
		If !MsgYesNo("*** VENCIMENTO DO TÍTULO NO CONTAS A PAGAR DIFERENTE DO VENCIMENTO DO REGISTRO DDA (BANCO). CONTINUA ASSIM MESMO? ***" ,"AVISO")
			_lContinua := .F.
		EndIf
	EndIf*/ //Alex Borges - 26/08/15 - CHAMADO 327323
	
	//Alex Borges - 26/08/15 - CHAMADO 327323 
	// Dia 31/08/2015 - A Kelly Solicitou para retirar a validação de vencimento.
	/*If PBV->PBV_VENCTO <> SE2->E2_VENCREA
		MSGSTOP("VENCIMENTO DO TÍTULO NO CONTAS A PAGAR DIFERENTE DO VENCIMENTO DO REGISTRO DDA (BANCO)","INFORMAÇÃO")
		_lContinua := .F.
	EndIf*/
	
	//Alex Borges - 26/08/15 - CHAMADO 327323
	// As mesmas validação do código de barra do programa CRWFIN03.PRW
	If (Len(ALLTRIM(PBV->PBV_CODBAR)) <> 48) 
		If Len(ALLTRIM(PBV->PBV_CODBAR)) = 44 
			_nvalor := VAL(SUBSTR(PBV->PBV_CODBAR,10,10))*0.01                     
		ElseIf LEN(ALLTRIM(PBV->PBV_CODBAR)) = 47 
			_nvalor := VAL(SUBSTR(PBV->PBV_CODBAR,38,10))*0.01
		EndIf
		
		// VALIDACAO DO CODIGO de BARRAS
		If Len(ALLTRIM(PBV->PBV_CODBAR)) < 44
			MSGSTOP("CODIGO DE BARRAS INCORRETO, ESTÁ COM MENOS DE 44 DIGITOS, VERIFIQUE A LEITURA","INFORMAÇÃO")
			_lContinua := .F.		
		//Inclusão de tratativa para acrescimo e decrescimo, a partir do saldo e não a partir do valor principal (titulos parcialmente baixados).
		ElseIf LEN(ALLTRIM(PBV->PBV_CODBAR)) = 44 .AND. SE2->(E2_SALDO+E2_ACRESC-E2_DECRESC)<>_nvalor
			MSGSTOP("VALOR DO CODIGO DE BARRAS DIVERGE DO VALOR DO TITULO","INFORMAÇÃO") 
			_lContinua := .F.		
		ElseIf LEN(ALLTRIM(PBV->PBV_CODBAR)) > 44 .AND. LEN(ALLTRIM(PBV->PBV_CODBAR)) < 47
			MSGSTOP("CODIGO DE BARRAS INCORRETO, NÃO FORAM DIGITADOS OS 47 DIGITOS NECESSÁRIOS, DIGITE CORRETAMENTE","INFORMAÇÃO")
			_lContinua := .F.
		ElseIf _nvalor>0 .and. SE2->(E2_SALDO+E2_ACRESC-E2_DECRESC)<>_nvalor
			MSGSTOP("VALOR DO CODIGO DE BARRAS DIVERGE DO VALOR DO TITULO","INFORMAÇÃO") 
			_lContinua := .F.
		EndIf
	
	Else
		_nvalor := VAL(SUBSTR(PBV->PBV_CODBAR,5,7)+SUBSTR(PBV->PBV_CODBAR,13,4))*0.01  
		If SE2->(E2_SALDO+E2_ACRESC-E2_DECRESC)<>_nvalor   
			MSGSTOP("VALOR DO CODIGO DE BARRAS DIVERGE DO VALOR DO TITULO","INFORMAÇÃO") 
			_lContinua := .F.
		EndIf
	EndIf

	
	If _lContinua
	
		_cCodBar := PBV->PBV_CODBAR
		If MsgYesNo("Confirma a conciliação desse registro?" ,"AVISO")
			
			dbSelectArea("SE2")
			If SE2->(RecLock("SE2",.F.))
	
				SE2->E2_CODBAR := _cCodBar
				SE2->E2_CRWBARR:= _cCodBar
				SE2->(Msunlock())
				M->E2_CODBAR   := _cCodBar
				M->E2_CRWBARR  := _cCodBar
				M->E2_HIST     := IIF(Empty(M->E2_HIST),".",alltrim(M->E2_HIST)) // Alex Borges 15/04/2014 - Chamado 294490
				IF Empty(M->E2_A_TPIMP) 
					If POSICIONE("SA2",1,XFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA,"A2_EST") <> 'EX'
						M->E2_A_TPIMP  := "O" // Alex Borges 15/04/2014 - Chamado 294490
					EndIF	
		        EndIF
				dbSelectArea("PBV")
				PBV->(RecLock("PBV",.F.))
				PBV->PBV_CONCIL := "S"
				PBV->PBV_DTCONC := ddatabase
				PBV->PBV_HRCONC := Time()
				PBV->PBV_USCONC := Alltrim(cUserName)
				PBV->PBV_FILCON := SM0->M0_CODFIL
				PBV->PBV_DDASE2 := SE2->E2_FILIAL + "|" + SE2->E2_PREFIXO + "|" + SE2->E2_NUM + "|" + SE2->E2_PARCELA + "|" + SE2->E2_TIPO + "|" + SE2->E2_FORNECE + "|" + SE2->E2_LOJA
				PBV->PBV_RECSE2 := SE2->(Recno())
				PBV->(Msunlock())
			
				//Grava Log
				U_Fin25Log("4")
			
				//Mensagem
				Aviso( "Sucesso","Registro conciliado com sucesso !", {"Ok"} )
			
				//Fecha a Tela
				oDlg:End()
		
			Else
				Aviso( "Em Uso","Falha na gravação do código de barras no título do contas a pagar. Tente novamente mais tarde !", {"Ok"} )
			EndIf    
		
		EndIf
	
	EndIf
	
Else
	Aviso( "Não Encontrado","Registro não localizado. Favor verificar !", {"Ok"} )
EndIf

RestArea(_aAreaPBV)
RestArea(_aAreaAtu)

Return