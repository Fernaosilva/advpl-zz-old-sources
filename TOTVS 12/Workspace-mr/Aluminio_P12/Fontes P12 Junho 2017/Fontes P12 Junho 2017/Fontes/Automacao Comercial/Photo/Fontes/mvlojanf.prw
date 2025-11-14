#INCLUDE "FIVEWIN.Ch"
#INCLUDE "COLORS.CH"
#INCLUDE "FONT.CH"
#INCLUDE "MVLOJANF.Ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MVLOJANF บ Autor ณ  Almeida           บ Data ณ  14/02/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera a Serie da Nota Fiscal para o paramentro MV_LOJANF    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบAlterado  ณ Vanderlei Piasse - 21/06/04                                บฑฑ
ฑฑบ          ณ Guatemala: Alteracao da rotina de geracao da serie para    บฑฑ
ฑฑบ          ณ retornar "NF" quando for fatura normal, e quando for       บฑฑ
ฑฑบ          ณ fatura manual, retornar branco.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorna   ณ Serie da Nota que sera Utilizada                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Kodak                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function MVLOJANF()

Local cRet 		:= ""
Local aArea 	:= GetArea()
Local cRotina 	:= Space(10)	//Define qual a rotina no PE8
Local _lNFManual := IIf(Type("lNFManual")=="L",lNFManual,.F.)
//Local lSeqEsp  := GetMV("MV_SEQESPE",,.F.) 
//Local lCred

If Alltrim(FunName()) == "LOJA010" .Or. Alltrim(FunName()) $ "LOJA020|LOJA021"
	cRotina := "LJ010"
ElseIf Alltrim(FunName()) == "LOJA220"
	cRotina := "LJ220"
ElseIf Alltrim(FunName()) == "KEXA010"
	cRotina := "KXA010"
ElseIf Alltrim(FunName()) == "LOJR130"
	cRotina := "KEXF560"
ElseIf Alltrim(FunName()) == "KEXR130"
	cRotina := "KXR130"
ElseIf Alltrim(FunName()) == "KEXR620"
	cRotina := "KXR620"	
EndIf

//Se naum tem registro cadastrado no arq. PE8
If cPaisLoc == "SAL"
   dbSelectArea("SX5")
   DbSetOrder(1)                                                                          

   //"Documento de Saida"###"Selecione o documento de saida. Posicione o formulario correspondente."###"Cred. Fiscal"###"Fatura"
   If Aviso(STR0003,STR0004,{STR0005,STR0006}) == 1 //Eh Credito Fiscal
	  If dbSeek(cFilial+"01"+"0",.T.)
	     cRet  := Substr(SX5->X5_CHAVE,1,3)
	  EndIf
   Else   //Eh Fatura
	  If dbSeek(cFilial+"01"+"1",.T.)
	     cRet  := Substr(SX5->X5_CHAVE,1,3)
	  EndIf
   EndIf
Else
	DbSelectArea("PE8")
	DbSetorder(1)
	If DbSeek(xFilial("PE8")+cRotina)
		If !Empty(PE8->PE8_SERIE)
			cRet := PE8->PE8_SERIE
		EndIf
	EndIf
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Guatemala - Busca as series de credito ou contado            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cPaisLoc == "GUA"

   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ	ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
   //ณ Retorna "" para fatura manual, senao retorna "NF" caso seja fatura normal.ณ
   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   If _lNFManual
      cRet  := ""
   Else
      cRet  := Padr(Tabela("AB",PadR("NF",6)),3)
   EndIf   

Endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Nicaragua  - Busca as series de ticket, credito e contado.                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cPaisLoc == "NIC"

	If nCheck == 2  // Se for Ticket
   		cRet := (SM0->M0_CODFIL + "T")
 	Else
 		DbSelectArea("SE4")
 		DbSetOrder(1)
 		DbSeek(xFilial("SE4")+SA1->A1_COND)
 		If SE4->E4_CORRENT == "S"   // Se for fatura de cr้dito
	   		cRet := (SM0->M0_CODFIL + "C")
   		Else   // Se for fatura เ vista (contado)
   			cRet := (SM0->M0_CODFIL + "F")
	   	Endif
	Endif		   
Endif


RestArea(aArea)

Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ SERIEGUA บ Autor ณ  Ronaldo Ricardo   บ Data ณ  19/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Exibe a tela para escolha da serie que sera utilizada na   บฑฑ
ฑฑบ          ณ venda.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorna   ณ Serie da Nota que sera Utilizada                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Kodak                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

/*
Static Function SerieGUA(lCred)

Local _oDlgLojaNota
Local _cSerie := Space(3)

While .T.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Trata srie e numero da nota fiscal  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	// Srie/NF
	DEFINE MSDIALOG _oDlgLojaNota TITLE OemToAnsi(STR0001) From 10,30 To 17,58;		//"Numera็ใo Nota Fiscal"
	STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgLoja
	
	@ 1, 2 TO 30, 108 OF _oDlgLojaNota PIXEL
	
	@ 7, 20 SAY OemtoAnsi(STR0002) SIZE 22, 7 OF _oDlgLojaNota PIXEL		//"N.Fiscal"

	If lCred	
		@ 6, 40 MSGET _cSerie  PICTURE "!!!" VALID ExistCpo("SX5","AC"+"NFR"+_cSerie) F3 "K80" SIZE 15,10 OF _oDlgLojaNota PIXEL
	Else
		@ 6, 40 MSGET _cSerie  PICTURE "!!!" VALID ExistCpo("SX5","AC"+"NFO"+_cSerie) F3 "K90" SIZE 15,10 OF _oDlgLojaNota PIXEL	
	EndIf		
	
	DEFINE SBUTTON FROM 31,42 TYPE 1 ACTION _oDlgLojaNota:End() ENABLE OF _oDlgLojaNota
	
	DEFINE SBUTTON FROM 31,73 TYPE 2 ACTION _oDlgLojaNota:End() ENABLE OF _oDlgLojaNota
	
	ACTIVATE MSDIALOG _oDlgLojaNota CENTERED
	
	If !Empty(_cSerie) .And. ExistCpo("SX5","AC"+IIF(lCred,"NFR","NFO")+_cSerie)
		Exit
	EndIf
	
End

Return(IIF(lCred,"NFR","NFO")+_cSerie)		
*/
