#INCLUDE "CALX09.ch"
#include "rwmake.ch"

/*
Programa  CALX09    Autor  Microsiga
Distribuicao da grade via SOLICITACOES DE COMPRAS
TPL - Grade de Calcados - Solicitacao de Compras
*/

Template Function Calx09()

Local i1, nI, nCntFor, ccNN, i2
Local lCanc := .F.

CHKTEMPLATE("CAL")

Private TPLGATC1 := .T.

For i1 := 1 to Len(aHeader)
	if alltrim(aHeader[i1,2]) == "C1_TQTD"
		nC1_TQTD := i1
	elseif alltrim(aHeader[i1,2]) == "C1_TQUJE"
		nC1_TQUJE := i1
	elseif alltrim(aHeader[i1,2]) == "C1_TCOD"
		nC1_TCOD := i1
	elseif alltrim(aHeader[i1,2]) == "C1_QUANT"
		nC1_QUANT := i1
	elseif alltrim(aHeader[i1,2]) == "C1_PRODUTO"
		nC1_Produto := i1
	endif
Next

cTamMat   := GetMv("MV_TAMMP") //... Tabela dos tamanhos de Materia Prima (Tipo = MP)
cTamPA    := GetMV("MV_TAMPA") //... Tabela de tamanhos de Produto Acabado (Tipo = PA)
ccMasc    := GetMv("MV_MASCGRD")
ccn1      := AT(",",ccMasc)
ccTamP    := Val( Left(CCMasc,CCn1-1) )        //.. Tamanho da Referencia
ccn2      := AT(",",Substr(ccMasc,ccn1+1) )
ccTaml    := Val( Substr(ccMasc,ccn1+1,ccn2-1) ) //.. Tamanho das Linhas
ccTamC    := Val( Substr(ccMasc,ccn1+ccn2+1) )   //.. Tamanho das Colunas
ccZLin    := Replicate("0",ccTamL)
ccZCol    := Replicate("0",ccTamC)

ccQuant   := aCols[n,nC1_QUANT]

If Substr( aCols[n,nC1_Produto] , ccTamp+ccTamL+1, ccTamc ) == ccZCol
	
	DbSelectArea("SB1")
	ccSb1_R   := Recno()
	ccSb1_O   := DbSetOrder()
	DbSetOrder(1)
	
	Sb1->( DbSeek(xFilial("SB1") + acols[n, nC1_Produto]))
	
	ccRefer := Left(acols[n, nC1_Produto],ccTamp+ ccTamL )
	ccLocPad:= Sb1->B1_LocPad
	
	Sb1->( DbSeek( xFilial("SB1") + ccRefer ) )
	
	ccHaux  := aClone( aHeader )
	ccCaux  := aClone( aCols   )
	ccnAux  := n
	
	ccHeader:= {}
	ccCols  := {}
	aTam    := {}
	aTor    := {}
	aQtd    := {}
	aQtdQuje:= {}
	ccDesc  := Sb1->b1_Desc
	
	While !Eof() .and. Left(Sb1->B1_Cod,ccTamp+ccTaml) == ccRefer
		csTam := Substr( Sb1->B1_Cod , ccTamp+ccTamL+1, ccTamc )
		If csTam <> ccZCol
			// procuro na string se existe o tamaho (se nao existe eh alteracao)
			If At( AllTrim(csTam) , ccCaux[ccnAux,nC1_TCOD] ) <> 0
				
				ncVar1  := ccCaux[ccnAux,nC1_TCod]
				ncVar2  := ccCaux[ccnAux,nC1_TQtd]
				ncVar3  := ccCaux[ccnAux,nC1_TQuje]
				ncQ     := 0
				ncQQuje := 0
				While Len( ncVar1 ) > 0
					nc1 := At("/",ncVar1 )
					nc2 := At("/",ncVar2 )
					nc3 := At("/",ncVar3 )
					If AllTrim( Left(ncVar1, nc1-1) ) == AllTrim(csTam)
						ncQ     := Val( Left( ncVar2, nc2-1 ) )
						ncQQuje := Val( Left( ncVar3, nc3-1 ) )
						Exit
					End
					ncVar1 := Substr(ncVar1,nc1+1)
					ncVar2 := Substr(ncVar2,nc2+1)
					ncVar3 := Substr(ncVar3,nc3+1)
				End
			Else
				ncQ     := 0
				ncQQuje := 0
			End
			
			If SB1->B1_TIPO <> 'PA'
				wcsTam:= Posicione("SBV",1,xFilial("SBV")+cTamMat + csTam,"BV_DESCRI") //.. Tabela de tamanhos das Materias Primas
			Else
				wcsTam:= Posicione("SBV",1,xFilial("SBV")+cTamPA + csTam,"BV_DESCRI") //.. Tabela de tamanhos das Produtos Acabados
			Endif
			
			aAdd( aTor ,csTam)
			aAdd( aTam ,wcsTam)
			aAdd( aQtd ,ncQ)
			Aadd( aQtdQuje,ncQQuje)
			
			dbSelectArea("SB1")
			
		End
		DbSkip()
	EndDo
	
	// carregando aheader cfe vetor aTam//
	For nI:=1 To Len(aTam)
		aAdd ( ccHeader , { aTam[nI],"C1_QUANT","@E 999999999.99",12,2,"Iif( T_LerVar() >= 0 ,.t.,.f.)"," ","N","SC1"," "})
		/*
		Aadd(aHeader,{Trim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,			;
		SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,	;
		SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO,SX3->X3_WHEN,		;
		SX3->X3_VISUAL,	SX3->X3_VLDUSER, SX3->X3_PICTVAR,SX3->X3_OBRIGAT			})
		*/
	Next
	aHeader := aClone( ccHeader )
	
	AadD(ccCols,Array(Len(aHeader)+1))
	For nCntFor := 1 To Len(aHeader)
		cCampo := Alltrim(aHeader[nCntFor,2])
		ccCols[1,nCntFor] := CriaVar(cCampo)
	Next
	ccCols[1,Len(aHeader)+1] := .F.
	aCols := aClone( ccCols )
	n:=1
	
	If Len(aQtd) > 0
		ccTCod := ccCaux[ccnAux,nC1_TCOD]
		ccTQtd := ccCaux[ccnAux,nC1_TQTD]
		
		nC1 := aT( "/",ccTCod)
		While nC1 > 0
			nC2    := at( "/",ccTQTD)
			ccVar  := Left(ccTCod,nC1-1)
			ccVar1 := Val(Left( ccTQTD,nC2-1)  )
			
			For ni := 1 to Len(aHeader)
				If aTor[ni] == ccVar
					aCols[1,ni] := ccVar1
				End
			Next
			ccTCod  := Substr( ccTCod , nC1 + 1)
			ccTQtd  := Substr( ccTQtd , nC2 + 1)
			nC1 := aT( "/",ccTCod)
		EndDo
		
		While .t.
			@ 200,300 TO 380,800 DIALOG ccDia01 TITLE STR0001+ccDesc //"Distribuicao: "
			@ 010,010 TO 065,240 MultiLine MOdify Delete VALID .F.
			@ 075,020 BMPBUTTON TYPE 1 ACTION (Close(ccDia01),lCanc := .F.)
			@ 075,060 BMPBUTTON TYPE 2 ACTION (Close(ccDia01),lCanc := .T.)
			ACTIVATE DIALOG ccDia01 CENTERED
			ccTotal := 0
			If !lCanc
				For ccNN := 1 to Len(aHeader)
					ccTotal := ccTotal + aCols[1,ccNN]
				Next
				ccQuant   := ccTotal
				If ccCaux[ccnAux, nC1_QUANT] == ccTotal
					exit
				Else
					MsgBox(Substr(cUsuario,7,13) + STR0002+ str(cctotal,7,2) , STR0003,"INFO") //" ,Total da grade nao confere com o total da solicitacao, deves digitar primeiramente a quantidade total e depois a grade  "###"Informando..."
				End
			Else
				ccQuant := ccTotal
				Exit
			EndIf
		Enddo
		
		cTam := cQtd := cQtdQuje:=""
		
		For i2 := 1 to len(aHeader)
			cQtd     := cQtd +  Str( aCols [1,i2] , 5,0 )  +  "/"
			cQtdQuje := cQtdQuje +  Str( aQtdQuje[i2] , 5,0 )  +  "/"
		Next
		
		For i2 := 1 to len(aHeader)
			cTam := cTam +  alltrim(aTor[i2]) +"/"
		Next
		
		ccCaux[ccnAux,nC1_TCOD]  := cTam
		ccCaux[ccnAux,nC1_TQTD]  := cQtd
		ccCaux[ccnAux,nC1_TQUJE] := cQtdQuje
		
	Endif
	
	DbSelectArea("SB1")
	DbSetOrder(ccSb1_O)
	DbGoto( ccSb1_R)
	
	aHeader := aClone( ccHaux )
	aCols   := aClone( ccCaux )
	n       := ccnaux
	
Endif

Return(ccQuant)
