#INCLUDE "TOPCONN.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"

User Function Prini20()

Private cCadastro := "Cadastro de Movimentos SAIDAS"
Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
             {"Visualizar","AxVisual",0,2} ,;
             {"Alterar","U_XPrini21()",0,3} }

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
Private cString := "SD2"

MsgBox("ATENÇÃO. Esta rotina deve ser utilizada apenas para correção dos movimentos de SAIDAS Mes 07 e 08/ 2011") 


dbSelectArea("SD2")
dbSetOrder(1)
dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return()



User Function XPrini21()


Local nCustoMov	:= 0.0000 
private nOPCA   :=1

nCustoMov	:= SD2->D2_CUSTO1



DEFINE MSDIALOG oDlg3 TITLE OemToAnsi("AJUSTA CUSTO MOVIMENTO SAIDAS" )  From 10,0 To 20,050
@ 020,5 Say OemToAnsi("CUSTO MOVIMENTO") Size 50,8
@ 020,062 Get nCustoMov	PICTURE "@E 99,999,999.9999" SIZE 58,08
ACTIVATE DIALOG oDlg3 ON INIT EnchoiceBar(oDlg3,{||oDlg3:End() },{||NOPCA:=2,oDlg3:End() }) CENTERED
If nOPCA==2
   Return(.T.)
Endif

RecLock( "SD2", .F. )
Replace SD2->D2_CUSTO1 With nCustoMov
SD2->( msUnlock() )
//nOPCA	:= 2
//oDlg3:End()

Return(.F.)
