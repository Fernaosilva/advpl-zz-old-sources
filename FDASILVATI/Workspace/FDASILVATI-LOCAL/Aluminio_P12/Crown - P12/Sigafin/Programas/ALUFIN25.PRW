#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "Protheus.ch"
#include "Font.ch"
#include "Ap5Mail.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIN25 ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 17/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Manutencao/Concialiacao DDA							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio       						          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro					         	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe (MRC)  ³04/10/11³ MELHORIA NO PROJETO DDA:                     ³±±  
±±³               ³        ³ Nova legenda (PRETA) para registros que nao  ³±±
±±³               ³        ³ sao refentes a entrada de titulos            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe (MRC)  ³23/01/12³ CHAMADO 236179: Substitui o campo E2_VALOR   ³±±
±±³               ³        ³ pelo campo E2_SALDO					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³29/01/16³ CHAMADO 303631 PROJETO A002/14 - UCP CADASTRO³±±
±±³               ³        ³ Ajuste em inner join para A2_FILIAL		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIN25()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Vari veis Locais  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nSavInd := IndexOrd()
Local nSavRec := Recno()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Vari veis Privadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oDlg      := Nil
Private oLbx      := Nil
Private lChk      := .F.
Private cCadastro := "Conciliação DDA"
Private _aVetor   := {}
Private aRotina   := { { "Pesquisar"  ,"AxPesqui"		, 0 , 1 , ,.F. }	,;
					   { "Visualizar" ,"AxVisual"		, 0 , 2 }       	,;
					   { "Conciliar"  ,"U_Fin25Run()"	, 0 , 6 }			,;
					   { "Alterar" 	  ,"U_Fin25Alt()"	, 0 , 6 }			,;
					   { "Cancelar"	  ,"U_Fin25Can()"	, 0 , 6 }			,;
					   { "Excluir"    ,"U_Fin25Exc()"   , 0 , 5 }			,;
					   { "Legenda"	  ,"U_Fin25Leg()"	, 0 , 6 , ,.F. } }
					   
//Felipe - 04/10/11 - MELHORIA NO PROJWTO DDA: 
//                    Nova legenda (PRETA) para registros que nao sao refentes a entrada de titulos 
Private _aCores   := { {" PBV->PBV_CONCIL='S' ", "BR_VERMELHO"},;
	                   {" PBV->PBV_CONCIL='N' ", "BR_VERDE"},;
	                   {" PBV->PBV_CONCIL='X' ", "BR_PRETO"}}

dbSelectArea("PBV")
dbSetOrder(1)
dbGoTop()
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endere‡a a Fun‡„o de BROWSE			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6,1,22,75,"PBV",,,,,2,_aCores)

dbSelectArea("PBV")
dbSetOrder(nSavInd)
dbGoTo(nSavRec)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin25Run ³ Autor ³ Felipe Geraldo        ³ Data ³ 21.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada da Rotina de conciliacao dos titulos				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Fin25Run()

Local _cMensagem := "Aguarde, buscando titulos contas a pagar..."

Processa({|| Fin25Con() }, _cMensagem )

If Select("SE2TMP") > 0
	SE2TMP->(dbCloseArea())
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin25Con ³ Autor ³ Felipe Geraldo        ³ Data ³ 21.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de conciliacao dos titulos						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Fin25Con()

Local _nValMin := GetNewPar("CE_DDAVLMN",0.05)
Local _nValMax := GetNewPar("CE_DDAVLMX",0.10)
Local _nQtdReg := 0
Local _cQuery  := ""
Local _cTitulo := "Conciliação DDA - Contas a Pagar"
Local _cValMin := Alltrim(Str( PBV->PBV_VALOR - (PBV->PBV_VALOR * _nValMin) ))
Local _cValMax := Alltrim(Str( PBV->PBV_VALOR + _nValMax ))
Local _cVar    := Nil
Local _lMark   := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
_aVetor := {}

If PBV->( EOF()) .or. xFilial("PBV") # PBV->PBV_FILIAL
	Help(" ",1,"ARQVAZIO")
	Return
EndIf

If PBV->PBV_CONCIL <> "N"
	Aviso("Atenção !","Registro já conciliado ou inválido. Favor posicionar o cursor em um registro não conciliado (Legenda Verde) !",{"Ok"})
	Return
EndIf

If Select("SE2TMP") > 0
	SE2TMP->(dbCloseArea())
EndIf
_cQuery := " SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_VALOR, E2_VENCREA, E2_FORNECE, E2_LOJA, E2_NOMFOR, E2_SALDO, SE2.R_E_C_N_O_ REC, A2_CGC "
_cQuery += " FROM " + RetSqlName("SE2") + " SE2 "
_cQuery += " INNER JOIN " + RetSqlName("SA2") + " SA2 "

//Felipe - 29/01/16 - CHAMADO 303631 - Ajuste em inner join SA2 unificado
//_cQuery += " ON E2_FILIAL = A2_FILIAL AND "
_cQuery += " ON E2_FORNECE = A2_COD AND "

_cQuery += " E2_LOJA = A2_LOJA "
_cQuery += " WHERE E2_FILIAL = '" + xFilial("SE2") + "' AND "
_cQuery += " E2_CODBAR = ' ' AND "
_cQuery += " E2_SALDO > 0 AND "
//Felipe - 23/01/12 - Substitui o campo E2_VALOR pelo campo E2_SALDO
//_cQuery += " E2_VALOR BETWEEN " + _cValMin + " AND " + _cValMax + " AND "
_cQuery += " E2_SALDO BETWEEN " + _cValMin + " AND " + _cValMax + " AND "
_cQuery += " A2_FILIAL = '" + xFilial("SA2") + "' AND "
If Len(Alltrim(PBV->PBV_CNPJ)) = 14
	_cQuery += " SUBSTR(TRIM(A2_CGC),1,8) = '" + Substr(Alltrim(PBV->PBV_CNPJ),1,8) + "' AND "
Else
	_cQuery += " SUBSTR(TRIM(A2_CGC),1,11) = '" + Substr(Alltrim(PBV->PBV_CNPJ),1,11) + "' AND "
EndIf
_cQuery += " SE2.D_E_L_E_T_ = ' ' AND "
_cQuery += " SA2.D_E_L_E_T_ = ' ' "
_cQuery += " ORDER BY E2_NUM,E2_PREFIXO "
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUFIN25.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"SE2TMP",.T.,.T.)

dbSelectArea("SE2TMP")
SE2TMP->(dbGoTop())
dbEval( {|| _nQtdReg++ }) 
SE2TMP->(dbGoTop())
ProcRegua(_nQtdReg)
While SE2TMP->(!Eof())
	IncProc("Aguarde, Verificando Contas a Pagar...")
//	Felipe - 23/01/12 - Substitui o campo E2_VALOR pelo campo E2_SALDO
//	aAdd( _aVetor, { _lMark, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_VALOR, E2_VENCREA, E2_FORNECE, E2_LOJA, E2_NOMFOR, REC , A2_CGC})
	aAdd( _aVetor, { _lMark, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_SALDO, E2_VENCREA, E2_FORNECE, E2_LOJA, E2_NOMFOR, REC , A2_CGC})
	SE2TMP->(dbSkip())
End

If Len( _aVetor ) == 0
   Aviso( _cTitulo, "Não foram encontrados títulos para conciliação do CNPJ " + PBV->PBV_CNPJ + ". Favor verificar !", {"Ok"} )
   Return
Endif

DEFINE MSDIALOG oDlg TITLE _cTitulo FROM 0,0 TO 240,500 PIXEL
@ 10,10 LISTBOX oLbx VAR _cVar FIELDS HEADER ;
   " ", "Prefixo", "Numero", "Parcela", "Saldo", "Venc Real", "Fornecedor", "Loja" , "Nome", "Nº Registro" , "Cnpj/Cpf";
   SIZE 230,095 OF oDlg PIXEL ON dblClick(_aVetor[oLbx:nAt,1] := !_aVetor[oLbx:nAt,1],oLbx:Refresh(),Fin25Des(@_lMark,@_aVetor,@oLbx,_aVetor[oLbx:nAt,10]) )

oLbx:SetArray( _aVetor )
oLbx:bLine := {|| {Iif(_aVetor[oLbx:nAt,1],oOk,oNo),;
                       _aVetor[oLbx:nAt,2],;
                       _aVetor[oLbx:nAt,3],;
                       _aVetor[oLbx:nAt,4],;
                       _aVetor[oLbx:nAt,5],;
                 STOD(_aVetor[oLbx:nAt,6]),;
                       _aVetor[oLbx:nAt,7],;
                       _aVetor[oLbx:nAt,8],;
                       _aVetor[oLbx:nAt,9],;
                       _aVetor[oLbx:nAt,10],;
                       _aVetor[oLbx:nAt,11]}}                       
                       	 
DEFINE SBUTTON FROM 107,147 TYPE 15 ACTION Fin25Vis(_aVetor[oLbx:nAt,10]) ENABLE OF oDlg
DEFINE SBUTTON FROM 107,180 TYPE 2  ACTION oDlg:End() ENABLE OF oDlg
DEFINE SBUTTON FROM 107,213 TYPE 1  ACTION Fin25Grv(PBV->PBV_CODBAR) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTER

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin25Des ³ Autor ³ Felipe Geraldo        ³ Data ³ 21.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Desmarca as outras linhas apos a marcacao de uma			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Fin25Des(_lChkTudo,_aAlias,_oLbx,_nMark)

Local _nI               
Local _nCount := 0   
Local _nSize  := Len(_aAlias)

For _nI := 1 to _nSize
	If !_aAlias[_nI,1] 
		_nCount++
	EndIf
	If _aAlias[_nI,10] <> _nMark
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
±±³Fun‡„o	 ³ Fin25Vis ³ Autor ³ Felipe Geraldo        ³ Data ³ 22.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualiza o registro completo do SE2						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static FunctIon Fin25Vis(_nRegistro)

Local _aAreaAtu := GetArea()
Local _aAreaSE2 := SE2->(GetArea())

dbSelectArea("SE2")
SE2->(dbGoTo(_nRegistro))
AxVisual("SE2",_nRegistro,2)

RestArea(_aAreaSE2)
RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin25Grv ³ Autor ³ Felipe Geraldo        ³ Data ³ 22.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o codigo de barras da PBV no titulo SE2			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static FunctIon Fin25Grv(_cCodBar)

Local _aAreaAtu  := GetArea()
Local _aAreaSE2  := SE2->(GetArea())
Local _nRegistro := 0
Local _lContinua := .T.

For _Ix:=1 To Len(_aVetor)
	If _aVetor[_Ix,1]
		_nRegistro := _aVetor[_Ix,10]
		Exit
	EndIf
Next

If _nRegistro = 0
	Aviso( "Não Marcado","Marque um registro da janela antes de confirmar !", {"Ok"} )
	RestArea(_aAreaAtu)
	Return
EndIf

dbSelectArea("SE2")
SE2->(dbGoTo(_nRegistro))
If SE2->(Recno()) = _nRegistro

	If PBV->PBV_VENCTO <> SE2->E2_VENCREA
		If !MsgYesNo("*** VENCIMENTO DO TÍTULO NO CONTAS A PAGAR DIFERENTE DO VENCIMENTO DO REGISTRO DDA (BANCO). CONTINUA ASSIM MESMO? ***" ,"AVISO")
			_lContinua := .F.
		EndIf
	EndIf
	
	If _lContinua
	
		If MsgYesNo("Confirma a conciliação desse registro?" ,"AVISO") 
	
			If SE2->(RecLock("SE2",.F.))
		
				SE2->E2_CODBAR := _cCodBar
				SE2->E2_CRWBARR:= _cCodBar
				SE2->(Msunlock())
		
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
				U_Fin25Log("2")
		
				//Mensagem
				Aviso( "Sucesso","Registro conciliado com sucesso !", {"Ok"} )
		
				//Fecha a Tela
				oDlg:End()
		
			Else
		
				Aviso( "Em Uso","Falha na gravação do código de barras no contas a pagar. Tente novamente mais tarde !", {"Ok"} )
		
			EndIf
	
		EndIf
		
	EndIf
	
Else
	Aviso( "Não Encontrado","Registro não localizado no contas a pagar. Favor verificar !", {"Ok"} )
EndIf

RestArea(_aAreaSE2)
RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin25Alt ³ Autor ³ Felipe Geraldo        ³ Data ³ 22.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera o registro posicionado da PBV						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User FunctIon Fin25Alt()

Local _aAreaAnt := GetArea()

AxAltera("PBV",PBV->(Recno()),4,,,,,"U_Fin25Vld()",,,,,,,.T.,,,,,)

RestArea(_aAreaAnt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin25Vld ³ Autor ³ Felipe Geraldo        ³ Data ³ 22.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a alteracao do registro posicionado da PBV		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User FunctIon Fin25Vld()

Local _lRet := .T.

If PBV->PBV_CONCIL <> "N"
	Aviso("Atenção !","Esse registro já foi conciliado e não pode ser alterado !",{"Ok"})
	_lRet := .F.
EndIf

If _lRet
	U_Fin25Log("5")
EndIf

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin25Can ³ Autor ³ Felipe Geraldo        ³ Data ³ 22.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cancela a conciliacao da PBV no titulo SE2			  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Fin25Can()

Local _aAreaAtu  := GetArea()
Local _aAreaSE2  := SE2->(GetArea())
Local _nRegistro := PBV->PBV_RECSE2

If PBV->PBV_CONCIL <> "S"
	Aviso("Atenção !","Registro não conciliado !",{"Ok"})
	RestArea(_aAreaAtu)
	Return
EndIf

If PBV->PBV_FILCON <> SM0->M0_CODFIL
	Aviso("Atenção !","Filial de conciliação diferente da atual !",{"Ok"})
	RestArea(_aAreaAtu)
	Return
EndIf

If _nRegistro = 0 .OR. Empty(PBV->PBV_FILCON)
	Aviso( "Inconsitência","Impossível cancelar a conciliação desse registro !", {"Ok"} )
	RestArea(_aAreaAtu)
	Return
EndIf

dbSelectArea("SE2")
SE2->(dbGoTo(_nRegistro))
If SE2->(Recno()) = _nRegistro

	If Empty(SE2->E2_NUMBOR) .AND. Empty(SE2->E2_PORTADO) .AND. (SE2->E2_VALOR = SE2->E2_SALDO)
	
		If MsgYesNo("Confirma o cancelamento da conciliação desse registro?" ,"AVISO")
	
			If SE2->(RecLock("SE2",.F.))
		
				SE2->E2_CODBAR := ""
				SE2->E2_CRWBARR:= ""
				SE2->(Msunlock())
		
				dbSelectArea("PBV")
				PBV->(RecLock("PBV",.F.))
				PBV->PBV_CONCIL := "N"
				PBV->PBV_DTCONC := STOD("")
				PBV->PBV_HRCONC := ""
				PBV->PBV_USCONC := ""
				PBV->PBV_FILCON := ""
				PBV->PBV_DDASE2 := ""
				PBV->PBV_RECSE2 := 0
				PBV->(Msunlock())
		        
				U_Fin25Log("3")
		
			Else
				Aviso( "Em Uso","Falha no cancelamento da conciliação no contas a pagar. Tente novamente mais tarde !", {"Ok"} )
			EndIf
		
		EndIf
		
	Else
		Aviso( "Não Permitido","Título já possui baixa ou já está em borderô. Favor verificar !", {"Ok"} )
	EndIf
	
Else
	Aviso( "Não Encontrado","Registro de conciliação não localizado no contas a pagar. Favor verificar !", {"Ok"} )
EndIf

RestArea(_aAreaSE2)
RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin25Leg ³ Autor ³ Felipe Geraldo        ³ Data ³ 17.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela de Legenda - Browse   								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Fin25Leg()

Local _aLegenda := {}                                              

//Felipe - 04/10/11 - MELHORIA NO PROJWTO DDA: 
//                    Nova legenda (PRETA) para registros que nao sao refentes a entrada de titulos 

Aadd(_aLegenda, {"BR_VERMELHO" , "Registro Conciliado"})
Aadd(_aLegenda, {"BR_VERDE"    , "Registro Não Conciliado"})
Aadd(_aLegenda, {"BR_PRETO"    , "Registro Inválido"})

BrwLegenda(cCadastro, "Legenda", _aLegenda)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin25Exc ³ Autor ³ Felipe Geraldo        ³ Data ³ 24.08.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclui o registro da PBV									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Fin25Exc()

Local _lExclui := .T.

If !MsgYesNo("*** CONFIRMA A EXCLUSÃO DO REGISTRO POSICIONADO? ***" ,"AVISO")
	_lExclui := .F.
EndIf

If _lExclui .AND. PBV->PBV_CONCIL == "S"
	Aviso("Atenção !","Esse registro já foi conciliado e não pode ser excluído !",{"Ok"})
	_lExclui := .F.
EndIf

If _lExclui
	If PBV->(Reclock("PBV",.F.))
		PBV->(dbDelete())
		PBV->(msUnlock())
	Else
		Aviso( "Em Uso","Falha na exclusão do registro. Tente novamente mais tarde !", {"Ok"} )
	EndIf 
EndIf


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fin25Log ³ Autor ³ Felipe Geraldo        ³ Data ³ 22.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Log das movimentacoes DDA							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Fin25Log(_cOper)

Local _aAreaAtu := GetArea()

If _cOper <> "5" .OR. ( _cOper == "5" .AND. PBV->PBV_CODBAR <> M->PBV_CODBAR )

	dbSelectArea("PC0")
	If PC0->(RecLock("PC0",.T.))
		PC0->PC0_FILIAL := xFilial("PC0")
		PC0->PC0_RECPBV := PBV->(Recno())
		PC0->PC0_DATA   := ddatabase
		PC0->PC0_HORA   := Time()
		PC0->PC0_OPERAC := _cOper
		PC0->PC0_USUARI := Alltrim(cUserName)
		If _cOper $ "2/4"
			PC0->PC0_RECSE2 := SE2->(Recno())
		ElseIf _cOper ==	"3"
			PC0->PC0_RECSE2 := SE2->(Recno())
			PC0->PC0_BAROLD := "FILIAL QUE ESTAVA CONCILIADO: " + SM0->M0_CODFIL
		ElseIf _cOper == "5"
			PC0->PC0_BAROLD := PBV->PBV_CODBAR
			PC0->PC0_BARNEW := M->PBV_CODBAR
		EndIf	
		PC0->(Msunlock())
	EndIf

EndIf

RestArea(_aAreaAtu)

Return