#Include "Protheus.CH"
#INCLUDE "PLSA790V.ch"
#INCLUDE "TOTVS.CH"
#include "TOPCONN.CH"      

User Function MandAudTD()
Local o790C 	 	:= Nil
Local aVlAud 	 	:= {}
Local cCmpRel	 	:= ""
Local lRotGen  	:= .T. 
Local cAliOrig 	:= "YZ3"	
Local cAliasITE	:= "YZ21"
Local cAliasCRI	:= "YZ41"
Local cCodOpe		:= PLSINTPAD()
Local cMatric		:= ""
Default cTipoInc 	:= "0"

YZ3->(DBSelectArea("YZ3"))
YZ3->(DBGOTO(1))
aAdd(aVlAud, {"YZ2", "Audito", "1", "YZ2_CPFCLI", 1})
cCmpRel := "Audito,1,SEQUEN,0,RETAUD,APR,NEG"

o790C := PLSA790C():New()
	o790C:SetAuditoGen(lRotGen, cAliOrig, cAliasIte, cAliasCri, cCodOpe, YZ3->YZ3_CPF, cMatric, Nil, aVlAud, Nil, cCmpRel )
o790C:Destroy()

Return



