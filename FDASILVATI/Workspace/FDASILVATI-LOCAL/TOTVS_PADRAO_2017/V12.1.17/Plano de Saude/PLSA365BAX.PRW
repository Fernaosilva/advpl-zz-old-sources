#INCLUDE "plsa365bax.ch"

#include "PROTHEUS.CH"
#include "PLSMGER.CH"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ As funcoes abaixo sao utilizadas no browse de U.S no cadastro de Especialidade  |
//³ Sao chamadas na validacao e exclusao de uma linha do Browse oGet07              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBAXVLD  ³ Autor ³ Michele Tatagiba    ³ Data ³ 20.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida uma acao no browse de Local de Atendimento          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBAXVld()
LOCAL lRet := .T.
LOCAL nBaxPosInd	:=PLRETPOS("BAX_CODINT",oGet03:aHeader)
LOCAL nBaxPosEsp	:=PLRETPOS("BAX_CODESP",oGet03:aHeader) 
LOCAL nBc0PosInd	:=PLRETPOS("BC0_CODINT",oGet06:aHeader)  
LOCAL nBc0PosEsp	:=PLRETPOS("BC0_CODESP",oGet06:aHeader)
LOCAL nBc0PosSub	:=PLRETPOS("BC0_CODSUB",oGet06:aHeader)
LOCAL 	I	 		:=0

lRet := PLSVLDCOL({"BAX_CODESP","BAX_CODSUB"})   

If !Empty(M->BAX_CODSUB) // Verifica se foi digitado a sub-especialidades
	For i:=1 to Len(oGet06:ACOLS)
	    If oGet06:ACOLS[i,nBc0PosInd]+oGet06:ACOLS[i,nBc0PosEsp]==oGet03:ACOLS[oGet03:OBROWSE:NAT,nBaxPosInd]+oGet03:ACOLS[oGet03:OBROWSE:NAT,nBaxPosEsp]
		    oGet06:ACOLS[i,nBc0PosSub]:=M->BAX_CODSUB
	    Endif
	Next i
	cCodSub:=M->BAX_CODSUB               
	oGet06:ForceRefresh()
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBAXDel  ³ Autor ³ Michele Tatagiba    ³ Data ³ 22.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a exclusao de uma linha no browse de Especialidade  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBAXDel()                                   

LOCAL nPosScan
LOCAL nTamCols := 1

nPosScan := aScan(aVetBNO,{|x| x[1] == cCodigo .And. x[2] == cCodInt .And.;
            x[3] == oGet07:aCols[oGet07:Linha(),oGet07:PlRetPos("BAX_CODLOC")] .And.;
            x[4] == oGet07:aCols[oGet07:Linha(),oGet07:PlRetPos("BAX_LOCAL")]})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for exclusao da linha, tiro o dado do vetor                    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
If oGet07:aCols[oGet07:Linha(),Len(oGet07:aHeader)+1]
   If nPosScan <> 0
      aadd(aVetDelBNO,aVetBNO[nPosScan])
      nTamCols   := Len(aVetBNO)
      aDel(aVetBNO,nPosScan)
      aSize(aVetBNO,nTamCols-1)
   Endif
Else
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se for retirar a exclusao, tenho que verificar se os dados daquele linha estavam no vetor   |
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nPosScan := aScan(aVetDelBNO,{|x| x[1] == cCodigo .And. x[2] == cCodInt .And.;
                x[3] == oGet07:aCols[oGet07:Linha(),oGet07:PlRetPos("BAX_CODLOC")] .And.;
                x[4] == oGet07:aCols[oGet07:Linha(),oGet07:PlRetPos("BAX_LOCAL")]})
   If nPosScan <> 0
      aadd(aVetBNO,{cCodigo,cCodInt,oGet07:aCols[oGet07:Linha(),oGet07:PlRetPos("BAX_CODLOC")],;
                     oGet07:aCols[oGet07:Linha(),oGet07:PlRetPos("BAX_LOCAL")],;
                     oGet07:aCols[oGet07:Linha(),oGet07:PlRetPos("BAX_VALCH")],;
                     oGet07:aCols[oGet07:Linha(),oGet07:PlRetPos("BAX_FORMUL")],;
                     oGet07:aCols[oGet07:Linha(),oGet07:PlRetPos("BAX_EXPRES")],;
                     "",;
                     oGet07:aCols[oGet07:Linha(),oGet07:PlRetPos("BAX_VIGDE")],;
                     ctod("")})
                                                    
      nTamCols   := Len(aVetDelBNO)
      aDel(aVetDelBNO,nPosScan)
      aSize(aVetDelBNO,nTamCols-1)
   Endif
Endif


Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBAXWhen ³ Autor ³ Michele Tatagiba    ³ Data ³ 22.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida o X3_WHEN para os campos do BAX.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBAXWhen(cTipo)

LOCAL lRet    := .T.
DEFAULT cTipo := ""
/*
If M->BAX_FLAG == "1" .And. Empty(cTipo)
   lRet := .F.
Endif
*/
If lRet .And. cTipo == "1" .And. M->BAX_FORMUL == "2"
   M->BAX_VALCH  := 0
   lRet := .F.
Endif

If lRet .And. cTipo == "2" .And. M->BAX_FORMUL == "1"
   M->BAX_EXPRES := ""
   lRet := .F.
Endif

If lRet .And. cTipo == "N" .And. (!Empty(M->BAX_VALCH) .Or. !Empty(M->BAX_EXPRES))
   lRet := .F.
Endif

Return(lRet)


Function PLSPOSBNO()

LOCAL lRet := .T.

BNO->(DBSetOrder(2))
BNO->(DBSeek(xFilial("BNO")+cCodigo+cCodInt+M->BAX_CODLOC+M->BAX_CODESP+M->BAX_CODSUB))
If M->BAX_VIGDE < BNO->BNO_DATDE
   MsgInfo(STR0001+dtoc(BNO->BNO_DATDE)+STR0002) //"A data de vigencia da US e menor que a data inicial("###") da vigencia anterior."
   lRet := .F.
Endif


Return(lRet)
