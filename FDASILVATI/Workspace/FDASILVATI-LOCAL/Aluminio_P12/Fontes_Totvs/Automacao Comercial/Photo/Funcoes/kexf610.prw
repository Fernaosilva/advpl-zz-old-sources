#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXF610  บAutor  ณMarcos Farineli     บ Data ณ  28/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeta matriz aItensGeral para uso do KEXFA30 na venda balcao บฑฑ
ฑฑบ          ณ- possui comportamento semelhante aa KEXAF450                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS - LOJA010                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXF610()

Local  aArea := GetArea() // Integridade do ambiente

Public aItensGeral := {}
Public aItensPA2   := {}
Public lVabe       := .F.
Public nCredBalc   := 0          
Public aBalcItens  := {}   
Public nDescAlm    := 0    // Variavel responsavel p/ Acumulo do Sinal - Almeida
Public _nSomaPto   := 0		//variavel que contem os pontos da Fidelidade
Public _lApliFid   := .F.	//variavel que controla se ja foi dado o premio da Fidelidade
Public _nPtoUtil   := 0		//pontos Utilizados na Fidelidade
Public _cCodFid    := Space(6)		//Codigo da Fidelidade utilizada na venda
Public _nCheckTr := 1
Public _nValFid	 := 0		//valor do credito da Fidelidade                              
Public _cKcliente  := PadR(GetMv("MV_CLIPAD"),TamSx3("A1_COD")[1])		//variavel para controle se o cliente foi alterado
Public _cKloja     := PadR(GetMv("MV_LOJAPAD"),2)								//variavel para controle se o cliente foi alterado
Public _PrimDesc   := .T.  // Variavel responsavel para indicar se e a primeira vez
                            // que estou adicionando um item ao acols.  
Public _nKodCre    := 0		//variavel que contem o valor do credito do cliente que sera utilizado na venda
									//quando sinal maior que o envelope e MV_IMFISC $ "D/E"
Public _aBxEnve    := {}	//variavel que controla os envelopes que sera baixados como entregues
									//quando sinal maior que o envelope e MV_IMFISC $ "D/E"

Public _lLibCred   := .F.	//variavel para controla liberacao da venda para clientes reprovados na analise de credito

Public _cCodLib    := Space(5) // Guatemala - variavel para controlar a liberacao da venda para clientes caso seja diferente do padrao.

If !(Alltrim(FunName()) $ "LOJA020|LOJA021") // Nao deve Zerar os creditos caso esteja utilizando a 
	Public nCredito    := 0  // rotina de Trocas. - Kelly.
Endif

//Filtrar as moedas que aparecerem no combo
If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
	//	Somente aparecera a moeda 1
	aMoeda := {}
	Aadd(aMoeda,GetMV("MV_MOEDA1"))
    Public _lSinalMaior := .F.  //Verifica se o sinal eh maior que o valor do envelope precificado.
                               //Usado no KEXFA30	
EndIf

RestArea(aArea)    // Retorna o ambiente

Return(.T.)