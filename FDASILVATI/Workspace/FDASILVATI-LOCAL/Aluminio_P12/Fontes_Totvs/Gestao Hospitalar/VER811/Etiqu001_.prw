/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³rdmake	 ³ Etiqu001 ³ Autor ³ Wilson Keller         ³      ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de impressao de etiquetas codigo de Barras          ³±±
±±³          ³ do cadastro de produtos                         			  ³±±
±±³          ³                                                 			  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

user function Etiqu001()
Local aAreaAnt    	:= GetArea()
Private cCop        := 0    // contador de numero de copias.
Private cProduto    := "" 
Private cLote       := ""

cPerg      := "ETIQ01"  // Nome da Pergunte
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


ValidPerg()  

IF !Pergunte(cPerg,.T.)               // Pergunta no SX1
   Return
Endif	


IF MsgYesNo("Deseja Emitir a Etiqueta ?","Etiqueta Zebra")
   MsgRun("Emitindo Etiqueta...", "Aguarde", {|| U_Etz01() })  
Endif       

RestArea(aAreaAnt)

Return

User Function Etz01()
Local cCmd

_cPorta := "COM2:9600,e,7,2"
cCmd    := "mode COM2:9600,e,7,2 >nul"
WinExec(cCmd)

DbSelectArea("SB8")
DBSetOrder(8)
If !DbSeek(xFilial("SB8")+MV_PAR02)
   MsgStop("Numero de Lote não localizado, verifique se o numero está correto","ATENCAO")
   Return
Endif
DbSelectArea("SB1")
DBSetOrder(1)
If !DbSeek(xFilial("SB1")+MV_PAR01)
   MsgStop("Produto não corresponde ao numero de lote, verifique se o numero está correto","ATENCAO")
   Return
Endif

// IndRegua("SB8",,,,,"Selecionando LOTE..." )

MSCBPRINTER("S300",_cPorta,,,.f.,,,,) //Seta tipo de impressora no padrao ZPL
'MSCBLOADGRF("C:\!LOGOHS.GRF") //Carrega o logotipo para impressora
//Seta Impressora (Zebra)
// ProcRegua(SC2->(RecCount()))
// IncProc("Imprimindo Etiqueta...")

cProduto := SB8->B8_PRODUTO
cLote    := SB8->B8_LOTECTL           
dData    := SB8->B8_DTVALID
		
MSCBBEGIN(mv_par02,4) //Inicio da Imagem da Etiqueta 

    'MSCBGRAFIC(03,0,"!LOGOHS") //Posiciona o logotio 
    MSCBSAY(10+,0,"CONTROLE DE LOTE","N","C","018,010",.t.) //Imprime Texto
	MSCBSAY(1+,3,cLote+"-"+DTOC(dData),"N","C","027,015",.t.)
//	MSCBSAY(1+,9,"Qtde : "+alltrim(str(MV_PAR03)),"N","C","027,015",.t.)
	MSCBSAYBAR(6+,15,AllTrim(cProduto),"N","C",10,.f.,.t.,,,3,2,.t.) //monta codigo de barras

/*    'MSCBGRAFIC(53,0,"!LOGOHS") //Posiciona o logotiPo 
    MSCBSAY(64+,0,"CONTROLE DE LOTE","N","C","018,010",.t.) //Imprime Texto
	MSCBSAY(55+,3,cProduto,"N","C","027,015",.t.)
//	MSCBSAY(55+,9,"Qtde : "+alltrim(str(MV_PAR03)),"N","C","027,015",.t.)
	MSCBSAYBAR(60+,15,AllTrim(cLote),"N","C",10,.f.,.t.,,,3,2,.t.) //monta codigo de barras

    'MSCBGRAFIC(53,0,"!LOGOHS") //Posiciona o logotiPo 
    MSCBSAY(64+,0,"CONTROLE DE LOTE","N","C","018,010",.t.) //Imprime Texto
	MSCBSAY(55+,3,cProduto,"N","C","027,015",.t.)
//	MSCBSAY(55+,9,"Qtde : "+alltrim(str(MV_PAR03)),"N","C","027,015",.t.)
	MSCBSAYBAR(60+,15,AllTrim(cLote),"N","C",10,.f.,.t.,,,3,2,.t.) //monta codigo de barras

*/


MSCBEND() //Fim da Imagem da Etiqueta

MS_FLUSH()
Return 	

Static Function ValidPerg()
_sAlias := Alias()
DBSelectArea("SX1")
DBSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs := {}
AADD(aRegs,{cPerg,"01","Produto              ?","","","mv_ch1","C",15,0,0,"G","naovazio","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","LOTE                 ?","","","mv_ch2","C",12,0,0,"G","naovazio","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Qtde de etiquetas    ?","","","mv_ch3","N",06,0,0,"G","naovazio","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

For I:=1 to Len(aRegs)
   If !DBSeek(cPerg+aRegs[i,2])
      RecLock("SX1",.T.)
      For j:=1 to Max(FCount(), Len(aRegs[i]))
         FieldPut(j,aRegs[i,j])
      Next
      MsUnlock()
   Endif
Next
DBSelectArea(_sAlias)

Return
