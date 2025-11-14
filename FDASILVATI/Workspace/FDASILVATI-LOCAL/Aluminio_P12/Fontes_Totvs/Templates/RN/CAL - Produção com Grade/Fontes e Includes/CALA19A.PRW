#INCLUDE "CALA19A.ch"
#include "rwmake.ch"
/***
*
* CALA19a.PRW
*
* Distribuicao da grade no cadastramento de Modelo de grades
* Junho de 1998
*
* Responsavel: SIGASUL/Roberto
*
***/

Template Function Cala19a()

Local ns, i2
ccMasc    := GetMv("MV_MASCGRD")
ccn1      := AT(",",ccMasc)
ccTamP    := Val( Left(CCMasc,CCn1-1) )        //.. Tamanho da Referencia
ccn2      := AT(",",Substr(ccMasc,ccn1+1) )
ccTaml    := Val( Substr(ccMasc,ccn1+1,ccn2-1) ) //.. Tamanho das Linhas
ccTamC    := Val( Substr(ccMasc,ccn1+ccn2+1) )   //.. Tamanho das Colunas
ccZLin    := Replicate("0",ccTamL)
ccZCol    := Replicate("0",ccTamC)


CHKTEMPLATE("CAL")

aHeader := {}
aCols   := {}
aAdd( aCols , { STR0001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,.f.}) //"Quantidade"
aAdd ( aHeader , { STR0002 ,"xxxx",  "",       10,  0,  ".f.",       " ",  "C",  "xxx"    } ) //"Tamanhos"
For ns := 1 to 30
	aAdd ( aHeader , { Replicate("*",ccTamC) ,"xxxx",  "@e 99,999.99",     8,  2,  ".f.",       " ",  "N",  "xxx"    } )
Next

DbSelectArea('SBV') 
DbSetOrder(1)
DbSeek( xFilial("SBV") + m->LAA_Tamanho )
nsTam := 1
While !Eof() .and. BV_Tabela == m->LAA_Tamanho
	ncVar1  := m->LAA_CodTam
	ncVar2  := m->LAA_QtdTam
	ncQ := 0
	While Len( ncVar1 ) > 0
		If (nc1 := At("/",ncVar1 ) ) == 0
			Exit
		EndIf
		nc2 := At("/",ncVar2 )
		If AllTrim( Left(ncVar1 , nc1-1) ) == Trim(BV_Chave)
			ncQ := Val( Left( ncVar2, nc2-1 ) )
			Exit
		End
		ncVar1 := Substr(ncVar1,nc1+1)
		ncVar2 := Substr(ncVar2,nc2+1)
	End
	
	nsTam += 1
	aHeader[nstam,1] := Trim(BV_Chave)
	aCols[1,nsTam]   := ncQ
	aHeader[nstam,6] := ".t."
	DbSkip()
End

@ 300,005 TO 385,795 DIALOG ccDia01 TITLE STR0003 //"Tamanhos: "
@ 005,005 TO 035,350 MultiLine MOdify Delete Valid ssLine() FREEZE 1

@ 015,360 BMPBUTTON TYPE 01 ACTION Close(ccDia01)
ACTIVATE DIALOG ccDia01 CENTERED

cTam := cQtd := ""
For i2 := 2 to 31
	if aCols[1,i2] > 0
		cTam := cTam +  alltrim( aHeader[i2,1] ) +"/"
		cQtd := cQtd +  Str( aCols [1,i2] , 4,0 )  +  "/"
	End
Next

m->LAA_CodTam := cTam
m->LAA_QtdTam  := cQtd
Return(.t.)


Static Function ssLine()
DlgRefresh(ccDia01)
cVolta := .f.
Return(cVolta)