#include "rwmake.ch"

User Function CRWFIN02()

Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := "de acordo com os parametros informados pelo usuario."
Local cDesc3       := "Boleto"
Local cPict        := ""
Local titulo       := "Boleto"
Local Cabec1       := "Este programa ira imprimir os boletos do banco Bradesco"
Local Cabec2       := "o usuario escolhe a faixa de NFs (inicial e final) o numero do documento e o numero da NF"
Local imprime      := .T.
Local aOrd         := {}

SetPrvt("CTITULO,CSTRING,WNREL,CDESC1,CDESC2,CDESC3")
SetPrvt("NTIPO,ARETURN,NLASTKEY,CPERG,CIMPCOMP,NFOLHA")
SetPrvt("CCABEC1,CCABEC2,CTAMANHO,M_PAG,NLOTE,CIMPRESET")
SetPrvt("CIMPON,CIMPOFF,CPETBRAD,CMSG,nNumBol,OK")
SetPrvt("CSAVSCR2,CSAVSCR3,NRESP,N_ORDERE1,N_RECNOE1,CCRWPAR03")
SetPrvt("CBOLETO,cBoletoAux,X,Y,CDV,TDV,DV")
SetPrvt("CCRWCHAVE,CCRWALIAS,NCRWORDER,NCRWRECNO,NCRWORDERE1,NCRWRECNOE1")
SetPrvt("CCRWMENS,MV_PAR03,NLIN,CPET237,RESTO,DV2")
SetPrvt("CCCTITULO,CBOLVELHO,CBOLNOVO,YESNO,CMENS,CMSGVIA")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ CRWFIN02 ³ Autor ³ Felipe Geraldo        ³ Data ³ 10/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprime boleto pre-impresso do Banco do Brasil             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

dbSelectArea("SF2")     
dbSetOrder(1)			// F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA
dbSelectArea("SE1")     
dbSetOrder(1)			
dbSelectArea("SE4")     
dbSetOrder(1)			// E4_FILIAL+E4_COD
dbSelectArea("SA1")     
dbSetOrder(1)			// A1_FILIAL+A1_COD+A1_LOJA

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 80
Private tamanho      := "P"
Private nomeprog     := "BOLETO"
Private nTipo        := 15
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "CRWBOL"
Private cString      := "SF2"
Private cImpComp     := chr(15)	     	//comprimido
Private nFolha	     := 0
Private cTamanho     := "M"
Private nLote	     := 0
Private cImpReset    := chr(27) + "@"  //reset
Private cImpOn	     := chr(17)			//on-line
Private cImpOff      := chr(19)			//off-line
Private nLin 	     := 0
Private cNomRel      := "BOLETO"
Private nCaracter    := 18
Private nOpca        := 0

nNumBol  := GetMv("CE_NUMCONV")
cMsg := "Atencao!!! Os 8 primeiros digitos do numero do Boleto BB sao fixos : " + nNumBol + ". Digite apenas os 3 ultimos numeros (anteriores ao digito) do numero do Boleto BB."
MsgInfo(cMsg)

cPerg := "CCBOL"
If !Pergunte(cPerg,.F.)
   ValidPerg()
EndIf   
pergunte(cPerg,.T.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ posicionamento do formulario                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrc(0,0)

dbSelectArea("SF2")
dbSetOrder(1)

Set Softseek On
Set device to Screen
If ! dbSeek(xFilial("SF2") + mv_par01)
	nResp := Aviso("Atencao","Numero da NF Inicial ‚ invalido",{"   OK   "})
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona ponteiro no titulo                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SE1")
If ! dbSeek(xFilial("SE1")+ mv_par02 + mv_par01)
	Set Device to Screen
	nResp := Aviso("Atencao","Numero do Titulo invalido",{"   OK   "})
	Set Device to Print
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ja existem N. Boletos no SE1 - Marion      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SE1")
n_OrderE1 := IndexOrd()
n_RecnoE1 := Recno()

cCRWPar03 := mv_par03

_cFil = xFilial("SE1")
While SE1->E1_NUM  = mv_par01 .AND.; 
	SE1->E1_TIPO = "NF" .AND. SE1->E1_FILIAL = _cFil 

	cBoleto 	:= Alltrim(nNumBol) + Alltrim(mv_par03)
	cBoletoAux 	:= "9"+cBoleto
	dv 			:= Modulo11a(STRZERO(VAL(cBoletoAux),13),2,6)	

	cCRWChave 	:= cBoleto + DV
	
	cCRWAlias := Alias()
	nCRWOrder := IndexOrd()
	nCRWRecno := Recno()
	
	_lResp := MsgYesNo("Confirma os ultimos 4 numeros boleto " + SUBSTR(RIGHT(CCRWCHAVE,4),1,3) + "-" + RIGHT(CCRWCHAVE,1,1) + "?" , "Confirmação")

	If _lResp
		@ nLin, 000 PSAY " " 
		SetPrc(0,0)
		DbSelectArea("SE1")
		nCRWOrderE1 := IndexOrd()
		nCRWRecnoE1 := Recno()
		DbOrderNickName("E1NUMBCO")
		If DbSeek(xFilial("SE1") + cCRWChave)
			cCRWMens := "Numero do Boleto ja existe: " + cCRWChave
			Set Device to Screen
			nResp := Aviso("Atencao",cCRWMens,{"   OK   "})
			Set Device to Print
			Return
		Endif
	
		DbSetOrder(nCRWOrderE1)
		DbGoTo(nCRWRecnoE1)
	
		DbSelectArea(cCRWAlias)
		DbSetOrder(nCRWOrder)
		DbGoTo(nCRWRecno)
	
		mv_par03 := STRZERO(VAL(mv_par03) + 1,4)
		dbSkip()
	Else
		Return
	EndIf
End

DbSetOrder(n_OrderE1)
DbGoTo(n_RecnoE1)

mv_par03 := cCRWPar03

Set Device to Printer

@ nLin ,000 PSAY CHR(15) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Boleto                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_cFil = xFilial("SE1")
While SE1->E1_NUM  = mv_par01 .AND.;
	SE1->E1_TIPO = "NF" .AND.;      
	SE1->E1_FILIAL = _cFil
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula Digito Verificador do Nosso Numero              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cBoleto 	:= Alltrim(nNumBol) + Alltrim(mv_par03)
	cBoletoAux 	:= "9"+cBoleto
	dv 			:= Modulo11a(STRZERO(VAL(cBoletoAux),13),2,6)
	
	If Empty(SE1->E1_NUMBCO)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava o Numero do Boleto no SE1 com o DV		  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If RecLock("SE1",.F.)
			SE1->E1_NUMBCO := cBoleto + SUBSTR(DV,1,1)  // grava numero de boleto
			MsUnlock()
			mv_par03 := STRZERO(VAL(mv_par03) + 1,4)
		EndIf
		
	Else
		
		cCCTitulo := SE1->E1_PREFIXO+"-"+SE1->E1_NUM+"/"+SE1->E1_PARCELA
		cBolVelho := SE1->E1_NUMBCO
		cBolNovo  := cBoleto + SUBSTR(DV,1,1)
		
		YESNO := {"Nao","Sim"}
		
		cMens := "Titulo "+cCCTitulo+" contem n§ " + ;
		cBolVelho +  ". Deseja regravar " + ;
		"novo n§ " + cBolNovo
		
		Set Device to Screen
		nResp := Aviso(" ***  ATENCAO  ***",cMens,YESNO)
		Set Device to Print
		
		If nResp == 2   //Sim
			
			If RecLock("SE1",.F.)
				SE1->E1_NUMBCO := cBoleto + SUBSTR(DV,1,1)  // grava numero de boleto
				MsUnlock()
				mv_par03 := STRZERO(VAL(mv_par03) + 1,4)
			EndIf
			
		Else
			
			YESNO := {"Sim","Nao"}
			
			cMens := "Este titulo continuar  c/ mesmo" + ;
			" numero. Ele nao sera impresso " + ;
			"(" + cCCTitulo + ")"
			Set Device to Screen
			Set Cursor Off
			nResp := Aviso(" ***  ATENCAO  ***",cMens,{"     OK     "})
			Set Cursor On
			Set Device to Print
			
			DbSelectArea("SE1")
			DbSkip()
			Loop
			
		EndIf 
		
	EndIf 
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime dados do titulo.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    nLin += 2     

	@ nLin,94     PSAY SE1->E1_VENCREA

    nLin += 3

	@ nLin,06     PSAY SE1->E1_EMISSAO								// Data de Emissao
	@ nLin,22     PSAY SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA	// Numero Doc
	@ nLin,57     PSAY SE1->E1_TIPO 	  							// Especie
	@ nLin,68     PSAY "N"            								// Aceite
	@ nLin,77     PSAY SE1->E1_EMISSAO   							// Dt. Processamento
	nLin += 1
	@ nLin,94     PSAY SE1->E1_VALOR  Picture "@E 999,999,999.99"   //Alterado para mais uma casa 

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Implementa controle de vias                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	reclock("SE1",.F.)
	
	If SE1->E1_A_VBOL == NIL  .OR. SE1->E1_A_VBOL == 9   // Verifica inicializacao do VIABOL
		SE1->E1_A_VBOL := 0
	EndIf
	
	SE1->E1_A_VBOL := SE1->E1_A_VBOL + 1    // Incrementa controle de Vias
	cMsgVia := Str(SE1->E1_A_VBOL)+"a. VIA" // Gera mensagem de Controle de Vias
	
	msUnlock()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³*** Implementa controle de vias                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nLin += 3
    @ nLin,00		  PSAY CHR(15)
	@ nLin,05         PSAY "Apos o vencimento: "
	nLin += 1
	@ nLin,05         PSAY "Juros de 6% ao mes. "
	nLin += 1
	@ nLin,03	      PSAY "                                    " + cMsgVia
    nLin += 1
    @ nLin,00	      PSAY CHR(17)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona ponteiro em Clientes e imprime dados          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("SA1")
    DbSetOrder(1)	
	If dbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
		nLin += 3
		@ nLin,10  PSAY SA1->A1_NOME  + "CGC:" + Substr(SA1->A1_CGC,1,8) + "/" + Substr(SA1->A1_CGC,9,4) + "-" +  Substr(SA1->A1_CGC,13,2)
		nLin += 1
		@ nLin,10  PSAY SA1->A1_END
		nLin += 1
		@ nLin,10  PSAY Alltrim(SA1->A1_BAIRRO) + "CEP "+Alltrim(SA1->A1_CEP) + "  " + Alltrim(SA1->A1_MUN)+ "  /  "+Alltrim(SA1->A1_EST)
		nLin += 1
	Endif
	
	dbSelectArea("SE1")
	nLin += 8
	@ nLin,1 PSAY " "
	
	dbSkip()
	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³*** Imprime Boleto                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

set device to screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	Ourspool(wNrel)
EndIf

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VALIDPERG ³ Autor ³  Ewerton A Vicentin	³ Data ³ 03/07/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico - Figrot.prx									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg

_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}
// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","No. NF Inicial","NF Inicial","NF Inicial","mv_ch1","C",6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//AADD(aRegs,{cPerg,"02","No. NF Final  ","NF Final  ","NF Final  ","mv_ch2","C",6,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Serie da NF   ","Serie     ","Serie     ","mv_ch3","C",3,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Num. Boleto (Sem Digito)   ","Nosso No. ","Nosso No. ","mv_ch4","C",5,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegs[i,j])
		Next
		MsUnlock()
		dbCommit()
	Endif
Next

DbSelectArea(_sAlias)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Digito11 ³ Autor ³ Ary Medeiros          ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo do modulo 11 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := Modulo11(ExpC1,ExpC2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 			  ³±±
±±³          ³ ExpC1 = String para calcular o digito                      ³±±
±±³          ³ ExpC2 = Digito de verificacao                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function Digito11a(cStr,cDigito)
Local i, nMult := 2,nModulo := 0, cChar

cStr := AllTrim(cStr)
For i := Len(cStr) to 1 Step -1
		  cChar := Substr(cStr,i,1)
		  if isAlpha(cChar)
					 Help(" ", 1, "ONLYNUM")
					 Return .f.
		  endif
		  nModulo += Val(cChar)*nMult
		  nMult:= if(nMult==7,2,nMult+1)
Next
nRest := nModulo % 11
nRest := IIf(nRest==0 .or. nRest==1,0,11-nRest)
if nRest <> Val(cDigito)
		  Help(" ",1,"MODULO11")
		  lRet := .f.
else
		  lRet := .t.
endif
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Modulo11 ³ Autor ³ Erick Nori Barbosa    ³ Data ³ 30/05/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo do modulo 11 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := Modulo11(ExpC1,ExpN1,ExpN2)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = String para calcular o digito					  ³±±
±±³          ³ ExpN1 = Primeiro numero de multiplicacao do modulo 11      ³±±
±±³          ³ ExpN2 = Ultimo numero de multiplicacao do modulo 11)       ³±±
±±³          ³ ExpC2 = Digito de verificacao (Retornado pela funcao)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function Modulo11a(cStr,nMultIni,nMultFim)
Local i, nModulo := 0, cChar, nMult, cDv

nMultIni := Iif( nMultIni==Nil,2,nMultIni )
nMultFim := Iif( nMultFim==Nil,9,nMultFim )
nMult := nMultIni
cStr := AllTrim(cStr)

For i := Len(cStr) to 1 Step -1
	cChar := Substr(cStr,i,1)
	If isAlpha( cChar )
		Help(" ", 1, "ONLYNUM")
		Return .f.
	End
	nModulo += Val(cChar)*nMult
	nMult:= IIf(nMult==nMultfim,2,nMult+1)
Next

nRest := nModulo % 11
nRest := If(nRest==0,0,11-nRest)

nRest := ALLTRIM(str(nRest))

if nRest == "10"
	nRest := "P"
else
	nRest := nRest
endif

Return(nRest)