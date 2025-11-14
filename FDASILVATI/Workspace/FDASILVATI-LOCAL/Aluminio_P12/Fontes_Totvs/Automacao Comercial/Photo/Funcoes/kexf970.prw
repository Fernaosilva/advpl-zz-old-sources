#Include "Fivewin.ch"
#Include "KEXF970.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ KEXF970    ³ Autor ³ Almeida               ³ Data ³ 04/07/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Emissao do Cupom Nao Fiscal                                  ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Parametros³ [1] _nSinal   - Valor do Cupom                               ³ ±±
±±³          ³ [2] _aReceb   - Formas de Pagamentos                         ³ ±±
±±³          ³ [3] _origem   - Origem do Cupom Nao Fiscal                   ³ ±±
±±³          ³                 1. Na Concomitancia kexa580 - MV_NFISCON     ³ ±±
±±³          ³                 2. No Sinal                 - MV_NFISSIN     ³ ±±
±±³          ³                 3. Na Autenticacao do Envel.- MV_NFISAUT     ³ ±±
±±³          ³ [4] _cAutent  - Caso deseje autenticar o Conteudo a Aut.     ³ ±±
±±³          ³                 Caso nao tenha Aut. retorna ""               ³ ±±
±±³          ³ Os parametros MV_ acima trazem os nomes dos Totalizadores nao³ ±±
±±³          ³ Fiscais utilizado pela impressora fiscal                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 				            						          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF970(_nSinal,_aReceb,_Origem,_cAutent,_cEnvelo,_cNomeCli)

Local iRetorno      := 0
Local nTrocoAux     := 0
Local cRetorno	     := ' '
Local aTotForm
Local aFormPag
Local sFormaPagto
Local cFormaDef     := ""  // Nome do Totalizador Nao Fiscal que sera usado
// ja previamente cadastrado.
Local cTotaliza     := ""  // Numero do Totalizador na Impressora Fiscal
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a Forma nao Fiscal utilizada na Impressora Fiscal.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


If cPaisLoc == "BRA"			//Se for Brasil

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define a Forma nao Fiscal utilizada na Impressora Fiscal.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	Do Case
		
		Case alltrim(_origem) == "1"        // Origem #KEXA580" - Motivo Concomitancia
			
			cFormaDef     := SUBSTR(GETMV("MV_NFISCON"),3,15)
			cTotaliza     := SUBSTR(GETMV("MV_NFISCON"),1,02)
			If cFormaDef = NIL
				//	#define STR0001 "O parametro MV_NFISCON nao foi criado no SX6.."
				//	#define STR0002 "Este parametro e Caracter tamanho 13 neste paramentro e cadastrado "
				//	#define STR0003 "Uma forma nao Fiscal que deve ser previamente cadastrada na Impressora Fiscal"
				//	#define STR0004 "como exemplo estamos utilizando 'RECEBIMENTO'"
				//	#define STR0005 "Objetivo Atender Recebimento Concomitante"
				MsgInfo(OemtoAnsi(STR0001)+chr(13)+;
				OemtoAnsi(STR0002)+chr(13)+;
				OemtoAnsi(STR0003)+chr(13)+;
				OemtoAnsi(STR0004)+chr(13)+;
				OemtoAnsi(STR0005))
				Return(.f.)
			Endif
			
			
		Case alltrim(_origem) == "2"        // Origem #KEXA020 - Motivo Recebimento do Sinal
			
			cFormaDef     := SUBSTR(GETMV("MV_NFISSIN"),3,15)
			cTotaliza     := SUBSTR(GETMV("MV_NFISSIN"),1,02)
			If cFormaDef = NIL
				//	#define STR0006 "O parametro MV_NFISSIN nao foi criado no SX6.."
				//	#define STR0007 "Este parametro e Caracter tamanho 13 neste paramentro e cadastrado "
				//	#define STR0008 "Uma forma nao Fiscal que deve ser previamente cadastrada na Impressora Fiscal"
				//	#define STR0009 "como exemplo estamos utilizando 'Credito\Sinal'"
				MsgInfo(OemtoAnsi(STR0006)+chr(13)+;
				OemtoAnsi(STR0007)+chr(13)+;
				OemtoAnsi(STR0008)+chr(13)+;
				OemtoAnsi(STR0009))
				Return(.f.)
			Endif
			
		Case alltrim(_origem) == "3"        // Origem #KEXA020" - Motivo Autenticacao "
			
			cFormaDef     := SUBSTR(GETMV("MV_NFISAUT"),3,15)
			cTotaliza     := SUBSTR(GETMV("MV_NFISAUT"),1,02)
			If cFormaDef = NIL
				// #define STR0012 "O parametro MV_NFISAUT nao foi criado no SX6..Objetivo atender Autenticacao"
				// #define STR0013 "Este parametro e Caracter tamanho 13 neste paramentro e cadastrado "
				// #define STR0014 "Uma forma nao Fiscal que deve ser previamente cadastrada na Impressora Fiscal"
				// #define STR0015 "como exemplo estamos utilizando 'Autenticacao'"
				MsgInfo(OemtoAnsi(STR0012)+chr(13)+;
				OemtoAnsi(STR0013)+chr(13)+;
				OemtoAnsi(STR0014)+chr(13)+;
				OemtoAnsi(STR0015))
				Return(.f.)
			Endif
			
		otherwise
			
			//	#define STR0010 "Favor Definir uma forma nao Fiscal para atender a Impressora"
			//	#define STR0011 "Consulte como exemplo os parametros MV_NFISSIN E MV_NFISCON"
			MsgInfo(OemtoAnsi(STR0010)+chr(13)+;
			OemtoAnsi(STR0011))
			Return(.f.)
			
	Endcase
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³se exitir cupom aberto, faz o cancelamento e abre um novo.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iRet := IFStatus( nHdlECF, '5', @cRetorno )
	
	if iRet = 7                                               ø
		iRet := IFCancCup( nHdlECF )
		Inkey(8)   // dá um tempo para a impressora fazer a impressao do cancelamento
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre o cupom Nao fiscal             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//iRetorno := IFAbrCNFis(nHdlECF,alltrim(cFormaDef),str(_nSinal,11,2),cTotaliza)
	iRetorno := IfSupr(nHdlECF,2,str(_nSinal,11,2),alltrim(cFormaDef),cTotaliza)
	If iRetorno <> 0
		Return .f.
	Endif
	
	//iRetorno := IFTxtNfis(nHdlECF,"CREDITO/SINAL " + Str(_nSinal,11,2)+ " efetuado."+chr(10))
	//iRetorno := IFTxtNfis(nHdlECF,AllTrim(cFormaDef)+" "+GetMv('MV_SIMB1')+Str(_nSinal,14,2)+CHR(10)+;
	//             ALLTRIM(_cNomeCli)+CHR(10)+STR0020+AllTrim(_cEnvelo)+CHR(10))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha o cupom e imprime a mensagem promocional  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//iRetorno := IFFchCNFIS(nHdlECF)
	
	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica quais as formas de pagamento estão registradas no ECF   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MonFormPag( @aFormPag )
	aTotForm := Array(Len(aFormPag))
	AFill(aTotForm, 0)
	
	For i := 1 To Len(_aReceb)
	If Alltrim(_aReceb[i][3]) $ GetMv('MV_SIMB1')+',CH'
	nPos := 	AScan(aFormPag, {|x| Upper(x[2])==Upper(Alltrim(_aReceb[i][3]))})
	Else
	nPos := 	AScan(aFormPag, {|x| Upper(x[1])==Upper(Alltrim(Subst(_aReceb[i][4],7,30)))})
	Endif
	
	if _aReceb[i][3] $ GetMv('MV_SIMB1')+',VA'
	aTotForm[nPos] += _aReceb[i][2] + nTrocoAux
	nTrocoAux := 0
	else
	aTotForm[nPos] += _aReceb[i][2]
	Endif
	
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registra o pagamento da venda                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	/*
	sFormaPagto := ''
	For i:=1 to Len(aFormPag)
	If aTotForm[i] > 0
	sFormaPagto := sFormaPagto + aFormPag[i][1] + '|' + Alltrim(Str(aTotForm[i],14,2)) + '|'
	Endif
	Next i
	
	iRet := IFPagto( nHdlECF, sFormaPagto )
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a Autenticacao do Envelope               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	
	If alltrim(_cAutent)#""
	iRetorno := IFTxtNfis(nHdlECF,_cAutent+chr(10))
	Endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha o cupom e imprime a mensagem promocional  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iRetorno := IFFchCNFIS(nHdlECF)
	*/
	Return (.t.)
	
Else //Chile - Mexico - Venezuela

	Return(.T.)
	
EndIf