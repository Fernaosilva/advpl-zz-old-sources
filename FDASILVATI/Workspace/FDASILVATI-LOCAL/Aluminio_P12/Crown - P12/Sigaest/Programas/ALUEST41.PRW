#include "Protheus.ch" 
#include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ALUEST41 ³ Autor ³ Alex Borges           ³ Data ³ 20/08/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de equalização de CB0 X SBF. Chamado 327651.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Utilizado pela Expedição             					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³29/09/15³Chamado 331627. Gravar o CB0_NUMSEQ.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³11/04/16³Chamado 344205. Mostrar descricao prod. no Excel ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³28/06/16³Chamado 342291. Mostrar descricao prod. no Excel ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUEST41()

Private oDlg     := Nil
Private cTitulo  := "Ajuste/Baixa Etiquetas"
Private oOk      := LoadBitmap( GetResources(), "BR_VERDE" )
Private oNo      := LoadBitmap( GetResources(), "BR_VERMELHO" )
Private i        := 0
Private cLine    := ""
Private nOpc     := 0
Private _aCombo	 := {"Todos","Somente com diferença"}
Private oLbx   := Nil
Private aVetor := {}
Private oTimer := Nil   
Private cProduto := Space(TamSX3("B1_COD")[1])
Private cLocal   := "01"
Private cLocaliz := Space(TamSX3("BF_LOCALIZ")[1])
Private CDescProd := ""
Private aVetor  := {}
Private _cCombo

cLine := "{IIf(aVetor[oLbx:nAt,1],oOk,oNo)"
For i:=2 To 8
   cLine += ",aVetor[oLbx:nAt]["+AllTrim(Str(i))+"]"
Next
cLine += "}"
bLine := &("{|| "+cLine+"}")

If Len(aVetor) =0
	aAdd(aVetor,{.F.,Space(TamSX3("B1_COD")[1]),Space(TamSX3("B1_LOCPAD")[1]),Space(TamSX3("BF_LOCALIZ")[1]), Transform(0, X3Picture("BF_QUANT")),Transform(0, X3Picture("BF_QUANT")) ,Transform(0, X3Picture("BF_QUANT")),Transform(0, X3Picture("BF_QUANT"))})  
End IF 	
//+-----------------------------------------------+
//| Monta a tela para usuario visualizar consulta |
//+-----------------------------------------------+
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 500,900 PIXEL
	@ 010,30 SAY "Produto"	SIZE 50,009 OF oDlg PIXEL
	@ 010,070 MSGET cProduto F3 "SB1" Size 50,009 OF oDlg PIXEL 
	@ 010,120 MSGET CDescProd  Size 200,009 OF oDlg PIXEL When .F.

	@ 025,30 SAY "Local"	SIZE 50,009 OF oDlg PIXEL
	@ 025,070 MSGET cLocal When .F. Size 15,009 OF oDlg PIXEL //A pedido do Ricardo Mazeto não permitir o usuário alterar o armazem.
    
   	@ 025,100 SAY "Endereço:"	SIZE 50,009 OF oDlg PIXEL
	@ 025,130 MSGET cLocaliz F3 "SBE" Size 30,009 OF oDlg PIXEL 
	
	@ 025,165 Say "Filtrar?" Size 049,010 PIXEL OF oDlg
	@ 025,185 ComboBox _cCombo Items _aCombo Size 080,010 PIXEL OF oDlg 
	
   	@ 025,275 BUTTON  "&Filtrar" SIZE 44, 11 ACTION MsAguarde({|| LoadEtq() },"Aguarde","Selecionando registros...") Of oDlg PIXEL 
   	
   	@ 40,10 LISTBOX oLbx FIELDS HEADER " ","Produto","Pallet", "Local","Endereco", "Etiqueta","Kardex","Diferenca" SIZE 430,180 OF oDlg PIXEL ON DBLCLICK( AjusRua(oLbx:nAt))
   	If 	Len(aVetor) = 0
   		aAdd(aVetor,{.F.,"","","","","" ,""})
   	EndIf
   	oLbx:SetArray(aVetor)
	oLbx:bLine := bLine 
	oLbx:Refresh()
  
@ 230,250 BUTTON  "&"+"Fechar" SIZE 44, 11 ACTION oDlg:End() Of oDlg PIXEL 

@ 230,200 BUTTON  "&"+"Exp. Excel" SIZE 44, 11 ACTION ExpExcel() Of oDlg PIXEL 


ACTIVATE MSDIALOG oDlg CENTER

Return

Static Function LoadEtq()

aVetor := {}  

CDescProd := GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+cProduto,1,"")

If SELECT("TMP1") > 0
   DBSELECTAREA("TMP1")
   DBCLOSEAREA("TMP1")
Endif 
    _cQuery := "SELECT CB0_FILIAL FILIAL, "
_cQuery += "       CB0_CODPRO PRODUTO, 
_cQuery += "       (SELECT B5_QPA FROM " + RetSqlName("SB5") +" WHERE B5_FILIAL = '"+xFilial("SB1")+"' AND B5_COD = B0.CB0_CODPRO AND D_E_L_E_T_ <> '*') PALLET, "
_cQuery += "       (SELECT B1_LOCALIZ FROM " + RetSqlName("SB1") +" WHERE B1_FILIAL = '"+xFilial("SB1")+"' AND B1_COD = B0.CB0_CODPRO AND D_E_L_E_T_ <> '*') B1_LOCALIZ, "
_cQuery += "       CB0_LOCAL LOCAL, "
_cQuery += "       CB0_LOCALI ENDERECO, "
_cQuery += "       Sum(CB0_QTDE) ETIQUETAS, "
_cQuery += "       BF_QUANT RUA "
_cQuery += "  FROM " + RetSqlName("CB0") +" B0 LEFT OUTER JOIN " + RetSqlName("SBF") +" BF  ON "
_cQuery += "  CB0_FILIAL = BF_FILIAL "
_cQuery += "  AND CB0_CODPRO = BF_PRODUTO "
_cQuery += "  AND CB0_LOCAL  = BF_LOCAL "
_cQuery += "  AND CB0_LOCALI = BF_LOCALIZ "
_cQuery += "  AND BF_LOCALIZ  NOT IN ('HFI','RETR','RETRABALHO','SSSS') "
_cQuery += "  AND BF.D_E_L_E_T_ <> '*' "
_cQuery += "WHERE CB0_FILIAL  = '"+xFilial("CB0")+"' "
If !Empty(cProduto )
	_cQuery += "  AND CB0_CODPRO  LIKE '%"+Alltrim(cProduto)+"%' "
Else
	_cQuery += "  AND CB0_CODPRO  LIKE '4%' "
EndIf
If !Empty(cLocal)
	_cQuery += "  AND CB0_LOCAL   = '"+Alltrim(cLocal)+"' "
Endif
If !Empty(cLocaliz)
	_cQuery += "  AND CB0_LOCALI   = '"+Alltrim(cLocaliz)+"' "
Endif
_cQuery += "  AND CB0_NFSAI   = ' ' "
_cQuery += "  AND CB0_LOCALI  NOT IN ('HFI','RETR','RETRABALHO','SSSS') "
_cQuery += "  AND B0.D_E_L_E_T_ <> '*' "
_cQuery += "GROUP BY CB0_FILIAL,CB0_CODPRO, " 
_cQuery += "CB0_LOCAL,CB0_LOCALI,BF_QUANT "
_cQuery += " UNION "
_cQuery += "SELECT BF_FILIAL FILIAL ,BF_PRODUTO PRODUTO , "
_cQuery += "      (SELECT B5_QPA FROM " + RetSqlName("SB5") +" WHERE B5_FILIAL = '"+xFilial("SB5")+"' AND B5_COD = BF.BF_PRODUTO AND D_E_L_E_T_ <> '*') PALLET,"
_cQuery += "      (SELECT B1_LOCALIZ FROM " + RetSqlName("SB1") +" WHERE B1_FILIAL = '"+xFilial("SB1")+"' AND B1_COD = BF.BF_PRODUTO AND D_E_L_E_T_ <> '*') B1_LOCALIZ, "
_cQuery += "      BF_LOCAL LOCAL,BF_LOCALIZ ENDERECO,Sum(CB0_QTDE) ETIQUETAS,BF_QUANT RUAS "
_cQuery += "  FROM " + RetSqlName("CB0") +" B0 RIGHT OUTER JOIN " + RetSqlName("SBF") +" BF  ON "
_cQuery += "  CB0_FILIAL = BF_FILIAL  "
_cQuery += "  AND CB0_CODPRO = BF_PRODUTO "
_cQuery += "  AND CB0_LOCAL  = BF_LOCAL "
_cQuery += "  AND CB0_LOCALI = BF_LOCALIZ "
_cQuery += "  AND CB0_NFSAI = ' ' " 
_cQuery += "  AND CB0_LOCALI  NOT IN ('HFI','RETR','RETRABALHO','SSSS') "
_cQuery += "  AND B0.D_E_L_E_T_ <> '*' "
_cQuery += "WHERE BF_FILIAL = '"+xFilial("CB0")+"' "
If !Empty(cProduto )
	_cQuery += "  AND BF_PRODUTO  LIKE '%"+Alltrim(cProduto)+"%' "
Else
	_cQuery += "  AND BF_PRODUTO  LIKE '4%' "
EndIf
If !Empty(cLocal)
	_cQuery += "  AND BF_LOCAL   = '"+Alltrim(cLocal)+"' "
Endif
If !Empty(cLocaliz)
	_cQuery += "  AND BF_LOCALIZ   = '"+Alltrim(cLocaliz)+"' "
Endif
_cQuery += "  AND BF_QUANT   <> 0 "  
_cQuery += "  AND BF_LOCALIZ  NOT IN ('HFI','RETR','RETRABALHO','SSSS') "
_cQuery += "  AND BF.D_E_L_E_T_ <> '*' "
_cQuery += "GROUP BY BF_FILIAL,BF_PRODUTO, "
_cQuery += "      BF_LOCAL,BF_LOCALIZ,BF_QUANT "
_cQuery += "ORDER BY 1,2,4,5 "

TCQUERY _cQuery new alias "TMP1"
TMP1->(dbgotop())
While TMP1->(!EOF())
	If TMP1->B1_LOCALIZ = 'S'
		If _cCombo = "Todos"
			aAdd(aVetor,{TMP1->ETIQUETAS = TMP1->RUA,TMP1->PRODUTO,Transform(TMP1->PALLET, X3Picture("BF_QUANT")),TMP1->LOCAL ,TMP1->ENDERECO ,Transform(TMP1->ETIQUETAS, X3Picture("BF_QUANT")),Transform(TMP1->RUA, X3Picture("BF_QUANT")),Transform(TMP1->ETIQUETAS-TMP1->RUA, X3Picture("BF_QUANT"))}) 
		Else
			If TMP1->ETIQUETAS <> TMP1->RUA
				aAdd(aVetor,{TMP1->ETIQUETAS = TMP1->RUA,TMP1->PRODUTO,Transform(TMP1->PALLET, X3Picture("BF_QUANT")),TMP1->LOCAL ,TMP1->ENDERECO ,Transform(TMP1->ETIQUETAS, X3Picture("BF_QUANT")),Transform(TMP1->RUA, X3Picture("BF_QUANT")),Transform(TMP1->ETIQUETAS-TMP1->RUA, X3Picture("BF_QUANT"))}) 
			EndIf
		EndIf
	EndIf
	TMP1->(DbSkip())
End

If Len(aVetor) = 0
	aAdd(aVetor,{.F.,Space(TamSX3("B1_COD")[1]),Space(TamSX3("B1_LOCPAD")[1]),Space(TamSX3("BF_LOCALIZ")[1]), Transform(0, X3Picture("BF_QUANT")),Transform(0, X3Picture("BF_QUANT")) ,Transform(0, X3Picture("BF_QUANT")),Transform(0, X3Picture("BF_QUANT"))})  
EndIf

oLbx:SetArray(aVetor)
oLbx:bLine := bLine  
oLbx:Refresh()

Return 


Static function AjusRua(_nPOS)


Local cTitulo  := "Etiquetas"
Local i        := 0
Local cLine    := ""
Local nOpc     := 0  

Private oDlg1      := Nil
Private _cProd     := aVetor[_nPos][2]  
Private _cLocal    := aVetor[_nPos][4]  
Private _cLocaliz  := aVetor[_nPos][5]  
Private _nCB0      := VAL(STRTRAN(STRTRAN(aVetor[_nPos][6],".",""),",","."))
Private _nSBF      := VAL(STRTRAN(STRTRAN(aVetor[_nPos][7],".",""),",","."))
Private _nSaldo    := _nCB0 - _nSBF
Private _nQtdSel   := 0
Private _NQtdSelPal:= 0
Private _cRua      := Space(TamSX3("BF_LOCALIZ")[1])

If Empty(_cProd)
	Return
EndIf

If _nSaldo >= 0  // Se for maior que zero mostra as etiquetas
    
	If _nSBF < 0
		MsgInfo("Esta rua esta com saldo negativo, favor entrar em contato com a Controladoria!")
		Return
	EndIf
	
	If SELECT("TMPCB0") > 0
	   DBSELECTAREA("TMPCB0")
	   DBCLOSEAREA("TMPCB0")
	Endif 
	    
	_aTmp       := {}
	_lOk        := .T.
	AAdd ( _aTmp, {'B0_OK'        , 'C', 02, 00} ) // Flag marcacao browse
	AAdd ( _aTmp, {'B0_ETIQ'      , 'C', 10, 00} ) // Etiqueta
	AAdd ( _aTmp, {'B0_QTDE'      , 'N', 14, 03} ) // Quantidade
	AAdd ( _aTmp, {'B0_LOCALI'    , 'C', 04, 00} ) // Localizacao
	AAdd ( _aTmp, {'B0_DTNASC'    , 'D', 08, 00} ) // Data Nascimento
	AAdd ( _aTmp, {'B0_RECNO'     , 'N', 20, 00} ) // Recno do CB0
	  
	cArqTrb  := CriaTrab(NIL,.F.)
	_cChave  := "B0_ETIQ"
	dbcreate(cArqTrb,_aTmp)
	dbUseArea(.T.,,cArqTrb,"TMPCB0",.F.,.F.)
	IndRegua("TMPCB0",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")
	   
	If SELECT("TMP2") > 0
	   DBSELECTAREA("TMP2")
	   DBCLOSEAREA("TMP2")
	Endif 
		
	_cQuery := "SELECT CB0_CODETI,CB0_QTDE,CB0_LOCALI,CB0_DTNASC,R_E_C_N_O_ "
	_cQuery += "  FROM " + RetSqlName("CB0")
	_cQuery += " WHERE CB0_FILIAL = '"+xFilial("CB0")+"' "
	_cQuery += "   AND CB0_CODPRO = '"+_cProd+"' "        
	_cQuery += "   AND CB0_LOCAL = '"+_cLocal+" ' "
	_cQuery += "   AND CB0_LOCALI = '"+_cLocaliz+"' "
	_cQuery += "   AND CB0_NFSAI = ' ' "
	_cQuery += "   AND CB0_LOCALI  NOT IN ('HFI','RETR','RETRABALHO','SSSS') "
	_cQuery += "   AND D_E_L_E_T_ <> '*' "
	   	
	TCQUERY _cQuery new alias "TMP2"
	TMP2->(dbgotop())
	While TMP2->(!EOF())
		If TMPCB0->(RecLock("TMPCB0",.T.))
			TMPCB0->B0_ETIQ   := TMP2->CB0_CODETI
			TMPCB0->B0_QTDE   := TMP2->CB0_QTDE
			TMPCB0->B0_LOCALI := TMP2->CB0_LOCALI
			TMPCB0->B0_DTNASC := sToD(TMP2->CB0_DTNASC)
			TMPCB0->B0_RECNO  := TMP2->R_E_C_N_O_
			TMPCB0->(MsUnLock())	
			TMP2->(DbSkip())
		EndIf
	End
	    
	DbSelectArea("TMPCB0")
	DbGoto(1)
	Private _cCp_oMark:="B0_OK"
	Private _lCancela := .t. // Flag para checagem de calcelamento de digitacao 
	Private _cMarca    := Getmark()
	Private _lInverte	:= .F.
	If TMPCB0->(!Eof())
			
		aCampos1 := {}
		AADD(aCampos1,{"B0_OK"         , ,""              ,"@!","02","0"})
		AAdd(aCampos1,{"B0_ETIQ"       , ,"Etiqueta"      ,'@!',"10","0"} )
		AADD(aCampos1,{"B0_QTDE"       , ,"Quantidade"    ,X3Picture("BF_QUANT"),"14","3"})
		AADD(aCampos1,{"B0_LOCALI"     , ,"Localizacao"   ,"@!","04","0"})
		AADD(aCampos1,{"B0_DTNASC"     , ,"Data Etiqueta" ,""  ,"8","0"})
		
		DEFINE MSDIALOG oDlg1 TITLE "Selecione a Etiqueta" FROM 0,0 TO 315,800 PIXEL
		       
			@ 130,015 Say OemToAnsi("Diferenca..........:") Size 050,030 OF oDlg1   PIXEL
			@ 130,070 Say _oSaldo Var _nSaldo   Picture '@E 999,999.999' SIZE 060,07 PIXEL OF oDlg1 COLOR CLR_RED             
			@ 140,015 BUTTON "Baixar Etiquetas" SIZE 50,15 ACTION {||cVldBX(oDlg1),oDlg1:End() } OF oDlg1 PIXEL
		 	
		 	@ 128,120 Say OemToAnsi("Qtd Selecionada...:") Size 060,030 OF oDlg1   PIXEL
			@ 128,170 Say _oQtdSel Var _nQtdSel   Picture '@E 999,999.999' SIZE 060,07 PIXEL OF oDlg1 COLOR CLR_BLUE 
			@ 140,120 Say OemToAnsi("Qtd Etiqueta......:") Size 060,030 OF oDlg1   PIXEL
			@ 140,160 Say _oQtdSelP Var _nQtdSelPal   Picture '@E 999,999' SIZE 060,07 PIXEL OF oDlg1  COLOR CLR_BLUE   
		 	
		 	@ 128,210 Say OemToAnsi("Transferir para rua:") Size 050,030 OF oDlg1   PIXEL
			@ 128,280 MSGET _cRua F3 "SBE" Valid IIF(!Empty(_cRua),vldRua(),.T.) SIZE 060,07 PIXEL OF oDlg1              
			@ 140,280 BUTTON "Transferir" SIZE 50,15 ACTION TransEtq(oDlg1) OF oDlg1 PIXEL
		    
		    _oMark:=MsSelect():New("TMPCB0",_cCp_oMark,"",acampos1,@_linverte,@_cMarca,{001, 001, 125, 360},,,,,)
			_oMark:bMark:= {||RdMarkAll("UM", _oMark, _cMarca, _cCp_oMark)}
			_oMark:obrowse:bAllMark := {||RdMarkAll("ALL", _oMark, _cMarca, _cCp_oMark)}
			_oMark:obrowse:lhasMark = .T.
			_oMark:obrowse:lCanAllmark := .F.
			    
		ACTIVATE MSDIALOG oDlg1 CENTER
	Else
		MsgBox("Nao existe etiqueta","Atencao","INFO")
	Endif
Else
	
	DEFINE MSDIALOG oDlg2 TITLE "Diferenca de Saldo no Kardex" FROM 0,0 TO 115,300 PIXEL
		       
		@ 20,015 Say OemToAnsi("Diferenca..........:") Size 050,030 OF oDlg2   PIXEL
		@ 20,070 Say _oSaldo Var _nSaldo   Picture '@E 999,999.999' SIZE 060,07 PIXEL OF oDlg2
		@ 17,110 BUTTON "Baixar Saldo" SIZE 40,15 ACTION {||MsAguarde({|| BxSaldo(oDlg2) },"Aguarde","Baixando Saldo..."),oDlg2:End() } OF oDlg2 PIXEL
			    
	ACTIVATE MSDIALOG oDlg2 CENTER
	
EndIf


return

Static Function RDMarkAll( _cTipo, _oMark, _cMarca, cCp_oMark )

Local nRecno    := TMPCB0->(Recno())
If _cTipo="ALL"
	TMPCB0->(DbGoTop())
	Do While !TMPCB0->(Eof())
		TMPCB0->(RecLock("TMPCB0",.F.))
		If Empty(&cCp_oMark)
			TMPCB0->&cCp_oMark := _cMarca
			_nSaldo:=_nSaldo -TMPCB0->B0_QTDE
			_nQtdSel := _nQtdSel + TMPCB0->B0_QTDE
			_NQtdSelPal := _NQtdSelPal + 1 
	  	Else
			TMPCB0->&cCp_oMark := " "
		   	_nSaldo:=_nSaldo +TMPCB0->B0_QTDE 
		   	_nQtdSel := _nQtdSel - TMPCB0->B0_QTDE
		   	_NQtdSelPal := _NQtdSelPal - 1
	   	EndIf
	   	TMPCB0->(MsUnlock())
	   	TMPCB0->(DbSkip())
	EndDo
	TMPCB0->(DbGoTo(nRecno))
Else
	If IsMark(cCp_oMark,_cMarca,_linverte)
		_nSaldo:=_nSaldo -TMPCB0->B0_QTDE
		_nQtdSel := _nQtdSel + TMPCB0->B0_QTDE
		_NQtdSelPal := _NQtdSelPal + 1
	Else
		_nSaldo:=_nSaldo +TMPCB0->B0_QTDE
		_nQtdSel := _nQtdSel - TMPCB0->B0_QTDE
		_NQtdSelPal := _NQtdSelPal - 1
	EndIf
Endif

_oMark:obrowse:Refresh()
_oSaldo:Refresh()
_oQtdSel:Refresh()
_oQtdSelP:Refresh()
Return( .T. )
                        


Static Function cVldBX

If _nSaldo < 0
	Alert("A diferença entre o saldo das etiquetas deverá ser maior ou igual ao saldo do Kardex!")
	Return
EndIf

//Se o endereço esta em branco verifica se tem saldo a endereçar
If Empty(_cLocaliz)
	dbSelectArea("SB2")
	dbSetOrder(1)
	If dbSeek(xFilial("SB2")+_cProd+_cLocal)
		If SB2->B2_QACLASS <> 0
			MsgInfo("Não é possivel baixar a(s) etiqueta(s). Possui um saldo a endereçar de "+Alltrim(Str(SB2->B2_QACLASS))+". ")
			Return
		EndIf
	EndIf
EndIf

// Baixa as etiquetas selecionadas
If MsgYesNo("Deseja continuar?" ,"AVISO")
	MsAguarde({|| BaixaEtq() },"Aguarde","Baixado as etiquetas...") 
EndIf 


Return

      
Static Function BaixaEtq

aArea := GetArea()  

Begin Transaction 

dbSelectArea("TMPCB0")
TMPCB0->(DbGoTop())
Do While !TMPCB0->(Eof())
	If !Empty(TMPCB0->B0_OK) 
		dbSelectArea("CB0")
		DbSetOrder(1)
		DbGoTo(TMPCB0->B0_RECNO)
		//Atualiza os campos para baixar a etiqueta
		If CB0->(RecLock("CB0",.F.))
			CB0->CB0_NFSAI  = "X"+dToS(DATE()) //Alex Borges ³29/09/15³Chamado 331627
			CB0->CB0_SERIES = "BX"                                                   
			//Alex Borges - 29/09/15 - Chamado 331627
			If Empty(CB0->CB0_NUMSEQ)
				CB0->CB0_NUMSEQ := "EST41"	
			EndIf
			CB0->(MsUnLock())	
		EndIf  
	EndIf
	TMPCB0->(DbSkip())	
	
EndDo

End Transaction 

RestArea(aArea)

aVetor := {}
aAdd(aVetor,{.F.,"","","","","" ,""})
MsAguarde({|| LoadEtq() },"Aguarde","Concluído! Selecionando registros...")//Mensagem apenas para informar o usuario   
oLbx:SetArray(aVetor)
oLbx:bLine := bLine  
oLbx:Refresh()

Return 


Static Function ExpExcel()

//Variaveis locais
Local _aCabec := {}
Local _aExcel := {}

If MsgYesNo("Deseja Exportar em Excel?" ,"AVISO")

	//Valida se MSExcel esta instalado
	If !ApOleClient("MSExcel")
	   	MsgAlert("Microsoft Excel não instalado!")
		Return Nil
	EndIf
		
	//Monta o cabecalho
	_aCabec := { "","Produto","Descrição","Pallet", "Local","Endereco", "Etiqueta","Kardex","Diferenca"}
	
    // Ricardo Lima - 28/06/16
    // Luiz Cesar - 11/04/2016 - Acréscimo descricao produto - chamado 
	For I:=1 to len(aVetor)
	    CDescProd := GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1") + aVetor[I,2],1,"")
	               //             prod       ,descricao, Pallet    , Local     , Endereco   , Etiqueta ,Kardex     , Diferenca
	    aadd(_aExcel,{aVetor[I,1],aVetor[I,2],cDescProd,aVetor[I,3],aVetor[I,4],aVetor[I,5],aVetor[I,6],aVetor[I,7],aVetor[I,8]})
	
	next
	
	//Abre MSExcel com os dados
	MsAguarde({|| DlgToExcel({ { "ARRAY" , , _aCabec , _aExcel } }) },"Aguarde","Exportando em Excel...")
	 
EndIf

Return 


Static Function BxSaldo

cTMbx := GETMV("CE_TMESTOQ")
nQuant := -_nSaldo

dbSelectArea("SB1")
dbSetOrder(1)
If dbSeek(xFilial("SB1")+_cProd)
	If SB1->B1_MSBLQL = "1"
		MsgInfo("O produto "+Alltrim(_cProd)+" esta bloqueado!")
		Return .F.
	EndIf
EndIf

// Baixa o saldo que esta diferente da CB0
If MsgYesNo("Deseja baixar o saldo desta rua? Lembrando que irá movimentar kardex." ,"AVISO")
    
	Begin Transaction
	
	_aMata:=   {{"D3_TM"      ,cTMbx        ,nil},;
 				{"D3_COD"     ,_cProd       ,nil},;                    
                {"D3_QUANT"   ,nQuant       ,nil},;
                {"D3_LOCAL"   ,_cLocal 		,nil},;
                {"D3_LOCALIZ" ,_cLocaliz 	,nil},;
                {"D3_EMISSAO" ,dDataBase	,nil}}

	lMSErroAuto := .F.
    lMSHelpAuto := .T.
    MSEXECAUTO({|x|MATA240(x)},_aMata)

    If lMsErroAuto
        MostraErro()
        DisarmTransaction() 
        Return .F.
    EndIf
    
    End Transaction
    
    aVetor := {}
	aAdd(aVetor,{.F.,"","","","","" ,""})
	MsAguarde({|| LoadEtq() },"Aguarde","Concluído! Selecionando registros...")  
	oLbx:SetArray(aVetor)
	oLbx:bLine := bLine  
	oLbx:Refresh()
EndIf

Return 


Static Function vldRua

lRet := .T.

If Empty(_cRua)
	Alert("Preencha o endereço!")
	Return .F.
EndIf

dbSelectArea("SBE")
dbSetOrder(1)
If dbSeek(xFilial("SBE")+_cLocal+_cRua)
	If SBE->BE_ENDEXCL == '2' // Bloqueado para entrada
		MsgInfo("O endereco "+Alltrim(_cRua)+" esta bloqueado para entrada. Favor verificar.")
		Return .F.
	EndIf
	
	If SBE->BE_ENDEXCL <> '0'  // Exclusivo por produto
		DbSelectArea("SBF")
		DbSetOrder(1)
		If SBF->(DbSeek(xFilial("SBF")+_cLocal+_cRua))
			While SBF->(!Eof()) .AND. xFilial("SBF") == SBF->BF_FILIAL .AND. _cLocal == SBF->BF_LOCAL .AND. _cRua == SBF->BF_LOCALIZ
				If SBF->BF_QUANT > 0
					_cProdEnd := SBF->BF_PRODUTO
					If ALLTRIM(_cProdEnd) <> ALLTRIM(_cProd)					
						MsgInfo("O endereco "+AllTrim(_cRua)+" esta alocado exclusivamente para o produto "+AllTrim(_cProdEnd)+"!")
						Return .F.
					EndIf
				EndIf
				SBF->(dbSkip())
			EndDo				
		Endif
	EndIf
Else
	Alert("Endereço inválido!")
	Return .F.
EndIf

If _nCB0 = _nSBF
	MsgInfo("Não é possivel fazer transferência, pois o Saldo da Etiqueta está igual ao Saldo da Rua!")
	Return .F.
EndIf


If SELECT("TMP3") > 0
   DBSELECTAREA("TMP3")
   DBCLOSEAREA("TMP3")
Endif 
		
_cQuery := "SELECT SUM(CB0_QTDE) TOTAL "
_cQuery += "  FROM " + RetSqlName("CB0")
_cQuery += " WHERE CB0_FILIAL = '"+xFilial("CB0")+"' "
_cQuery += "   AND CB0_CODPRO = '"+_cProd+"' "        
_cQuery += "   AND CB0_LOCAL = '"+_cLocal+" ' "
_cQuery += "   AND CB0_LOCALI = '"+_cRua+"' "
_cQuery += "   AND CB0_NFSAI = ' ' "
_cQuery += "   AND CB0_LOCALI  NOT IN ('HFI','RETR','RETRABALHO','SSSS') "
_cQuery += "   AND D_E_L_E_T_ <> '*' "
	   	
TCQUERY _cQuery new alias "TMP3"
nQtdDest := 0
TMP3->(dbgotop())
While TMP3->(!EOF())
	nQtdDest := TMP3->TOTAL
	TMP3->(dbSkip())
EndDo

dbSelectArea("SBF")
dbSetOrder(1)
If dbSeek(xFilial("SBF")+_cLocal+_cRua+_cProd)
	If (nQtdDest + _nQtdSel) > SBF->BF_QUANT
		MsgInfo("Não é possivel transferir estas etiquetas, pois excede o saldo da Rua "+Alltrim(_cRua)+"!")
		Return .F.
	EndIf
Else
	MsgInfo("Não é possivel transferir as etiquetas para rua "+Alltrim(_cRua)+", pois a rua "+Alltrim(_cRua)+" não possui saldo!")
	Return .F.
EndIf

If Alltrim(_cRua) = Alltrim(_cLocaliz)
	Alert("Não é permitido transferir para a própria rua!")
	Return .F.
EndIf

Return lRet

Static Function TransEtq 

If vldRua()
	If MsgYesNo("Deseja transferir as etiquetas selecionadas para a rua "+Alltrim(_cRua)+"?" ,"AVISO")
		aArea := GetArea()  

		Begin Transaction 
		
		dbSelectArea("TMPCB0")
		TMPCB0->(DbGoTop())
		Do While !TMPCB0->(Eof())
			If !Empty(TMPCB0->B0_OK) //Somente etiquetas selecionadas
				dbSelectArea("CB0")
				DbSetOrder(1)
				DbGoTo(TMPCB0->B0_RECNO)
				//Atualiza o endereco da etiqueta
				If CB0->(RecLock("CB0",.F.))
					CB0->CB0_LOCALI  = _cRua
					CB0->(MsUnLock())	
				EndIf  
			EndIf
			TMPCB0->(DbSkip())	
		EndDo
		
		End Transaction 
		
		RestArea(aArea)
		
		aVetor := {}
		aAdd(aVetor,{.F.,"","","","","" ,""})
		MsAguarde({|| LoadEtq() },"Aguarde","Concluído! Selecionando registros...") //Mensagem apenas para informar o usuario  
		oLbx:SetArray(aVetor)
		oLbx:bLine := bLine  
		oLbx:Refresh()
		oDlg1:End()
	EndIf
EndIf
	
Return
