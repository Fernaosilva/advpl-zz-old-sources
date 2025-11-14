/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ExecBlock ³ TDCF001  ³ Por: Antonio Cordeiro de Moura³ Data ³MAIO/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna codigo do TES, seguindo criterio da Clas.Fis.Autom.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Template Combustivel / Lubrificantes            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"
#include "Protheus.ch"
#DEFINE CTRL Chr(10)+Chr(13)

Template Function TDCFG001(lCabec, cNumItem)
Local _cRet			:= space(3)
Local _cRegra		:= space(6)
Local _nPosX_TPOP	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_X_TPOP"})
Local _nPosX_REGRA	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_X_REGRA"})
Local _nPosPRODUTO	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_PRODUTO"})
Local _nPosCFOP		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_CF"})
Local _nItem   		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_ITEM"})
Local _cOrigem		:= AllTrim(GetMV("MV_ESTADO"))	//SM0->M0_ESTENT
Local _cRegiao		:= ""
Local _cTipOp		:= aCols[n,_nPosX_TPOP]
Local _cCFOP		:= ""
Local cCFOP	 		:= ""
Local aDadosCfo		:={}
Local _cClasSC5		:= M->C5_X_CTCLI
Local _cUF
Local _cAuxClasCli, _i 

Default lCabec		:= .F. 
Default cNumItem     := ''
CHKTEMPLATE("DCLFIS")

//Posicionando o produto
SB1->(dbSetOrder(1))
SB1->(dbSeek(xFilial("SB1")+aCols[n,_nPosPRODUTO]))
_cClasSB1 := SB1->B1_X_CT
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para a busca do TES deve-se levar em consideracao a classif.trib.do produto (I7), ³
//³a classif.trib. do cliente (I7), o tipo de operacao (I0), a regiao do cliente (I8)³
//³e verificar se o estado de origem eh o mesmo que o destino (regiao a ser pesq.)   ³
//³sendo que 01-diferente, 02-igual, 03-exportacao, 04-generico, 05-Para SAO PAULO   ³
//³Pesquisar na tabela LBV                                                           ³
//³                                                                                  ³
//³Por Adalberto em 17/04/02                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

//identificando a UF destino
if M->C5_TIPO$"BD"
	_cUF	:= SA2->A2_EST
else
	_cUF	:= SA1->A1_EST
endif

//Identificando a regiao
if 	_cUF == "EX" 
	_cRegiao := "003"
elseif _cUF ==_cOrigem
	_cRegiao := "001"
elseif _cUF <> _cOrigem 
    _cRegiao := "002"
endif	   



LBV->(dbSetOrder(1))
// 1- Preenchido regiao, tipo de operacao, classif. produto e classif. cliente
LBV->(dbSeek(xFilial("LBV")+_cRegiao+_cTipOp))          //+_cClasSB1
do While LBV->(!eof() .and. LBV_FILIAL+LBV_ESTADO+LBV_TIPOOP=xFilial("LBV")+_cRegiao+_cTipOp)  //+LBV_CLASPRO +_cClasSB1
        if _cClasSB1 $ LBV->LBV_CLASPRO .and. !Empty(_cClasSC5) .And. _cClasSC5 $ LBV->LBV_CLASCLI
                _cRet   := LBV->LBV_TES
                _cRegra := LBV->LBV_CODIGO 
                // Identificando o TES a ser utilizado, seguindo as prioridades
                SF4->(MsSeek(xFilial("SF4")+LBV->LBV_TES))
                _cCFOP 	:= Alltrim(SF4->F4_CF)
		exit
	endif
        LBV->(dbSkip())
enddo
// Mesma pesquisa 1, porém sem a região (regisão 004)
if empty(_cRet)
	LBV->(dbSeek(xFilial("LBV")+"004"+_cTipOp))          //+_cClasSB1
	do While LBV->(!eof() .and. LBV_FILIAL+LBV_ESTADO+LBV_TIPOOP=xFilial("LBV")+"004"+_cTipOp)  //+LBV_CLASPRO +_cClasSB1
	        if _cClasSB1 $ LBV->LBV_CLASPRO .and. !Empty(_cClasSC5) .And. _cClasSC5 $ LBV->LBV_CLASCLI
	                _cRet   := LBV->LBV_TES
	                _cRegra := LBV->LBV_CODIGO 
	                // Identificando o TES a ser utilizado, seguindo as prioridades
	                SF4->(MsSeek(xFilial("SF4")+LBV->LBV_TES))
	                _cCFOP 	:= Alltrim(SF4->F4_CF)
			exit
		endif
	        LBV->(dbSkip())
	enddo
EndIf

// 2- Preenchido regiao, tipo de operacao, classif. produto e QUALQUER CLIENTE
if empty(_cRet)
        LBV->(dbSeek(xFilial("LBV")+_cRegiao+_cTipOp))
        do While LBV->(!eof() .and. LBV_FILIAL+LBV_ESTADO+LBV_TIPOOP=xFilial("LBV")+_cRegiao+_cTipOp)
                if _cClasSB1 $ LBV->LBV_CLASPRO .and. U_DCFG01Pict(LBV->LBV_CLASCLI,"/")
                        _cRet   := LBV->LBV_TES
                        _cRegra := LBV->LBV_CODIGO
                        // Identificando o TES a ser utilizado, seguindo as prioridades
              		  SF4->(MsSeek(xFilial("SF4")+LBV->LBV_TES))
                        _cCFOP 	:= Alltrim(SF4->F4_CF)
			exit
		endif
                LBV->(dbSkip())
	enddo
endif
// Mesma pesquisa 2, porém sem a região (regisão 004)
if empty(_cRet)
        LBV->(dbSeek(xFilial("LBV")+"004"+_cTipOp))
        do While LBV->(!eof() .and. LBV_FILIAL+LBV_ESTADO+LBV_TIPOOP=xFilial("LBV")+"004"+_cTipOp)
                if _cClasSB1 $ LBV->LBV_CLASPRO .and. U_DCFG01Pict(LBV->LBV_CLASCLI,"/")
                        _cRet   := LBV->LBV_TES
                        _cRegra := LBV->LBV_CODIGO
                        // Identificando o TES a ser utilizado, seguindo as prioridades
              		  SF4->(MsSeek(xFilial("SF4")+LBV->LBV_TES))
                        _cCFOP 	:= Alltrim(SF4->F4_CF)
			exit
		endif
                LBV->(dbSkip())
	enddo
endif

// 3- Preenchido regiao, tipo de operacao, QUALQUER PRODUTO e classif. cliente
if empty(_cRet)
        LBV->(dbSeek(xFilial("LBV")+_cRegiao+_cTipOp))
        do While LBV->(!eof() .and. LBV_FILIAL+LBV_ESTADO+LBV_TIPOOP=xFilial("LBV")+_cRegiao+_cTipOp)
                if U_DCFG01Pict(LBV->LBV_CLASPRO,"/") .and.!Empty(_cClasSC5) .And. _cClasSC5 $ LBV->LBV_CLASCLI
                        _cRet   := LBV->LBV_TES
                        _cRegra := LBV->LBV_CODIGO
                        // Identificando o TES a ser utilizado, seguindo as prioridades
                			SF4->(MsSeek(xFilial("SF4")+LBV->LBV_TES))
                        _cCFOP 	:= Alltrim(SF4->F4_CF)
			exit
		endif
                LBV->(dbSkip())
	enddo
endif
// Mesma pesquisa 3, porém sem a região (regisão 004)
if empty(_cRet)
        LBV->(dbSeek(xFilial("LBV")+"004"+_cTipOp))
        do While LBV->(!eof() .and. LBV_FILIAL+LBV_ESTADO+LBV_TIPOOP=xFilial("LBV")+"004"+_cTipOp)
                if U_DCFG01Pict(LBV->LBV_CLASPRO,"/") .and.!Empty(_cClasSC5) .And. _cClasSC5 $ LBV->LBV_CLASCLI
                        _cRet   := LBV->LBV_TES
                        _cRegra := LBV->LBV_CODIGO
                        // Identificando o TES a ser utilizado, seguindo as prioridades
                			SF4->(MsSeek(xFilial("SF4")+LBV->LBV_TES))
                        _cCFOP 	:= Alltrim(SF4->F4_CF)
			exit
		endif
                LBV->(dbSkip())
	enddo
endif


// 4- Preenchido regiao, tipo de operacao, QUALQUER PRODUTO e QUALQUER CLIENTE
if empty(_cRet)
        LBV->(dbSeek(xFilial("LBV")+_cRegiao+_cTipOp))
        do While LBV->(!eof() .and. LBV_FILIAL+LBV_ESTADO+LBV_TIPOOP=xFilial("LBV")+_cRegiao+_cTipOp)
                if U_DCFG01Pict(LBV->LBV_CLASPRO,"/") .and. U_DCFG01Pict(LBV->LBV_CLASCLI,"/")
                        _cRet   := LBV->LBV_TES
                        _cRegra := LBV->LBV_CODIGO
                        // Identificando o TES a ser utilizado, seguindo as prioridades
               		  SF4->(MsSeek(xFilial("SF4")+LBV->LBV_TES))
                        _cCFOP 	:= Alltrim(SF4->F4_CF)
			exit
		endif
                LBV->(dbSkip())
	enddo
endif
// Mesma pesquisa 4, porém sem a região (regisão 004)
if empty(_cRet)
        LBV->(dbSeek(xFilial("LBV")+"004"+_cTipOp))
        do While LBV->(!eof() .and. LBV_FILIAL+LBV_ESTADO+LBV_TIPOOP=xFilial("LBV")+"004"+_cTipOp)
                if U_DCFG01Pict(LBV->LBV_CLASPRO,"/") .and. U_DCFG01Pict(LBV->LBV_CLASCLI,"/")
                        _cRet   := LBV->LBV_TES
                        _cRegra := LBV->LBV_CODIGO
                        // Identificando o TES a ser utilizado, seguindo as prioridades
               		  SF4->(MsSeek(xFilial("SF4")+LBV->LBV_TES))
                        _cCFOP 	:= Alltrim(SF4->F4_CF)
			exit
		endif
                LBV->(dbSkip())
	enddo
endif


//Filtra o código do CFOP corretamento com a função MaFisCfo(matxfis) seguinte a linha da MaTesInt(mata089)
If _nPosCFOP > 0 
	aDadosCfo := {} 
	AAdd(aDadosCfo,{"OPERNF","S"})
	AAdd(aDadosCfo,{"TPCLIFOR",If(M->C5_TIPO$"B/D", SA2->A2_TIPO, SA1->A1_TIPO)})
	AAdd(aDadosCfo,{"UFDEST"  ,If(M->C5_TIPO$"B/D", SA2->A2_EST,  SA1->A1_EST )})
	AAdd(aDadosCfo,{"INSCR"   ,If(M->C5_TIPO$"B/D", SA2->A2_INSCR,SA1->A1_INSCR)})
	AAdd(aDadosCfo,{"CONTR"   ,If(M->C5_TIPO$"B/D", "",SA1->A1_CONTRIB)})
	cCFOP := MaFisCfo( ,_cCFOP,aDadosCfo ) 
       If Len(cCFOP) >= 3
       		aCols[n][_nPosCFOP] := cCFOP
       Else
       		aCols[n][_nPosCFOP] := ""
       Endif 
EndIf	

aCols[n,_nPosX_REGRA]	:= _cRegra 

if empty(_cRet)
   
	If lCabec
		cNumItem += " |" + aCols[n][_nItem]
		If n == Len(aCols)
			Help('', 1, 'TDCFG001',,"Não encontrada a regra de Classificacão Fiscal Automatica. "+CTRL+"Itens da grade: "+ cNumItem,1,1) 
		EndIf  	  
	Else
		Help(' ', 1,'TDCFG001',,"Não encontrada a regra de Classificacão Fiscal Automatica. "+CTRL+"Para a Regiao: "+_cRegiao+". Tipo de Operacao: "+_cTipOp+". Classif. Produto: "+_cClasSB1+". Classif. Cliente "+_cClasSC5,1,1)
	EndIf
endif

Return(_cRet)


User Function DCFG01Pict(cCampo,cCaracteres)
Local lRet := .T.
Local i
cCampo 		:= AllTrim(cCampo)
cCaracteres += " "
for i := 1 to Len(cCampo)
	if !Substr(cCampo,i,1) $ cCaracteres
		lRet := .F.                                                                 	
		exit
	endif
next
Return(lRet)

