#INCLUDE "KEXA902.ch"
#include "PROTHEUS.CH"
#include "FILEIO.CH"

Function Kexa902()

   Local   cOpcao := " "          // Op‡ao escolhida pelo usu rio´
   Local   _lPontos := GetNewPar("MV_MICTPTO",.T.)	//Parametro dos pontos de get's do Microterminal

   DbSelectArea("PA1") 
   DbSetOrder(1)
   Public _xPA1 := xFilial("PA1")

   DbSelectArea("PA2") 
   DbSetOrder(1)
   Public _xPA2 := xFilial("PA2")

   DbSelectArea("PA5")
   DbSetOrder(1)
   Public _xPA5 := xFilial("PA5")

   DbSelectArea("PA7")
   DbSetOrder(1)
   Public _xPA7 := xFilial("PA7")
   
   DbSelectArea("PB5") 
   DbSetOrder(1)
   Public _xPB5 := xFilial("PB5") 

   DbSelectArea("PB7")
   DbSetOrder(1)
   Public _xPB7 := xFilial("PB7") 

   DbSelectArea("PB8")
   DbSetOrder(1)
   Public _xPB8 := xFilial("PB8")

   DbSelectArea("PC6")
   DbSetOrder(1)
   Public _xPC6 := xFilial("PC6") 
   
   DbSelectArea("SA1")
   DbSetOrder(1)
   Public _xSA1 := xFilial("SA1") 

   DbSelectArea("SA3")
   DbSetOrder(1)
   Public _xSA3 := xFilial("SA3") 
                                  
   DbSelectArea("SB0")
   DbSetOrder(1)
   Public _xSB0 := xFilial("SB0") 
   
   DbSelectArea("SB1")
   DbSetOrder(1)
   Public _xSB1 := xFilial("SB1") 

   DbSelectArea("SL1")
   DbSetOrder(1)
   Public _xSL1 := xFilial("SL1")  

   DbSelectArea("SL2")
   DbSetOrder(1)
   Public _xSL2 := xFilial("SL2")   

   DbSelectArea("SL4") 
   DbSetOrder(1)
   Public _xSL4 := xFilial("SL4") 

   DbSelectArea("SF4") 
   DbSetOrder(1)
   Public _xSF4 := xFilial("SF4") 

   DbSelectArea("SLK") 
   DbSetOrder(1)
   Public _xSLK := xFilial("SLK") 

   //Cria Variaveis especificas de localizacoes
   Private aImpsSL1 := {} //Arrays de Impostos Variaveis
   Private aImpsSL2 := {}
   Private nImpVarDisc := 0 //Total dos impostos variaves Discriminados
   Private nImpVarIncl := 0 //Total dos impostos variaves Incluidos 
   Private nImpTmpDisc := 0 //Total dos impostos variaves Discriminados - Consulta
   Private nImpTmpIncl := 0 //Total dos impostos variaves Incluidos - Consulta
   
	//Retira os pontos nos Get's do Microterminal
	If !_lPontos
		TERGETFILL(.F.)	
	EndIf
	
   While .T.
 	   cOpcao := Menu()
       If AllTrim(Upper(cOpcao)) == "C"
//          KEXA902A()
			KEXA902E("C")
       ElseIf AllTrim(Upper(cOpcao)) == "P"
//          KEXA902B()
			KEXA902E("P")
	    ElseIf Alltrim(Upper(cOpcao)) == "O"
		    KEXA902C()
	    ElseIf Alltrim(Upper(cOpcao)) == "R"
		    KEXA902D()
	    Else
	  	    NaoDisp()
	    EndIf
	    cOpcao := " "
	    TerIsQuit()
   End

Return Nil

Static Function Menu()

   Local cOpcao := Space(01)
   TerCls()
   TerCBuffer()  
   TerSay(00,00,STR0001) //"Captacao  Precificacao  Orcamento  pReco"
   While !(Alltrim(Upper(cOpcao)) $ "CPORL")
	  cOpcao := TerInkey(0)
	  TerIsQuit()    // verifica se o servidor do microterminal esta tentando finalizar o microterminal
   End

Return cOpcao

Static Function NaoDisp()

   TerCls()
   TerCBuffer()
   TerSay(00,00,STR0002) //"Opcao nao disponivel..."
   TerInkey(0)

Return nil

Function K902_Limpa(_nLinha)

   TerSay(_nLinha,00,"                                        ")

Return nil