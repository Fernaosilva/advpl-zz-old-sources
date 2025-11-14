#include 'protheus.ch'
#include 'parmtype.ch'

user function ZCADPMP()
	DbSelectArea("SHC")
	DbSetOrder(1)
	
	AxCadastro("SHC","Plano Mestre de Produção",.T.,.T.)
	
return