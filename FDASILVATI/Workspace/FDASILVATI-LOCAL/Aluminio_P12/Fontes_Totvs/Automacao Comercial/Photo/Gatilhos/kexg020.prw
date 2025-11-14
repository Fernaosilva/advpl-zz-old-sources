#INCLUDE "Rwmake.ch" 
#include "SIGA.CH"
#INCLUDE "KEXG020.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXG020   ºAutor  ³Cleber de L. Souza  º Data ³  07/25/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Gatilho para atualizar o campo de Preco do Produto        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Alterado ³Priscila Prado   - 19/11/04                                 ³±±
±±³          ³Alteracao para o brinde não influenciar no valor da venda   ³±±
±±³          ³Contempla Nicaragua.                                        ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXG020

Local   cArea    := Alias()
Local   cInd     := IndexOrd()
Local   nRec     := Recno()
Local   nPos1    := 0
Local   nPos2    := 0
Local   nPos3    := 0
Local   nPos4    := 0
Local   lKit     := .T.
Local   cProdAnt := ""
Local   nLin     := 0
Local   nQuant   := 0
Local   cFatKit  := GetMv("MV_FATKITS")
Local   aRet     := {}
Local   _nBkp
Local lUsaRolo   := GetNewPar("MV_KUSAROL",.F.)
Local cRolo		 := Space(10)
Local nZ         := 0
Local nI	 	 := 0
Local aAreaSX7 := SX7->(GetArea())

Private _lKitPromo := .F.
Private nTotal1    := CRIAVAR("PA2_VRUNIT")
Private cPromFat   := GetNewPar("MV_PROMFAT","N")    //Aplica promocao para clientes com faturamento em batch
Private cFunName   := Alltrim(FunName())
Private _aEnv:= {},nPos8,nPos9,nPos10,nPos11,cMaq,nPos12
Private nPos13

Public  lValida    := .T.
Public  nValQuan   := 0
Public  nValUni    := 0

//Isto foi feito para prever a digitacao rapida do codigo do produto, pois se fosse 
//digitado muito rapido o tamanho do campo ficava incorreto.
M->PA2_PRODUT := M->PA2_PRODUT + SPACE(15-LEN(M->PA2_PRODUT))

nNinicial := Len(Acols)

nPos1:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_PRODUT"})
nPos2:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_QUANT" })
nPos3:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_VRUNIT"})
nPos4:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "TOTAL"     })
nPos5:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_TIPO"})
nPos6:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_MARCA"})
nPos7:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_BRINDE"})
If Len(TamSX3("PA2_ROLO")) # 0
	nPos13 := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_ROLO"})
EndIf

If Alltrim(FunName()) == "KEXA161"
	nPos8 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA1_ENVELO"})
	nPos9	 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA1_CODCLI"})
	nPos10 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA1_LOJA"})
	nPos11   :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB8_NUMMAQ"})
	nPos12   :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "DESC"})
	cEnvelope := aCols[N,nPos8]
	cCodCli   := aCols[N,nPos9]
	cLoja		 := aCols[N,nPos10]
	cMaq	    := aCols[N,nPos11]
EndIf

If cFunName # "KEXA161"
	// ErB
	// Trata Reprecificacao
	// Durante o Processo de Reprecificacao nao pode alterar o Produto
	// nem deletar o mesmo.
	if cTipoi = "P" .AND. PA1->PA1_FLGSTA = "P"
		dbSelectArea("PA2")
		dbSetOrder(1)
		If MsSeek(xFilial("PA2") + cEnvelope + cCodCli + cLoja + STRZERO(N,2))
			if M->PA2_PRODUT#PA2->PA2_PRODUT
				M->PA2_PRODUT:=PA2->PA2_PRODUT
				//"O Codigo do Produto nao pode ser alterada durante o processo de Reprecificacao"
				MsgInfo(OemtoAnsi(STR003))
				RestArea(aAreaSX7)
				Return(.f.)
			Endif
		Endif
	Endif
EndIf

dbSelectArea("PB5")
dbSetOrder(1)
// Verifica se o produto e um kit e se pode explodir este kit.
If MsSeek(xFilial("PB5") + M->PA2_PRODUT) .AND. UPPER(cFatKit) == "S"			//Kit
	cProdAnt   := M->PA2_PRODUT
	nValQuan   := aCols[N,nPos2]
	aMatrizNew := {}
	
	While cProdAnt == PB5->PB5_CODKIT .AND. PB5->PB5_FILIAL == xFilial("PB5")
		nValUni    := 0
		nTotal1    := 0
		cFixVar    := PB5->PB5_FIXVAR
		cRolo 	   := Space(10)
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		MsSeek(xFilial("SB1") + PB5->PB5_CODPRO)

		If cFunName$("KEXA160|KEXA161")
			If SB1->B1_PROD == "C"
				cRolo := InfRolo()
			EndIf
		EndIf
				
		dbSelectArea("SB0")
		dbSetOrder(1)
		If MsSeek(xFilial("SB0") + PB5->PB5_CODPRO)   //Verifica se possui preco cadastrado
		
			nValUni := VERTAB(2)	// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
									// 1 - Retorna o numero da Tabela que esta sendo utilizada
									// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
		Endif
		
		// Verifica se o Componente do kit tem preco
		// Caso nao tenha Permite o usuario informar o preco.
		If  nValUni = 0
			//"Digite o Preco de Tabela do Produto","Produto : " + PB5->PB5_CODPRO , @nValUni, "SALARIOS",
 			 If !LjGetPreco(STR001,STR002 + PB5->PB5_CODPRO , @nValUni, "SALARIOS",)
 			 	RestArea(aAreaSX7)
     			Return(.f.)
          Endif
		Endif
		
		//Aplica desconto do KIT
		nValUni := nValUni - (nValuni * (PB5->PB5_DESCON/100))
		
		If  cFunName$("KEXA160|KEXA161")
			
			aRet := KEXA640(PB5->PB5_CODPRO,IIF(UPPER(cFixVar) == "V",PB5->PB5_QUANT * nValQuan,PB5->PB5_QUANT),SA1->A1_COD,SA1->A1_LOJA,nValUni,.T.)
			
			If aRet[1,1] == "D" .OR. aRet[1,1] == "V" .OR. aRet[1,1] == "B"
				DelBrinde()  //Se ja existem brindes devem ser deletados
			EndIf
			
			If aRet[1,1] == "D" .OR. aRet[1,1] == "V"      //Se a promocao for de desconto ou preco
				nValUni := aRet[1,2]
			ElseIf  aRet[1,1] == "B"		//Se a promocao for de brinde
			
				//Adiciona o item antes do brinde. Para controle NUNCA adicionar o item apos o brinde
				AADD(aMatrizNew,{PB5->PB5_CODPRO,IIF(UPPER(cFixVar) == "V",PB5->PB5_QUANT * nValQuan,PB5->PB5_QUANT),nValUni,"",cRolo})			
				
				//Adiciona o brinde
				// aRet[1,3]  Produto
				// aRet[1,4]  Quantidade
				// aRet[1,2]  Preco
				IF cPaisLoc == "NIC"
					AADD(aMatrizNew,{aRet[1,3],aRet[1,4],0,"B"})
        		Else
					AADD(aMatrizNew,{aRet[1,3],aRet[1,4],aRet[1,2],"B"})
				Endif	
			EndIf
			
			//Se nao tiver brinde adiciona o item neste momento com o preco da promocao se houver
			If aRet[1,1] <> "B"
				AADD(aMatrizNew,{PB5->PB5_CODPRO,IIF(UPPER(cFixVar) == "V",PB5->PB5_QUANT * nValQuan,PB5->PB5_QUANT),nValUni,"",cRolo})			
			EndIf
			
		Else
			//Adiciona o item se nao for chamada da precificacao ou precificacao em lote
			AADD(aMatrizNew,{PB5->PB5_CODPRO,IIF(UPPER(cFixVar) == "V",PB5->PB5_QUANT * nValQuan,PB5->PB5_QUANT),nValUni,"",cRolo})			
		EndIf
						
		dbSelectArea("PB5")
		dbSkip()
	EndDo
	nY    := Len(aCols)
	For nZ:=1  to  Len(aMatrizNew)
		If !lKit
			AADD(aCols,Array(Len(aHeader)+1))
			nY         := Len(aCols)
			aCols[nY,Len(aHeader)+1] := .F.
		Else
			lKit       := .F.
		EndIF
		aCols[nY,nPos1] := aMatrizNew[nZ,1]
		aCols[nY,nPos2] := aMatrizNew[nZ,2]
		aCols[nY,nPos3] := aMatrizNew[nZ,3]
		aCols[nY,nPos5] := Space(3)
		aCols[nY,nPos6] := Space(3)
		nTotal1          := Round(aMatrizNew[nZ,2] * aMatrizNew[nZ,3],2)
		aCols[nY,nPos4] := ALLTRIM(STR(nTotal1,11,2))
		aCols[nY,nPos7] := IIF(Empty(aMatrizNew[nZ,4]),"",StrZero(nY-1,2))     // Brinde.
		aCols[nY,Len(aHeader)+1] := .F.		
		If Alltrim(FunName()) == "KEXA161"		
			aCols[nY,nPos8] := cEnvelope		//envelope
			aCols[nY,nPos9] := cCodCli		//cliente
			aCols[nY,nPos10]:= cLoja		//loja
			aCols[nY,nPos11]:= cMaq		//maquina
			aCols[nY,nPos12]:= 0			//desconto
		EndIf
		If Len(TamSX3("PA2_ROLO")) # 0		
			aCols[nY,nPos13] := IIF(Empty(aMatrizNew[nZ,4]),aMatrizNew[nZ,5],Space(10))
		EndIf
		_nBkp := n
		n := nY
		RunTrigger(2,nY,,,"PA2_PRODUT")
		RunTrigger(2,nY,,,"PA2_QUANT")
		n := _nBkp
		
		nY++
	Next nZ
	
	AjustaoGet(@nNinicial) // Necessita da variavel nNinicial
	
	//N := Len(aCols)
	//oGet:ForceRefresh()
	//oGet:Refresh()
	
Else		//Nao e Kit
	
	nValQuan  := aCols[N,nPos2]
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	If MsSeek(xFilial("SB1") + M->PA2_PRODUT)

		If cFunName$("KEXA160|KEXA161")
			If SB1->B1_PROD == "C"
				cRolo := InfRolo()
			EndIf
		EndIf
				
		dbSelectArea("SB0")
		dbSetOrder(1)
		If MsSeek(xFilial("SB0") + M->PA2_PRODUT)
			nValUni := VERTAB(2)	// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
									// 1 - Retorna o numero da Tabela que esta sendo utilizada
									// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
		Endif
		
		// Verifica se o Componente do kit tem preco
		If  nValUni = 0
			//"Digite o Preco de Tabela do Produto","Produto : " + M->PA2_PRODUT , @nValUni, "SALARIOS",
			If !LjGetPreco(STR001,STR002 + M->PA2_PRODUT , @nValUni, "SALARIOS",)
			RestArea(aAreaSX7)
            Return(.f.)
         Endif   
		Endif
		
		If  cFunName$("KEXA160|KEXA161")
			
			aRet := KEXA640(SB1->B1_COD,nValQuan,SA1->A1_COD,SA1->A1_LOJA,nValUni,.T.)
			
			If aRet[1,1] == "D" .OR. aRet[1,1] == "V" .OR. aRet[1,1] == "B"
				DelBrinde()		//Se ja existem brindes devem ser deletados
			EndIf
			
			If  aRet[1,1] == "D"	.OR. aRet[1,1] == "V"  	//Se a promocao for de desconto ou preco
				nValUni  := aRet[1,2]
			ElseIf  aRet[1,1] == "B"		//Se a promocao for de brinde
			
				//Adiciona o item antes do brinde. Para controle NUNCA adicionar o item apos o brinde
				AdItem(nValuni,nPos1,nPos2,nPos3,nPos4,nPos5,nPos6,nPos7,nPos8,nPos9,nPos10,nPos11,nPos12,nPos13,cRolo)
				
				//Adiciona o brinde
				AADD(aCols,Array(Len(aHeader)+1))
				nLin := Len(aCols)
				aCols[nLin,Len(aHeader)+1] := .F.
				aCols[nLin,nPos1] := aRet[1,3]  //Produto
				aCols[nLin,nPos2] := aRet[1,4]  //Quantidade
				If cPaisLoc == "NIC"  // Nicaragua
					aCols[nLin,nPos3] := 0  //Preco
				Else
					aCols[nLin,nPos3] := aRet[1,2]  //Preco
				Endif
				nTotal1           := Round(aCols[nLin,nPos2] * aCols[nLin,nPos3],2)
				aCols[nLin,nPos4] := ALLTRIM(STR(nTotal1,11,2))
				aCols[nLin,nPos7] := StrZero(N,2)	//"B"
				If Alltrim(FunName()) == "KEXA161"				
					aCols[nLin,nPos8] := cEnvelope		//envelope
					aCols[nLin,nPos9] := cCodCli		//cliente
					aCols[nLin,nPos10]:= cLoja		//loja
					aCols[nLin,nPos11]:= cMaq		//maquina				
					aCols[nLin,nPos12]:= 0			//desconto
				EndIf
				If Len(TamSX3("PA2_ROLO")) # 0		
					aCols[nLin,nPos13] := Space(10)
				EndIf 
			EndIf

			//Se nao tiver brinde adiciona o item neste momento com o preco da promocao se houver
			If aRet[1,1] <> "B"
				AdItem(nValuni,nPos1,nPos2,nPos3,nPos4,nPos5,nPos6,nPos7,nPos8,nPos9,nPos10,nPos11,nPos12,nPos13,cRolo)
			EndIf
			
		Else
			//Adiciona o item se nao for chamada da precificacao ou precificacao em lote
			AdItem(nValuni,nPos1,nPos2,nPos3,nPos4,nPos5,nPos6,nPos7,nPos8,nPos9,nPos10,nPos11,nPos12,nPos13,cRolo)
		EndIf
						
		AjustaoGet(@nNinicial) // Necessita da variavel nNinicial
		
	Else
		lValida := .F.
	EndIF
EndIF

//Recalculo do Total
nTotal := 0
If Alltrim(FunName()) # "KEXA161"	//Se nao for precificacao por lote soma o total do servico
	For nI := 1  to Len(aCols)
		If !Empty(aCols[nI,nPos4]) .AND. aCols[nI,Len(aHeader)+1] == .f.
			nTotal  := nTotal + Val(aCols[nI,nPos4])
		EndIf
	Next nI
Else	//Se for precificacao por lote soma quantidade de envelopes
	For nI := 1 to Len(aCols)
		If aCols[nI,Len(aHeader)+1] == .f.
			If Ascan(_aEnv, { |x| x[1] = aCols[nI,nPos8]+aCols[nI,nPos9]+aCols[nI,nPos10] } ) == 0
				AADD(_aEnv,{aCols[nI,nPos8]+aCols[nI,nPos9]+aCols[nI,nPos10]})
				nTotal := nTotal + 1
			EndIf
		EndIf
	Next nI
EndIf

ObjectMethod(oTotal,"SetText(nTotal)")

dBselectarea(cArea)
dBsetorder(cInd)
dBgoto(nRec)      

RestArea(aAreaSX7)
Return(lValida)  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Delbrinde ºAutor  ³Cleber de L. Souza  º Data ³  07/25/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Deleta o brinde cao seja reprecificacao.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DelBrinde()
     
Local x
//Verifica se ja existem brindes para este produto, caso
//exista, apaga o brinde incluindo um novo
For x := 1 to Len(aCols)
	If aCols[x][nPos7] == StrZero(N,2)
		//Deleta a linha do brinde
      aCols[x,Len(aHeader)+1] := .T.
		AjustaoGet(@nNinicial) // Necessita da variavel nNinicial      
	EndIf
Next x

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AdItem    ºAutor  ³Ronaldo Ricardo     º Data ³  07/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Adiciona o item no acols								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AdItem(nValuni,nPos1,nPos2,nPos3,nPos4,nPos5,nPos6,nPos7,nPos8,nPos9,nPos10,nPos11,nPos12,nPos13,cRolo)

aCols[N,nPos1]  := M->PA2_PRODUT
aCols[N,nPos3]  := nValUni
nTotal1          := Round(aCols[N,nPos2] * aCols[N,nPos3],2)
aCols[N,nPos4]  := ALLTRIM(STR(nTotal1,11,2))
aCols[N,nPos7]  := ""
aCols[N,Len(aHeader)+1] := .F.
If Alltrim(FunName()) == "KEXA161"
	aCols[N,nPos8] := cEnvelope		//envelope
	aCols[N,nPos9] := cCodCli		//cliente
	aCols[N,nPos10]:= cLoja		//loja
	aCols[N,nPos11]:= cMaq		//maquina
	aCols[N,nPos12]:= 0			//desconto
EndIf
If Len(TamSX3("PA2_ROLO")) # 0
	aCols[N,nPos13] := cRolo
EndIf

Return