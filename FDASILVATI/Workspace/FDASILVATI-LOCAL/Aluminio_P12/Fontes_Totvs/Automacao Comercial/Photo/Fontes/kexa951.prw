	#INCLUDE "FiveWin.ch"        
#INCLUDE "KEXA951.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ                                                
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXA951	³ Autor ³  Almeida         	  ³ Data ³ 09.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Clientes selecionados para Mala Direta        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXA951(void)							                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Krms      								                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºAlteracao ³ Priscila Prado  - 24/11/04                                 º±±
±±º			 ³ Adaptado para Nicaragua pelo fato de ter que aparecer nome º±±
±±º          ³ comercial ou inves de nome fantasia.                       º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXA951()    


LOCAL cDesc1     := STR0001 // "Imprime a rela‡„o dos clientes selecionados para Mala Direta"
LOCAL cDesc2     := ""
LOCAL cDesc3     := ""

PRIVATE wnrel    := "KEXA951" 
PRIVATE tamanho  := "M"
PRIVATE cString  := "SA1"
PRIVATE titulo   := STR0002 //"Relatorio Clientes para Mala Direta"
PRIVATE nLastKey := 0      
//		#define STR0003 "Zebrado"
//		#define STR0004 "Administracao"
PRIVATE aReturn  := {STR0003, 1, STR0004, 1, 2, 1, "",1 }
PRIVATE nomeprog := "KEXA951"
//		#define STR0005 "Por Ordem de Cliente e Loja"
//		#define STR0006 "Por Nome Fantasia"
//		#define STR0007 "Por Estado e Cidade"
//		#define STR0008 "Data de Ultima Compra"
//		#define STR0009 "Vencimento dos Pontos"
PRIVATE aOrd	  := {STR0005,;
                      (Iif(cPaisLoc == "NIC", "Por Nombre Comercial",STR0006)),; //"Por Nome Comercial"
                      STR0007,;
                      STR0008,;
                      STR0009}
           
   
wnrel := SetPrint(cString,wnrel,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho,,.F.)

If nLastKey == 27
	Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
End

RptStatus({|lEnd| LJR070Imp(@lEnd,wnRel,cString)},Titulo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjR070IMP³ Autor ³ Mario Angelo			  ³ Data ³ 08.05.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Mapa de Vendas										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LJR070Imp(lEnd,wnRel,cString)
       
Local cIndSA1     := ""
Local nIndSA1     := 0
Private cIndex    := ""
Private cCond     := ""
Private li 		   := 80
Private m_pag   	:= 1
Private Cabec1    := STR0010   //    #define STR0010 "CLIENTE LJ NOME REDUZ           MUNICIPIO       UFF ULT.COMPRA      TELEFONE         CONTATO SALD.PTOS FID. VENC.PTOS     SALD.DUP."     
Private Cabec2    := ""
Private nOrdem    := aReturn[8]
Private nTipo     := If(aReturn[4]==1,15,18)
Private nTotReg   := 0                     


titulo   := STR0002 //"Relatorio Clientes para Mala Direta"
IF nOrdem = 1
	cIndex:= "A1_FILIAL+A1_MALADIR+A1_COD+A1_LOJA"
	titulo+= " - "+STR0005  //Por Codigo do Cliente e Loja"
Elseif nOrdem = 2
	cIndex:= "A1_FILIAL+A1_MALADIR+A1_NREDUZ"
	titulo+= " - "+STR0006  //Por Nome Fantasia"
Elseif nOrdem = 3
	cIndex:= "A1_FILIAL+A1_MALADIR+A1_MUN+A1_EST"
	titulo+= " - "+STR0007  //Por Estado e Cidade"
Elseif nOrdem = 4
	cIndex:= "A1_FILIAL+A1_MALADIR+DTOS(A1_ULTCOM)"
	titulo+= " - "+STR0008  //Data de Ultima Compra"
Elseif nOrdem = 5
	cIndex:= "A1_FILIAL+A1_MALADIR+DTOS(A1_DTVALFI)"
	titulo+= " - "+STR0009  //Vencimento dos Pontos"
Endif
  
                                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para SL1					   		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndSA1:= CriaTrab(nil,.f.)

DbSelectArea("SA1")
DbSetorder(1)
//		#define STR0011 "Aguarde Gerando Arquivo"
IndRegua("SA1",cIndSA1,cIndex,,,STR0011)
nIndSA1:= RetIndex("SA1")
dbSelectArea("SA1")
#IFNDEF TOP
	dbSetIndex(cIndSA1+OrdBagExt())
#ENDIF
dbSetOrder(nIndSA1+1)
Count To nTotReg For SA1->A1_MALADIR == "S"


If nTotReg == 0
   Set Device To Screen
	//	#define STR0012 "Relatorio nao possui itens a serem impressos.."
   MsgInfo(STR0012)
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os indices                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RetIndex("SA1")
	Set Filter To
	dbGoTop()
	Ferase(cIndSA1+OrdBagExt())
	Return
End
SetRegua(nTotReg)


dbSelectArea("SA1")
DbGotop()
Dbseek(xFilial("SA1")+"S")
While !Eof() .And.  xFilial("SA1")+"S" == (SA1->A1_FILIAL+SA1->A1_MALADIR)

	IncRegua()

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEnd
		//#define STR0013 "*** CANCELADO PELO OPERADOR ***"
		@ Lin,00 PSAY STR0013
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If li > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		li := 8
	Endif
	//           1         2         3         4         5         6         7         8         9        10        11        12        13
	// 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//"CLIENTE LJ NOME REDUZ           MUNICIPIO       UFF ULT.COMPRA      TELEFONE         CONTATO SALD.PTOS FID. VENC.PTOS     SALD.DUP.     
	//  XXXXXX XX XXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXX  XX 99/99/99 XXXXXXXXXXXXXXX XXXXXXXXXXXXXXX  9,999,999,999 99/99/99 999,999,999.99
	
	@ li,1         PSay SA1->A1_COD
	@ li,PCOL()+1 PSay SA1->A1_LOJA
	@ li,PCOL()+1 PSay SA1->A1_NREDUZ
	@ li,PCOL()+1 PSay SA1->A1_MUN
	@ li,PCOL()+2 PSay SA1->A1_EST           
	@ li,PCOL()+1 PSay SA1->A1_ULTCOM
	@ li,PCOL()+1 PSay SA1->A1_TEL
	@ li,PCOL()+1 PSay SA1->A1_CONTATO
	@ li,PCOL()+1 PSay SA1->A1_PTATUFI  Picture "@E 999,999,999"
	@ li,PCOL()+2 PSay SA1->A1_DTVALFI
	@ li,PCOL()+2 PSay SA1->A1_SALDUP   Picture "@E 999,999,999.99"
	
	li := li + 1 // Avanca a linha de impressao
	
	SA1->(DbSkip())
	
Enddo


Set Filter To
Ferase( cIndSA1 + OrdBagExt())
RetIndex("SA1")

If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	ourspool(wnrel)
Endif
MS_FLUSH()

Return Nil