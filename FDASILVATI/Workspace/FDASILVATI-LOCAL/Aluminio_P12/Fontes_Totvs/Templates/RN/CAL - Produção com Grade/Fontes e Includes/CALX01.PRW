#INCLUDE "CALX01.ch"
#include "rwmake.ch"

/*
Programa  ³CALX01
Autor     ³Microsiga
Desc.     ³Distribuicao da grade via pedidos de COMPRAS
Uso       ³ TPL - Grade de Calcados
*/

Template Function Calx01()
Local i1, nI, nCntFor, nC3, ccNN, i2
Local lCanc := .F.
CHKTEMPLATE("CAL")

Private TPLGATC7 := .T.

For i1 := 1 to Len(aHeader)
	if alltrim(aHeader[i1,2]) == "C7_TQTD"
		nC7_TQTD := i1
	elseif alltrim(aHeader[i1,2]) == "C7_TQUJE"
		nC7_TQUJE := i1
	elseif alltrim(aHeader[i1,2]) == "C7_TCOD"
		nC7_TCOD := i1
	elseif alltrim(aHeader[i1,2]) == "C7_QUANT"
		nC7_QUANT := i1
	elseif alltrim(aHeader[i1,2]) == "C7_PRODUTO"
		nC7_Produto := i1
	elseif alltrim(aHeader[i1,2]) == "C7_NUMSC"
		nC7_NumSC := i1
	elseif alltrim(aHeader[i1,2]) == "C7_ITEMSC"
		nC7_ItemSC := i1
	endif
Next

cTamMat   := GetMv("MV_TAMMP") //... Tabela dos tamanhos de Materia Prima (MP)
cTamPA    := GetMV("MV_TAMPA") //... Tabela de tamanhos de Produto Acabado (PA)
ccMasc    := GetMv("MV_MASCGRD")
ccn1      := AT(",",ccMasc)
ccTamP    := Val( Left(CCMasc,CCn1-1) )        //.. Tamanho da Referencia
ccn2      := AT(",",Substr(ccMasc,ccn1+1) )
ccTaml    := Val( Substr(ccMasc,ccn1+1,ccn2-1) ) //.. Tamanho das Linhas
ccTamC    := Val( Substr(ccMasc,ccn1+ccn2+1) )   //.. Tamanho das Colunas
ccZLin    := Replicate("0",ccTamL)
ccZCol    := Replicate("0",ccTamC)

ccQuant   := aCols[n,nC7_QUANT]

If Substr( aCols[n,nC7_Produto] , ccTamp+ccTamL+1, ccTamc ) == ccZCol
	DbSelectArea("SB1")
	ccSb1_R   := Recno()
	ccSb1_O   := DbSetOrder()
	DbSetOrder(1)
	
	ccRefer := Left(acols[n, nc7_Produto],ccTamp+ ccTamL )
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
			If At( AllTrim(csTam) , ccCaux[ccnAux,nC7_TCOD] ) <> 0
				
				ncVar1  := ccCaux[ccnAux,nC7_TCod]
				ncVar2  := ccCaux[ccnAux,nC7_TQtd]
				ncVar3  := ccCaux[ccnAux,nC7_TQuje]
				ncQ     := 0
				ncQQuje := 0
				While Len( ncVar1 ) > 0
					nc1 := At("/",ncVar1 )
					nc2 := At("/",ncVar2 )
					nc3 := At("/",ncVar3 )
					If AllTrim( Left(ncVar1 , nc1-1) ) == AllTrim(csTam)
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
			
			DbSelectArea("SB1")
			
		End
		DbSkip()
	EndDo
	
	// carregando aheader cfe vetor aTam//
	For nI:=1 To Len(aTam)
		aAdd ( ccHeader , { aTam[nI],"C7_QUANT","@E 999999999.99",12,2,"Iif( T_LerVar() >= 0 ,.t.,.f.)"," ","N","SC7"," "})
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
	
	If Len(aQtd) >= 1
		If !Empty( ccCaux[ccnAux,nC7_NumSc] )
			If Empty(ccCaux[ccnAux,nC7_TCOD] )
				DbSelectArea("SC1")
				DbSetOrder(1)
				DbSeek( xFilial("SC1") + ccCaux[ccnAux,nC7_NumSc] + ccCaux[ccnAux,nC7_ItemSc] )
				ccTcod := Sc1->c1_TCOD
				ccTQtd := atu_saldo()
			Else
				ccTCod := ccCaux[ccnAux,nC7_TCOD]
				ccTQtd := ccCaux[ccnAux,nC7_TQTD]
			End
		Else
			ccTCod := ccCaux[ccnAux,nC7_TCOD]
			ccTQtd := ccCaux[ccnAux,nC7_TQTD]
		End
		nC1 := aT( "/",ccTCod)
		While nC1 > 0
			nC2    := at( "/",ccTQTD)
			ccVar  := Left(ccTCod,nC1-1)
			ccVar1 := Val(  Left( ccTQTD,nC2-1)  )
			
			For nC3 := 1 to Len(aHeader)
				If aTor[nC3] == ccVar
					aCols[1,nC3] := ccVar1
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
				ccQuant := ccTotal
				If ccCaux[ccnAux, nC7_QUANT] == ccTotal
					Exit
				Else
					MsgBox(Substr(cUsuario,7,13) + STR0002+ str(cctotal,7,2) , STR0003,"INFO") //" ,Total da grade nao confere com o total do pedido , deves digitar primeiramente a quantidade total e depois a grade  "###"Informando..."
				End
			Else
				ccQuant := ccTotal
				Exit
			EndIf
		EndDo
		
		cTam := cQtd := cQtdQuje := ""
		
		For i2 := 1 to len(aHeader)
			cQtd     := cQtd     +  Str( aCols [1,i2] , 5,0 )  +  "/"
			cQtdQuje := cQtdQuje +  Str( aQtdQuje[i2] , 5,0 )  +  "/"
		Next
		
		For i2 := 1 to len(aHeader)
			cTam := cTam +  alltrim(aTor[i2]) +"/"
		Next
		
		ccCaux[ccnAux,nC7_TCOD] := cTam
		ccCaux[ccnAux,nC7_TQTD] := cQtd
		ccCaux[ccnAux,nC7_TQUJE]:= cQtdQuje
		
	Endif
	
	DbSelectArea("SB1")
	DbSetOrder(ccSb1_O)
	DbGoto( ccSb1_R)
	
	aHeader := aClone( ccHaux )
	aCols   := aClone( ccCaux )
	n       := ccnaux
	
Endif

Return(ccQuant)

//========================================================================================================================
Static Function atu_saldo()
//========================================================================================================================
Local nk
cTQtd   := SC1->C1_TQUJE
cTcOD   := SC1->C1_TCod
aTQtd   := {}
aTCod   := {}

T_GetGrade() // fcao propria

aTQtdC1 := aTQtd

cTQtd   := SC1->C1_TQTD
cTcOD   := SC1->C1_TCod
aTQtd   := {}
aTCod   := {}

T_GetGrade() // fcao propria

For nk:=1 To Len(aTQtdC1)
	nDif     :=aTQtd[nk]-aTQtdC1[nk]
	aTQtd[nk]:=nDif
NExt

cQtdQuje:=	""
For nk:=1 To Len(aTQtd)
	cQtdQuje:=	cQtdQuje + Str(aTQtd[nk],5) + "/"
Next

Return(cQtdQuje)
