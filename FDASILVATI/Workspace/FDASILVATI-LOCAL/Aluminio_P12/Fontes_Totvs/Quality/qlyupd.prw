#include "Protheus.ch"

Static __hLog
Static __cRdd 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdateSxs ³ Autor ³ Mauro Sergio Testoni  ³ Data ³ 08/12/02        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta dicionarios do Ambiente Quality      		                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ UpdateSxs(aSx2,aSix,aSx3,lProcesso)                             	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdateSxs(aSX2,aSix,aCampos,aSxb,aSx7,lProcesso)
Local i			:= 0
Local cArqSx2	:= ""
Local cIndSx2	:= ""
Local cArqSx3	:= ""
Local cIndSx3	:= ""
Local cArqSxb	:= ""
Local cIndSxb	:= ""
Local cArqSx7	:= ""
Local cIndSx7	:= ""
Local aBanco	:= {}
Local cAlias	:= ""
Local nStart	:= 0
Local cExtArq	:= If (Subs(GetVersao(),5,4)$ "5.07/5.08/6.08",".DBF",GetDbExtension())
Local aAltBase	:= {}
Local lAtualiza	:= .T.
Local lVirtual 	:= .F.
Local cSx2		:= ""
Local aAlt		:= {}
Local nStr		:= 0
Local cOperacao := ""
Local lAltBase	:= .F.
Local lExclui	:= .T.
Local aCpoSx2	:= { 	"X2_CHAVE", "X2_PATH", "X2_ARQUIVO", "X2_NOME", "X2_NOMESPA",;
						"X2_ROTINA", "X2_MODO" }
Local aCpoSx3	:= { 	"X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO", "X3_TIPO", "X3_TAMANHO",;
						"X3_DECIMAL", "X3_TITULO", "X3_TITSPA", "X3_TITENG", "X3_DESCRIC",;
						"X3_DESCSPA", "X3_DESCENG", "X3_PICTURE", "X3_VALID", "X3_USADO",;
						"X3_RELACAO", "X3_F3", "X3_NIVEL", "X3_RESERV", "X3_CHECK",;
						"X3_TRIGGER", "X3_PROPRI", "X3_BROWSE", "X3_VISUAL", "X3_CONTEXT",;
						"X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX", "X3_CBOXSPA", "X3_CBOXENG",;
						"X3_PICTVAR", "X3_WHEN", "X3_INIBRW", "X3_GRPSXG", "X3_FOLDER" }
Local aCpoSix	:= { 	"INDICE", "ORDEM", "CHAVE", "DESCRICAO", "DESCSPA", "DESCENG",;
						"PROPRI", "F3" }
Local aCpoSxB	:= { 	"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI",;
						"XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }
Local aCpoSx7	:= {	"X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO",;
						"X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE", "X7_PROPRI",;
						"X7_CONDIC" }
Local aSx2C		:= AClone(aSx2)
Local aSixC		:= AClone(aSix)
Local aSx3C		:= AClone(aCampos)
Local cIndex1	:= ""
Local aChaves	:= {}
Local aGrava 	:= {}
Local nChaves
Local cChave 	:= ""
Local nRecno	:= 0
Local cOrdem    := ""
Local aTabAdd   := {}
Local nX, nArquivo, nCampos
Default aSX2	  := {}
Default aSix	  := {}
Default aCampos	  := {} 
Default lProcesso := .T.

Private aLog     := If(Type("aLog")<>"U",aLog,{})

//Montagem Nome SX2
cArqSx2 := "SX2" + SM0->M0_CODIGO + "0"
cIndSx2 := cArqSx2
//backup do SX2
Ferase(cArqSx2+".#DB")
__CopyFile(cArqSx2+cExtArq,cArqSx2+".#DB")
//--Abertura Sx2  
If ( MsFile(cArqSX2+cExtArq,,__LocalDriver) )
	MsOpEndbf(.T.,__LocalDriver,cArqSX2,"SX2",.F.,.F.)
	MsOpenIdx(cIndSx2+'1','X2_CHAVE'			 ,.T.,,,cIndSx2)
	dbSetIndex(cIndSx2)  
Else
	If lProcesso
		If aTotRegs[2]== 0
			cLog := "Arquivo nao encontrado"
			Aadd(aTitle,cLog)  
			Aadd(aLog,{})
			aTotRegs[2] := len(aLog)
		EndIf                  
		Aadd(aLog[aTotRegs[2]],cArqSX2 )  
	EndIf
	Return( NIL )
EndIf

//Montagem Nome Sindex
cArqSix := "SIX" + SM0->M0_CODIGO + "0"
cIndSix := cArqSix
If ! File(cArqSix+cExtArq)
	cArqSix := "SINDEX" 
	cIndSix := cArqSix
Endif
//Backup do Sindex
Ferase(cArqSix+".#DB")
__CopyFile(cArqSix+cExtArq,cArqSix+".#DB")
//--Abertura Sindex                   
If ( MsFile(cArqSIX+cExtArq,,__LocalDriver) )
	MsOpEndbf(.T.,__LocalDriver,cArqSIX,"SIX",.F.,.F.)
	MsOpenIdx(cIndSix,'INDICE+ORDEM'	 ,.T.,,,cIndSix)
	dbSetIndex(cIndSix)
Else             
	If lProcesso
		If aTotRegs[2]== 0
			cLog := "Arquivo  nao encontrado"
			Aadd(aTitle,cLog)  
			Aadd(aLog,{})
			aTotRegs[2] := len(aLog)
		EndIf       
		Aadd(aLog[aTotRegs[2]],cArqSIX)  
	EndIf
EndIf

//--Montagem Nome SX3
cArqSx3 := "SX3" + SM0->M0_CODIGO + "0"
cIndSx3 := cArqSx3
//backup do SX3
Ferase(cArqSx3+".#DB")
__CopyFile(cArqSx3+cExtArq,cArqSx3+".#DB")
//abre o SX3 da empresa
If ( MsFile(cArqSX3+cExtArq,,__LocalDriver) )
	MsOpEndbf(.T.,__LocalDriver,cArqSX3,"SX3",.F.,.F.)
	MsOpenIdx(cIndSx3+'1','X3_ARQUIVO+X3_ORDEM'			 ,.T.,,,cIndSx3)
	MsOpenIdx(cIndSx3+'2','X3_CAMPO'					 ,.T.,,,cIndSx3)
	MsOpenIdx(cIndSx3+'3','X3_GRPSXG+X3_ARQUIVO+X3_ORDEM',.T.,,,cIndSx3)
	MsOpenIdx(cIndSx3+'4','X3_FOLDER+X3_ORDEM'			 ,.T.,,,cIndSx3)
	dbSetIndex(cIndSx3)
Else
    If lProcesso
		If aTotRegs[2]== 0
			cLog := "Arquivo nao encontrado"
			Aadd(aTitle,cLog)  
			Aadd(aLog,{})
			aTotRegs[2] := len(aLog)
		EndIf         
		Aadd(aLog[aTotRegs[2]],cArqSX3)  
	EndIf	         
EndIf

//--Montagem Nome SX7
cArqSx7 := "SX7" + SM0->M0_CODIGO + "0"
cIndSx7 := cArqSx7
//backup do SX7
Ferase(cArqSx7+".#DB")
__CopyFile(cArqSx7+cExtArq,cArqSx7+".#DB")
//abre o SX7 da empresa
If ( MsFile(cArqSX7+cExtArq,,__LocalDriver) )
	MsOpEndbf(.T.,__LocalDriver,cArqSX7,"SX7",.F.,.F.)
	MsOpenIdx(cIndSx7+'1','X7_CAMPO+X7_SEQUENC'			 ,.T.,,,cIndSx7)
	dbSetIndex(cIndSx7)
Else
	If lProcesso
		If aTotRegs[2]== 0
			cLog := "Arquivo nao encontrado"
			Aadd(aTitle,cLog)  
			Aadd(aLog,{})
			aTotRegs[2] := len(aLog)
		EndIf         
		Aadd(aLog[aTotRegs[2]],cArqSX7)  
	EndIf         
EndIf

//--Montagem Nome SXB
cArqSxb := "SXB" + SM0->M0_CODIGO + "0"
cIndSxb := cArqSxb
//backup do SXB
Ferase(cArqSxb+".#DB")
__CopyFile(cArqSxb+cExtArq,cArqSxb+".#DB")
//abre o SXB da empresa
If ( MsFile(cArqSXb+cExtArq,,__LocalDriver) )
	MsOpEndbf(.T.,__LocalDriver,cArqSXB,"SXB",.F.,.F.)
	MsOpenIdx(cIndSxB+'1','XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA',.T.,,,cIndSxb)
	dbSetIndex(cIndSxB)
Else
	If lProcesso
		If aTotRegs[2]== 0
			cLog := "Arquivo nao encontrado"
			Aadd(aTitle,cLog)  
			Aadd(aLog,{})
			aTotRegs[2] := len(aLog)
		EndIf         
		Aadd(aLog[aTotRegs[2]],cArqSXB)
	EndIf         
EndIf

For nArquivo := 1 To Len(aSx2)
	If ValType(aSx2[nArquivo][Len(aSx2[nArquivo])]) = "L"
		DbSelectArea("SX3")
		DbSetOrder(1)
		DbSeek(aSx2[nArquivo][1])		// Tabelas a serem deletadas do SX3
		While X3_ARQUIVO = aSx2[nArquivo][1] .And. ! Eof()
			Aadd(aCampos, {})
			For nX := 1 To Len(aCpoSx3)
				Aadd(aCampos[Len(aCampos)], &("SX3->" + aCpoSx3[nX]))
			Next
			Aadd(aCampos[Len(aCampos)], .T.)
			DbSkip()
		EndDo

		DbSelectArea("SIX")
		DbSetOrder(1)
		DbSeek(aSx2[nArquivo][1])		// Tabelas a serem deletadas do SIX
		While INDICE = aSx2[nArquivo][1] .And. ! Eof()
			Aadd(aSix, {})
			For nX := 1 To Len(aCpoSix)
				Aadd(aSix[Len(aSix)], &("SIX->" + aCpoSix[nX]))
			Next
			Aadd(aSix[Len(aSix)], .T.)
			DbSkip()
		EndDo
	Endif
Next

If lProcesso
	BarGauge2Set( Len(aCampos) + Len(aSix) + Len(aSxb) + Len(aSx7) )
EndIf
//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºATUALIZANDO SX2            º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
dbSelectArea("SX2")
For nX := 1 to Len(aSx2)
	lExclui := .F.
	If ValType(aSx2[nx][Len(aSx2[nX])]) = "L"
		lExclui := .T.
	Endif
	If ! dbSeek(aSx2[nX,1]) .And. ! lExclui
		If lProcesso
			If aTotRegs[3]== 0
				aTotRegs[3] := len(aLog)
			EndIf                  
			Aadd(aLog[aTotRegs[3]],{})
			Aadd(aLog[aTotRegs[3]],"Arquivo "+aSX2[nX,1]+" - "+aSX2[nX,3]+"  (SX2)"  )  
		EndIf 
		RecLock("SX2",.T.)
		lGravax2 := .T.
		SX2->X2_CHAVE 	:= aSx2[nX,1]
		SX2->X2_PATH	:= aSx2[nX,2]
		SX2->X2_ARQUIVO := aSx2[nX,1]+SM0->M0_CODIGO+"0"
		SX2->X2_NOME	:= aSx2[nX,3]
		SX2->X2_NOMESPA	:= aSx2[nX,4]
		SX2->X2_NOMEENG	:= aSx2[nX,5]
		If X2_CHAVE = "QUJ"
			SX2->X2_MODO := ModoQuj()
		ElseIf X2_CHAVE = "QUJ"
			SX2->X2_MODO := ModoQdz()
		Else
			SX2->X2_MODO := aSx2[nX,6]
		Endif
		SX2->X2_ROTINA	:= aSx2[nX,7]
		MsUnLock()
		Aadd(aTabAdd, SX2->X2_CHAVE)
	ElseIf Found() .And. lExclui
		If lProcesso
			If aTotRegs[3]== 0
				aTotRegs[3] := len(aLog)
			EndIf                  
			Aadd(aLog[aTotRegs[3]],{})
			Aadd(aLog[aTotRegs[3]],"Arquivo "+aSX2[nX,1]+" - "+aSX2[nX,3]+"  (SX2) EXCLUIDO")
		EndIf
		RecLock("SX2",.F.)
		DbDelete()
		MsUnLock()
	Else 
		If lProcesso
			If aTotRegs[3]== 0
				aTotRegs[3] := len(aLog)
			EndIf                  
			Aadd(aLog[aTotRegs[3]],{})
			Aadd(aLog[aTotRegs[3]],"Arquivo "+aSX2[nX,1]+" - "+aSX2[nX,3] +" ja foi atualizado anteriormente no SX2")
		EndIf
	Endif
Next
	

//Atualizacao do X2_UNICO
//aAreaSX2 := SX2->(GetArea())
SX2->(dbSetOrder(1))
If SX2->(dbSeek("ICD"))            
	RecLock("SX2",.F.)
	SX2->X2_UNICO := "ICD_FILIAL+ICD_RESPPQ+ICD_CODQT+ICD_PROCES+ICD_OBJCON+ICD_CODQST"
	MsUnLock()
EndIf
If SX2->(dbSeek("ICP"))            
	RecLock("SX2",.F.)
	SX2->X2_UNICO := "ICP_FILIAL+ICP_CODPQ+ICP_CODQT+ICP_PROCES+ICP_OBJCON+ICP_CODQST+ICP_MAT+ICP_RISCO"
	MsUnLock()
EndIf
//RestArea(aAreaSX2)


//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºATUALIZANDO SX3            º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
dbSelectArea("SX3")
dbSetOrder(2)
For nX := 1 to Len(aCampos)
	
	If lProcesso		
		IncProcG2("Atualizando campo "+aCampos[nX,03] )
	EndIf
	
	lInclui 	:= ! dbSeek(Left(aCampos[nX,3] + Space(10), 10))
    lAtualiza 	:= lInclui

	lExclui := .F.
	If ValType(aCampos[nx][Len(aCampos[nX])]) = "L"
		lExclui := .T.
		lAtualiza := .F.
	Endif
		
	If ! lInclui .And. ! lExclui
		lAtualiza := .F.
		For nCampos := 1 To Len(aCpoSx3)
			If ValType(aCampos[nX,nCampos]) = "C"
				aCampos[nX,nCampos] := Left(aCampos[nX,nCampos] + Space(Len(&(aCpoSx3[nCampos]))), Len(&(aCpoSx3[nCampos])))
			Endif
			If 	! aCpoSx3[nCampos] $ "X3_ORDEM,X3_VLDUSER" .And.;
				&(aCpoSx3[nCampos]) <> aCampos[nX,nCampos]
				lAtualiza := .T.
				Exit
			Endif
		Next
	Endif
	
	If lProcesso	
		If nX == 1
			If aTotRegs[3]== 0
				aTotRegs[3] := len(aLog)
			EndIf                  
			Aadd(aLog[aTotRegs[3]],{})
			Aadd(aLog[aTotRegs[3]],Space(06)+"Atualizacao de campos no SX3")
			Aadd(aLog[aTotRegs[3]],space(06)+"----------------------------")  
		EndIF	
		
	    If cSx2 <> aCampos[nX,1]
			If nX > 1
				Aadd(aLog[aTotRegs[3]],"")
			Endif
			Aadd(aLog[aTotRegs[3]],"Arquivo "+aCampos[nX,1])
		Endif
		If lExclui
			cOperacao := 	" [EXCLUIDO]"
		Else
			cOperacao := 	If(lAtualiza, If(lInclui, " [INCLUIDO]", " [ALTERADO]"),;
							" ja foi atualizado anteriormente")
		Endif
		If nX = 1 .Or. (nX > 1 .And. aCampos[nX,1] <> aCampos[nX - 1,1])
			Aadd(aLog[aTotRegs[3]],Space(06)+"SX3" + SM0->M0_CODIGO + "0"+"- "+aCampos[nX,3]+cOperacao)
		Else
			Aadd(aLog[aTotRegs[3]],Space(12)+"- "+aCampos[nX,3]+cOperacao)
		Endif
    EndIf
    
	If lAtualiza .Or. lExclui
		cOrdem := ""
		If lInclui .And. Ascan(aTabAdd, aCampos[nX,01]) = 0	// Procuro a proxima
			DbSetOrder(1)								// Ordem de tabelas existentes
			DbSeek(Soma1(aCampos[nX,01]), .T.)
			DbSkip(-1)
			cOrdem := Soma1(X3_ORDEM)
			DbSetOrder(2)
		Else
			cOrdem := aCampos[nX,02]
		Endif
		
		RecLock("SX3",lInclui)
		If ! lExclui
			lVirtual := .F.
			aAlt 	 := {}
	        If lInclui 
		        lAltBase := .T.
		 	Else
	            lAltBase := .F.
				If X3_TAMANHO <> aCampos[nX,5] .Or. X3_DECIMAL <> aCampos[nX,6]
					lAltBase := .T.
				Endif
		 	Endif
		 	
			For nCampos := 1 To Len(aCpoSx3)
				If (! lInclui .And. ! aCpoSx3[nCampos] $ "X3_ORDEM,X3_VLDUSER") .Or. lInclui
					If ValType(aCampos[nX,nCampos]) = "C"
						aCampos[nX,nCampos] := Left(aCampos[nX,nCampos] + Space(Len(&(aCpoSx3[nCampos]))), Len(&(aCpoSx3[nCampos])))
					Endif
					If aCpoSx3[nCampos] <> "X3_ARQUIVO" .And. &(aCpoSx3[nCampos]) <>;
																 aCampos[nX,nCampos]
						Aadd(aAlt, { Left(aCpoSx3[nCampos] + Space(10), 10),;
										&(aCpoSx3[nCampos]), aCampos[nX,nCampos]})
					Endif
					&(aCpoSx3[nCampos]) := aCampos[nX,nCampos]
					If aCpoSx3[nCampos] = "X3_CONTEXT" .And. aCampos[nX,nCampos] = "V"
						lVirtual := .T.
					Endif
				Endif
			Next
			
			If lProcesso	
				For nCampos := 1 To Len(aAlt)
					If AllTrim(aAlt[nCampos][1]) $ "X3_TAMANHO,X3_DECIMAL,X3_NIVEL"
						nStr := If(aAlt[nCampos][1] = "X3_TAMANHO", 3, 1)
						If lInclui
							Aadd(aLog[aTotRegs[3]],Space(2)+	aAlt[nCampos][1]+"- " +;
																Str(aAlt[nCampos][3], nStr))
						Else
							Aadd(aLog[aTotRegs[3]],Space(2)+	aAlt[nCampos][1]+"- Anterior " +;
																Str(aAlt[nCampos][2], nStr))
							Aadd(aLog[aTotRegs[3]],Space(12) +	"- Atual " +;
																Str(aAlt[nCampos][3], nStr))
						Endif
					Else
						If lInclui
							Aadd(aLog[aTotRegs[3]],Space(2)+	aAlt[nCampos][1]+"- " +;
																aAlt[nCampos][3])  
						Else
							Aadd(aLog[aTotRegs[3]],Space(2)+	aAlt[nCampos][1]+"- Anterior " +;
																aAlt[nCampos][2])  
							Aadd(aLog[aTotRegs[3]],Space(12) +	"- Atual " +;
																aAlt[nCampos][3])  
						Endif
					Endif
				Next
		
				If nX <> Len(aCampos) .And. aCampos[nX,1] = aCampos[nX + 1,1]
					Aadd(aLog[aTotRegs[3]],"")
				Endif
			EndIf
			
			If lAltBase .And. ! lVirtual .And. Ascan(aAltBase, aCampos[nX,1]) = 0
				Aadd(aAltBase, aCampos[nX,1])
			EndIf	
		Endif
		If lInclui
			Replace X3_ORDEM With cOrdem
		Endif
		MsUnlock()
	Endif
	cSx2 := aCampos[nX,1]
Next nX

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºATUALIZANDO SINDEX         º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

dbSelectArea("SIX")        
For nX := 1 to Len(aSix)
	lExclui := .F.
	If ValType(aSix[nx][Len(aSix[nX])]) = "L"
		lExclui := .T.
	Endif
	If ! dbSeek(aSix[nX,1]+aSix[nX,2]) .And. ! lExclui
		If lProcesso
			If nX == 1
				Aadd(aLog[aTotRegs[3]],{})
				Aadd(aLog[aTotRegs[3]],Space(06)+"Atualizacao de indices no SINDEX ")  
				Aadd(aLog[aTotRegs[3]],Space(12)+"- "+aSix[nX,2]+" - "+aSix[nX,4])  
			Else          
				Aadd(aLog[aTotRegs[3]],Space(12)+"- "+aSix[nX,2]+" - "+aSix[nX,4])  
			EndIF	    
		EndIf

		RecLock("SIX",.T.)
		SIX->INDICE 		:= aSix[nX,1]
		SIX->ORDEM			:= aSix[nX,2]
		SIX->CHAVE			:= aSix[nX,3]
		SIX->DESCRICAO		:= aSix[nX,4]
		SIX->DESCSPA		:= aSix[nX,5]
		SIX->DESCENG		:= aSix[nX,6]
		SIX->PROPRI			:= aSix[nX,7]
		SIX->F3				:= aSix[nX,8]
		MsUnlock()                                    
	ElseIf Found() .And. !lExclui .And. UPPER(Alltrim(aSIX[nX,3]))!=UPPER(AllTrim(SIX->CHAVE))
		If lProcesso
			If nX == 1      
				Aadd(aLog[aTotRegs[3]],{})
				Aadd(aLog[aTotRegs[3]],Space(06)+"Atualizacao de chave do indice no SINDEX ")  
				Aadd(aLog[aTotRegs[3]],Space(12)+"- "+aSix[nX,2]+" - "+aSix[nX,4])  
			Else          
				Aadd(aLog[aTotRegs[3]],Space(12)+"- "+aSix[nX,2]+" - "+aSix[nX,4])  
			EndIF	    
		EndIf
		RecLock("SIX",.F.)
		SIX->CHAVE			:= aSix[nX,3]
		SIX->DESCRICAO		:= aSix[nX,4]
		SIX->DESCSPA		:= aSix[nX,5]
		SIX->DESCENG		:= aSix[nX,6]
		SIX->PROPRI			:= aSix[nX,7]
		SIX->F3				:= aSix[nX,8]
		MsUnlock()
	ElseIf Found() .And. lExclui
		RecLock("SIX",.F.)
		DbDelete()
		MsUnlock()
	Else              
		If lProcesso
			If nX == 1
				Aadd(aLog[aTotRegs[3]],{})
				Aadd(aLog[aTotRegs[3]],Space(06)+"Atualizacao de indices no SINDEX ")  
				Aadd(aLog[aTotRegs[3]],Space(12)+"- "+aSix[nX,1]+"/"+aSix[nX,2]+" - "+"("+aSix[nX,4]+")"+" ja foi atualizado anteriormente ")  
			Else
				Aadd(aLog[aTotRegs[3]],Space(12)+"- "+aSix[nX,1]+"/"+aSix[nX,2]+" - "+"("+aSix[nX,4]+")"+" ja foi atualizado anteriormente ")  
			EndIf
		EndIf	
	Endif
Next nX

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºATUALIZANDO SXB            º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
dbSelectArea("SXB")
dbSetOrder(1)
For nX := 1 to Len(aSxb)
	If lProcesso	
		IncProcG2("Atualizando item da consulta "+aSxb[nX,1] )
	EndIf
	
	lInclui 	:= ! dbSeek(aSxb[nX,1]+aSxb[nX,2]+aSxb[nX,3]+aSxb[nX,4])
    lAtualiza 	:= lInclui
    lExclui		:= .F.

    If Len(aSxb[nX]) > Len(aCpoSxb) .And. aSxb[nX][Len(aCpoSxb)]
    	lAtualiza 	:= ! lInclui
    	lExclui 	:= .T.
    	lInclui 	:= .F.
    Endif
		
	If ! lInclui .And. ! lExclui
		lAtualiza := .F.
		For nCampos := 1 To Len(aCpoSxb)
			If ValType(aSxb[nX,nCampos]) = "C"
				aSxb[nX,nCampos] := Left(aSxb[nX,nCampos] + Space(Len(&(aCpoSxb[nCampos]))), Len(&(aCpoSxb[nCampos])))
			Endif
			If 	&(aCpoSxb[nCampos]) <> aSxb[nX,nCampos]
				lAtualiza := .T.
				Exit
			Endif
		Next
	Endif
	
	If lProcesso
		If nX == 1
			If aTotRegs[3]== 0
				aTotRegs[3] := len(aLog)
			EndIf
			Aadd(aLog[aTotRegs[3]],{})
			Aadd(aLog[aTotRegs[3]],Space(06)+"Atualizacao das consultas padrao SXB")
			Aadd(aLog[aTotRegs[3]],space(06)+"------------------------------------")  
		EndIF       
	EndIf

	If lAtualiza
		If lExclui
			cOperacao := " [EXCLUIDO]"
		Else
			cOperacao := If(lInclui, " [INCLUIDO]", " [ALTERADO]")
		Endif
	Else
		cOperacao := If(lExclui, 	" ja excluido anteriormente",;
									" ja foi atualizado anteriormente")
	Endif

	If lProcesso
		If nX = 1 .Or. (nX > 1 .And. aSxb[nX,1] <> aSxb[nX - 1,1])
			If nX > 1
				Aadd(aLog[aTotRegs[3]],"")
			Endif
			Aadd(aLog[aTotRegs[3]],Space(06)+"SXB" + SM0->M0_CODIGO + "0"+"- "+aSxb[nX,1]+"-"+aSxb[nX,2]+"-"+aSxb[nX,3]+"-"+aSxb[nX,4]+cOperacao)
		Else
			Aadd(aLog[aTotRegs[3]],Space(12)+"- "+aSxb[nX,1]+"-"+aSxb[nX,2]+"-"+aSxb[nX,3]+"-"+aSxb[nX,4]+cOperacao)
		Endif       
	EndIf
	
	If lAtualiza
		RecLock("SXB",lInclui)
		If ! lExclui
			aAlt := {}
	 	
			For nCampos := 1 To Len(aCpoSxb)
				If ValType(aSxb[nX,nCampos]) = "C"
					aSxb[nX,nCampos] := Left(aSxb[nX,nCampos] + Space(Len(&(aCpoSxb[nCampos]))), Len(&(aCpoSxb[nCampos])))
				Endif
				If &(aCpoSxb[nCampos]) <> aSxb[nX,nCampos]
					Aadd(aAlt, { Left(aCpoSxb[nCampos] + Space(10), 10),;
									&(aCpoSxb[nCampos]), aSxb[nX,nCampos]})
				Endif
				&(aCpoSxb[nCampos]) := aSxb[nX,nCampos]
			Next
			If lProcesso	
				For nCampos := 1 To Len(aAlt)
					If lInclui
						Aadd(aLog[aTotRegs[3]],Space(2)+	aAlt[nCampos][1]+"- " +;
															aAlt[nCampos][3])  
					Else
						Aadd(aLog[aTotRegs[3]],Space(2)+	aAlt[nCampos][1]+"- Anterior " +;
															aAlt[nCampos][2])  
						Aadd(aLog[aTotRegs[3]],Space(12) +	"- Atual " +;
															aAlt[nCampos][3])  
					Endif
				Next        
			EndIf
		Else
			DbDelete()
		Endif
		
		MsUnlock()
	Endif
Next nX

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºATUALIZANDO SX7            º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
dbSelectArea("SX7")
dbSetOrder(1)
For nX := 1 to Len(aSx7)
	If lProcesso	
		IncProcG2("Atualizando gatilhos do campo "+aSx7[nX,1] )
	EndIf
	lInclui 	:= ! dbSeek(Left(aSx7[nX,1]+Space(10),10)+aSx7[nX,2])
    lAtualiza 	:= lInclui

	If ! lInclui
		lAtualiza := .F.
		For nCampos := 1 To Len(aCpoSx7)
			If ValType(aSx7[nX,nCampos]) = "C"
				aSx7[nX,nCampos] := Left(aSx7[nX,nCampos] + Space(Len(&(aCpoSx7[nCampos]))), Len(&(aCpoSx7[nCampos])))
			Endif
			If 	&(aCpoSx7[nCampos]) <> aSx7[nX,nCampos]
				lAtualiza := .T.
				Exit
			Endif
		Next
	Endif
	
	cOperacao := If(! lAtualiza, " ja foi atualizado anteriormente",;
					If(lInclui, " [INCLUIDO]", " [ALTERADO]"))
    
	If lProcesso
		If nX == 1
			Aadd(aLog[aTotRegs[3]],{})
			Aadd(aLog[aTotRegs[3]],Space(06)+"Atualizacao dos gatilhos SX7")
			Aadd(aLog[aTotRegs[3]],space(06)+"----------------------------")  
			Aadd(aLog[aTotRegs[3]],Space(06)+"SX7" + SM0->M0_CODIGO + "0"+"- "+aSx7[nX,1] + aSx7[nX,2] + cOperacao)
		ElseIf ! lAtualiza
			Aadd(aLog[aTotRegs[3]],Space(12)+"- "+aSx7[nX,1]+"-"+aSx7[nX,2]+ cOperacao)
		EndIF       
	EndIf
	
	If lAtualiza
		RecLock("SX7",lInclui)
		aAlt := {}
	 	
		For nCampos := 1 To Len(aCpoSx7)
			If ValType(aSx7[nX,nCampos]) = "C"
				aSx7[nX,nCampos] := Left(aSx7[nX,nCampos] + Space(Len(&(aCpoSx7[nCampos]))), Len(&(aCpoSx7[nCampos])))
			Endif
			If &(aCpoSx7[nCampos]) <> aSx7[nX,nCampos]
				Aadd(aAlt, { Left(aCpoSx7[nCampos] + Space(10), 10),;
								&(aCpoSx7[nCampos]), aSx7[nX,nCampos]})
			Endif
			&(aCpoSx7[nCampos]) := aSx7[nX,nCampos]
		Next
		
		If lProcesso	
			For nCampos := 1 To Len(aAlt)
				If AllTrim(aAlt[nCampos][1]) = "X7_ORDEM"
					nStr := 1
					If lInclui
						Aadd(aLog[aTotRegs[3]],Space(2)+	aAlt[nCampos][1]+"- " +;
															Str(aAlt[nCampos][3], nStr))
					Else
						Aadd(aLog[aTotRegs[3]],Space(2)+	aAlt[nCampos][1]+"- Anterior " +;
															Str(aAlt[nCampos][2], nStr))
						Aadd(aLog[aTotRegs[3]],Space(12) +	"- Atual " +;
															Str(aAlt[nCampos][3], nStr))
					Endif
				Else
					If lInclui
						Aadd(aLog[aTotRegs[3]],Space(2)+	aAlt[nCampos][1]+"- " +;
															aAlt[nCampos][3])  
					Else
						Aadd(aLog[aTotRegs[3]],Space(2)+	aAlt[nCampos][1]+"- Anterior " +;
															aAlt[nCampos][2])  
						Aadd(aLog[aTotRegs[3]],Space(12) +	"- Atual " +;
															aAlt[nCampos][3])  
					Endif
				Endif
			Next
	
			If nX <> Len(aSx7)
				Aadd(aLog[aTotRegs[3]],"")
			Endif
		EndIf
		
		MsUnlock()
	Endif
Next nX

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºATUALIZANDO BASE DADOS     º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
// -- Funcao de alteracao da Base
For nX := 1 To Len(aAltBase)
	fAltBase(aAltBase[nX],lProcesso)
Next
If lProcesso
	If ChkFile("QKO")	// Campo memo PPap
		IndRegua( 	"QKO", cIndex1, "QKO_FILIAL + QKO_CHAVE + QKO_ESPEC + QKO_SEQ",,;
		"QKO_ESPEC = 'QPPA120E' .And. Right(QKO_TEXTO, 5) <> '.KIT.'", "Selecionando..." )
		cChave := ""
		
		While ! Eof()
			Aadd(aChaves, { Recno(), QKO_TEXTO })
	        cChave := QKO_FILIAL + QKO_CHAVE + QKO_ESPEC
			DbSkip()
	
			IF cChave <> QKO_FILIAL + QKO_CHAVE + QKO_ESPEC
				If Len(aChaves) > 0
					aGrava := {}
					For nChaves := 1 To Len(aChaves)
						Aadd(aGrava, { aChaves[nChaves][1], Left(aChaves[nChaves][2], 8) } )
						If ! Empty(Subs(aChaves[nChaves][2], 9, 8)) 
							Aadd(aGrava, { 0, Subs(aChaves[nChaves][2], 9, 8) })
							If ! Empty(Subs(aChaves[nChaves][2], 17, 1))
								Aadd(aGrava, { 	0, Subs(aChaves[nChaves][2], 17, 1) })
							Endif
						Endif
					Next
					For nChaves := 1 To Len(aGrava)
						If DbSeek(cChave + StrZero(nChaves, 3))
							RecLock("QKO", .F.)
						Else
							RecLock("QKO", .T.)
							QKO_FILIAL := Left(cChave, Len(QKO_FILIAL))
							QKO_CHAVE := Subs(cChave, Len(QKO_FILIAL) + 1, Len(QKO_CHAVE))
							QKO_ESPEC := "QPPA120E"
							QKO_SEQ	  := StrZero(nChaves, Len(QKO_SEQ))
						Endif
						QKO_TEXTO := Left(aGrava[nChaves][2] + Space(Len(QKO_TEXTO)),;
									 Len(QKO_TEXTO) - 5) + ".KIT."
						MsUnLock()
					Next
				Endif
				DbSkip()
				aChaves := {}
			Endif
		EndDo
		
		DbCloseArea()
		Ferase(cIndex1 + OrdBagExt())
	Endif
EndIf

aSx2		:= AClone(aSx2C)
aSix		:= AClone(aSixC)
aCampos		:= AClone(aSx3C)

dbSelectArea("SX2")
dbCloseArea()
dbSelectArea("SX3")
dbCloseArea()
dbSelectArea("SX7")
dbCloseArea()
dbSelectArea("SXB")
dbCloseArea()
dbSelectArea("SIX")
dbCloseArea()

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QlyOPENSM0³ Autor ³ Mauro Sergio Testoni  ³ Data ³ 08/12/02        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ ABRE O SIGAMAT.EMP EXCLUSIVO                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe ea ³ QlyOPENSMO(void)                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function QlyOpenSM0(lShare)

Local cMsg		 := ""
Local lOpenedEmp := .T.

DEFAULT lShare := .F.

//Aguarda Liberacao de Arquivos por outras estacoes para abrir SM0 Exclusivo
      
If Type("__LocalDriver") == "U"
	#IFDEF TOP
		#IFDEF WNTX
			Private __LocalDriver := "DBFNTX"
		#ELSE
			Private __LocalDriver := "DBFCDX"
		#ENDIF
	#ELSE
		#IFDEF BTV
			Private __LocalDriver    := "DBFCDX"
		#ELSE
			#IFDEF CTREE
				Private __LocalDriver    := "DBFCDX"
			#ELSE
				#IFDEF CDX
					Private __LocalDriver := "DBFCDX"
				#ELSE
					Private __LocalDriver := "DBFNTX"
				#ENDIF
			#ENDIF
		#ENDIF
	#ENDIF
EndIf

If ( lOpenedEmp := MsFile("SIGAMAT.EMP",,__LocalDriver) )
	IF !( lOpenedEmp := MsOpenDbf(.T.,__LocalDriver,"SIGAMAT.EMP", "SM0",lShare,.F.) )
		IF ( lShare )
			cMsg :=  "Nao foi possivel Abrir Sigamat.Emp"
			MsgInfo(  cMsg , "Aviso!!!" )
		Else
			cMsg :=  "Nao foi possivel Abrir Sigamat.Emp em Modo Exclusivo"
			cMsg += ( CRLF + CRLF )
			cMsg +=  "Verifique se existe ususarios no sistema."
			MsgInfo(  cMsg , "Aviso!!!" )
		EndIF
	Endif
Else
   	MsgInfo("Arquivo SIGAMAT.EMP nao encontrado!")
EndIf

IF ( lOpenedEmp )
	If !File("SIGAMAT.IND")
		INDEX ON M0_CODIGO+M0_CODFIL TO SIGAMAT.IND
	Else
		MsOpenIdx("SIGAMAT.IND",'M0_CODIGO+M0_CODFIL',.T.,,,"SIGAMAT.IND")
		DbSetIndex("SIGAMAT.IND")
	EndIf
EndIF

Return( lOpenedEmp  )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MEMOEXT  ³ Autor ³ Mauro Sergio Testoni  ³ Data ³ 08/12/02        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ GERA ARQUIVO DE LOG                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ MEMOEXT(Void)                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function MemoExt()

Local cExt
#ifdef CDX
	cExt := ".FPT"
#else
	cExt := ".CDX"
#endif
Return( cExt )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RHPPP     ºAutor  ³Microsiga           º Data ³  12-05-02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyAppend(cAlias,cFile)
Local aStru, ni, uValue, nTam

USE &cFile ALIAS XXX SHARED NEW VIA __cRDD
DbGotop()                                 
aStru := DbStruct()
While !XXX->(Eof())
	RecLock(cAlias,.t.)
	For ni := 1 to Len(aStru)
	uValue := XXX->(FieldGet(ni))
	IF aStru[ni,2] == "N"        
		ntam := aStru[ni,3] - IIF(aStru[ni,4] > 0,aStru[ni,4]+1,0)
		IF uValue > ((10 ** nTam) - (1/(10**aStru[ni,4])) )
			uValue := 0
		Endif
	Endif   
	(cAlias)->(FieldPut(FieldPos(aStru[ni,1]),uValue))
	Next  
	(cAlias)->(MsUnlock())
	XXX->(dbSkip())
End
DbSelectArea("XXX")
DbCloseArea()
DbSelectArea(cAlias)
Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAltBase  ºAutor  ³Microsiga           º Data ³  12-11-02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAltBase(cAliasAlt,lProcesso)

Local cArqIni 	:= ""
Local cArqPath  := ""
Local cArqBkp   := ""
Local cArquivo  := ""            
Local cDriver 	:= __cRDD
      
dbSelectArea("SX2")
If dbSeek(cAliasAlt)
	cArqIni 	:= AllTrim(SX2->X2_ARQUIVO)
	cArqPath 	:= AllTrim(SX2->X2_PATH)
	cArquivo 	:= RetArq(cDriver,cArqPath+cArqIni,.T.)
Endif	

//verifica se a tabela existe
If MsFile(cArquivo)
	
	//cria vetor com nova estrutura
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek(cAliasAlt)
	
	aBanco := {}
	While cAliasAlt == SX3->X3_ARQUIVO .and. !Eof()
		
		If SX3->X3_CONTEXT <> "V"
			aAdd(aBanco,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		Endif
		DbSkip()
	Enddo
	
	If ( !Empty(aBanco) )
		cArqBkp := RetArq(cDriver,cArqPath+cArqIni+".#DB",.F.)
		
		//deleta o backup anterior
		MSErase(cArqBkp)
		
		If cDriver != "TOPCONN"
			Ferase(cArqPath+cArqIni+".#"+Substr(MemoExt(),2,2))
			If File(cArqPath+cArqIni+MemoExt()) // Arquivos FPT
				FRename(cArqPath+cArqIni+MemoExt(),cArqPath+cArqIni+".#"+Substr(MemoExt(),2,2))
			EndIf
		EndIf
		
		cArqIni := cArquivo
		
		//Faz backup do arquivo
		If MSRename(cArqIni,cArqBkp)
			
			//Cria o novo arquivo
			cArqIni := FilenoExt(cArqIni)
			
			//Deleta os indices
			If ( RetIndExt() == ".CDX" )
				Ferase(cArqIni+RetIndExt())
			Else
				DbSelectArea("SIX")
				DbSeek(cAlias)
				While ( ! Eof() ) .and. ( cAlias == SIX->INDICE )
					Ferase(cArqIni+SIX->ORDEM+RetIndExt())
					DbSkip()
				End
			EndIf
			
			If MSCreate(cArqIni,aBanco,cDriver)
				
				//cria copia temporaria do backup qdo nao for top
				If cDriver != "TOPCONN"
					If File(cArqIni+".#"+Substr(MemoExt(),2,2))
						cArqTemp := Criatrab(,.f.)
						__CopyFile(cArqIni+".#DB",cArqTemp+".DBF")
						__Copyfile(cArqIni+".#"+Substr(MemoExt(),2,2),cArqTemp+MemoExt())
					Else
						cArqTemp := cArqIni+".#DB"
					EndIf
				Else
					cArqTemp := cArqIni+".#DB"
				EndIf
				
				cArqTemp := RetArq(cDriver,cArqTemp,.T.)
				
				//abre o novo arquivo e faz append do backup
				If MsOpEndbf(.T.,cDriver,cArqIni,cAliasAlt,.F.,.F.,.T.)
					DbSelectArea(cAliasAlt)
					MyAppend(cAliasAlt,cArqTemp)
					DbCloseArea() 
					If lProcesso
						If aTotRegs[5]== 0
							aTotRegs[5] := len(aLog)
						EndIf                                                      
						Aadd(aLog[aTotRegs[5]],{})
						Aadd(aLog[aTotRegs[5]],Space(06)+"Atualizacao das Tabelas:")
						Aadd(aLog[aTotRegs[5]],Space(12)+"- Tabela "+cAliasAlt+" atualizada")
					EndIf
				Else
					If lProcesso    
						If aTotRegs[6]== 0
							aTotRegs[6] := len(aLog)
						EndIf               
						Aadd(aLog[aTotRegs[6]],{})
						Aadd(aLog[aTotRegs[6]],"*** Inconsistencia *** Nao foi possivel abrir o novo arquivo "+cArqTemp)
					EndIf
				EndIf
			Else         
				If lProcesso
					If aTotRegs[7]== 0
						aTotRegs[7] := len(aLog)
					EndIf                        
					Aadd(aLog[aTotRegs[7]],{})
					Aadd(aLog[aTotRegs[7]],"*** Inconsistencia *** Nao foi possivel criar o novo arquivo"+cArqIni)
				EndIf
			EndIf
		Else         
			If lProcesso
				If aTotRegs[8]== 0
					aTotRegs[8] := len(aLog)
				EndIf                  
				Aadd(aLog[aTotRegs[8]],{})
				Aadd(aLog[aTotRegs[8]],"*** Inconsistencia *** Nao foi possivel criar o backup do arquivo "+cArqIni)
			EndIf	
		EndIf
	EndIf          
EndIf	
Return( NIL )

Function ModoQuj

Local nRecSx2 := SX2->(Recno()), cSx2Modo

SX2->(DbSeek("QUB"))
cSx2Modo := SX2->X2_MODO
SX2->(DbGoto(nRecSx2))

Return cSx2Modo

Function ModoQdz

Local nRecSx2 := SX2->(Recno()), cSx2Modo

SX2->(DbSeek("QDH"))
cSx2Modo := SX2->X2_MODO
SX2->(DbGoto(nRecSx2))

Return cSx2Modo
