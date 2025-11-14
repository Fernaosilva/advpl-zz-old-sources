#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.CH"  



User Function FCI001

//oBrowse := FWMBrowse():New() 
//oBrowse:SetAlias('CFD') 
//oBrowse:SetDescription('Ficha Controle Importação') 
//oBrowse:Activate()

Private cPerg   := "1"
Private cCadastro := "Cadastro de . . ."

Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
             {"Visualizar","AxVisual",0,2} }

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

Private cString := "CFD"

dbSelectArea("CFD")
dbSetOrder(1)

cPerg   := "1"

Pergunte(cPerg,.F.)
SetKey(123,{|| Pergunte(cPerg,.T.)}) // Seta a tecla F12 para acionamento dos parametros

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Set Key 123 To // Desativa a tecla F12 do acionamento dos parametros
Return()



