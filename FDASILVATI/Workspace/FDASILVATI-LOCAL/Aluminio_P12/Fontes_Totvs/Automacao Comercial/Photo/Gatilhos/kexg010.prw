#INCLUDE "Rwmake.ch" 
#INCLUDE "KEXG010.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXG010   บAutor  ณCleber de L. Souza  บ Data ณ  07/25/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Gatilho para atualizar o campo de Total da aCols          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ DATA     ณ BOPS ณPrograd.ณALTERACAO                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ19/11/04  ณxxxxxxณPriscilaณAlteracao para o brinde nใo influenciar no  ณฑฑ
ฑฑณ          ณ      ณ        ณvalor da venda, loc. Nicaragua              ณฑฑ
ฑฑณ04/08/05  ณxxxxxxณMachima ณTroca da variavel cFunName por cNomeFuncao  ณฑฑ
ฑฑณ          ณ      ณ        ณdevido a alteracao no KEXA020A(BOPS 83660)  ณฑฑ
ฑฑณ05/09/05  ณ002982ณMagh M. ณVerifica se a variavel cNomeFuncao existe   ณฑฑ
ฑฑณ          ณFNC   ณ        ณcNomeFuncao foi declarada Private noKEXA020Aณฑฑ
ฑฑณ          ณ      ณ        ณe na precificacao em lote nao chama o KEXA0-ณฑฑ
ฑฑณ          ณ      ณ        ณ20A, logo a variavel nao existe.            ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXG010()

Local nValUni   := 0                   //Valor unitario do produto
Local nQuant    := M->PA2_QUANT        //Quantidade do produto
Local cFuncao   := Alltrim(FunName())  //Nome da funcao chamadora do menu
Local lRet      := .T.                 //Retorno da funcao
Local nI
Local aAreaSX7 := SX7->(GetArea())

Private nPos    := 0
Private nPos1   := 0
Private nPos2   := 0
Private nPos3   := 0
Private nPos4   := 0
Private nPos5   := 0
Private nPos6   := 0
Private nPos7   := 0
Private nPos8   := 0
Private nPos9   := 0
Private nPos10  := 0
Private nPos11  := 0
Private nPos12  := 0
Private nTotal1 := CriaVar("PA2_VRUNIT")
Private cVal
Private _aEnv   := {}

nPos := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "TOTAL"})
nPos1:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_VRUNIT"})
nPos2:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_PRODUT"})
nPos3:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_QUANT"})
nPos4:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "TOTAL"     })
nPos5:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_TIPO"})
nPos6:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_MARCA"})
nPos7:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_BRINDE"})
If cFuncao == "KEXA161"
	nPos8 	  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA1_ENVELO"})
	nPos9	  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA1_CODCLI"})
	nPos10 	  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA1_LOJA"})
	nPos11    := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB8_NUMMAQ"})
	nPos12    := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "DESC"})
	cEnvelope := aCols[n,nPos8]
	cCodCli   := aCols[n,nPos9]
	cLoja	  := aCols[n,nPos10]
	cMaq	  := aCols[n,nPos11]
EndIf

nNinicial := Len(Acols)

If Empty(aCols[n,nPos2])
	aCols[n,nPos1] := 0
	aCols[n,nPos2] := Space(15)
	RestArea(aAreaSX7)
	Return(lRet)
EndIF

If M->PA2_QUANT < 1
   M->PA2_QUANT := 1
   lRet         := .F.
EndIf

//Verifica promocao na precificacao
If lRet 
                      
    //Verifica se a variavel cNomeFuncao(declarada no KEXA020A) existe
	If TYPE("cNomeFuncao") <> "U"
        cFuncao  := cNomeFuncao 
    Endif
    
	If cFuncao$("KEXA160|KEXA161")		
		dbSelectArea("SB1")
		dbSetOrder(1)
		If MsSeek(xFilial("SB1") + aCols[n,nPos2])			
			dbSelectArea("SB0")   // posiciona b0 para buscar preco de tabela.
			dbSetOrder(1)
			If MsSeek(xFilial("SB0") + aCols[n,nPos2])				
				nValUni := VERTAB(2)		// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
				// 1 - Retorna o numero da Tabela que esta sendo utilizada
				// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
			EndIf			
			If  nValUni == 0
				//"Digite o Preco de Tabela do Produto","Produto : "
				If !LjGetPreco(STR001   ,STR002 + aCols[n,nPos2]   ,@nValUni   ,"SALARIOS")
					RestArea(aAreaSX7)
					Return(.F.)
				Endif
			Endif						
		EndIf		
		aRet := KEXA640(SB1->B1_COD   ,nQuant   ,SA1->A1_COD   ,SA1->A1_LOJA   ,;
		                  nValUni        ,.T.      )  		
		If aRet[1,1] == "D" .OR. aRet[1,1] == "V" .OR. aRet[1,1] == "B"
			DelBrinde()		//Se ja existem brindes devem ser deletados
		EndIf		
		If aRet[1,1] == "D"	.OR. aRet[1,1] == "V"  	//Se a promocao for de desconto ou preco
			nValUni  := aRet[1,2]
		ElseIf  aRet[1,1] == "B"		//Se a promocao for de brinde			
			//Adiciona o item antes do brinde. Para controle NUNCA adicionar o item apos o brinde
			AdItem(nValUni,nQuant)			
			//Adiciona o brinde
			AADD(aCols,Array(Len(aHeader)+1))
			nLin := Len(aCols)
			aCols[nLin,Len(aHeader)+1] := .F.
			aCols[nLin,nPos2] := aRet[1,3]  //Produto
			aCols[nLin,nPos3] := aRet[1,4]  //Quantidade
			If cPaisLoc == "NIC"
				aCols[nLin,nPos1] := 0      //Preco
			Else
				aCols[nLin,nPos1] := aRet[1,2]  //Preco
			Endif
			nTotal1            := Round(aCols[nLin,nPos1] * aCols[nLin,nPos3],2)
			aCols[nLin,nPos4] := ALLTRIM(STR(nTotal1,11,2))
			aCols[nLin,nPos7] := StrZero(n,2)	//"B"
			//			nNinicial			 := nLin
			If cFuncao == "KEXA161"
				aCols[nLin,nPos8] := cEnvelope		//envelope
				aCols[nLin,nPos9] := cCodCli		//cliente
				aCols[nLin,nPos10]:= cLoja		//loja
				aCols[nLin,nPos11]:= cMaq		//maquina
				aCols[nLin,nPos12]:= 0			//desconto
			EndIf
		EndIf		
		//Se nao tiver brinde adiciona o item neste momento com o preco da promocao se houver
		If aRet[1,1] <> "B"
			AdItem(nValUni,nQuant)
		EndIf		
		AjustaoGet(@nNinicial) // Necessita da variavel nNinicial		
	EndIf	
	nTotal1       := ROUND(M->PA2_QUANT * aCols[n,nPos1],2)
	aCols[n,nPos] := ALLTRIM(STR(nTotal1,11,2))	
	If cFuncao <> "KEXA161"	//Se nao for precificacao por lote soma o total do servico
		nTotal   := 0
		For nI   := 1  to Len(aCols)
			If !Empty(aCols[nI,nPos]) .AND. !aCols[nI,Len(aHeader)+1]
				nTotal      := nTotal + Val(aCols[nI,nPos])
			EndIf
		Next nI
	Else	//Se for precificacao por lote soma quantidade de envelopes
		For nI := 1 to Len(aCols)
			If !aCols[nI,Len(aHeader)+1]
				If Ascan(_aEnv, { |x| x[1] = aCols[nI,nPos3]+aCols[nI,nPos4]+aCols[nI,nPos5] } ) <> 0
					AADD(_aEnv,{aCols[nI,nPos3]+aCols[nI,nPos4]+aCols[nI,nPos5]})
					nTotal := nTotal + 1
				EndIf
			EndIf
		Next nI
	EndIf	
	ObjectMethod(oTotal,"SetText(nTotal)")
Endif             

RestArea(aAreaSX7)
Return (lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDelbrinde บAutor  ณCleber de L. Souza  บ Data ณ  07/25/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Deleta o brinde cao seja reprecificacao.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DelBrinde()

Local nX                    //Controle do loop

//Verifica se ja existem brindes para este produto, caso
//exista, apaga o brinde incluindo um novo
For nX := 1 to Len(aCols)
	If aCols[nX][nPos7] == StrZero(n,2)
		//Deleta a linha do brinde
        aCols[nX,Len(aHeader)+1] := .T.
		AjustaoGet(@nNinicial) // Necessita da variavel nNinicial      
	EndIf
Next nX

Return (NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAdItem    บAutor  ณRonaldo Ricardo     บ Data ณ  07/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Adiciona o item no acols								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AdItem(nValUni,nQuant)

Local cFuncao   := Alltrim(FunName())  //Nome da funcao chamadora do menu

aCols[n,nPos1]  := nValUni
aCols[n,nPos3]  := nQuant
nTotal1          := Round(aCols[n,nPos1] * aCols[n,nPos3],2)
aCols[n,nPos4]  := ALLTRIM(STR(nTotal1,11,2))
aCols[n,nPos7]  := ""
aCols[n,Len(aHeader)+1] := .F.
If cFuncao == "KEXA161"
	aCols[n,nPos8] := cEnvelope		//envelope
	aCols[n,nPos9] := cCodCli		//cliente
	aCols[n,nPos10]:= cLoja		    //loja
	aCols[n,nPos11]:= cMaq		    //maquina
	aCols[n,nPos12]:= 0			    //desconto
EndIf

Return (NIL)