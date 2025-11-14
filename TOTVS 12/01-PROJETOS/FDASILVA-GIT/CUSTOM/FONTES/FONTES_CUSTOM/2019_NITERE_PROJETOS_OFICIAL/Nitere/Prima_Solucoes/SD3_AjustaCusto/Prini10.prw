#INCLUDE "TOPCONN.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"

User Function Prini10()

Private cCadastro := "Cadastro de Movimentos INTERNOS"
Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
             {"Visualizar","AxVisual",0,2} ,;
             {"Alterar","U_XPrini11()",0,3} }

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
Private cString := "SD3"

MsgBox("ATENÇÃO. Esta rotina deve ser utilizada apenas para correção dos movimentos de INTERNOS Mes 07 e 08/ 2011") 


dbSelectArea("SD3")
dbSetOrder(1)
dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return()



User Function XPrini11()


Local nCustoMov	:= 0.0000 
private nOPCA   :=1

nCustoMov	:= SD3->D3_CUSTO1



DEFINE MSDIALOG oDlg3 TITLE OemToAnsi("AJUSTA CUSTO MOVIMENTO INTERNOS" )  From 10,0 To 20,050
@ 020,5 Say OemToAnsi("CUSTO MOVIMENTO") Size 50,8
@ 020,062 Get nCustoMov	PICTURE "@E 99,999,999.9999" SIZE 58,08
ACTIVATE DIALOG oDlg3 ON INIT EnchoiceBar(oDlg3,{||oDlg3:End() },{||NOPCA:=2,oDlg3:End() }) CENTERED
If nOPCA==2
   Return(.T.)
Endif

RecLock( "SD3", .F. )
Replace SD3->D3_CUSTO1 With nCustoMov
SD3->( msUnlock() )
//nOPCA	:= 2
//oDlg3:End()

Return(.F.)
