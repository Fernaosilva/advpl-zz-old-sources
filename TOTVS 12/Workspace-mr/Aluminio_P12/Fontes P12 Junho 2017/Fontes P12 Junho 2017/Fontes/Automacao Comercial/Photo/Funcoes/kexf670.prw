#include "Rwmake.ch"
/*
 ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Cliente     ³ KODAK               ³ Responsavel ³                       ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Coordenador ³ Anderson	           ³ Analista    ³ Ronaldo Ricardo       ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Programa ³KEXF670              ³ Data Inicio ³ 26-Setembro-2000         ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Objetivo ³ Baixar os componentes do Kit quando o mesmo nao for explodido³±±
 ±±³          ³ e a nota fiscal for cancelada.								 ³±± 
 ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF670()

Local aArea    := GetArea()
Local aAreaSL1 := SL1->(GetArea())
Local aAreaPA1 := PA1->(GetArea())
Local aAreaPA2 := PA2->(GetArea())
Local aAreaSE5 := SE5->(GetArea())
Local aAreaSB1 := SB1->(GetArea())

Local aColsClone := aCols
Local a,z,y,ni

Local _nX
Local _nVlrFid		 := 0

Private nPosEnvelo := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_ENVELO"}) 
Private nPosCliEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CLIENV"}) 
Private nPosLojEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOJENV"}) 
Private nPosQuant  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_QUANT"}) 
Private nPosProd   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRODUTO"}) 

Private nVlrLiq    := 0

Public  aItensGeral

Public _nSomaPto   := 0		//variavel que contem os pontos da Fidelidade
Public _lApliFid   := .F.	//variavel que controla se ja foi dado o premio da Fidelidade
Public _nPtoUtil   := 0		//pontos Utilizados na Fidelidade
Public _cCodFid    := Space(6)		//Codigo da Fidelidade utilizada na venda

//Se for o cliente padrao ou o cliente nao participe da Fidelidade sai da rotina
If !(SA1->A1_COD == SUBSTR(AllTrim(GetMv("MV_ORCLIPD")),1,6)) .And. SA1->A1_PARTIFI == "1"

   //Monta total da venda
	For _nX := 1 to Len(aCols)
		nVlrLiq := nVlrLiq + aCols[_nX][5]
	Next _nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o programa de Fidelidade	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aFidel := KEXA940(.F.)
	/*  Estrutura da matriz da Fidelidade
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³[1][pos1] -> utilizou premiacao (S/N) 	 										³
	³[1][pos2] -> tipo : P - percentual, V - valor, B - brinde 					³
	³[1][pos3] -> perc. de desconto, valor de desconto, cod. do brinde 		³
	³[1][pos4] -> quantidade do brinde 													³
	³[1][pos5] -> pontos desta premiacao 												³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	
	If !Empty(SL1->L1_CODFIDE)
		DbSelectArea("PE1")
		DbSetOrder(1)
		If DbSeek(xFilial("PE1")+SL1->L1_CODFIDE)
			_nVlrFid := PE1->PE1_PONTOS
		Endif
		DbSelectArea("SL1")
		RecLock("SL1",.F.)
		SL1->L1_CODFIDE := Space(6)
		MsUnlock()
	Endif
	
	//No cancelamento diminui os pontos do cliente
	_nSomaPto := _nSomaPto * (-1) + _nVlrFid
	
	//Atualiza dados da Fidelidade
	AtuFide(SL1->L1_SERIE,SL1->L1_DOC)
	
	//zera variaveis publicas
	_nSomaPto   := 0		//variavel que contem os pontos da Fidelidade
	_lApliFid   := .F.	//variavel que controla se ja foi dado o premio da Fidelidade
	_nPtoUtil   := 0		//pontos Utilizados na Fidelidade
	_cCodFid		:= Space(6)	
	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for o produto sinal e for pais diferente do Brasil nao atualizar o status do Envelope.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If Alltrim(aColsClone[1,nPosProd]) == Alltrim(GetMv("MV_SINAPRO")) .And. cPaisLoc <> "BRA"
//	Return
//Endif    ---- ESTE TRATAMENTO SERA FEITO INDIVIDUALMENTE POR CADA ITEM DO ACOLS MAIS ABAIXO

For ni := 1 to Len(aColsClone)
 	dbSelectArea("PB5")
	dbSetOrder(1)
	dbSeek(xFilial("PB5")+aColsClone[ni,nPosProd])	
	
	If Found() .And. Empty(aColsClone[ni,nPosEnvelo])		//Nao e Envelope
	
	   Do While !PB5->(Eof()) .And. PB5->PB5_CODKIT == aColsClone[ni,nPosProd]
	   
	      DbSelectArea("SB1")
	      DbSetOrder(1)
	      DbSeek(xFilial("SB1")+ PB5->PB5_CODPRO)
		   If B1_PROD == "P" 		//Baixa produtos
			   BxKit(PB5->PB5_CODPRO,IIF(PB5->PB5_FIXVAR == "V",aColsClone[ni,nPosQuant]*PB5->PB5_QUANT,PB5->PB5_QUANT) )
			   SD3Estoq(PB5->PB5_CODPRO,IIF(PB5->PB5_FIXVAR == "V",aColsClone[ni,nPosQuant]*PB5->PB5_QUANT,PB5->PB5_QUANT),.F.,.F.) 	// Gera SD3 para recomposicao de entradas/saidas									   
			Else						//Baixa estruturas
		      bEstru(PB5->PB5_CODPRO,IIF(PB5->PB5_FIXVAR == "V",aColsClone[ni,nPosQuant]*PB5->PB5_QUANT,PB5->PB5_QUANT) )
	      EndIf
	      
	      
	      DbSelectArea("PB5")
	      PB5->(DbSkip())
	      
	   EndDo
	   
	ElseIf Found() .And. !Empty(aColsClone[ni,nPosEnvelo])	.And. ;
		(Alltrim(aColsClone[ni][nPosProd]) # Alltrim(GetMV("MV_SINAPRO")) .Or. GetMV("MV_IMFISC") == "C")		//Trata cada item para ver se nao e um sinal 		//E Envelope
	
      Do While !PB5->(Eof()) .And. PB5->PB5_CODKIT == aColsClone[ni,nPosProd]
	        
		   DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial("SB1")+PB5->PB5_CODPRO)
			  
			If SB1->B1_PROD <> "R"  .And. SB1->B1_PROD <> "C"			//Nao e estornado porque o Envelope ja foi produzido
			   If SB1->B1_PROD == "P"		//Baixa produtos
				   BxKit(PB5->PB5_CODPRO,IIF(PB5->PB5_FIXVAR == "V",aColsClone[ni,nPosQuant]*PB5->PB5_QUANT,PB5->PB5_QUANT) )
				   SD3Estoq(PB5->PB5_CODPRO,IIF(PB5->PB5_FIXVAR == "V",aColsClone[ni,nPosQuant]*PB5->PB5_QUANT,PB5->PB5_QUANT),.F.,.F.) 	// Gera SD3 para recomposicao de entradas/saidas									   				   
				Else								//Baixa estruturas
		      	bEstru(PB5->PB5_CODPRO,IIF(PB5->PB5_FIXVAR == "V",aColsClone[ni,nPosQuant]*PB5->PB5_QUANT,PB5->PB5_QUANT) )
				EndIf
	      EndIf
		        
	      DbSelectArea("PB5")
	      PB5->(DbSkip())
	           
	   EndDo
	ElseIf !Found() .and. Empty(aColsClone[ni,nPosEnvelo])
		//	Explodiu o Kit ou NAO e' um Kit e NAO veio de um Envelope.
		//	O SIGALOJA PADRAO nao trata baixa de Estruturas. Portanto,
		//  estamos efetuando os estornos de estruturas abaixo. - Kelly.
		bEstru(aColsClone[ni,nPosProd],aColsClone[ni,nPosQuant])
	EndIf
	
Next ni

//Zerar aItensGeral
aItensGeral := {}
	
//Montar novamente aItensGeral
For z := 1 to Len(aColsClone)
    If !Empty(aColsClone[z][nPosEnvelo]) .And. ;
    	(Alltrim(aColsClone[z][nPosProd]) # Alltrim(GetMV("MV_SINAPRO")) .Or. GetMV("MV_IMFISC") == "C")		//Trata cada item para ver se nao e um sinal
       a := Ascan(aItensGeral,{ |x| Upper(x) == "E"+aColsClone[z][nPosEnvelo]+" - "+aColsClone[z][nPosCliEnv]+aColsClone[z][nPosLojEnv] } )
       If a = 0
          AADD(aItensGeral,"E" + aColsClone[z][nPosEnvelo] + " - " + aColsClone[z][nPosCliEnv] + aColsClone[z][nPosLojEnv])
       EndIf
    EndIf
Next z

//Verificar se exitem envelopes 
If Len(aItensGeral) >= 1
   For y := 1 to Len(aItensGeral)
      DbSelectArea("PA1")
      DbSetOrder(1)
      If DbSeek(xFilial("PA1")+SubStr(aItensGeral[y],2,10)+SubStr(aItensGeral[y],15,8) )
         RecLock("PA1",.F.)  //Grava Situacao no PA1
			PA1_FLGSTA := "O"
		   MsUnlock()
		   
		   //Apaga nota e serie do arquivo PA2
		   DbSelectArea("PA2")
		   DbSetOrder(1)
		   DbSeek(xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
		   Do While !PA2->(EOF()) .And. PA2->PA2_FILIAL == PA1->PA1_FILIAL .And. PA2->PA2_ENVELO == PA1->PA1_ENVELO ;
		   			.And. PA2->PA2_CLIENT == PA1->PA1_CODCLI .And. PA2->PA2_LOJA == PA1->PA1_LOJA
		   	RecLock("PA2",.F.)
		   	PA2->PA2_NOTA  := CriaVar("F2_DOC")		//Space(6)
		   	PA2->PA2_SERIE := CriaVar("F2_SERIE")		//Space(3)
		   	MsUnlock()		
		   	DbSelectArea("PA2")
		   	DbSkip()		
		   End			

/*		   
			//Grava no Historico do Envelope
         DbSelectArea("PA5")
         RecLock("PA5",.T.)   
         PA5->PA5_FILIAL := xFilial("PA5")
         PA5->PA5_ENVELO := PA1->PA1_ENVELO
         PA5->PA5_DATA   := dDataBase
         PA5->PA5_STATUS := "O"
         PA5->PA5_RESPON := SubStr(cUsuario,7,13)
         PA5->PA5_CLIENT := PA1->PA1_CODCLI
         PA5->PA5_LOJA   := PA1->PA1_LOJA
         MsUnlock()
*/
			GravaPA5(dDataBase,PA1->PA1_ENVELO,"O",SubStr(cUsuario,7,13),PA1->PA1_CODCLI,PA1->PA1_LOJA,xFilial("PA5"),Time())	         
         
      EndIf
   Next y
   aItensGeral := {}  //Zera aItensGeral
EndIf

RestArea(aAreaSL1)
RestArea(aAreaPA1)
RestArea(aAreaPA2)
RestArea(aAreaSE5)
RestArea(aAreaSB1)
RestArea(aArea)

Return