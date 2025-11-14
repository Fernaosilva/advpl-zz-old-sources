#include "FiveWin.ch"
Function CHABS()
Local oDlgEsp
Local cProduto := Space(15) 
Local cEstrutura := Space(6)
Local cEndereco := Space(15)

DEFINE MSDIALOG oDlgEsp TITLE OemToAnsi("Abastecimento...") FROM 10.5,12 to 32,67
	@ 02,  2 TO 65,215 LABEL ""																				OF oDlgEsp PIXEL
	@ 11,  9 SAY "Estrutura "																	SIZE 41, 9		OF oDlgEsp PIXEL
	@ 24,  9 SAY "Endereco  "																	SIZE 41, 9		OF oDlgEsp PIXEL
	@ 36,  9 SAY "Produto "																	SIZE 45, 9		OF oDlgEsp PIXEL
  
	@ 11, 55 MSGET cEstrutura							SIZE 30, 9		OF oDlgEsp PIXEL F3 "DC8"
	@ 24, 55 MSGET cEndereco		                  								SIZE 30, 9		OF oDlgEsp PIXEL
	@ 36, 55 MSGET cProduto	Picture "@!"	VALID ExistCPO("SB1",cProduto)	SIZE 50, 9		OF oDlgEsp PIXEL F3 "SB1"
   
	DEFINE SBUTTON FROM 145,140 TYPE 1 ACTION (P_DlgxAbastecer(cEstrutura,cEndereco,cProduto,1)) ENABLE OF oDlgEsp
	DEFINE SBUTTON FROM 145,175 TYPE 2 ACTION (oDlgEsp:End()) ENABLE OF oDlgEsp
ACTIVATE MSDIALOG oDlgEsp CENTERED
Return NIL