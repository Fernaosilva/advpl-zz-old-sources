#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º M100Livr   º Autor º Nava            º Data º  13/07/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º        Programa de Geracao de Livro Fiscal para todos os Paises       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe   º M100Livr( aItemInfo, aLivro, nTaxa, cTipoMov )            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametrosº aItemInfo  - Impostos Variaveis do SD1 			          º±±
±±º           º aLivro     - Livros Fiscais            			          º±±
±±º           º nTaxa      - Taxa corrente da moeda     			      º±±
±±º           º cTipoMov   - Tipo Movimentacao         			          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno   º aLivro(array com os dados do livro fiscal)                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Localizacoes 							            	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º         Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramadorº Data   º BOPS º  Motivo da Alteracao                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Willian   º25/06/01ºxxxxxxº Desenvolvimento Inicial                   º±±
±±º           º        º      º                                           º±±
±±º Nava      º03/07/01ºxxxxxxº Reescrito o programa para todos os paises º±±
±±º			  º	       º	  º											  º±±
±±ºTiago Bizanº15/07/10ºxxxxxxº Gravação do tipo da alíquota (F3_TPALIQ) eº±±
±±º			  º	       º	  º	do campo exentas (F3_EXENTAS)localização  º±±
±±º			  º	       º	  º Venezuela								  º±±
±±º Ivan      º06/06/11ºxxxxxxº Feita a limpeza e correcao do livro fiscalº±±
±±º Haponczuk º	       º	  º	do Uruguai.                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M100Livr( aItemInfo, aLivro, nTaxa, cTipoMov, nSinal,dDataE )

Local nX, nY, nZ, nG
Local cCFO		  := ""
Local lGeraLivr	  := .T. // Define se deve gerar o livro ou nao
Local nPosValr, nPosAliq, nPosBase, nPosDesg, nPosCFO
Local aArea       := GetArea()
Local aImpostos   := {}
Local dDataEmis
Local nTotalImp   := 0
Local nMoedaValor := 0
Local nDecs       := MsDecimais(1)
Local nMoedaAux
Local aItDel
Local nPosTES := 0
Local aCopLvr := 0
Local alAreaX
Local alAreaY            
Local cConcept	 := ""
Local cMV_AGENTE := GetNewPar("MV_AGENTE","   ")
Local nTotalBase := 0

Private cGrpIra, cGrpIrpf
Private nE := 0
Private lMata143 := "MATA143" $ Upper(Funname()) .And. cpaisLoc=="ARG" .And. MaFisRet(,'NF_MOEDA')<>1 // A conversão da moeda na rotina MATA143(Despacho de Importação), está sendo realizado no fonte IMPXFIS. Apenas para a Argentina.

DEFAULT nSinal := 1

cTipo:=If(Type("cTipo")=="C",cTipo,"N")
cEspecie:=If(Type("cEspecie")=="C",cEspecie,"NF")
nTaxa:=If(Type("nTaxa")=="N",nTaxa,0)

nMoedaAux:=	If(Type("nMoedaNF")	=="N",nMoedaNf,If(Type("nMoedaCor")=="N",nMoedaCor,1))
cVenda      := IIF(Type("cVenda")!="U",cVenda,"NORMAL")

aImpostos	:= aItemInfo[6]

cNrLivro		:= SF4->F4_NRLIVRO
cFormula		:= SF4->F4_FORMULA

IF ExistBlock("M100L001")
	nTaxa := ExecBlock("M100L001")
ENDIF

IF !AtIsRotina("LOCXNF") .And. Upper(Substr(FunName(),1,4)) == "LOJA"
   cNFiscal  := SF1->F1_DOC
   cSerie    := SF1->F1_SERIE
	IF cVenda == "RAPIDA"
		aImpostos := {}
	ENDIF
ENDIF 

cNumero:=If(Type("cNFiscal")=="C",cNFiscal,"")
cSerie:=If(Type("cSerie")=="C",cSerie,"")

IF Empty( aLivro )
   aLivro := {{}}
	SX3->( DbSetOrder( 1 ) )
	SX3->( DbSeek( "SF3" ) )
	SX3->( DbEval({|| Aadd( aLivro[1], RTrim(X3_CAMPO) ) },;
	{|| (X3Uso(X3_USADO) .Or. (Substr(X3_CAMPO,1,9) $ "F3_BASIMP,F3_ALQIMP,F3_VALIMP,F3_RETIMP")) .AND. cNivel >= X3_NIVEL },;
	{|| X3_ARQUIVO=="SF3" } ) )
ENDIF

_IdxF01 := AScan( aLivro[1],{|x| x == "F3_VALCONT" } )
_IdxF02 := AScan( aLivro[1],{|x| x == "F3_NRLIVRO" } )
_IdxF03 := AScan( aLivro[1],{|x| x == "F3_FORMULA" } )
_IdxF04 := AScan( aLivro[1],{|x| x == "F3_ENTRADA" } )
_IdxF05 := AScan( aLivro[1],{|x| x == "F3_NFISCAL" } )
_IdxF06 := AScan( aLivro[1],{|x| x == "F3_SERIE"   } )
_IdxF07 := AScan( aLivro[1],{|x| x == "F3_CLIEFOR" } )
_IdxF08 := AScan( aLivro[1],{|x| x == "F3_LOJA"    } )
_IdxF09 := AScan( aLivro[1],{|x| x == "F3_ESTADO"  } )
_IdxF10 := AScan( aLivro[1],{|x| x == "F3_EMISSAO" } )
_IdxF11 := AScan( aLivro[1],{|x| x == "F3_ESPECIE" } )
_IdxF12 := AScan( aLivro[1],{|x| x == "F3_TIPOMOV" } )
_IdxF13 := AScan( aLivro[1],{|x| x == "F3_TPDOC"   } )
_IdxF14 := AScan( aLivro[1],{|x| x == "F3_TIPO"    } )
_IdxF15 := AScan( aLivro[1],{|x| x == "F3_CFO"     } )
_IdxF16 := AScan( aLivro[1],{|x| x == "F3_TES"     } )
_IdxF17 := Ascan( aLivro[1],{|x| x == "F3_NIT"     } ) 
_IdxF32 := AScan( aLivro[1],{|x| x == "F3_EXENTAS" } )
_IdxF33 := AScan( aLivro[1],{|x| x == "F3_FRETE"   } )
_IdxF34 := AScan( aLivro[1],{|x| x == "F3_VALMERC" } )
_IdxF35 := AScan( aLivro[1],{|x| x == "F3_MANUAL"  } )   
_IdxF36 := 0
If cPaisLoc == "URU"
	_IdxF36 := AScan( aLivro[1],{|x| x == "F3_GRPTRIB" } )
ElseIf cPaisLoc=="VEN"
	_IdxF36 := AScan( aLivro[1],{|x| x == "F3_TPALIQ" } )
ElseIf cPaisLoc=="EQU"
	_IdxF36 := AScan( aLivro[1],{|x| x == "F3_CONCEPT" } )
EndIf
_IdxF37 := AScan( aLivro[1],{|x| x == "F3_VALOBSE"  } )
//+---------------------------------------------------------------+
//¦ Busca informacoes nescessarias para o livro fiscal do Uruguai ¦
//+---------------------------------------------------------------+
If cPaisLoc == "URU"
	FGUruInf(aItemInfo)
EndIf

aItDel:=Array(Len(aLivro))
Afill(aItDel,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a regra para quebrar as linhas do livro fiscal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(cPaisLoc $ "MEX")

	nE := Len( aLivro )
	If cPaisLoc == "URU" .and. Posicione("SFC",2,xFilial("SFC")+SF4->F4_CODIGO,"FC_IMPOSTO")=="IRA"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quebra por tes e grupo do IRA ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nSinal > 0
			nE := IIf(_IdxF16 > 0 .And. _IdxF36 > 0 ,aScan( aLivro,{|x| AllTrim(x[_IdxF16]) == SF4->F4_CODIGO .And. AllTrim(x[_IdxF36]) == cGrpIra},2),nE)
		Else
			nE := IIf(_IdxF16 > 0 .And. _IdxF36 > 0 ,aScan( aLivro,{|x| AllTrim(x[_IdxF16]) == SF4->F4_CODIGO .And. AllTrim(x[_IdxF36]) == cGrpIra .Or. Empty(x[_IdxF36])},2),nE)
		EndIf
	ElseIf cPaisLoc == "EQU" .and. Posicione("SFC",1,xFilial("SFC")+AvKey(SF4->F4_CODIGO,"FC_TES"),"FC_IMPOSTO")=="RIR"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quebra por tes e conceito do RIR, caso o conceito em branco nao gera livro ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cConcept := FRetNDad(aItemInfo,"D1_CONCEPT","C7_CONCEPT")
		If Empty(cConcept)
			lGeraLivr:=.F.
		Else
			nE := IIf(_IdxF16 > 0 .And. _IdxF36 > 0 ,aScan(aLivro,{|x| AllTrim(x[_IdxF16]) == SF4->F4_CODIGO .And. Alltrim(x[_IdxF36]) == AllTrim(cConcept)},2),nE)
		EndIf
	ElseIf cPaisLoc == "COL" 	// Colombia: Quebra sempre por TES + CFO
		If Type("lVisualiza" )=="L" .And. lVisualiza
			cCFO := SD1->D1_CF
        Else
			If nSinal > 0
				If ReadVar() == "M->D1_TES"
					cCFO := SF4->F4_CF
				Else
					If ReadVar() == "M->D1_CF"
						cCFO	:= M->D1_CF 
					ElseIf Type("Acols") <> "U" .And. Len(aCols) > 0
						nPosCFO := aScan(aHeader,{|x| AllTrim(x[2])+" " == "D1_CF " })
						If nPosCFO > 0
							cCFO	:= aCols[aItemInfo[8]][nPosCFO]
						Else
							cCFO	:= SF4->F4_CODIGO
					    EndIf
				    Else
						cCFO := SD1->D1_CF
				    EndIf
				EndIf
			Else  // Estorna sempre usando CFO do aCols
				nPosCFO := aScan(aHeader,{|x| AllTrim(x[2])+" " == "D1_CF " })
				If nPosCFO > 0
					cCFO	:= aCols[aItemInfo[8]][nPosCFO]
				Else
					cCFO	:= SF4->F4_CODIGO
				EndIf
			EndIf
		EndIf
		nE := IIf(_IdxF16 > 0 .And. _IdxF15 > 0 ,aScan( aLivro,{|x| x[_IdxF16] == SF4->F4_CODIGO .And. x[_IdxF15] == cCFO},2),nE)
    Else
 		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quebra por TES, Bruno ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nE	:=	IIf(_IdxF16 > 0 .And. nE > 1 ,Ascan( aLivro ,{ |x| x[_IdxF16] == SF4->F4_CODIGO } ,2),nE)
	EndIf
	
	If lGeraLivr 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ nE < 2 significa que eh o primeiro ou que o TES escolhido nao existe no ARRAY ou que o Concepto escolhido nao existe no ARRAY ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nE < 2
			AAdd( aLivro, Array( Len( aLivro[1] ) ) )
			nE := Len(aLivro)
	 		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Bruno, Inicializar livro para nao mensagen de Nil no Protheus. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nZ	:=	1	To Len(aLivro[1])
				aLivro[nE][nZ]	:=	Criavar(aLivro[1][nZ])
			Next
			GeraLivr(@aLivro,cTipoMov,aItemInfo,dDataE,IIf(cPaisLoc=="COL",cCFO,))
		Endif
		If lMata143 // A conversão da moeda na rotina MATA143(Despacho de Importação), está sendo realizado no fonte IMPXFIS. Apenas para a Argentina.
			aLivro[nE,_IdxF01] += (aItemInfo[3] + aItemInfo[4] + aItemInfo[5])*nSinal
		Else
			If !(cPaisLoc $ "PTG|COL")
				aLivro[nE,_IdxF01] += (xMoeda( aItemInfo[3] + aItemInfo[4] + aItemInfo[5],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa )*nSinal)
			Endif
		EndIf
	EndIf
		
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o livro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGeraLivr

	If SF4->F4_CODIGO>"500"
		dDataEmis:=SF2->F2_EMISSAO
	Else     
		dDataEmis:=SF1->F1_EMISSAO      
	EndIf	

	FOR nX:=1 TO Len(aImpostos)
		If aImpostos[nX]<>Nil
			If aImpostos[nX,3] > 0.00 .or. cPaisLoc $ "COL"
				nPosBase:= Ascan( aLivro[1],{|x| x == "F3_BASIMP"+aImpostos[nX][17] } )
				nPosAliq:= Ascan( aLivro[1],{|x| x == "F3_ALQIMP"+aImpostos[nX][17] } )
				nPosValr:= Ascan( aLivro[1],{|x| x == "F3_VALIMP"+aImpostos[nX][17] } )
				nPosDesg:= Ascan( aLivro[1],{|x| x == "F3_DESGR"+aImpostos[nX][17] } )
				
				DO CASE
					CASE cPaisLoc == "MEX" .Or. cPaisLoc == "PTG"
						nE := Ascan( aLivro, { |x| ( x[nPosAliq] == aImpostos[nX,2] .OR. x[nPosAliq] == 0 ) .AND. ;
						IIF( _IdxF15 <> 0, x[_IdxF15] == SF4->F4_CF, .T. ) .AND. ;
						IIF( _IdxF16 <> 0, x[_IdxF16] == SF4->F4_CODIGO, .T. ) }, 2 )
					CASE cPaisLoc == "COL"
						nE := Ascan( aLivro, { |x| ( x[nPosAliq] == aImpostos[nX,2] .OR. x[nPosAliq] == 0 ) .AND. ;
						IIF( _IdxF15 <> 0, x[_IdxF15] == cCFO, .T. ) .AND. ;
						IIF( _IdxF16 <> 0, x[_IdxF16] == SF4->F4_CODIGO, .T. ) .AND. ;
						IIF( _IdxF17 <> 0, x[_IdxF17] == aItemInfo[7], .T. ) }, 2 )
				ENDCASE
				
				IF cPaisLoc $ "MEX COL PTG "
					IF nE == 0
						nE := Len(aLivro)+1
						AAdd(aLivro,Array(Len(aLivro[1])))
						FOR nY := 1 TO Len( aLivro[1] )
							aLivro[nE, nY] := Criavar( aLivro[1, nY] )
						NEXT nY
						IF nSinal<0
							Aadd(aItDel,.F.)
						ENDIF
						GeraLivr(@aLivro,cTipoMov,aItemInfo,dDataE,IIf(cPaisLoc=="COL",cCFO,))
					Endif
				ENDIF
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de moeda extrangeira, deve-se converter para moeda local³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				// A conversão da moeda na rotina MATA143(Despacho de Importação), está sendo realizado no fonte IMPXFIS. Apenas para a Argentina.					
				If lMata143
					nMoedaValor := aImpostos[nX,4] * nSinal
				Else
					nMoedaValor := xMoeda(aImpostos[nX,4],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa) * nSinal
				EndIf
				
				If nPosBase > 0	.And. nPosValr > 0 .And. nPosAliq > 0
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³         Tratamento específico para localizado PERU             ³
					//³  Abaixo são efetuados os cálculos do impostoso para comporem   ³
					//³ o livro fiscal												   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					
					If cPaisLoc $ "PER"
						alAreaX := SF4->(GetArea())
						alAreaY := SFC->(GetArea())
						nPosTES := Ascan( aLivro[1],{|x| x == "F3_TES" } )
						
						If aImpostos[nX][1] $ "IGV"
							DbSelectArea("SF4")
							DbSetOrder(1)
							If DbSeek(xFilial("SF4") + aLivro[nE,nPosTES])
								If (SF4->F4_CALCIGV <> "2" .And. SF4->F4_CALCIGV <> "3")
									aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,aLivro[nE,nPosBase]) + (xMoeda(aImpostos[nX,3],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
									aLivro[nE,nPosValr] := Iif(aLivro[nE,nPosValr]==Nil,0,aLivro[nE,nPosValr]) + nMoedaValor
									aLivro[nE,nPosAliq] := aImpostos[nX,2]
									If nPosDesg > 0
										aLivro[nE,nPosDesg] := aImpostos[nX,18]
									EndIf
									
									nTotalImp += aLivro[nE,nPosValr]
									
									//+---------------------------------------------------------------------+
									//¦Soma os impostos incidentes no campo F3_VALCONT.                     ¦
									//+---------------------------------------------------------------------+
									
									IF Substr(aImpostos[nX][5],2,1)=="1"
										aLivro[nE,_IdxF01] += nMoedaValor
									ELSEIF Substr(aImpostos[nX][5],2,1)=="2"
										aLivro[nE,_IdxF01] -= nMoedaValor
									ENDIF
									
									IF nSinal<0 .AND. nE>1
										IF aLivro[nE,nPosBase]<=0 .and. aLivro[nE,nPosValr]<=0
											aItDel[nE-1]:=.T.
										ENDIF
									ENDIF
								EndIf
							EndIf
						ElseIf aImpostos[nX][1] $ "PIV"
							
							If cTipoMov $ "V"
								
								DbSelectArea("SA1")
								DbSetOrder(1)
								If DbSeek(xFilial("SA1")+ aLivro[nE,_IdxF07] + aLivro[nE,_IdxF08])
									If SubStr(cMV_AGENTE,1,1) == "N" .And.  SA1->A1_AGENTE == "2"
										
										aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,aLivro[nE,nPosBase]) + (xMoeda(aImpostos[nX,3],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
										aLivro[nE,nPosValr] := Iif(aLivro[nE,nPosValr]==Nil,0,aLivro[nE,nPosValr]) + nMoedaValor
										aLivro[nE,nPosAliq] := aImpostos[nX,2]
										If nPosDesg > 0
											aLivro[nE,nPosDesg] := aImpostos[nX,18]
										EndIf
										
										nTotalImp += aLivro[nE,nPosValr]
										
										//+---------------------------------------------------------------------+
										//¦Soma os impostos incidentes no campo F3_VALCONT.                     ¦
										//+---------------------------------------------------------------------+
										
										IF Substr(aImpostos[nX][5],2,1)=="1"
											aLivro[nE,_IdxF01] += nMoedaValor
										ELSEIF Substr(aImpostos[nX][5],2,1)=="2"
											aLivro[nE,_IdxF01] -= nMoedaValor
										ENDIF
										
										IF nSinal<0 .AND. nE>1
											IF aLivro[nE,nPosBase]<=0 .and. aLivro[nE,nPosValr]<=0
												aItDel[nE-1]:=.T.
											ENDIF
										ENDIF
										
									EndIf
									
								EndIf
								
							ElseIf cTipoMov $ "C"
								
								DbSelectArea("SA2")
								DbSetOrder(1)
								If DbSeek(xFilial("SA2")+ aLivro[nE,_IdxF07] + aLivro[nE,_IdxF08])
									
									If SubStr(cMV_AGENTE,2,1) == "S" .And.  SA2->A2_AGENRET <> "1"
										
										aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,aLivro[nE,nPosBase]) + (xMoeda(aImpostos[nX,3],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
										aLivro[nE,nPosValr] := Iif(aLivro[nE,nPosValr]==Nil,0,aLivro[nE,nPosValr]) + nMoedaValor
										aLivro[nE,nPosAliq] := aImpostos[nX,2]
										If nPosDesg > 0
											aLivro[nE,nPosDesg] := aImpostos[nX,18]
										EndIf
										
										nTotalImp += aLivro[nE,nPosValr]
										
										//+---------------------------------------------------------------------+
										//¦Soma os impostos incidentes no campo F3_VALCONT.                     ¦
										//+---------------------------------------------------------------------+
										
										IF Substr(aImpostos[nX][5],2,1)=="1"
											aLivro[nE,_IdxF01] += nMoedaValor
										ELSEIF Substr(aImpostos[nX][5],2,1)=="2"
											aLivro[nE,_IdxF01] -= nMoedaValor
										ENDIF
										
										IF nSinal<0 .AND. nE>1
											IF aLivro[nE,nPosBase]<=0 .and. aLivro[nE,nPosValr]<=0
												aItDel[nE-1]:=.T.
											ENDIF
										ENDIF
										
									EndIf
									
								EndIf
								
							EndIf
							
						ElseIf aImpostos[nX][1] $ "DIG"
							
							If cTipoMov $ "V"
								
								DbSelectArea("SA1")
								DbSetOrder(1)
								If DbSeek(xFilial("SA1")+ aLivro[nE,_IdxF07] + aLivro[nE,_IdxF08])
									If SubStr(cMV_AGENTE,1,1) == "N" .And.  SA1->A1_AGENTE == "3"
										
										aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,aLivro[nE,nPosBase]) + (xMoeda(aImpostos[nX,3],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
										aLivro[nE,nPosValr] := Iif(aLivro[nE,nPosValr]==Nil,0,aLivro[nE,nPosValr]) + nMoedaValor
										aLivro[nE,nPosAliq] := aImpostos[nX,2]
										If nPosDesg > 0
											aLivro[nE,nPosDesg] := aImpostos[nX,18]
										EndIf
										
										nTotalImp += aLivro[nE,nPosValr]
										
										//+---------------------------------------------------------------------+
										//¦Soma os impostos incidentes no campo F3_VALCONT.                     ¦
										//+---------------------------------------------------------------------+
										
										IF Substr(aImpostos[nX][5],2,1)=="1"
											aLivro[nE,_IdxF01] += nMoedaValor
										ELSEIF Substr(aImpostos[nX][5],2,1)=="2"
											aLivro[nE,_IdxF01] -= nMoedaValor
										ENDIF
										
										IF nSinal<0 .AND. nE>1
											IF aLivro[nE,nPosBase]<=0 .and. aLivro[nE,nPosValr]<=0
												aItDel[nE-1]:=.T.
											ENDIF
										ENDIF
										
									EndIf
								EndIf
							ElseIf cTipoMov $ "C"
								DbSelectArea("SA2")
								DbSetOrder(1)
								If DbSeek(xFilial("SA2")+ aLivro[nE,_IdxF07] + aLivro[nE,_IdxF08])
									
									If SubStr(cMV_AGENTE,3,1) == "S" .And.  SA2->A2_AGENRET <> "1"
										
										aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,aLivro[nE,nPosBase]) + (xMoeda(aImpostos[nX,3],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
										aLivro[nE,nPosValr] := Iif(aLivro[nE,nPosValr]==Nil,0,aLivro[nE,nPosValr]) + nMoedaValor
										aLivro[nE,nPosAliq] := aImpostos[nX,2]
										If nPosDesg > 0
											aLivro[nE,nPosDesg] := aImpostos[nX,18]
										EndIf
										
										nTotalImp += aLivro[nE,nPosValr]
										
										//+---------------------------------------------------------------------+
										//¦Soma os impostos incidentes no campo F3_VALCONT.                     ¦
										//+---------------------------------------------------------------------+
										
										IF Substr(aImpostos[nX][5],2,1)=="1"
											aLivro[nE,_IdxF01] += nMoedaValor
										ELSEIF Substr(aImpostos[nX][5],2,1)=="2"
											aLivro[nE,_IdxF01] -= nMoedaValor
										ENDIF
										
										IF nSinal<0 .AND. nE>1
											IF aLivro[nE,nPosBase]<=0 .and. aLivro[nE,nPosValr]<=0
												aItDel[nE-1]:=.T.
											EndIf
										EndIf
										
									EndIf
									
								EndIf
								
								
							EndIf
							
						Else
							aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,aLivro[nE,nPosBase]) + (xMoeda(aImpostos[nX,3],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
							aLivro[nE,nPosValr] := Iif(aLivro[nE,nPosValr]==Nil,0,aLivro[nE,nPosValr]) + nMoedaValor
							aLivro[nE,nPosAliq] := aImpostos[nX,2]
							If nPosDesg > 0
								aLivro[nE,nPosDesg] := aImpostos[nX,18]
							EndIf
							
							nTotalImp += aLivro[nE,nPosValr]
							
							//+---------------------------------------------------------------------+
							//¦Soma os impostos incidentes no campo F3_VALCONT.                     ¦
							//+---------------------------------------------------------------------+
							
							IF Substr(aImpostos[nX][5],2,1)=="1"
								aLivro[nE,_IdxF01] += nMoedaValor
							ELSEIF Substr(aImpostos[nX][5],2,1)=="2"
								aLivro[nE,_IdxF01] -= nMoedaValor
							ENDIF
							
							IF nSinal<0 .AND. nE>1
								IF aLivro[nE,nPosBase]<=0 .and. aLivro[nE,nPosValr]<=0
									aItDel[nE-1]:=.T.
								ENDIF
							ENDIF
							
						EndIf
						RestArea(alAreaX)
						RestArea(alAreaY)
						
					ElseIf cPaisLoc $ "COL"
						alAreaX := SF4->(GetArea())
						alAreaY := SFC->(GetArea())
						nPosTES := Ascan( aLivro[1],{|x| x == "F3_TES" } )
						
						If aImpostos[nX][1] $ "IVA"
							DbSelectArea("SF4")
							DbSetOrder(1)
							If DbSeek(xFilial("SF4") + aLivro[nE,nPosTES])
								If SF4->F4_CALCIVA <> "3"
									nMoedaValor := xMoeda(aImpostos[nX,4],nMoedaAux,1,dDataEmis,nDecs+1,nTaxa)
									aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,aLivro[nE,nPosBase]) + (xMoeda(aImpostos[nX,3],nMoedaAux,1,dDataEmis,nDecs+1,nTaxa)*nSinal)
									aLivro[nE,nPosValr] := Iif(aLivro[nE,nPosValr]==Nil,0,aLivro[nE,nPosValr]) + (nMoedaValor * nSinal)
									aLivro[nE,nPosAliq] := aImpostos[nX,2]
									If nPosDesg > 0
										aLivro[nE,nPosDesg] := aImpostos[nX,18]
									EndIf
									
									nTotalImp += aLivro[nE,nPosValr]
									
									//+---------------------------------------------------------------------+
									//¦Soma os impostos incidentes no campo F3_VALCONT.                     ¦
									//+---------------------------------------------------------------------+
									
									IF Substr(aImpostos[nX][5],2,1)=="1"
										aLivro[nE,_IdxF01] += nMoedaValor * nSinal
									ELSEIF Substr(aImpostos[nX][5],2,1)=="2"
										aLivro[nE,_IdxF01] -= nMoedaValor * nSinal
									ENDIF
								EndIf
							EndIf
						Else
							nMoedaValor := xMoeda(aImpostos[nX,4],nMoedaAux,1,dDataEmis,nDecs+1,nTaxa)
							aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,aLivro[nE,nPosBase]) + (xMoeda(aImpostos[nX,3],nMoedaAux,1,dDataEmis,nDecs+1,nTaxa)*nSinal)
							aLivro[nE,nPosValr] := Iif(aLivro[nE,nPosValr]==Nil,0,aLivro[nE,nPosValr]) + (nMoedaValor * nSinal)
							aLivro[nE,nPosAliq] := aImpostos[nX,2]
							If nPosDesg > 0
								aLivro[nE,nPosDesg] := aImpostos[nX,18]
							EndIf
							
							nTotalImp += aLivro[nE,nPosValr]
							
							//+---------------------------------------------------------------------+
							//¦Soma os impostos incidentes no campo F3_VALCONT.                     ¦
							//+---------------------------------------------------------------------+
							
							IF Substr(aImpostos[nX][5],2,1)=="1"
								aLivro[nE,_IdxF01] += nMoedaValor * nSinal
							ELSEIF Substr(aImpostos[nX][5],2,1)=="2"
								aLivro[nE,_IdxF01] -= nMoedaValor * nSinal
							ENDIF
						EndIf
						
						RestArea(alAreaX)
						RestArea(alAreaY)
					Else
						If lMata143 // A conversão da moeda na rotina MATA143(Despacho de Importação), está sendo realizado no fonte IMPXFIS. Apenas para a Argentina.
							aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,aLivro[nE,nPosBase]) + aImpostos[nX,3] * nSinal
						Else
							aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,aLivro[nE,nPosBase]) + (xMoeda(aImpostos[nX,3],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
						EndIf
						aLivro[nE,nPosValr] := Iif(aLivro[nE,nPosValr]==Nil,0,aLivro[nE,nPosValr]) + nMoedaValor
						aLivro[nE,nPosAliq] := aImpostos[nX,2]
						If nPosDesg > 0
							aLivro[nE,nPosDesg] := aImpostos[nX,18]
						EndIf
						
						nTotalImp += aLivro[nE,nPosValr] 						
						
						If cPaisloc == "COS"  
							nTotalBase += aLivro[nE,nPosBase] 
						Endif						
						//+---------------------------------------------------------------------+
						//¦Soma os impostos incidentes no campo F3_VALCONT.                     ¦
						//+---------------------------------------------------------------------+
						
						IF Substr(aImpostos[nX][5],2,1)=="1"
							aLivro[nE,_IdxF01] += nMoedaValor
						ELSEIF Substr(aImpostos[nX][5],2,1)=="2"
							aLivro[nE,_IdxF01] -= nMoedaValor
						ENDIF
						
						IF nSinal<0 .AND. nE>1
							IF aLivro[nE,nPosBase]<=0 .and. aLivro[nE,nPosValr]<=0
								aItDel[nE-1]:=.T.
							ENDIF
						ENDIF
					EndIf
					
				Endif
			ENDIF
		ENDIF
		
	    If cPaisLoc=="URU"
			SFC->(dbSetOrder(1))
			SFC->(dbGoTop())
			If SFC->(dbSeek(xFilial('SFC')+ SF4->F4_CODIGO ))
				nConcep:=1
				While SFC->(!EOF()) .And. SFC->FC_TES == SF4->F4_CODIGO .And. nConcep <= Len(aImpostos)  
					dbSelectArea('SFF')
			  		SFF->(dbSetOrder(5))
					If SFF->(dbSeek(xFilial('SFF')+ Avkey(SFC->FC_IMPOSTO,'FF_IMPOSTO')+AvKey(SF4->F4_CF,'FF_CFO_C')))
						nPosConcep:= Ascan( aLivro[1],{|x| x == "F3_CONCEP"+aImpostos[nConcep][17] } )
						aLivro[nE,nPosConcep]:=SFF->FF_CONCIRP		
					EndIf
					SFC->(dbSkip())
					nConcep++
				End
			EndIf 
		EndIf
	NEXT nX
	
	
	IF nE>0
		IF (nTotalImp == 0  .AND. _IdxF32 > 0) .Or. (cPaisLoc $ "BOL" .And. _IdxF32 > 0)  // Exentas
			IF (cPaisLoc=="CHI")  .Or. (cPaisLoc == "PAR")
				aLivro[nE,_IdxF32] += (Round(xMoeda(aItemInfo[3]+aItemInfo[4]+aItemInfo[5],nMoedaAux,1,dDataEmis,nDecs+1,nTaxa),nDecs)*nSinal)
			ELSEIF cPaisLoc $ "COL"
				If SF4->F4_CALCIVA <> "2"
					aLivro[nE,_IdxF32] += (xMoeda(aItemInfo[3]+aItemInfo[4]+aItemInfo[5]-Iif(aItemInfo[5]==0,0,aItemInfo[9]),nMoedaAux,1,dDataEmis,nDecs+1,nTaxa)*nSinal)
				EndIF
			ElseIF cPaisLoc == "VEN"
				If SF4->F4_CALCIVA == "3"
					aLivro[nE,_IdxF32] := aItemInfo[3]
				EndIF
		 	ElseIf cPaisloc == "COS" 
				If nTotalBase > 0
					aLivro[nE,_IdxF32] += 0				
				Else
		 			aLivro[nE,_IdxF32] += (xMoeda(aItemInfo[3]+aItemInfo[4]+aItemInfo[5],nMoedaAux,1,dDataEmis,nDecs+1,nTaxa)*nSinal)
		  		Endif 		
			ElseIf cPaisloc == "BOL" .And. !Empty(nPosBase) 
					aLivro[nE,_IdxF32]:= aItemInfo[3]-aLivro[nE,nPosBase]
			Else
				If lMata143 // A conversão da moeda na rotina MATA143(Despacho de Importação), está sendo realizado no fonte IMPXFIS. Apenas para a Argentina.
					aLivro[nE,_IdxF32] += aItemInfo[3]+aItemInfo[4]+aItemInfo[5]
				Else
					aLivro[nE,_IdxF32] += (xMoeda(aItemInfo[3]+aItemInfo[4]+aItemInfo[5],nMoedaAux,1,dDataEmis,nDecs+1,nTaxa)*nSinal)
				EndIf
			ENDIF
		ENDIF
		
		If lMata143 // A conversão da moeda na rotina MATA143(Despacho de Importação), está sendo realizado no fonte IMPXFIS. Apenas para a Argentina.
			IF _IdxF34 > 0 // ValMerc
				aLivro[nE,_IdxF34] += aitemInfo[3]*nSinal
			ENDIF			
			IF _IdxF33 > 0 // Frete
				aLivro[nE,_IdxF33] += aitemInfo[4]*nSinal
			ENDIF			
		Else
			IF _IdxF33 > 0 // Frete
				aLivro[nE,_IdxF33] += (xMoeda(aitemInfo[4],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
			ENDIF
			
			IF _IdxF34 > 0 // ValMerc
				aLivro[nE,_IdxF34] += (xMoeda(aitemInfo[3],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
			ENDIF
		EndIf
		
		IF cPaisLoc $ "COL MEX PTG " .AND. Len(aLivro)>1
			aLivro[nE,_IdxF01] += (xMoeda(aItemInfo[3]+aItemInfo[4]+aItemInfo[5],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
		ENDIF
	ENDIF
	
	IF nSinal<0 .AND. nE>1
		IF aLivro[nE,_IdxF01]<=0
			aItDel[nE-1]:=.T.
		ENDIF
	ENDIF

	IF nSinal<0
		nY:=Len(aItDel)
		nX:=Len(aLivro)
		IF nY>0
			FOR nG:=nY TO 1 STEP -1
				IF aItDel[nG]
					aLivro:=Adel(aLivro,nG+1)
					nX--
				ENDIF
			NEXT
			aLivro:=ASize(aLivro,nX)
		ENDIF
	ENDIF
Endif
RestArea( aArea )

Return( aLivro )        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GeraLivr ³ Autor ³ Fernando Machima      ³ Data ³ 09/07/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava os dados no array aLivro                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA467, MATA468, MATA466, MATA465                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function GeraLivr(aLivro,cTipoMov,aItemInfo,dDtEmis,cCFO)

Local lNotaManual  := IIf(Type("lNFManual")#"U",lNFManual,.F.)
Local dDataDig	   := dDataBase

DEFAULT dDtEmis := dDataBase
DEFAULT cCFO	:= SF4->F4_CF

aLivro[nE,_IdxF01] := 0.00
IIf (_IdxF02 > 0, aLivro[nE,_IdxF02] := cNrLivro, .T.)
aLivro[nE,_IdxF03] := cFormula

If Type("lVisualiza" )=="L" .And. lVisualiza
	If SF4->F4_CODIGO>"500"
		dDataDig:=SF2->F2_DTDIGIT
		dDtEmis:=SF2->F2_EMISSAO
	Else
		dDataDig:=SF1->F1_DTDIGIT
		dDtEmis:=SF1->F1_EMISSAO      
	EndIf	
EndIf
aLivro[nE,_IdxF04] := dDataDig
aLivro[nE,_IdxF05] := cNumero
If MaFisFound()
	aLivro[nE,_IdxF06] := MaFisRet(,"NF_SERIENF")
EndIf
If Empty(aLivro[nE,_IdxF06])
	aLivro[nE,_IdxF06] := cSerie
EndIf
aLivro[nE,_IdxF07] := IIf(cTipo$"DB",SA1->A1_COD,	SA2->A2_COD)
aLivro[nE,_IdxF08] := IIf(cTipo$"DB",SA1->A1_LOJA,	SA2->A2_LOJA)
aLivro[nE,_IdxF09] := IIf(cTipo$"DB",SA1->A1_EST,	SA2->A2_EST)
aLivro[nE,_IdxF10] := dDtEmis
aLivro[nE,_IdxF11] := cEspecie
aLivro[nE,_IdxF12] := cTipoMov

If  cPaisLoc=="BOL" .And.  FunName()$"MATA101N" .and.  Type("n")<> "U"    .And. Type(" aHeader")<> "U"   .And. Type("aCols")<> "U"   .And. ;
			  len (aCols)>= n .And.    len(aCols[n])>=AScan( aHeader,{|x| AllTrim(x[2]) == "D1_DESC" } )
	aLivro[nE,_IdxF37] := aCols[n][AScan( aHeader,{|x| AllTrim(x[2]) == "D1_DESC" } )]
EndIf

/*Tratamento especifico do Peru:
Cod.  Tipo de documento
01 - Faturas(Pessoa Juridica, possui CNPJ)
03 - Boleta de Venda(Pessoa Fisica, nao possui CNPJ)
07 - Nota de Credito
08 - Nota de Debito

Obs: Os codigos sao fixos
*/
IF _IdxF13 > 0 .AND. cPaisLoc == "PER"
	SA2->(DbSetOrder(1))
	If SA2->(DbSeek(xFilial("SA2")+aLivro[nE,_IdxF07]+aLivro[nE,_IdxF08]))
		If Alltrim(cEspecie) $"NF|FT"
			If Empty(SA2->A2_CGC)
				aLivro[nE,_IdxF13] := "03"
			Else
				aLivro[nE,_IdxF13] := "01"
			Endif
		Else
			If Alltrim(cEspecie) $"NCI"
				aLivro[nE,_IdxF13] := "07"
			Else
				aLivro[nE,_IdxF13] := "08"
			Endif
		EndIf
	Endif
Endif

IIf (_IdxF14 > 0, aLivro[nE,_IdxF14]:= cTipo, .T.)  
If cPaisLoc $ "BOL | ARG"      
  IIf (_IdxF15 > 0, aLivro[nE,_IdxF15]:= aItemInfo[8], .T.)
ElseIf cPaisLoc $ "COL"
           IIf (_IdxF15 > 0, aLivro[nE,_IdxF15]:= aItemInfo[10], .T.)    
      Else     
           IIf (_IdxF15 > 0, aLivro[nE,_IdxF15]:= MaFisRet(,"IT_CF"), .T.)    
EndIf
IIf (_IdxF16 > 0, aLivro[nE,_IdxF16]:= SF4->F4_CODIGO, .T.)
IIf (_IdxF17 > 0 .And. cPaisLoc == "COL", aLivro[nE,_IdxF17] := aItemInfo[7],.T.)
IIf (_IdxF35 > 0 .And. cPaisLoc == "GUA", aLivro[nE,_IdxF35] := IIf(lNotaManual,"S","N"), Nil)
IIf (_IdxF36 > 0 .And. cPaisLoc == "VEN", aLivro[nE,_IdxF36] := SF4->F4_TPALIQ, Nil)
				
If cPaisLoc == "EQU"
	If Posicione("SFC",1,xFilial("SFC")+AvKey(aLivro[nE,_IdxF16],"FC_TES"),"FC_IMPOSTO") == "RIR"
		aLivro[nE,_IdxF36] := FRetNDad(aItemInfo,"D1_CONCEPT","C7_CONCEPT")
	Else
		aLivro[nE,_IdxF36] := Space(3)
	EndIf	             
ElseIf cPaisLoc == "URU"
	If Posicione("SFC",2,xFilial("SFC")+AvKey(aLivro[nE,_IdxF16],"FC_TES"),"FC_IMPOSTO") == "IRA"
		aLivro[nE,_IdxF36] := cGrpIra
	ElseIf Posicione("SFC",2,xFilial("SFC")+AvKey(aLivro[nE,_IdxF16],"FC_TES"),"FC_IMPOSTO") == "IRP"
		aLivro[nE,_IdxF36] := cGrpIrpf
	ElseIf nE>0 .And. _IdxF36>0		
		aLivro[nE,_IdxF36] := Space(3)
	EndIf
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FGUruInf ³ Autor ³ Ivan Haponczuk      ³ Data ³ 27.05.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Busca as informacoes nescessarias para o livro fiscal      ³±±
±±³          ³ do Uruguai.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aPar01 - Impostos Variaveis do SD1.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uruguai                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FGUruInf(aItemInfo)

	Local cProd := FRetNDad(aItemInfo,"D1_COD","C7_PRODUTO")

	cGrpIra  := ""
	cGrpIrpf := ""
	
	//Busca os dados da tabela de produtos
	cGrpIra  := AllTrim(Posicione("SB1",1,xFilial("SB1")+cProd,"B1_GRPIRAE"))
	cGrpIrpf := AllTrim(Posicione("SB1",1,xFilial("SB1")+cProd,"B1_GRPIRPF"))	
	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FRetNDad ³ Autor ³ Ivan Haponczuk      ³ Data ³ 27.05.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a informacao da nota/pedido.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aPar01 - Impostos Variaveis do SD1.                        ³±±
±±³          ³ cPar02 - Nome do campo que deve ser buscado da SD1.        ³±±
±±³          ³ cPar03 - Nome do campo que deve ser buscado da SC7.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Localizacoes                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FRetNDad(aItemInfo,cCampoD1,cCampoC7)

	Local nPos := 0
	Local cRet := ""
	
	Default cCampoD1 := ""
	Default cCampoC7 := ""
	
	//Busca dados do aCols se existir
	If Type("aCols") == "A"
		nPos := aScan(aHeader,{|x| AllTrim(x[2]) == cCampoD1 })
		If nPos <= 0
			nPos := aScan(aHeader,{|x| AllTrim(x[2]) == cCampoC7 })
		EndIf
		If nPos > 0
			cRet := aCols[aItemInfo[8]][nPos]
		EndIf
	EndIf

Return cRet
