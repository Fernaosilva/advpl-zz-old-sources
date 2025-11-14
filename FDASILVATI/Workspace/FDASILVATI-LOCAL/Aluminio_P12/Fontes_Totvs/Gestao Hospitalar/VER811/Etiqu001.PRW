/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³rdmake	 ³ Etiq001  ³ Autor ³ Wilson Keller         ³      ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de impressao de etiquetas codigo de Barras          ³±±
±±³          ³ Codigo formado pelo Numero sequencial do Microsiga e o     ³±±
±±³          ³ personalisado pelo cliente                                 ³±±                      			
±±³          ³ SB8->B8_NUMLOTE + SB8->B8_LOTECTL               			  ³±±
±±³          ³ O Campo B8_LOTECTL nao pode ultrapassar o tamanho de 8(chr)³±±
±±³          ³ Ver programa ESTA003 que cria o SB8->B8_LOTECTL            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utiliza   ³Cliente Hospital Santana                         			  ³±±
±±³          ³                                                 			  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

user function Etiq001()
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

DbSelectArea("SB1")
DBSetOrder(1)
If !DbSeek(xFilial("SB1")+ALLTRIM(MV_PAR01))
   MsgStop("Produto nao EXISTE, verifique se o codigo está correto","ATENCAO")
   Return
Endif

//DbSelectArea("SB8")
//DBSetOrder(2)
//If !DbSeek(xFilial("SB8")+ALLTRIM(MV_PAR02)+ALLTRIM(MV_PAR01))
//      MsgStop("Numero de lote nao existe para este produto, verifique se o numero está correto","ATENCAO")
//      Return
//Endif

MSCBPRINTER("S400","LPT1",,,.f.,,,,) //Seta tipo de impressora no padrao ZPL
//'MSCBLOADGRF("C:\!LOGOHS.GRF") //Carrega o logotipo para impressora

cDesc := SB1->B1_DESC
cProduto := SB8->B8_PRODUTO
// Alteracao efetuada conforme solicitacao pelo Sr.Orfeu       
// cLote    := SB8->B8_LOTECTL 
cLote       := SB8->B8_NUMLOTE+SUBSTR(SB8->B8_LOTECTL,1,6)   
dData       := SB8->B8_DTVALID

// Alteracao enviada pelo Jose Orfeu
//    cCodBar := "^FO000,007^BY2,1.0,120^BCN,120,Y,N,Y,N^FD"
// PARAMETROS ALTERADOS..:
// 1.. Coluna (000) 
// 2.. Linha (059)  e comprimento da barra 1
// 3..onde esta 1.0 ja alterado para 20 e nao fez diferenca
// 4.. tambem alterado e nao fez diferenca
// 5..parametro de largura do codigo de barras
// 6.. paramtetro de apresentacao do codigo abaixo da barra (s/n)
/*/ o restante so na tentativa e erro.
    cCodBar := "^FO000,059^BY1,1.0,120^BCN,50,N,N,Y,N^FD"
    cCodBar += ">8"  // FNC1
 	cCodBar += cLote // produto
/*/			
MSCBBEGIN(MV_PAR03,4) //Inicio da Imagem da Etiqueta 

    MSCBSAY(0,0,SUBSTR(cDESC,1,18),"N","C","018,010",.T.)
	MSCBSAY(0,2,"Cod."+cProduto,"N","C","018,010",.T.)
	MSCBSAY(0,5,"Valid:"+DTOC(dData),"N","C","018,10",.T.)                        
//    cCodBar := "^FO000,059^BY1,1.0,120^BCN,50,N,N,Y,N^FD"
//    cCodBar += ">8"  // FNC1
// 	cCodBar += cLote // produto
//	MSCBWRITE(cCodBar)
    MSCBSAYBAR(0,7,ALLTRIM(cLote),"N","C",050,.F.,.F.,.F.,,1,1,.F.,.F.,"1",.T.)

    MSCBSAY(30,0,SUBSTR(cDESC,1,18),"N","C","018,010",.T.)
	MSCBSAY(30,2,"Cod."+cProduto,"N","C","018,010",.T.)
	MSCBSAY(30,5,"Valid:"+DTOC(dData),"N","C","018,10",.T.)
//    cCodBar := "^FO030,059^BY1,1.0,120^BCN,50,N,N,Y,N^FD"
//    cCodBar += ">8"  // FNC1
// 	cCodBar += cLote // produto
//	MSCBWRITE(cCodBar)
    MSCBSAYBAR(30,7,ALLTRIM(cLote),"N","C",050,.F.,.F.,.F.,,1,1,.F.,.F.,"1",.T.)

    MSCBSAY(60,0,SUBSTR(cDESC,1,18),"N","C","018,010",.T.)
	MSCBSAY(60,2,"Cod."+cProduto,"N","C","018,010",.T.)
	MSCBSAY(60,5,"Valid:"+DTOC(dData),"N","C","018,10",.T.)
//    cCodBar := "^FO060,059^BY1,1.0,120^BCN,50,N,N,Y,N^FD"
//    cCodBar += ">8"  // FNC1
// 	cCodBar += cLote // produto
//	MSCBWRITE(cCodBar)	
    MSCBSAYBAR(60,7,ALLTRIM(cLote),"N","C",050,.F.,.F.,.F.,,1,1,.F.,.F.,"1",.T.)
    
MSCBEND() //Fim da Imagem da Etiqueta

MS_FLUSH()
Return 	

Static Function ValidPerg()
_sAlias := Alias()
DBSelectArea("SX1")
DBSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs := {}

AADD(aRegs,{cPerg,"01","Produto              ?","","","mv_ch1","C",15,0,0,"G","naovazio","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","SB1","","",""})
AADD(aRegs,{cPerg,"02","LOTE                 ?","","","mv_ch2","C",16,0,0,"G","naovazio","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","SB8","","",""})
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
