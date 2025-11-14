#INCLUDE "CCTA003.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CCTA003  ³ Autor ³ Edson Maricate        ³ Data ³ 01-10-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de importacao de composicao a partir de arq. texto  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTA003()

Local cMensg := STR0031+Chr(13)+;  //"Atencao - Os arquivos textos com campos numericos a serem "
					STR0032+Chr(13)+Chr(13)+;  //"importados deverao obedecer as seguintes regras:"
					STR0033+Chr(13)+;  //"- Nao colocar separador de milhar"
					STR0034+Chr(13)+Chr(13)+;  //"- Colocar como separador decimal o ponto (.)"
					STR0035 //"Os arquivos estao de acordo com as regras acima ??"

If Aviso(STR0036,cMensg,{STR0037,STR0038},3) == 1  //"Atencao ! "###"Sim"###"Nao"
	Processa({||A003Import()},STR0039) //"Executando importacao do arquivo ..."
EndIf

Return

Static Function A003Import()
Local aTxtAE1    := {}
Local aTxtAE2    := {}
Local aTxtAE4    := {}
Local aCpoImpAE1 := {}
Local aCpoImpAE2 := {}
Local aCpoImpAE4 := {}
Local aCalend	 := {}
Local cArqFile1	 := ""
Local cArqFile2	 := ""
Local cArqFile3	 := ""
Local cSep   	 := ""
Local nI		 := 0
Local nX		 := 0
Local nY		 := 0
Local nCampo	 := 0
Local nTam		 := 0
Local lNewTrf 	 := .T.
Local lNewEDT 	 := .T.
Local nPos       := 0
Local xTxt		 := 0
Local cPesq 
Local aCpoDspAE1 := aCpoDspAE2 := aCpoDspAE4 := {}
Local nStart := 1

Private cCadastro:= STR0040  //"Importacao de Arquivos Textos"
						
ChkTemplate("CCT") //Valida a habilitacao do Template - CCT = Constr. Civil e Terraplenagem

Inclui   := .T.
Altera   := .F.
lRefresh := .T.

dbSelectArea("AE4")
dbSetOrder(1)
dbGoTop()

dbSelectArea("AE2")
dbSetOrder(1)
dbGoTop()

dbSelectArea("AE1")
dbSetOrder(1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica e abre o arquivo com as configuracoes das colunas do arquivo.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If A003ArqCfg(@aCpoImpAE1,@aCpoImpAE2,@aCpoImpAE4,@cArqFile1,@cArqFile2,@cArqFile3,@cSep, @aCpoDspAE1, @aCpoDspAE2, @aCpoDspAE4)
	
	//arquivo de cabecalho
	If (FT_FUSE(AllTrim(cArqFile1)) == -1)
		Help(" ",1,"NOFILEIMPOR")
		Return
	EndIf
    
	FT_FGOTOP()
	While !FT_FEOF()
		PmsIncProc(.T.)

		nCampo := 1
		cLinha := FT_FREADLN()

		If Empty(alltrim(cLinha))
		   Loop
		EndIf   
		
		aAdd(aTxtAE1,Array(Len(aCpoImpAE1))) 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o usuario informou o delimitador ou se sera³
		//³utilizado os tamanhos dos campos.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cSep)
			While (At(cSep,cLinha) > 0)
				aTxtAE1[Len(aTxtAE1),nCampo]:= SubStr(cLinha,1,At(cSep,cLinha)-1)
				nCampo ++                                    
				
				cLinha := StrTran(Substr(cLinha,At(cSep,cLinha)+1,Len(cLinha)-At(cSep,cLinha)),'"','')
			End 
			
			If Len(cLinha) > 0
				aTxtAE1[Len(aTxtAE1),nCampo]:= StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
			EndIf	
		Else
			nTam  := 1
			For nI:= 1 To Len(aCpoImp)
				aTxtAE1[Len(aTxtAE1),nCampo]:= SubStr(cLinha,nTam,aCpoImpAE1[nI,2])
				nTam+= aCpoImpAE1[nI,2]  
				nCampo++
			Next nI
		EndIf
		
		FT_FSKIP()
	End
	FT_FUSE()
	
   // arquivo de itens
	If (FT_FUSE(AllTrim(cArqFile2)) == -1)
		Help(" ",1,"NOFILEIMPOR")
		Return
	EndIf
    
	FT_FGOTOP()
	While !FT_FEOF()
		PmsIncProc(.T.)

		nCampo := 1
		cLinha := FT_FREADLN()
		
		If Empty(alltrim(cLinha))
		   Loop
		EndIf   
		
		aAdd(aTxtAE2,Array(Len(aCpoImpAE2))) 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o usuario informou o delimitador ou se sera³
		//³utilizado os tamanhos dos campos.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cSep)
			While (At(cSep,cLinha) > 0)
				aTxtAE2[Len(aTxtAE2),nCampo]:= SubStr(cLinha,1,At(cSep,cLinha)-1)
				nCampo ++                                    
				
				cLinha := StrTran(Substr(cLinha,At(cSep,cLinha)+1,Len(cLinha)-At(cSep,cLinha)),'"','')
			End 
			
			If Len(cLinha) > 0
				aTxtAE2[Len(aTxtAE2),nCampo]:= StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
			EndIf	
		Else
			nTam  := 1
			For nI:= 1 To Len(aCpoImp)
				aTxtAE2[Len(aTxtAE2),nCampo]:= SubStr(cLinha,nTam,aCpoImpAE2[nI,2])
				nTam+= aCpoImpAE2[nI,2]  
				nCampo++
			Next nI
		EndIf
		
		FT_FSKIP()
	End
	FT_FUSE()
	
   nPosComp:= aScan(aCpoImpAE2,{|x| AllTrim(x[1]) == "AE2_COMPOS"})
	If nPosComp > 0
		aSort(aTxtAE2,,, {|x,y| x[nPosComp] < y[nPosComp]})
   Else
   	MsgStop(STR0030)  // "Campo codigo da composicao obrigatorio"
   	Return
   EndIf
   
   // arquivo de subcomposicao
	If (FT_FUSE(AllTrim(cArqFile3)) == -1)
		Help(" ",1,"NOFILEIMPOR")
		Return
	EndIf
    
	FT_FGOTOP()
	While !FT_FEOF()
		PmsIncProc(.T.)

		nCampo := 1
		cLinha := FT_FREADLN()
		
		If Empty(alltrim(cLinha))
		   Loop
		EndIf   

		aAdd(aTxtAE4,Array(Len(aCpoImpAE4))) 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o usuario informou o delimitador ou se sera³
		//³utilizado os tamanhos dos campos.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cSep)
			While (At(cSep,cLinha) > 0)
				aTxtAE4[Len(aTxtAE4),nCampo]:= SubStr(cLinha,1,At(cSep,cLinha)-1)
				nCampo ++                                    
				
				cLinha := StrTran(Substr(cLinha,At(cSep,cLinha)+1,Len(cLinha)-At(cSep,cLinha)),'"','')
			End 
			
			If Len(cLinha) > 0
				aTxtAE4[Len(aTxtAE4),nCampo]:= StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
			EndIf	
		Else
			nTam  := 1
			For nI:= 1 To Len(aCpoImp)
				aTxtAE4[Len(aTxtAE4),nCampo]:= SubStr(cLinha,nTam,aCpoImpAE4[nI,2])
				nTam+= aCpoImpAE4[nI,2]  
				nCampo++
			Next nI
		EndIf
		
		FT_FSKIP()
	End
	FT_FUSE()
   nPosComp:= aScan(aCpoImpAE4,{|x| AllTrim(x[1]) == "AE4_COMPOS"})
	If nPosComp > 0
		aSort(aTxtAE4,,, {|x,y| x[nPosComp] < y[nPosComp]})
   Else
   	MsgStop(STR0030)  // "Campo codigo da composicao obrigatorio"
   	Return
   EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se foi confirmado realiza a importacao dos dados          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os cabecalhos das composicoes        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nStart := If(mv_par05 == "1", 2, 1) //se existente linha cabecalho inicia linha 2
		
		For nX := nStart to Len(aTxtAE1)
			PmsIncProc(.T.)

			dbSelectArea("AE1")
			dbSetOrder(1)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se esta sendo importado o codigo da composicao³
			//³Em caso negativo nao importa                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         nPos:= aScan(aCpoImpAE1,{|x| AllTrim(x[1]) == "AE1_COMPOS"})
			If (nPos > 0)
				lNewTrf := ! dbSeek(xFilial("AE1")+aTxtAE1[nx,nPos])
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inicia a gravacao da produto³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("AE1",lNewTrf)
				AE1->AE1_FILIAL	:= xFilial("AE1")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Importa os dados para os campos corretos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nI:= 1 To Len(aCpoImpAE1)
				   If AllTrim(aCpoImpAE1[nI,1]) == "____"
				      Loop
				   EndIf   
					Do Case
						Case AllTrim(aCpoImpAE1[nI,3]) == "C"
							xTxt:= aTxtAE1[nX,nI]
							
							If AllTrim(aCpoImpAE1[nI,1]) == "AE1_DESCRI"
							   xTxt := ConvCarEsp(xTxt, .T.)
                     EndIf
	
						Case AllTrim(aCpoImpAE1[nI,3]) == "N"
							xTxt:= Val(AllTrim(aTxtAE1[nX,nI]))
	
						Case AllTrim(aCpoImpAE1[nI,3]) == "D"
							xTxt:= Ctod(AllTrim(aTxtAE1[nX,nI]))
					                                          
						Case AllTrim(aCpoImpAE1[nI,3]) == "L"
							xTxt:= &(AllTrim(aTxtAE1[nX,nI]))
						
					EndCase

					If FieldPos(aCpoImpAE1[nI,1]) > 0
						&(AllTrim(aCpoImpAE1[nI,1])):= xTxt
               EndIf
				Next nI                                    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se alguns campos obrigatorios foram importados tambem.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//If Empty(AF9->AF9_CALEND)
				//		AF9->AF9_CALEND	:= AF8->AF8_CALEND
				//EndIf
				
			   For nY := 1 TO LEN(aCpoDspAE1)
				  If ASCAN(aCpoImpAE1, {|aVal| aVal[1] = Alltrim(Upper(aCpoDspAE1[nY][1])) } ) = 0
			         If FieldPos(aCpoDspAE1[nY,1]) > 0
			         	xTxt := CriaVar(aCpoDspAE1[nY][1])
							&(AllTrim(aCpoDspAE1[nY,1])):= xTxt
      		  		EndIf
				  EndIf
		      Next

				MsUnlock() 

			Else
				MsgStop(STR0041)  //  "Campo codigo da composicao e obrigatorio na configuracao do layout a ser importado"
			EndIf
		Next

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os itens da composicao               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosComp:= aScan(aCpoImpAE2,{|x| AllTrim(x[1]) == "AE2_COMPOS"})
		cCodComp := ""
		nItem := 0
		For nX := nStart to Len(aTxtAE2)
		
		   If cCodComp != aTxtAE2[nX][nPosComp]
		      cCodComp :=aTxtAE2[nX][nPosComp]
		      nItem := 0
		   EndIf
		   
			PmsIncProc(.T.)

			dbSelectArea("AE2")
			dbSetOrder(1)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se esta sendo importado o codigo da composicao³
			//³Em caso negativo nao importa                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         nPos:= aScan(aCpoImpAE2,{|x| AllTrim(x[1]) == "AE2_COMPOS"})
         cPesq := Padr(aTxtAE2[nx,nPos], Len(AE2->AE2_COMPOS))
         
         If nPos > 0
				nPos:= aScan(aCpoImpAE2,{|x| AllTrim(x[1]) == "AE2_PRODUT"})
         EndIf
         
			If nPos > 0
				lNewTrf  := ! dbSeek(xFilial("AE2")+cPesq)
				
				lIncComp := SB1->(dbSeek(xFilial("SB1")+Padr(aTxtAE2[nx,nPos], Len(AE2->AE2_PRODUT))))
				
				If lIncComp
				
					If nItem == 0 .And. ! lNewTrf  // se ja existir registros excluir todos p/importar novamente
					   While AE2->(! Eof() .And. AE2_FILIAL + AE2_COMPOS == xFilial("AE2")+cPesq )
					   		
					   		RecLock("AE2",.F.)
					   		AE2->(dbDelete())
					   		AE2->(MsUnLock())
					   		
					   		AE2->(dbSkip())
					   End
					EndIf   		
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Inicia a gravacao da produto³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RecLock("AE2",.T.)  //sempre appenda os registros
					AE2->AE2_FILIAL	:= xFilial("AE2")
					AE2->AE2_ITEM		:= Soma1(StrZero(nItem,Len(AE2->AE2_ITEM)), Len(AE2->AE2_ITEM))
	            nItem					:= Val(AE2->AE2_ITEM)
	            
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Importa os dados para os campos corretos.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nI:= 1 To Len(aCpoImpAE2)
					   If AllTrim(aCpoImpAE2[nI,1]) == "____"
					      Loop
					   EndIf   
						Do Case
							Case AllTrim(aCpoImpAE2[nI,3]) == "C"
								xTxt:= aTxtAE2[nX,nI]
		
							Case AllTrim(aCpoImpAE2[nI,3]) == "N"
								xTxt:= Val(AllTrim(aTxtAE2[nX,nI]))
		
							Case AllTrim(aCpoImpAE2[nI,3]) == "D"
								xTxt:= Ctod(AllTrim(aTxtAE2[nX,nI]))
						                                          
							Case AllTrim(aCpoImpAE2[nI,3]) == "L"
								xTxt:= &(AllTrim(aTxtAE2[nX,nI]))
							
						EndCase
	
						If FieldPos(aCpoImpAE2[nI,1]) > 0
							&(AllTrim(aCpoImpAE2[nI,1])):= xTxt
	               EndIf
					Next nI
					                                    
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se alguns campos obrigatorios foram importados tambem.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					//If Empty(AF9->AF9_CALEND)
					//		AF9->AF9_CALEND	:= AF8->AF8_CALEND
					//EndIf
					
					For nY := 1 TO LEN(aCpoDspAE2)
					  If ASCAN(aCpoImpAE2, {|aVal| aVal[1] = Alltrim(Upper(aCpoDspAE2[nY][1])) } ) = 0
				         If FieldPos(aCpoDspAE2[nY,1]) > 0
				         	xTxt := CriaVar(aCpoDspAE2[nY][1])
								&(AllTrim(aCpoDspAE2[nY,1])):= xTxt
	      		  		EndIf
					  EndIf
			      Next
	
					MsUnlock() 
				
				EndIf
				
			Else
				MsgStop(STR0042)  //"Os campos codigo da composicao/codigo do Insumo sao obrigatorios na configuracao do layout a ser importado"
			EndIf
		Next

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os itens da composicao               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosComp:= aScan(aCpoImpAE4,{|x| AllTrim(x[1]) == "AE4_COMPOS"})
		cCodComp := ""
		nItem := 0
		For nX := nStart to Len(aTxtAE4)
		
		   If cCodComp != aTxtAE4[nX][nPosComp]
		      cCodComp :=aTxtAE4[nX][nPosComp]
		      nItem := 0
		   EndIf
		   
			PmsIncProc(.T.)

			dbSelectArea("AE4")
			dbSetOrder(1)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se esta sendo importado o codigo da composicao³
			//³Em caso negativo nao importa                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         nPos:= aScan(aCpoImpAE4,{|x| AllTrim(x[1]) == "AE4_COMPOS"})
         cPesq := Padr(aTxtAE4[nx,nPos], Len(AE4->AE4_COMPOS))
         
         If nPos > 0
				nPos:= aScan(aCpoImpAE4,{|x| AllTrim(x[1]) == "AE4_SUBCOM"})
         EndIf
         
			If nPos > 0
				lNewTrf  := ! dbSeek(xFilial("AE4")+cPesq)
				
				lIncComp := AE1->(dbSeek(xFilial("AE1")+Padr(aTxtAE4[nx,nPos], Len(AE4->AE4_SUBCOM))))
				
				If lIncComp
				
					If nItem == 0 .And. ! lNewTrf  // se ja existir registros excluir todos p/importar novamente
					   While AE4->(! Eof() .And. AE4_FILIAL + AE4_COMPOS == xFilial("AE4")+cPesq )
					   		
					   		RecLock("AE4",.F.)
					   		AE4->(dbDelete())
					   		AE4->(MsUnLock())
					   		
					   		AE4->(dbSkip())
					   End
					EndIf   		
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Inicia a gravacao da produto³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RecLock("AE4",.T.)  //sempre appenda os registros
					AE4->AE4_FILIAL	:= xFilial("AE4")
					AE4->AE4_ITEM		:= Soma1(StrZero(nItem,Len(AE4->AE4_ITEM)), Len(AE4->AE4_ITEM))
	            nItem					:= Val(AE4->AE4_ITEM)
	            
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Importa os dados para os campos corretos.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nI:= 1 To Len(aCpoImpAE4)
					   If AllTrim(aCpoImpAE4[nI,1]) == "____"
					      Loop
					   EndIf   
						Do Case
							Case AllTrim(aCpoImpAE4[nI,3]) == "C"
								xTxt:= aTxtAE4[nX,nI]
		
							Case AllTrim(aCpoImpAE4[nI,3]) == "N"
								xTxt:= Val(AllTrim(aTxtAE4[nX,nI]))
		
							Case AllTrim(aCpoImpAE4[nI,3]) == "D"
								xTxt:= Ctod(AllTrim(aTxtAE4[nX,nI]))
						                                          
							Case AllTrim(aCpoImpAE4[nI,3]) == "L"
								xTxt:= &(AllTrim(aTxtAE4[nX,nI]))
							
						EndCase
	
						If FieldPos(aCpoImpAE4[nI,1]) > 0
							&(AllTrim(aCpoImpAE4[nI,1])):= xTxt
	               EndIf
					Next nI
					                                    
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se alguns campos obrigatorios foram importados tambem.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					//If Empty(AF9->AF9_CALEND)
					//		AF9->AF9_CALEND	:= AF8->AF8_CALEND
					//EndIf
					
					For nY := 1 TO LEN(aCpoDspAE4)
					  If ASCAN(aCpoImpAE4, {|aVal| aVal[1] = Alltrim(Upper(aCpoDspAE4[nY][1])) } ) = 0
				         If FieldPos(aCpoDspAE4[nY,1]) > 0
				         	xTxt := CriaVar(aCpoDspAE4[nY][1])
								&(AllTrim(aCpoDspAE4[nY,1])):= xTxt
	      		  		EndIf
					  EndIf
			      Next
	
					MsUnlock() 
				
				EndIf
				
			Else
				MsgStop(STR0054) //"Os campos codigo da composicao/codigo da Sub-Composicao sao obrigatorios na configuracao do layout a ser importado"
			EndIf
		Next

	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003ArqCfg ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configuracao das colunas do arquivo texto a serem importadas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 : Array com os campos padroes                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003ArqCfg(aCpoImpAE1,aCpoImpAE2,aCpoImpAE4,cArqFile1,cArqFile2,cArqFile3,cSep, aCpoDspAE1, aCpoDspAE2, aCpoDspAE4)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRet   := {}
Local aRet2  := {}
Local cArqCFG1:= ""
Local cArqCFG2:= ""
Local cArqCFG3:= ""
Local cWrite := ""
Local cLinha := ""
Local nCampo := 0
Local nI     := 0
Local lRet   := .F.
Local cSepCab:= ";"
Local cMensg := ""
Local aParam := 	{ 	{6,STR0003,Space(50),"","","", 55 ,.T.,STR0004},;
							{6,STR0010,Space(50),"","","", 55 ,.T.,STR0004},;
							{6,STR0055,Space(50),"","","", 55 ,.T.,STR0004} ; //"Arq.Cfg.(Sub-Comp.)"
						}

If ParamBox(aParam, STR0005, @aRet) //"Arquivo Configuracao"###"Arquivos .CFG (*.cfg) |*.cfg|"###"Configuracao da Planilha"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe o arquivo de configuracao. ³
	//³Se existir carrega os campos configurados.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqCFG1:= aRet[1]
	cArqCFG2:= aRet[2]
	cArqCFG3:= aRet[3]

	//arquivo configuracao cabecalho
	If !(".CFG"$UPPER(cArqCFG1))
		cArqCFG1 := AllTrim(cArqCFG1)+".CFG"
	EndIf           
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se existir o arquivo carrega os campos que estão armazenados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMensg := STR0043+Chr(13)+Chr(13)+;  //"Atencao - Arquivo de configuracao (Cab) nao existente !"
				STR0044  // " Confirma a criacao do arquivo de configuracao : "
	
	If !File(cArqCFG1) .And. Aviso(STR0036,cMensg+cArqCFG1+" ?? ",{STR0037,STR0038},3) == 2  //"Atencao ! "### "Sim"###"Nao"
	   Return(lRet)
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se existir o arquivo carrega os campos que estão armazenados.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If File(cArqCFG1)
			If (FT_FUSE(cArqCFG1) == -1)
				MsgInfo(STR0006) //"Erro na abertura do arquivo de configuracao !"
				Return(lRet)
			EndIf
	    
			FT_FGOTOP()
			While !FT_FEOF()
				nCampo := 1
				cLinha := FT_FREADLN()
				
	         If Len(cLinha) > 0
	            //array com 3 elementos - 1 = nome campo 2 = tamanho 3 = tipo do campo
					aAdd(aCpoImpAE1,Array(3))
				EndIf	
	
			   If (At(cSepCab,cLinha) > 0)
					While (At(cSepCab,cLinha) > 0)	
						aCpoImpAE1[Len(aCpoImpAE1),nCampo]:=If(nCampo == 2, Val(SubStr(cLinha,1,At(cSepCab,cLinha)-1)), SubStr(cLinha,1,At(cSepCab,cLinha)-1) )
	
						nCampo ++                                    
						cLinha := StrTran(Substr(cLinha,At(cSepCab,cLinha)+1,Len(cLinha)-At(cSepCab,cLinha)),'"','')
					End 
						
					If Len(cLinha) > 0
						aCpoImpAE1[Len(aCpoImpAE1),nCampo]:= StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
					EndIf	
	
		      Else
		         
		         //array com 3 elementos - 1 = nome campo 2 = tamanho 3 = tipo do campo
		      	If Len(cLinha) > 0
						aCpoImpAE1[Len(aCpoImpAE1),1] := StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
						aCpoImpAE1[Len(aCpoImpAE1),2] := Posicione("SX3",2,aCpoImpAE1[Len(aCpoImpAE1),1],"X3_TAMANHO")
						aCpoImpAE1[Len(aCpoImpAE1),3] := Posicione("SX3",2,aCpoImpAE1[Len(aCpoImpAE1),1],"X3_TIPO")
					EndIf	
					
				EndIf
	
				FT_FSKIP()
			End
	        FT_FUSE()
			        
		EndIf
   EndIf
   
   A003CfgCol(aCpoImpAE1, cSepCab, "AE1", aCpoDspAE1, .T.)

   //arquivo de configuracao dos itens de composicao
	If !(".CFG"$UPPER(cArqCFG2))
		cArqCFG2 := AllTrim(cArqCFG2)+".CFG"
	EndIf           
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se existir o arquivo carrega os campos que estão armazenados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMensg := STR0045+Chr(13)+Chr(13)+;  //"Atencao - Arquivo de configuracao (Itens) nao existente !"
				STR0044 //" Confirma a criacao do arquivo de configuracao : "
	
	If !File(cArqCFG2) .And. Aviso(STR0036,cMensg+cArqCFG2+" ?? ",{STR0037,STR0038},3) == 2  //"Atencao ! "###"Sim" ###"Nao"
	   Return(lRet)
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se existir o arquivo carrega os campos que estão armazenados.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If File(cArqCFG2)
			If (FT_FUSE(cArqCFG2) == -1)
				MsgInfo(STR0006) //"Erro na abertura do arquivo de configuracao !"
				Return(lRet)
			EndIf
	    
			FT_FGOTOP()
			While !FT_FEOF()
				nCampo := 1
				cLinha := FT_FREADLN()
				
	         If Len(cLinha) > 0
	            //array com 3 elementos - 1 = nome campo 2 = tamanho 3 = tipo do campo
					aAdd(aCpoImpAE2,Array(3))
				EndIf	
	
			   If (At(cSepCab,cLinha) > 0)
					While (At(cSepCab,cLinha) > 0)	
						aCpoImpAE2[Len(aCpoImpAE2),nCampo]:=If(nCampo == 2, Val(SubStr(cLinha,1,At(cSepCab,cLinha)-1)), SubStr(cLinha,1,At(cSepCab,cLinha)-1) )
	
						nCampo ++                                    
						cLinha := StrTran(Substr(cLinha,At(cSepCab,cLinha)+1,Len(cLinha)-At(cSepCab,cLinha)),'"','')
					End 
						
					If Len(cLinha) > 0
						aCpoImpAE2[Len(aCpoImpAE2),nCampo]:= StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
					EndIf	
	
		      Else
		         
		         //array com 3 elementos - 1 = nome campo 2 = tamanho 3 = tipo do campo
		      	If Len(cLinha) > 0
						aCpoImpAE2[Len(aCpoImpAE2),1] := StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
						aCpoImpAE2[Len(aCpoImpAE2),2] := Posicione("SX3",2,aCpoImpAE2[Len(aCpoImpAE2),1],"X3_TAMANHO")
						aCpoImpAE2[Len(aCpoImpAE2),3] := Posicione("SX3",2,aCpoImpAE2[Len(aCpoImpAE2),1],"X3_TIPO")
					EndIf	
					
				EndIf
	
				FT_FSKIP()
			End
	        FT_FUSE()
			        
		EndIf
   EndIf
   
   A003CfgCol(aCpoImpAE2, cSepCab, "AE2", aCpoDspAE2, .T.)
   
   //arquivo de configuracao das sub-composicoes
	If !(".CFG"$UPPER(cArqCFG3))
		cArqCFG3 := AllTrim(cArqCFG3)+".CFG"
	EndIf           
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se existir o arquivo carrega os campos que estão armazenados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMensg := STR0056+Chr(13)+Chr(13)+;   //"Atencao - Arquivo de configuracao (Sub-Composicao) nao existente !"
				STR0044 //" Confirma a criacao do arquivo de configuracao : "
	
	If !File(cArqCFG3) .And. Aviso(STR0036,cMensg+cArqCFG3+" ?? ",{STR0037,STR0038},3) == 2  //"Atencao ! "###"Sim" ###"Nao"
	   Return(lRet)
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se existir o arquivo carrega os campos que estão armazenados.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If File(cArqCFG3)
			If (FT_FUSE(cArqCFG3) == -1)
				MsgInfo(STR0006) //"Erro na abertura do arquivo de configuracao !"
				Return(lRet)
			EndIf
	    
			FT_FGOTOP()
			While !FT_FEOF()
				nCampo := 1
				cLinha := FT_FREADLN()
				
	         If Len(cLinha) > 0
	            //array com 3 elementos - 1 = nome campo 2 = tamanho 3 = tipo do campo
					aAdd(aCpoImpAE4,Array(3))
				EndIf	
	
			   If (At(cSepCab,cLinha) > 0)
					While (At(cSepCab,cLinha) > 0)	
						aCpoImpAE4[Len(aCpoImpAE4),nCampo]:=If(nCampo == 2, Val(SubStr(cLinha,1,At(cSepCab,cLinha)-1)), SubStr(cLinha,1,At(cSepCab,cLinha)-1) )
	
						nCampo ++                                    
						cLinha := StrTran(Substr(cLinha,At(cSepCab,cLinha)+1,Len(cLinha)-At(cSepCab,cLinha)),'"','')
					End 
						
					If Len(cLinha) > 0
						aCpoImpAE4[Len(aCpoImpAE4),nCampo]:= StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
					EndIf	
	
		      Else
		         
		         //array com 3 elementos - 1 = nome campo 2 = tamanho 3 = tipo do campo
		      	If Len(cLinha) > 0
						aCpoImpAE4[Len(aCpoImpAE4),1] := StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
						aCpoImpAE4[Len(aCpoImpAE4),2] := Posicione("SX3",2,aCpoImpAE4[Len(aCpoImpAE4),1],"X3_TAMANHO")
						aCpoImpAE4[Len(aCpoImpAE4),3] := Posicione("SX3",2,aCpoImpAE4[Len(aCpoImpAE4),1],"X3_TIPO")
					EndIf	
					
				EndIf
	
				FT_FSKIP()
			End
	        FT_FUSE()
			        
		EndIf
   EndIf
   
   A003CfgCol(aCpoImpAE4, cSepCab, "AE4", aCpoDspAE4, .T.)
   
	If ParamBox({	{6,STR0007,Space(50),"","FILE(mv_par01)","", 55 ,.T.,STR0008},; //"Arquivo"###"Arquivos .CSV (*.csv) |*.csv|"
						{6,STR0050,Space(50),"","FILE(mv_par02)","", 55 ,.T.,STR0008},; //"Arquivo"###"Arquivos .CSV (*.csv) |*.csv|"
						{6,"Arquivo Sub-Composicao",Space(50),"","FILE(mv_par03)","", 55 ,.T.,STR0008},; //"Arquivo"###"Arquivos .CSV (*.csv) |*.csv|"
				    	{2,STR0009,"1",{STR0046,STR0047},100,"",.T.},; //"Tipo de Arquivo"###"1=Arquivos .CSV"###"2=Arquivos .TXT"
				    	{2,STR0051,"2",{STR0052,STR0053},100,"",.T.} },; //"Linha de Cabecalho"###"1=Existente"###"2=Nao Existente"
				   	STR0011,@aRet2,,{ 	{5,{||A003CfgCol(@aCpoImpAE4, A003Sep(Mv_Par04), "AE4", @aCpoDspAE4)}},;
											   	{5,{||A003CfgCol(@aCpoImpAE2, A003Sep(Mv_Par04), "AE2", @aCpoDspAE2)}},;
				   								{5,{||A003CfgCol(@aCpoImpAE1, A003Sep(Mv_Par04), "AE1", @aCpoDspAE1)}},;
				   								{13,{||A003GrvCfg(aCpoImpAE1,aCpoImpAE2,aCpoImpAE4,cArqCFG1,cArqCFG2,cArqCFG3)}} } )//"Atualizar Projeto"###"Importar Arquivo Texto"
					 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava o arquivo da planilha.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqFile1:= Mv_Par01
		cArqFile2:= Mv_Par02
		cArqFile3:= Mv_Par03
		cSep 		:= A003Sep(Mv_Par04)
		For nI:= 1 To Len(aCpoImpAE1)	
			cWrite += aCpoImpAE1[nI,1]+If(aCpoImpAE1[nI,2]==NIL,"",cSepCab+Alltrim(Str(aCpoImpAE1[nI,2],3)))+If(aCpoImpAE1[nI,3]==NIL,"",cSepCab+AllTrim(aCpoImpAE1[nI,3]))+CHR(13)+CHR(10)
		Next nI       
		
		MemoWrit(cArqCFG1,cWrite)
		
		cWrite  := ""
		For nI:= 1 To Len(aCpoImpAE2)	
			cWrite += aCpoImpAE2[nI,1]+If(aCpoImpAE2[nI,2]==NIL,"",cSepCab+Alltrim(Str(aCpoImpAE2[nI,2],3)))+If(aCpoImpAE2[nI,3]==NIL,"",cSepCab+AllTrim(aCpoImpAE2[nI,3]))+CHR(13)+CHR(10)
		Next nI       
		
		MemoWrit(cArqCFG2, cWrite)
		
		cWrite  := ""
		For nI:= 1 To Len(aCpoImpAE4)	
			cWrite += aCpoImpAE4[nI,1]+If(aCpoImpAE4[nI,2]==NIL,"",cSepCab+Alltrim(Str(aCpoImpAE4[nI,2],3)))+If(aCpoImpAE4[nI,3]==NIL,"",cSepCab+AllTrim(aCpoImpAE4[nI,3]))+CHR(13)+CHR(10)
		Next nI       
		
		MemoWrit(cArqCFG3, cWrite)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se foi configurado os campos a serem importados.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (Len(aCpoImpAE1) > 0 .And. Len(aCpoImpAE2) > 0 .And. Len(aCpoImpAE4) > 0)
			lRet:= .T.
		Else
			MsgInfo(STR0012) //"Configuracao de planilha invalida. Por favor configure os dados a serem importados !"
		EndIf
	EndIf	
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003CfgCol ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configuracao das colunas do arquivo texto a serem importadas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 : Array com os campos padroes                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003CfgCol(aCpoImp,cSep, cAlias, aCpoDspAlias, lCarga)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAreaSX3   := SX3->(GetArea())
Local aCpoDisp   := {}, aAuxDisp, nX
lCarga := If(lCarga==NIL, .F., lCarga)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do array de campos disponiveis                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
If (dbSeek(cAlias))
	While SX3->X3_ARQUIVO == cAlias
		If SX3->X3_CAMPO!=cAlias+"_FILIAL" .And. cNivel >= SX3->X3_NIVEL .And.;
			SX3->X3_CONTEXT <> "V" .And. SX3->X3_CAMPO != "AE2_ITEM" .And. SX3->X3_CAMPO != "AE4_ITEM"
			aAdd(aCpoDisp,{SX3->X3_CAMPO,SX3->X3_TAMANHO,SX3->X3_TIPO,SX3->X3_DESCRIC,"N"})
		Endif

		dbSkip()
	End

	aSort(aCpoDisp,,, {|x,y| x[4] < y[4]})
	
EndIf

If ! lCarga
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica qual o tipo de tela sera executado para a configuracao³
	//³dos campos.                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cSep)
		A003DlgA(@aCpoImp,@aCpoDisp, cAlias)
		aCpoDspAlias := aCpoDisp
	Else
	   aAuxDisp := ACLONE(aCpoDisp)
		A003DlgA(@aCpoImp,@aCpoDisp, cAlias)
		aCpoDisp := aAuxDisp
		A003DlgB(@aCpoImp,@aCpoDisp, cAlias)
		aCpoDspAlias := aCpoDisp
	EndIf
Else 

   nX := 1
	While nX <= Len(aCpoDisp)
	  	If ASCAN(aCpoImp, {|aVal| aVal[1] = Alltrim(Upper(aCpoDisp[nX][1]))} ) > 0
	   	ADEL(aCpoDisp, nX)
	   	ASIZE(aCpoDisp, Len(aCpoDisp)-1 )
	  	EndIf
	  nX++
	End
	aCpoDspAlias := aCpoDisp
	
EndIf	
RestArea(aAreaSX3)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003DlgA   ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configuracao das colunas do arquivo texto a serem importadas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 : Array com os campos padroes                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003DlgA(aCpoImp,aCpoDisp, cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCpoDisp   := .F.
Local lCpoSel    := .F.
Local nI         := 0
Local nOpc       := 0
Local nPos       := 0
Local nCpoDisp   := 0
Local nCpoSel    := 0
Local aButtons   := {}
Local aCpoSel    := {}
Local aTitDisp   := {}
Local aTitSel    := {}
Local aCpoDispAux:= {}
Local aCpoSelAux := {}
Local aBtn       := Array(5)
Local oCpoDisp
Local oCpoSel
Local cNomAlias

dbSelectarea("SX2")
dbSeek(cAlias)
cNomAlias := X2Nome()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona botoes na barra.             ³
//³Botao 1 -> Desloca o campo para cima  ³
//³Botao 2 -> Desloca o campo para baixo.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aButtons, { "VCDOWN"  , { || A003UF(@aCpoSel,@aCpoSelAux,@aTitSel,nCpoSel,oCpoSel,.F.) }, STR0013 } ) //"Mover campo para cima"
AAdd( aButtons, { "VCUP", { || A003DWF(@aCpoSel,@aCpoSelAux,@aTitSel,nCpoSel,oCpoSel,.F.)  }, STR0014 } ) //"Mover campo para baixo"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o array de campos esta preenchido.      ³
//³Caso esteja ajusta os array de campos disponiveis e ³
//³capos selecionados.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Len(aCpoImp) > 0)
	For nI:= 1 To Len(aCpoImp)
		If aCpoImp[nI,1] == "____"
			aAdd(aCpoSel,{aCpoImp[nI,1],aCpoImp[nI,2],aCpoImp[nI,3],STR0049})			//"<< BRANCO >>"
		Else
			aAdd(aCpoSel,{aCpoImp[nI,1],aCpoImp[nI,2],aCpoImp[nI,3],Posicione("SX3",2,aCpoImp[nI,1],"X3DESCRIC()","N")})
		EndIf
		
		nPos:= aScan(aCpoDisp,{|x| x[1] == aCpoImp[nI,1]})
		If (nPos > 0)
			aDel(aCpoDisp,nPos)
			aSize(aCpoDisp,Len(aCpoDisp)-1)
		EndIf
			
	Next nI
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tela para a selecao dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg1 FROM 00,00 TO 300,520 TITLE STR0015+" - "+cNomAlias PIXEL //"Selecione os campos"
	
	@15,02  TO 150,108 LABEL STR0016  PIXEL OF oDlg1 //"Campos Disponiveis"
	@15,153 TO 150,257 LABEL STR0017 PIXEL OF oDlg1  //"Campos Selecionados"
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o listbox dos campos disponiveis para a configuracao.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTitDisp:= {}
	aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
				
	@20,05  LISTBOX oCpoDisp VAR nCpoDisp ITEMS aTitDisp SIZE 100,128 ON DBLCLICK A003AF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,nCpoDisp,oCpoDisp,oCpoSel) PIXEL OF oDlg1
	oCpoDisp:SetArray(aTitDisp)
	oCpoDisp:bGotFocus := {|| lCpoDisp:= .T., lCpoSel:= .F.}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o listbox dos campos selecionados para a configuracao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTitSel := {}
	aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})
	@20,155 LISTBOX oCpoSel VAR nCpoSel ITEMS aTitSel SIZE 100,128 ON DBLCLICK A003DF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,nCpoSel,oCpoDisp,oCpoSel) PIXEL OF oDlg1
	oCpoSel:SetArray(aTitSel)
	oCpoSel:bGotFocus := {|| lCpoDisp:= .F., lCpoSel:= .T.}
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria os botoes para a navegacao dos campos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@16 ,110 BUTTON aBtn[1] PROMPT STR0018 SIZE 42,11 PIXEL ACTION A003AAF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,oCpoDisp,oCpoSel) //"Add.&Todos >>"
	@28 ,110 BUTTON aBtn[2] PROMPT STR0019 SIZE 42,11 PIXEL ACTION A003AF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,nCpoDisp,oCpoDisp,oCpoSel)  WHEN lCpoDisp //"&Adicionar >>"
	@40 ,110 BUTTON aBtn[3] PROMPT STR0020 SIZE 42,11 PIXEL ACTION A003DF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,nCpoSel,oCpoDisp,oCpoSel)  WHEN lCpoSel //"<< &Remover"
	@52 ,110 BUTTON aBtn[4] PROMPT STR0021 SIZE 42,11 PIXEL ACTION A003DAF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,oCpoDisp,oCpoSel) //"<< Re&m.Todos"
	@64 ,110 BUTTON aBtn[1] PROMPT STR0048 SIZE 42,11 PIXEL ACTION A003AAB(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,oCpoDisp,oCpoSel) //"BRANCO  >>"
	@115,110 BUTTON aBtn[5] PROMPT STR0022 SIZE 42,11 PIXEL ACTION A003RF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,oCpoDisp,oCpoSel,cAlias) //"&Restaurar"
		
ACTIVATE DIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{||(nOpc:= 1,oDlg1:End())},{|| oDlg1:End()},,aButtons) CENTERED

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona no array com os campos configurados o nome do campo³
//³e seu respectivo tamanho.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpc == 1)
	aCpoImp:= {}
	For nI:= 1 To Len(aCpoSel)
		aAdd(aCpoImp,{aCpoSel[nI,1],aCpoSel[nI,2],aCpoSel[nI,3]})
	Next nI
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003DlgB   ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configuracao das colunas do arquivo texto a serem importadas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 : Array com os campos padroes                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003DlgB(aCpoImp,aCpoDisp, cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nI         := 0
Local nOpc       := 0
Local nPos       := 0
Local aButtons   := {}
Local aCpoSel    := {}
Local aTitSel    := {}
Local aCpoDispAux:= {}
Local aCpoSelAux := {}
Local oCpoSel
Local oOk        := Loadbitmap(GetResources(),"LBOK")	
Local oNo        := Loadbitmap(GetResources(),"LBNO")	
Local cNomAlias

dbSelectarea("SX2")
dbSeek(cAlias)
cNomAlias := X2Nome()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona botoes na barra.             ³
//³Botao 1 -> Desloca o campo para cima  ³
//³Botao 2 -> Desloca o campo para baixo.³
//³Botao 3 -> Altera o tamanho do campo. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aButtons, { "VCDOWN"  , { || (aCpoSel:= aClone(aTitSel),A003UF(@aCpoSel,@aCpoSelAux,@aTitSel,oCpoSel:nAT,oCpoSel,.T.)) }, STR0013 } ) //"Mover campo para cima"
AAdd( aButtons, { "VCUP", { || (aCpoSel:= aClone(aTitSel),A003DWF(@aCpoSel,@aCpoSelAux,@aTitSel,oCpoSel:nAT,oCpoSel,.T.))}, STR0013 } ) //"Mover campo para cima"
AAdd( aButtons, { "EDIT"  , { || A003Tamanho(@oCpoSel,@aTitSel) }, STR0023 } ) //"Altera tamanho do campo"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o array de campos esta preenchido.      ³
//³Caso esteja ajusta os array de campos disponiveis e ³
//³capos selecionados.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Len(aCpoImp) > 0)
	For nI:= 1 To Len(aCpoImp)
	   If AllTrim(aCpoImp[nI,1]) == "____"
   		aAdd(aTitSel,Array(5))
			aTitSel[Len(aTitSel),1]:= "____"
			aTitSel[Len(aTitSel),2]:= aCpoImp[nI,2]
			aTitSel[Len(aTitSel),3]:= aCpoImp[nI,3]
			aTitSel[Len(aTitSel),4]:= STR0049  //"<< BRANCO >>"
			aTitSel[Len(aTitSel),5]:= "S"
		Else
			nPos:= aScan(aCpoDisp,{|x| Alltrim(Upper(x[1])) == Alltrim(Upper(aCpoImp[nI,1]))})
			If (nPos > 0)
				aAdd(aTitSel,aCpoDisp[nPos])
				aTitSel[Len(aTitSel),2]:= aCpoImp[nI,2]
				aTitSel[Len(aTitSel),3]:= aCpoImp[nI,3]
				aTitSel[Len(aTitSel),5]:= "S"
			EndIf
		EndIf
	Next nI

	For nI:= 1 To Len(aCpoDisp)
		nPos:= aScan(aTitSel,{|x| Alltrim(Upper(x[1])) == Alltrim(Upper(aCpoDisp[nI,1]))})
		If (nPos == 0)
			aAdd(aTitSel,aCpoDisp[nI])
		EndIf
	Next nI
Else
	aTitSel := aClone(aCpoDisp)
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tela para a selecao dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg1 FROM 00,00 TO 300,520 TITLE STR0015+" - "+cNomAlias PIXEL //"Selecione os campos"

	@10,02 TO 150,260 LABEL "" PIXEL OF oDlg1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o listbox dos campos selecionados para a configuracao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@15,04 LISTBOX oCpoSel FIELDS HEADER "",STR0024,STR0025 MESSAGE STR0026 ;  //"Campo"###"Tamanho"###"Duplo click para selecionar e alterar o tamanho do campo."
 			ON DBLCLICK (aTitSel[oCpoSel:nAt,5]:= IIf(aTitSel[oCpoSel:nAt,5]=="N","S","N"),oCpoSel:Refresh()) SIZE 253,132 OF oDlg1 PIXEL NOSCROLL 
	oCpoSel:SetArray(aTitSel)
	oCpoSel:bLine:={||{	IIf(aTitSel[oCpoSel:nAt,5] == "S",oOk,oNo),;		
						aTitSel[oCpoSel:nAt,4],;		
					 	aTitSel[oCpoSel:nAt,2]}}              		
	oCpoSel:Refresh()

ACTIVATE DIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{||(nOpc:= 1,oDlg1:End())},{|| oDlg1:End()},,aButtons) CENTERED

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona no array com os campos configurados o nome do campo³
//³e seu respectivo tamanho.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpc == 1)
	aCpoImp:= {}
	For nI:= 1 To Len(aTitSel)
		If (aTitSel[nI,5] == "S")
			aAdd(aCpoImp,{aTitSel[nI,1],aTitSel[nI,2],aTitSel[nI,3]})
		EndIf
	Next nI
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003Tamanho³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move todos os campos do array de campos disponiveis para      ³±±
±±³          ³array de campos selecionados.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003Tamanho(oCpoSel,aTitSel)
Local oDlg1
Local oGet                        
Local nTam:= aTitSel[oCpoSel:nAT,2]

DEFINE MSDIALOG oDlg1 TITLE STR0027 FROM 001,001 TO 150, 250 OF oMainWnd PIXEL //"Configuracao de Tamanho"
    @002,002 TO 50,125 LABEL "" OF oDlg1 PIXEL

	@010,005 SAY aTitSel[oCpoSel:nAT,4] PIXEL SIZE 50,8 OF oDlg1

	@020,005 SAY STR0028 PIXEL SIZE 50,8 OF oDlg1 //"Tamanho Atual"
	@020,055 MSGET aTitSel[oCpoSel:nAT,2] PIXEL SIZE 60,8 OF oDlg1 WHEN .F.

	@035,005 SAY STR0029  PIXEL SIZE 50,8 OF oDlg1 //"Tamanho Novo"
	@035,055 MSGET oGet VAR nTam PIXEL SIZE 60,8 OF oDlg1 PICTURE "@E 9999"

	DEFINE SBUTTON FROM 55, 60   TYPE 1 ENABLE OF oDlg1 ACTION (aTitSel[oCpoSel:nAT,2]:= nTam,oDlg1:End())
	DEFINE SBUTTON FROM 55, 90   TYPE 2 ENABLE OF oDlg1 ACTION (oDlg1:End())

ACTIVATE MSDIALOG oDlg1 CENTERED

oCpoSel:Refresh()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003AAF    ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move todos os campos do array de campos disponiveis para      ³±±
±±³          ³array de campos selecionados.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003AAF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,oCpoDisp,oCpoSel)
Local nI:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDispAux:= aClone(aCpoDisp)
aCpoSelAux := aClone(aCpoSel)

If (Len(aCpoDisp) > 0)
	For nI := 1 to Len(aCpoDisp)
		aAdd(aCpoSel,aCpoDisp[nI])
	Next

	aCpoDisp:= {}

	aTitDisp:= {}
	aTitSel := {}
	aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
	aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})

	oCpoDisp:SetArray(aTitDisp)
	oCpoDisp:Refresh()

	oCpoSel:SetArray(aTitSel)
	oCpoSel:Refresh()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003AAB    ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move todos os campos do array de campos disponiveis para      ³±±
±±³          ³array de campos selecionados.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003AAB(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,oCpoDisp,oCpoSel)
Local nI:= 0

aAdd(aCpoSel,{"____",1,"C",STR0049,"N"})  //"<< BRANCO >>"

aTitDisp:= {}
aTitSel := {}
aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})

oCpoDisp:SetArray(aTitDisp)
oCpoDisp:Refresh()

oCpoSel:SetArray(aTitSel)
oCpoSel:Refresh()


Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003AF      ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move campo disponivel para array de campos selecionados       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003AF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,nCpoDisp,oCpoDisp,oCpoSel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDispAux:= aClone(aCpoDisp)
aCpoSelAux := aClone(aCpoSel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona o campo no array de selecionados e exclui do³
//³array de disponiveis.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aCpoSel,aCpoDisp[nCpoDisp])

aDel(aCpoDisp,nCpoDisp)
aSize(aCpoDisp,Len(aCpoDisp)-1)
aSort(aCpoDisp,,, {|x,y| x[4] < y[4]})

aTitDisp:= {}
aTitSel := {}
aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})

oCpoDisp:SetArray(aTitDisp)
oCpoDisp:Refresh()

oCpoSel:SetArray(aTitSel)
oCpoSel:Refresh()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003DF       ³ Autor ³ Fabio Rogerio Pereira³ Data ³03-10-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move campo selecionados para array de campos disponiveis      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003DF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,nCpoSel,oCpoDisp,oCpoSel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDispAux:= aClone(aCpoDisp)
aCpoSelAux := aClone(aCpoSel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona o campo no array de disponiveis e exclui do ³
//³array de selecionados.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aCpoDisp,aCpoSel[nCpoSel])

aDel(aCpoSel,nCpoSel)
aSize(aCpoSel,Len(aCpoSel)-1)

aSort(aCpoDisp,,, {|x,y| x[4] < y[4]})

aTitDisp:= {}
aTitSel := {}
aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})

oCpoDisp:SetArray(aTitDisp)
oCpoDisp:Refresh()

oCpoSel:SetArray(aTitSel)
oCpoSel:Refresh()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003DAF    ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move todos os campos do array de campos selecionados para     ³±±
±±³          ³array de campos disponiveis.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003DAF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,oCpoDisp,oCpoSel)
Local nI:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDispAux:= aClone(aCpoDisp)
aCpoSelAux := aClone(aCpoSel)

If (Len(aCpoSel) > 0)
	For nI := 1 to Len(aCpoSel)
		aAdd(aCpoDisp,aCpoSel[nI])
	Next
	aSort(aCpoDisp,,, {|x,y| x[4] < y[4]})
	
	aCpoSel := {}
	aTitDisp:= {}
	aTitSel := {}
	aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
	aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})

	oCpoDisp:SetArray(aTitDisp)
	oCpoDisp:Refresh()

	oCpoSel:SetArray(aTitSel)
	oCpoSel:Refresh()
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003UF     ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move o campo para uma posicao acima dentro do array           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003UF(aCpoSel,aCpoSelAux,aTitSel,nCpoSel,oCpoSel,lAddTam)
Local aCampoAux:= {}
Local nI       := 0
Local oOk
Local oNo

DEFAULT lAddTam:= .F.

If (Len(aCpoSel) == 0)
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoSelAux := aClone(aCpoSel)

If (nCpoSel > 1)
	aCampoAux         := aCpoSel[nCpoSel-1]
	aCpoSel[nCpoSel-1]:= aCpoSel[nCpoSel]
	aCpoSel[nCpoSel]  := aCampoAux

	aTitSel := {}
	If lAddTam
		oOk:= Loadbitmap(GetResources(),"LBOK")	
		oNo:= Loadbitmap(GetResources(),"LBNO")	

		aTitSel:= aClone(aCpoSel)
		oCpoSel:SetArray(aTitSel)
		oCpoSel:bLine:={||{	IIf(aTitSel[oCpoSel:nAt,5] == "S",oOk,oNo),;		
							aTitSel[oCpoSel:nAt,4],;		
						 	aTitSel[oCpoSel:nAt,2]}}              		
	Else
		aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})
		oCpoSel:SetArray(aTitSel)
	EndIf

	oCpoSel:nAT:= nCpoSel-1
	oCpoSel:Refresh()
EndIf 

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003DWF    ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move o campo para uma posicao abaixo dentro do array          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003DWF(aCpoSel,aCpoSelAux,aTitSel,nCpoSel,oCpoSel,lAddTam)
Local aCampoAux:= {}
Local nI       := 0
Local oOk
Local oNo

DEFAULT lAddTam:= .F.

If (Len(aCpoSel) == 0)
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoSelAux := aClone(aCpoSel)

If (nCpoSel < Len(aCpoSel))
	aCampoAux         := aCpoSel[nCpoSel+1]
	aCpoSel[nCpoSel+1]:= aCpoSel[nCpoSel]
	aCpoSel[nCpoSel]  := aCampoAux

	aTitSel := {}
	If lAddTam
		oOk:= LoaDbitmap(GetResources(),"LBOK")	
		oNo:= LoaDbitmap(GetResources(),"LBNO")	

		aTitSel:= aClone(aCpoSel)
		oCpoSel:SetArray(aTitSel)
		oCpoSel:bLine:={||{	IIf(aTitSel[oCpoSel:nAt,5] == "S",oOk,oNo),;		
							aTitSel[oCpoSel:nAt,4],;		
						 	aTitSel[oCpoSel:nAt,2]}}              		
	Else
		aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})
		oCpoSel:SetArray(aTitSel)
    EndIf
    
	oCpoSel:nAT:= nCpoSel+1
	oCpoSel:Refresh()
EndIf 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A003RF     ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Restaura arrays originais                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A003RF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,oCpoDisp,oCpoSel,cAlias)
Local aCpoAux1:= {}
Local aCpoAux2:= {}
Local nI      := 0
Local aAreaSX3:= SX3->(GetArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoAux1:= aClone(aCpoDisp)
aCpoAux1:= aClone(aCpoSel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restura a configuracao anterior dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDisp:= aClone(aCpoDispAux)
aCpoSel := aClone(aCpoSelAux)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual como anterior.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDispAux:= aClone(aCpoAux1)
aCpoSelAux := aClone(aCpoAux2)

If (Len(aCpoDisp) == 0) .And. (Len(aCpoSel) == 0)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do array de campos disponiveis                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSetOrder(1)
	If (dbSeek(cAlias))
		While SX3->X3_ARQUIVO == cAlias
			If SX3->X3_CAMPO!=cAlias+"_FILIAL" .And. cNivel >= SX3->X3_NIVEL .And.;
				SX3->X3_CONTEXT <> "V" .And. SX3->X3_CAMPO != "AE2_ITEM" .And. SX3->X3_CAMPO != "AE4_ITEM"
				aAdd(aCpoDisp,{SX3->X3_CAMPO,SX3->X3_TAMANHO,SX3->X3_TIPO,SX3->X3_DESCRIC})
			Endif
	
			dbSkip()
		End
	EndIf
EndIf

aSort(aCpoDisp,,,{|x,y| x[4] < y[4]})

aTitDisp:= {}
aTitSel := {}
aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})

oCpoDisp:SetArray(aTitDisp)
oCpoDisp:Refresh()

oCpoSel:SetArray(aTitSel)
oCpoSel:Refresh()

RestArea(aAreaSX3)
Return Nil

Static Function A003GrvCfg(aCpoImpAE1, aCpoImpAE2, aCpoImpAE4, cArqCFG1, cArqCFG2, cArqCFG3)
Local cWrite  := "", nI
Local cSepCab := ";"
For nI:= 1 To Len(aCpoImpAE1)	
	cWrite += aCpoImpAE1[nI,1]+If(aCpoImpAE1[nI,2]==NIL,"",cSepCab+Alltrim(Str(aCpoImpAE1[nI,2],3)))+If(aCpoImpAE1[nI,3]==NIL,"",cSepCab+AllTrim(aCpoImpAE1[nI,3]))+CHR(13)+CHR(10)
Next nI       

MemoWrit(cArqCFG1,cWrite)

cWrite  := ""
For nI:= 1 To Len(aCpoImpAE2)	
	cWrite += aCpoImpAE2[nI,1]+If(aCpoImpAE2[nI,2]==NIL,"",cSepCab+Alltrim(Str(aCpoImpAE2[nI,2],3)))+If(aCpoImpAE2[nI,3]==NIL,"",cSepCab+AllTrim(aCpoImpAE2[nI,3]))+CHR(13)+CHR(10)
Next nI       

MemoWrit(cArqCFG2, cWrite)

cWrite  := ""
For nI:= 1 To Len(aCpoImpAE4)	
	cWrite += aCpoImpAE4[nI,1]+If(aCpoImpAE4[nI,2]==NIL,"",cSepCab+Alltrim(Str(aCpoImpAE4[nI,2],3)))+If(aCpoImpAE4[nI,3]==NIL,"",cSepCab+AllTrim(aCpoImpAE4[nI,3]))+CHR(13)+CHR(10)
Next nI       

MemoWrit(cArqCFG3, cWrite)

Return .T. 

Static Function A003Sep(xPar)
Local cSepCab := ";"
Local cSep := "" 

If xPar == "1"
	cSep    := cSepCab
EndIf	

Return(cSep)
