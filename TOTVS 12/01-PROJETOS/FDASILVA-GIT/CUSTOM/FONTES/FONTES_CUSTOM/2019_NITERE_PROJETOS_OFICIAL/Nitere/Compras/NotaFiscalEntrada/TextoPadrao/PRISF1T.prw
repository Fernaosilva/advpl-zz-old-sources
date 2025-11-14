#include "rwmake.ch"

              
User Function PRISF1T()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

private nOpcA
Private cCadastro := "Texto Fiscal"
Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
                     {"Texto Fiscal","U_PRFI257H",0,4}}

                   	
Private cDelFunc := ".T." 
Private cString := "SF1"
dbSelectArea("SF1")
dbSetOrder(1)
dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)
Return







User Function PRFI257H()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

private nOpcA

_NOTA  := SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA
//DbSeek(xFilial("SF1") + _NOTA)
cTexto11  := SF1->F1_TEXTP11
cTexto12  := SF1->F1_TEXTP12
cTexto13  := SF1->F1_TEXTP13
cTexto14  := SF1->F1_TEXTP14
cTexto15  := SF1->F1_TEXTP15
cTexto16  := SF1->F1_TEXTP16
cTexto17  := SF1->F1_TEXTP17
cTexto18  := SF1->F1_TEXTP18

// Informações  para Nota Fiscal Entrada Importação
cF1_DI_NUM  	:= SF1->F1_DI_NUM 
dF1_DTREG_D  	:= SF1->F1_DTREG_D	
cF1_LOCALN  	:= SF1->F1_LOCALN	
cF1_UFDESEM  	:= SF1->F1_UFDESEM	
dF1_DT_DESE  	:= SF1->F1_DT_DESE	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Interface                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE MSDIALOG oDlg3Win TITLE OemToAnsi("NFE Texto Fiscal  Doc. " + SF1->F1_DOC + "  Serie " + SF1->F1_SERIE + "   Fornecedor " + SF1->F1_FORNECE + "  Loja " + SF1->F1_LOJA)  From 10,0 To 40,080
@ 022,007  Get cTexto11 Size 239,10
@ 034,007  Get cTexto12 Size 239,10
@ 046,007  Get cTexto13 Size 239,10
@ 058,007  Get cTexto14 Size 239,10
@ 070,007  Get cTexto15 Size 239,10
@ 082,007  Get cTexto16 Size 239,10
@ 094,007  Get cTexto17 Size 239,10
@ 106,007  Get cTexto18 Size 239,10

@ 122,007  Say OemToAnsi("DI Numero") 				Size 70,8
@ 134,007  Say OemToAnsi("DI Data Registro")		Size 70,8
@ 146,007  Say OemToAnsi("DI Local Desembaraço")	Size 70,8
@ 158,007  Say OemToAnsi("DI UF Desembaraço")		Size 70,8
@ 170,007  Say OemToAnsi("DI Data Desembaraço")		Size 70,8

@ 122,062  Get cF1_DI_NUM 				Size 070,8
@ 134,062  Get dF1_DTREG_D				Size 070,8
@ 146,062  Get cF1_LOCALN				Size 170,8
@ 158,062  Get cF1_UFDESEM				Size 070,8
@ 170,062  Get dF1_DT_DESE				Size 070,8

ACTIVATE DIALOG oDlg3Win ON INIT EnchoiceBar(oDlg3Win,{||oDlg3Win:End() },{||nOpcA:=2,oDlg3Win:End() }) CENTERED

If nOpcA==2
   Return()
Endif

Confirma()
Return()



Static Function Confirma()

   RecLock( "SF1", .F. )
   Replace F1_TEXTP11  With  cTexto11
   Replace F1_TEXTP12  With  cTexto12
   Replace F1_TEXTP13  With  cTexto13
   Replace F1_TEXTP14  With  cTexto14
   Replace F1_TEXTP15  With  cTexto15
   Replace F1_TEXTP16  With  cTexto16
   Replace F1_TEXTP17  With  cTexto17
   Replace F1_TEXTP18  With  cTexto18
   Replace F1_DI_NUM   With  cF1_DI_NUM 
   Replace F1_DTREG_D  With  dF1_DTREG_D	
   Replace F1_LOCALN   With  cF1_LOCALN	
   Replace F1_UFDESEM  With  cF1_UFDESEM	
   Replace F1_DT_DESE  With  dF1_DT_DESE	
   SF1->( msUnlock() )

Return()


