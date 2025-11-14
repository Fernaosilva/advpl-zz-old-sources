#Include "FIVEWIN.CH"
#Include "TCBROWSE.CH"
#Include "KEXF420.CH"                      

#DEFINE _PICTURE	16

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ InfoAdminis³ Autor ³ Almeida               ³ Data ³ 23/03/01 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Define a Administradora que esta sendo utilizada.            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak      			 	                                        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/              
Function InfoAdminis(_cForPg,_dDataPg,_cValorPg)
Local _aAdmin       :={}
Local _aDadCartao   :={}
Local _cFormaPgto   :=""
Local _oFormaPgto,_oDataPgto,_oValorPgto,_oAdmin,_oCartao,oButton1,oButton2

Private _cAdmin     :=""
Private _nCartao    := Space(16)
Private _cPagto     :=_cForPg
Private _lRetorno   := .F.

do case         
   case _cPagto = "CC"
        _cFormaPgto :=OemToAnsi(STR0020)      //  "Cartao de Credito"
   case _cPagto = "CD"
        _cFormaPgto :=OemToAnsi(STR0021)      //  "Cartao de Debito"
   case _cPagto = "CO"
        _cFormaPgto :=OemToAnsi(STR0090)      //  "Convenio"
   case _cPagto = "VA"
        _cFormaPgto :=OemToAnsi(STR0091)      //  "Vale"
   case _cPagto = "FI"
        _cFormaPgto :=OemToAnsi(STR0096)      //  "Financiado"
Endcase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pr‚ carrega o array aAdm ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SAE")
dbSetOrder(1)
MsSeek( xFilial("SAE") )
While !Eof() .And. xFilial("SAE") == SAE->AE_FILIAL
	If Alltrim(SAE->AE_TIPO) == Alltrim(_cPagto)
		Aadd( _aAdmin, SAE->AE_COD + " - " + SAE->AE_DESC )
	EndIf
	dbSkip()
EndDo

IIf(len(_aAdmin)=0,AADD(_aAdmin, ""),)

// STR0034 "Informar a Administradora"
DEFINE MSDIALOG _oDlgImp   TITLE OemToAnsi(STR0034) From 187,143 TO 361+50,523  OF GetWndDefault() Pixel

@ 02, 003 TO  59+15,190 LABEL "" Pixel of _oDlgImp 
// STR0007 "Forma de Pagamento"
@ 16-8, 011 Say  OemToAnsi(STR0007) Size 70,8 Pixel OF _oDlgImp 
@ 16  , 011 MSGET _oFormaPgto VAR _cFormaPgto When .f. SIZE 80,5  Pixel OF _oDlgImp 
// STR0092 "Data do Pgto"
@ 34-8, 011 Say  OemToAnsi(STR0092) Size 70,8  Pixel OF _oDlgImp 
@ 34  , 011 MSGET _oDataPgto  VAR _dDataPg When .f. SIZE 80,5  Pixel OF _oDlgImp 
// STR0093 "Valor do Pgto"
@ 34-8, 100 Say  OemToAnsi(STR0093) Size 70,8 Pixel OF _oDlgImp 
@ 34  , 100 MSGET _oValorPgto VAR _cValorPg When .f. SIZE 80,5 Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) Pixel OF _oDlgImp 
//	STR0033 "Administradora"
@ 52-8, 011 Say  OemToAnsi(STR0033) Size 70,8 Pixel OF _oDlgImp 
@ 52  , 011 MSCOMBOBOX _oAdmin   VAR _cAdmin ITEMS _aAdmin SIZE 80,5 Pixel OF _oDlgImp
if _cPagto$"CC" 
   // STR0065  "Numero do Cartao"
   @ 52-8, 100 Say OemToAnsi(STR0065) Size 70,8 Pixel OF _oDlgImp
   @ 52  , 100 MSGET _oCartao VAR _nCartao PICTURE "@E 9999999999999999" SIZE 80,5 Pixel OF _oDlgImp   
Endif
DEFINE SBUTTON FROM 65+20,115 oButton1 TYPE 1  ACTION (_lRetorno:=ValCartao(),IIF(_lRetorno,_oDlgImp:end(),))ENABLE PIXEL OF_oDlgImp
DEFINE SBUTTON FROM 65+20,150 oButton2 TYPE 2  ACTION (_lRetorno:= .F.,_oDlgImp:End()) ENABLE PIXEL OF _oDlgImp

ACTIVATE MSDIALOG _oDlgImp CENTERED

If _lRetorno          
   aadd(_aDadCartao,_cAdmin)
   aadd(_aDadCartao,_nCartao)
Endif

Return(_aDadCartao)

Static Function ValCartao()
_lRetorno:=.T.
Do case
   Case Empty(_cAdmin)
	     //	STR0094 "Nao existe Administradoras Cadastradas para esta forma de pagamento."
        MsgInfo(OemToAnsi(STR0094))            
       _lRetorno:=.F.
   Case Val(_nCartao)=0 .and. _cPagto$"CC"
	     // STR0095 "Favor Informar o Numero do Cartao.."
        //MsgInfo(OemToAnsi(STR0095)) 
        //_lRetorno:=.F.
Endcase
Return(_lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ LJDINHEIRO ³ Autor ³ Almeida               ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Forma  de Pagamento atraves de Dinheiro     	                ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak      			 	                                        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/              
Function LJDINHEIRO(nTotal)

Local nTotVenda    := nTotal
Local cMeio        := GetMv("MV_SIMB1")
Local lRetorno     := .T.
Local aTEfCh		:= {}         //tef
Local aTefCD		:= {}         //tef
Local aTefCC		:= {}         //tef
Local aTefCCb		:= {}         //tef
Private lProc      := .T.
Private aForm      := array(1,10)
Private aParc      := {}

aParcelas := {}
nVales    := 0
nDinheiro := nTotal
nPagar    := nTotal
lDinheiro := .T.

aForm[1,1] := dDataBase
aForm[1,2] := nTotal
aForm[1,3] := cMeio
aForm[1,4] := Space(30)
aForm[1,5] := Space(10)
aForm[1,6] := Space(10)
aForm[1,7] := Space(10)
aForm[1,8] := Space(10)
aForm[1,9] := Space(10)
aForm[1,10]:= .f.

aParc      := aClone(aForm)
If  aParc[1][3] == GetMv("MV_SIMB1") 
 	 uRet	  := GetTrocoU( oDlgRapid,lDinheiro )
	 If ValType( uRet ) == "L"
       aParcelas:={}           
	 	 If !uRet
		  	 If lDinheiro
			 	 nDinheiro := 0
			 Else
			    nVales:= 0
			 EndIf
		 	 lRet     := .F.
			 cRetorno := ' '
 	    EndIf
	 Else
       AADD(aParcelas,aParc[1]) 
		 nTroco := uRet
       If SE4->E4_CODIGO == "001"
	       lDinheiro := .F.      // Ja tem em tela o Troco
       Else
          lDinheiro := .T.               
       Endif
	 EndIf
Endif

RETURN(aParcelas)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ LJCHQ      ³ Autor ³ Almeida               ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Formas de Pagamento atraves de Cheque      	                ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    												                ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJCHQ(nTotal)

Local lGetCheque := .F.
Local nTotVenda  := nTotal
Local lRetorno   := .T.
Local aTEfCh     := {}         //tef
Local aTefCD	  := {}         //tef
Local aTefCC	  := {}         //tef
Local aTefCCb	  := {}         //tef
Local cMeio      := "CH"

Private aForm    := array(1,10)
Private nVal     := nTotal
Private lProc    := .T.
Private aParc    := {}
Private aCheque := {}

aForm[1,1] := dDataBase
aForm[1,2] :=  nVal
aForm[1,3] :=  cMeio
aForm[1,4] := Space(30)
aForm[1,5] := Space(10)
aForm[1,6] := Space(10)
aForm[1,7] := Space(10)
aForm[1,8] := Space(10)
aForm[1,9] := Space(10)
aForm[1,10]:= .f.

aParcelas  :={}
aParc      := aClone(aForm)

If  aParc[1][3] == "CH"
    If ! lGetCheque
         lGetCheque := .T.
         Aadd(  aCheque, {  aParc[1][1], aParc[1][2],;
                aParc[1][3], aParc[1][4], aParc[1][5],;
                aParc[1][6], aParc[1][7], aParc[1][8],;
                aParc[1][9] } )
                                                           
         aDadosCh   := Lj220GetCh(oDlgRapid,cOrcamen, aCheque)

        If !aDadosCh[1][1]  // Caso esta posicao estiver falsa da um loop
            aParcelas    := {}
            lRetorno     :=.F.
         Else
            aParc[1][4] := aDadosCh[1][2]
            aParc[1][5] := aDadosCh[1][3]
            aParc[1][6] := aDadosCh[1][4]
            aParc[1][7] := aDadosCh[1][5]
            aParc[1][8] := aDadosCh[1][6]
            aParc[1][9] := aDadosCh[1][7]
            aParc[1][10]:= aDadosCh[1][8]
            AADD(aParcelas,aParc[1])
            lRetorno     :=.T.
            nCheques := aParcelas[1][2]
            aAdd(aTefCH,aParcelas[1])
         Endif
     Endif
EndIf

RETURN(aParcelas)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ LJCARTAO   ³ Autor ³ Almeida               ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Forma de Pagamento atraves de Cartao        	                ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    										                      ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJCARTAO(nTotal) 
Local cMeio      :=  "CD"
Local ctipo      :=  {OemtoAnsi(STR0020),OemtoAnsi(STR0021)} // CARTAO CREDITO // Cartao DEBITO"
Local cList      :=  OemtoAnsi(STR0020) // "Cartao Credito"                       
Local lProc      := .T.
Local aParc      := {}
Local aForm      := array(1,10)
Local lRet       := .F.
Local lRetorno   := .T.
Local oDlgCartao
Local oCarDinh,oCombo,oCarValor,oCarParc,oCarData
Local oCarData1,oCarAdm,oAdmin,oButton2,oButton3
Local oNum,oCarNum
Local nCarNum     := 0
Local aTEfCh		:= {}         //tef
Local aTefCD		:= {}         //tef
Local aTefCC		:= {}         //tef
Local aTefCCb		:= {}         //tef
Local aReceb
Local j
 
Private cAdmin   := Space(30)    

aForm[1,1] :=  dDataBase
aForm[1,2] :=  nTotal
aForm[1,3] :=  cMeio
aForm[1,4] := Space(30)
aForm[1,5] := Space(10)
aForm[1,6] := Space(10)
aForm[1,7] := Space(10)
aForm[1,8] := Space(10)
aForm[1,9] := Space(10)
aForm[1,10]:= .f.

aParc       :=Aclone(aForm)
aParcelas   :={}                  
nValorDebi  := 0

// Dados do Cartao
DEFINE MSDIALOG oDlgCartao FROM 187,143 To 361,523 TITLE OemToAnsi(STR0030) PIXEL OF oDlgRapid	// Fechamento da Venda

     
     	 @ 02, 003 TO  59,190 LABEL ""  OF oDlgCartao  PIXEL	
       @ 11, 120 MSCOMBOBOX oCombo Var clist ITEMS ctipo  Size 50,8 OF oDlgCartao PIXEL
  		 // STR0031  "Valor da Parcela :"
       @ 11, 011 Say oCarValor PROMPT OemToAnsi(STR0031) Size 47,8 OF oDlgCartao PIXEL
       @ 11, 070 Say oCarParc  PROMPT aParc[1,2] Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) Size 37,8 OF oDlgCartao PIXEL
  		 // STR0032  "Data do Vencto :"
       @ 25, 011 Say oCarData  PROMPT OemToAnsi(STR0032) Size 50,8 OF oDlgCartao PIXEL
       @ 25, 079 Say oCarData1 PROMPT DTOC( aParc[1,1]) Size 26,8 Picture '@E 99/99/99' OF oDlgCartao PIXEL
  	    // STR0033  "Administradora"
       @ 40, 011 Say oCarAdm   PROMPT OemToAnsi(STR0033) Size 44,8 OF oDlgCartao PIXEL
       @ 40, 070 MSGET oAdmin VAR cAdmin  F3 "SAE" SIZE 76,10  OF oDlgCartao;
                 PIXEL Valid ADMINIS(cAdmin,cList)
  	    // STR0034  "Favor Informar a Administradora"
   	 DEFINE SBUTTON FROM 65,115 oButton2 TYPE 1 ENABLE OF oDlgCartao ;
		 ACTION (lRet:=.T.,IF(Alltrim(cAdmin) == "",MsgInfo(OemtoAnsi(STR0034)),oDlgCartao:End())) Pixel                                
		
		 DEFINE SBUTTON FROM 65,150 oButton3 TYPE 2 ENABLE OF oDlgCartao ;
		 ACTION (lRet := .F.,oDlgCartao:End()) PIXEL

ACTIVATE MSDIALOG oDlgCartao CENTERED
                
If lRet
	if cList == STR0020  // "Cartao Credito"
		aParc[1,3]:= "CC"
	Else
		aParc[1,3]:= "CD"
	Endif
	aParc[1,4]:= SAE->AE_COD + " - " + SAE->AE_DESC
	aadd(aparcelas,aParc[1])
	nCartao := aParcelas[1][2]
	aAdd(aTefCC,aParcelas[1])
	lRetorno :=.T.
	
	If lUsaTef .And. nCartao+nValorDebi > 0
		aParcTef:= {}
		For j := 1 To len(aParcelas)
			If AllTrim(aParcelas[j][3]) $ "CC;CD" .or. (AllTrim(aParcelas[j][3]) == cSimbCheq .and. At("S",LjGetStation("TEFCONS"))<>0)
				aAdd( aParcTef, aClone(aParcelas[j]) )
				aadd(aReceb,{aParcelas[j][1],aParcelas[j][2],aParcelas[j][3],aParcelas[j][4],aParcelas[j][5],aParcelas[j][6],aParcelas[j][7],aParcelas[j][8],aParcelas[j][9]})
			EndIf
		Next j
		lTefOk := LOJA010T( "V" , ,aReceb)
		If ! Valtype(lTefOK) == "L"
			lTefOK := .F.
			// Na versào 3.00 do TEF qdo quando ocorre erro nao e necessario cancelar
		ElseIf ! lTefOK .And.!(GetMV("MV_TEFVERS") == "03.00")
			LOJA010T("F","N")
		EndIf
		If ! lTefOk
			lRet := LojaOk("Continua Manualmente?")
			if ! lRet
				//Loop
			endif
		EndIf
		
	else
		if !lTefOk .And. nCartao+nValorDebi > 0
			lRet := .F.
			aParcelas:={}
			lRetorno :=.F.
		Endif
		
	EndIf
	
Else
	aParcelas:={}
	lRetorno :=.F.
Endif

RETURN(aParcelas)     

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Atualiz	³ Autor ³ Almeida               ³ Data ³ 01/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Reflexe na Tela atualizando Valores     					     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Loja220													              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ATUALIZ(nResta,nValorBase,nDescTotal,nTrValor,nDesc,nValor,nSinal,;
                      oValor,oSinal,oDesc,oResta,oTroco,oFalta,nFalta,;
                      lTeclou,apgtos,aAnterior,aParcelas,nVlrTot,oDlgFecha,cItemCond,;
                      lValid)

Local lDin := .F.
Local y
DEFAULT lValid := .F.

If aCols[N,len(aHeader)+1]   // Deletado  
   Return .t.
Endif    

nTrValor:=0
nValor  :=0
nFalta  :=0
IF SE4->E4_CODIGO == "001"
   For y := 1 to len(aCols)
       If lValid .And. (y == n)
          If M->cValor < 0
             Return .f.  
          Endif    
	       nValor += M->cValor      
          If GetMv("MV_SIMB1")$aCols[y,1] .and. M->cValor # 0
             lDin:=.T.
          Endif   
       Else
          nValor:=nValor + aCols[y,2]
          If GetMv("MV_SIMB1")$aCols[y,1] .and. aCols[y,2] # 0
             lDin:=.T.
          Endif   
       EndIf
   Next
Else
   For y := 1 to len(aCols)
      aCols[y,2]:=0
   Next   
Endif    

//Arredondamento das variaveis
If cPaisLoc <> "BRA"
	nValor := Round(nValor,nDecimais)
	nResta := Round(nResta,nDecimais)	
Endif


If nValor > nResta    
   MsgInfo(OemToAnsi(STR0062))// Valor Untrapassa o Valor da Venda
   nValor -= M->cValor
   Return .f.  
Endif
nResta := nValorBase - (nDescTotal + nSinal + _nValFid)     // Total a Pagar
nFalta := abs(nValor - nResta)

oValorBase:Refresh()              // = Valor da Venda  (nValorBase)
oSinal:Refresh()                  //   - Sinal
oDesc:Refresh()                   //   - Desconto
oResta:Refresh()                  // = Valor a Pagar
oValor:Refresh()                  //   - Valor          (somatoria valor pago no acols)
oFalta:Refresh()                  // = Falta
oTroco:Refresh()                  // = Troco
Return(.t.)

Function AtivaTeclas(lTeclou,cItemCond,apgtos,aParcelas,nVlrTot,oDlgFecha,aCols,nValor,oGet,;
                          nDesPerTot,nTotal,nTotalAcrs,nDescTotal)

Local cCond   := Substr( cItemCond,1,3 )

If SE4->E4_CODIGO#"001"
   DesTeclas()
ELSE
   AbiTeclas(@aCols,@nResta,@nValorBase,@nDescTotal,@nTrValor,@nDesc,@nValor,@nSinal,@oValor,@oSinal,@oDesc,@oResta,@oTroco,@oFalta,@nFalta,@lTeclou,@apgtos,@aAnterior,@aParcelas,@nVlrTot,@oDlgFecha,@cItemCond,@oGet,;
               @nDesPerTot,@nTotal,@nTotalAcrs,@nDescTotal)
Endif
Return(.t.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Fun‡„o	 ³ Abilita Teclas de Funcoes                ³ Data ³ 01/08/00 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AbiTeclas(aCols,nResta,nValorBase,nDescTotal,nTrValor,nDesc,nValor,nSinal,oValor,oSinal,oDesc,oResta,oTroco,oFalta,nFalta,lTeclou,apgtos,aAnterior,aParcelas,nVlrTot,oDlgFecha,cItemCond,oGet,;
                    	   nDesPerTot,nTotal, nTotalAcrs,nDescTotal)
                    	
SetKey(VK_F4,{ || lTeclou := .T.,;
                   DesTeclas(),;
                   RecalcAcols(GetMv("MV_SIMB1"),@aCols,@nResta,@nValorBase,@nDescTotal,@nTrValor,@nDesc,@nValor,@nSinal,@oValor,@oSinal,@oDesc,@oResta,@oTroco,@oFalta,@nFalta,@lTeclou,@apgtos,@aAnterior,@aParcelas,@nVlrTot,@oDlgFecha,@cItemCond,@oGet),;
                   oDlgFecha:End()})

SetKey(VK_F5,{ || lTeclou := .T.,;
                   DesTeclas(),;
                   RecalcAcols("CH",@aCols,@nResta,@nValorBase,@nDescTotal,@nTrValor,@nDesc,@nValor,@nSinal,@oValor,@oSinal,@oDesc,@oResta,@oTroco,@oFalta,@nFalta,@lTeclou,@apgtos,@aAnterior,@aParcelas,@nVlrTot,@oDlgFecha,@cItemCond,@oGet),;
                   oDlgFecha:End()})

SetKey(VK_F6,{ || lTeclou := .T.,;
                   DesTeclas(),;
                   RecalcAcols("CC",@aCols,@nResta,@nValorBase,@nDescTotal,@nTrValor,@nDesc,@nValor,@nSinal,@oValor,@oSinal,@oDesc,@oResta,@oTroco,@oFalta,@nFalta,@lTeclou,@apgtos,@aAnterior,@aParcelas,@nVlrTot,@oDlgFecha,@cItemCond,@oGet),;
                   oDlgFecha:End()})


SetKey(VK_F7,{ || lTeclou := .T.,;
                   DesTeclas(),;
                   RecalcAcols("CD",@aCols,@nResta,@nValorBase,@nDescTotal,@nTrValor,@nDesc,@nValor,@nSinal,@oValor,@oSinal,@oDesc,@oResta,@oTroco,@oFalta,@nFalta,@lTeclou,@apgtos,@aAnterior,@aParcelas,@nVlrTot,@oDlgFecha,@cItemCond,@oGet),;
                   oDlgFecha:End()})

Return(.T.)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Desabilida teclas de Atalho              ³ Data ³ 01/08/00 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DesTeclas()
SetKey(VK_F4,Nil) 
SetKey(VK_F5,Nil) 
SetKey(VK_F6,Nil) 
SetKey(VK_F7,Nil) 
SetKey(15,Nil) 
Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Limpa o Acols                            ³ Data ³ 01/08/00 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LimpaAcols(aCols,nResta,nValorBase,nDescTotal,nTrValor,nDesc,nValor,nSinal,oValor,oSinal,oDesc,oResta,oTroco,oFalta,nFalta,lTeclou,apgtos,aAnterior,aParcelas,nVlrTot,oDlgFecha,cItemCond,oGet)

Local i

For i = 1 to len(Acols)  
    Acols[i,2]:=0
Next    
ATUALIZ(@nResta,@nValorBase,@nDescTotal,@nTrValor,@nDesc,@nValor,@nSinal,@oValor,@oSinal,@oDesc,@oResta,@oTroco,@oFalta,@nFalta,@lTeclou,@apgtos,@aAnterior,@aParcelas,@nVlrTot,@oDlgFecha,@cItemCond,.F.)
oGet:oBrowse:Refresh() 
Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Calcua o Valor  p/ Telca de Atalho       ³ Data ³ 01/08/00 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RecalcAcols(cTIPO,aCols,nResta,nValorBase,nDescTotal,nTrValor,nDesc,nValor,nSinal,oValor,oSinal,oDesc,oResta,oTroco,oFalta,nFalta,lTeclou,apgtos,aAnterior,aParcelas,nVlrTot,oDlgFecha,cItemCond,oGet)
Local nVrAcumTot:=0
Local nVrSoma   :=0
Local i         :=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A forma solicitada na tecla de Atalho e  zerada                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For I:=1 TO LEN(ACOLS) 
    IF cTipo$Acols[i,1]   
       Acols[i,2]:=0
    Endif   
    IF cTipo = "CC/CD"
       IF "CC"$Acols[i,1] .OR. "CD"$Acols[i,1]
          Acols[i,2]:=0
       Endif   
    Endif
Next 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acumula os totais digitados menos  a diferenca que ira para tela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For I:=1 TO LEN(ACOLS)
    nVrAcumTot = nVrAcumTot + Acols[i,2]
Next 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche o Acols com o Valor                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nVrSoma:= nValorBase-nDescTotal-nVrAcumTot-nSinal-_nValFid

For I:=1 TO LEN(ACOLS) 
    IF cTipo$Acols[i,1]
       Acols[i,2]:=nVrSoma
       exit
    Endif   
    IF cTipo = "CC/CD"
       IF "CC"$Acols[i,1] .OR. "CD"$Acols[i,1]
          Acols[i,2]:=Acols[i,2]:=nVrSoma
          Exit
       Endif   
    Endif
Next 

ATUALIZ(@nResta,@nValorBase,@nDescTotal,@nTrValor,@nDesc,@nValor,@nSinal,@oValor,@oSinal,@oDesc,@oResta,@oTroco,@oFalta,@nFalta,@lTeclou,@apgtos,@aAnterior,@aParcelas,@nVlrTot,@oDlgFecha,@cItemCond)
oGet:oBrowse:Refresh() 
Return(.t.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³          ³ Autor ³ Almeida               ³ Data ³ 01/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Caso conta corrente Trabalha com base no SA1               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Loja220													              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AJData(apgtos,cItemCond,nTotal,oPgtos)

Local aParc   := Aclone(apgtos)         
Local dDataDef:= dDatabase
Local cCond   := Substr( cItemCond,1,3 )
Local dDia
Local nCarencia := 0
Local ny        := 0

dbSelectArea("SE4")
dbSetOrder(1)
MsSeek( xFilial("SE4") + cCond )

If SE4->E4_CORRENT = "S"
   // Caso nenhuma das condicoes seja satisfeita ele vai gravar
   // na data atual so que sera deletado no KEXFA30
   // pois SA1->A1_DIAFIXO, SA1->A1_DIAFIX2 e SA1->A1_DIASPRA estao zerados.
   // Na venda Balcao utiliza o KEXF470.PRW  na Venda Rapida KEXF420.PRW
   nCarencia := Val(Left(SE4->E4_COND,2))
   Do Case
      Case Val(SA1->A1_DIAFIXO) # 0 .Or. Val(SA1->A1_DIAFIX2) # 0

            dDataDef := CalcDiaFix(nCarencia)
            apgtos:={}
            //Acerto na variavel aPgtos quando for Conta corrente para paises <> do Brasil
            If cPaisLoc <> "BRA"		//Chile, Mexico e Venezuela
	            Aadd(aPgtos,{dDataDef, nTotal ,IIF(SE4->E4_FORMA $ "D1|D2|D3|D4|D5|D6|D7|D8|D9",SE4->E4_FORMA,"DP"),nMoedaCor,"","","","","",.F.,nMoedaCor})
	         Else
	            Aadd(apgtos,{dDataDef, nTotal ,IIF(SE4->E4_FORMA $ "D1|D2|D3|D4|D5|D6|D7|D8|D9",SE4->E4_FORMA,"DP"),SPACE(6)+"DUPLICATA","","","","","",.F.,nMoedaCor})
            EndIf	            

      Case Val(SA1->A1_DIASPRA) # 0  
      
            dDataDef := KEXA650(dDataBase)

            apgtos:={}
            //Acerto na variavel aPgtos quando for Conta corrente para paises <> do Brasil            
            If cPaisLoc <> "BRA"		//Chile, Mexico e Venezuela
	            Aadd(apgtos,{dDataDef, nTotal ,IIF(SE4->E4_FORMA $ "D1|D2|D3|D4|D5|D6|D7|D8|D9",SE4->E4_FORMA,"DP"),nMoedaCor,"","","","","",.F.,nMoedaCor})
	         Else   
	            Aadd(apgtos,{dDataDef, nTotal ,IIF(SE4->E4_FORMA $ "D1|D2|D3|D4|D5|D6|D7|D8|D9",SE4->E4_FORMA,"DP"),SPACE(6)+"DUPLICATA","","","","","",.F.,nMoedaCor})            
	         EndIf   
     
      Otherwise
       
           apgtos:={}
            //Acerto na variavel aPgtos quando for Conta corrente para paises <> do Brasil           
           If cPaisLoc <> "BRA"		//Chile, Mexico e Venezuela
	           Aadd(apgtos,{dDataDef, nTotal ,IIF(SE4->E4_FORMA $ "D1|D2|D3|D4|D5|D6|D7|D8|D9",SE4->E4_FORMA,"DP"),nMoedaCor,"","","","","",.F.,nMoedaCor})           
	        Else   
	           Aadd(apgtos,{dDataDef, nTotal ,IIF(SE4->E4_FORMA $ "D1|D2|D3|D4|D5|D6|D7|D8|D9",SE4->E4_FORMA,"DP"),SPACE(6)+"DUPLICATA","","","","","",.F.,nMoedaCor})
	        EndIf   
      
   Endcase

Endif

oPgtos:SetArray( apgtos )
oPgtos:Refresh()

Return(apgtos)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GetTroco ³ Autor ³ Fernando Godoy		  ³ Data ³ 05/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Solicita a digita‡Æo do troco por parte do operador		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExN1 - GetTroco() 													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Se Confirmar	-> ExpN1 - Valor do troco						  ³±±
±±³			 ³ Caso Contr rio -> ExpL1 - .F. Volta para a janela anterior ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SigaLoja 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetTrocoU(oDlgRapid,lDinheiro)
Local nValor := 0.00
Local nPagar := 0.00
Local lRet := .F.
Local nVlrPag := nDinheiro
Local oFonte
Local oDlgTroco
Local oTroco
Local oButton2
Local oButton1
Local oPago
Local oSay
Local oSay_2
Local uRet

//Verifico se ‚ dinheiro ou vale
If lDinheiro
	nPagar:= nDinheiro
Else
	nPagar:= nVales
EndIf
     
// Troco ao Consumidor
DEFINE MSDIALOG oDlgTroco FROM  47,130 TO 300,400 TITLE OemToAnsi(STR0066) PIXEL OF oDlgRapid

DEFINE FONT oFonte	NAME "TIMES NEW ROMAN" SIZE 12.5,20 Bold
DEFINE FONT oFonte2	NAME "TIMES NEW ROMAN" SIZE 10,20 Bold

// Valor pago pelo cliente
@ 6, 04 BITMAP RESOURCE "TROCO" OF oDlgTroco PIXEL SIZE 32,32 ADJUST When .F. NOBORDER

@ 5, 40 TO 35, 125 LABEL STR0067 OF oDlgTroco	PIXEL //"Valor pago pelo cliente"

@ 17,45 MSGET oPago VAR nVlrPag PICTURE PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor);
SIZE 80,10 FONT oFonte2 COLOR CLR_HBLUE RIGHT PIXEL;
OF oDlgTroco VALID LjAtuTroco(@nVlrPag,;
@nValor,oSay,lDinheiro)

// Valor a Pagar
@ 45, 04 TO 71,130 LABEL STR0058 OF oDlgTroco PIXEL
@ 55, 06 SAY oSay_2 PROMPT nPagar PICTURE PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) PIXEL OF oDlgTroco SIZE 100,15;
COLOR CLR_HBLUE FONT oFonte RIGHT

// Troco ao Consumidor
@ 80, 04 TO 106,130 LABEL STR0069 OF oDlgTroco PIXEL
@ 90, 06 SAY oSay PROMPT nValor PICTURE PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor)PIXEL OF oDlgTroco SIZE 100,15;
COLOR CLR_HRED FONT oFonte RIGHT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botoes para confirmacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SBUTTON FROM 112, 65 oButton2 TYPE 1 ENABLE OF oDlgTroco ;
ACTION (lRet := .T.,oDlgTroco:End()) PIXEL

DEFINE SBUTTON FROM 112, 101 oButton1 TYPE 2 ENABLE OF oDlgTroco ;
ACTION (lRet := .F.,oDlgTroco:End()) PIXEL

ACTIVATE MSDIALOG oDlgTroco CENTERED

if nVlrPag > 0 .and. lRet
	lRet := LjEnvSup(nValor,nDinheiro)
endif

If nVlrPag > 0 .and. lRet
	nPago := nVlrPag				  	// Carrega a Var nPago com o valor pago
	uRet  := nValor
Else
	uRet := .F.
EndIf

Return uRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PosTab24  ³ Autor ³ Almeida               ³ Data ³ 05/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criado Posicionamento tabela 24 apenas para        		  ³±±
±±³          ³ Filtrar o SAE visto o SAE conter varias formas    		     ³±±
±±³          ³ inclusive CREDITO\SINAL usada pela impressora fiscal       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SigaLoja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PosTab24(cList) 
Local ctipoCart  := {OemtoAnsi(STR0020),OemtoAnsi(STR0021)} //Cartao de Credito / Cartao de Debito  
Local cformaPg2          
if cList = cTipoCart[1]
   cformaPg2:="CC"
Else
   cformaPg2:="CD"
Endif

dbSelectArea( "SX5" )
dbsetorder(1)
MsSeek( xFilial("SX5")+"24"+cformaPg2+space(4))

Return(.t.)

Function Kf420Desconto(nDescTotal, nVlrTot, oTotal, nTotal, nDesPerTot,;
		        oDesPerTot, oDescTotal, cvar)
//Local cVar
Local cConf := cConfcli
Local lRet  := .F.
Local _nValAnt := nVlrTot

//Acerto o conteudo de nVlrTot para considerar o sinal e o desconto da Fidelidade
nVlrTot := nValorBase - nSinal - _nValFid

cConfcli := "N"

     lRet:=ValDesconto(@nDescTotal, @nVlrTot, oTotal, @nTotal,@nDesPerTot,;
	                     oDesPerTot, oDescTotal, cvar)

cConfcli := cConf
nVlrTot := _nValAnt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para validar o desconto no total com base nas novas regras da Kodak.       ³
//³Igual ao ponto de entrada da Venda Balcao, so que nao permite liberar o desconto por senha  ³
//³caso ultrapasse o limite estabelecido para o caixa.													  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModulo == 72
	KEXF530(nDesPerTot,nDescTotal,nVlrTot)
EndIf	

Return(lRet)
