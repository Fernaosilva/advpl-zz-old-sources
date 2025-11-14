// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 04     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "protheus.ch"
#include "OFIXA052.ch"
#include "fileio.ch"

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | OFIXA052   | Autor |  Luis Delorme         | Data | 30/04/12 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Geração de Arquivos Históricos do DEF (VDB/VDC)              |##
##|          |                                                              |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OFIXA052()
// Variaveis da ParamBox
Local aSay    := {}
Local aButton := {}
Local nOpc    := 0
//
Local cTitulo := STR0001
Local cDesc1  := STR0002
Local cDesc2  := " "
Local cDesc3  := " "
//
Private cPerg := "OXA052"
Private dOXA052
Private cOXA052
//
CriaSX1()
//
aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )
//
aAdd( aButton, { 5, .T., {|| Pergunte(cPerg,.T. )    }} )
aAdd( aButton, { 1, .T., {|| nOpc := 1, FechaBatch() }} )
aAdd( aButton, { 2, .T., {|| FechaBatch()            }} )
//
Pergunte(cPerg,.f.)
//
FormBatch( cTitulo, aSay, aButton )
//
If nOpc <> 1
	Return
Endif
//#############################################################################
//# Chama a rotina de importacao do retorno do aviso de vendas GM             #
//#############################################################################
oProcTTP := MsNewProcess():New({ |lEnd| RunProc() }," ","",.f.)
oProcTTP:Activate()
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | RunProc    | Autor |  Luis Delorme         | Data | 30/04/12 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Geração do Histórico do DEF                                  |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function RunProc(lEnd)
Local nCntFor
Local dDataFor
//
cOXA052 := MV_PAR01
dOXA052 := MV_PAR02
// ===========================================================
// Em caso de reprocessamento deve apagar o histórico anterior
// ===========================================================

DBSelectArea("VDB")
if DBSeek(xFilial("VDB")+cOXA052+dtos(dOXA052))
	if !MsgYesNo(STR0005)
		return .f.
	else
		reclock("VDB",.f.,.t.)
		dbdelete()
		msunlock()
		DBSelectArea("VDC")
		DBSetOrder(1)
		DBSeek(xFilial("VDC")+cOXA052+dtos(dOXA052))
		while !eof() .and. xFilial("VDC") + cOXA052 + dtos(dOXA052) == VDC->VDC_FILIAL + VDC->VDC_CODDEF + dtos(VDC->VDC_DATA)
			reclock("VDC",.f.,.t.)
			dbdelete()
			msunlock()
			DBSkip()
		enddo
	endif
endif

DBSelectArea("VD8")
DBSetorder(1)
DBSeek(xFilial("VD8")+cOXA052+cEmpAnt)

aRetDEF := {}
if !Empty(VD8->VD8_FUNGER)
	cStrMcro = "aRetDEF := U_"+Alltrim(VD8->VD8_FUNGER)+"('"+Alltrim(cOXA052)+"','"+dtos(dOXA052)+"',"+VD7->VD7_FREQUE+")"
	&(cStrMcro)
endif

If Select("SQLVD9") > 0
	SQLVD9->(DbCloseArea())
EndIf
cQuery := " SELECT COUNT(*) CONTAGEM"
cQuery += " FROM " + RetSqlName("VD9") + " VD9"
cQuery += " WHERE VD9_CODDEF='" + cOXA052 + "'"
cQuery += " AND VD9_FILIAL = '" + xFilial("VD9") + "'"
cQuery += " AND VD9.D_E_L_E_T_= ' '"

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery),"SQLVD9", .T., .T. )

oProcTTP:IncRegua1(STR0016)
oProcTTP:SetRegua2(SQLVD9->CONTAGEM)

SQLVD9->(dbCloseArea())


BEGIN TRANSACTION

nCCount:= 0 // armazena a contagem de campos processados
//
DBSelectArea("VD9")
DBSeek(xFilial("VD9")+cOXA052)
//
lAbortou := .f.
aFaltantes := {} // armazena os campos DEF que ainda não foram calculados pois dependem de outros cálculos
aFaltInfo  := {} // armazena os campos DEF que ainda não foram calculados pois dependem de outros cálculos
aResolvidos := {} // armazena os campos que foram calculados
// ======================================================
// Enquanto a contagem for zero ou ainda existirem campos
// faltantes executamos outro laço para cálculo
// ======================================================


DBSelectArea("VDA")
DbSetOrder(1)
DBSelectArea("VDC")
DBSetOrder(1) // VDC_FILIAL+VDC_CODDEF+DTOS(VDC_DATA)+VDC_CODCON
DBSelectArea("VDE")
DBSetOrder(1)
DBSelectArea("CT1")
DBSetOrder(1)
DBSelectArea("CTT")
DBSetOrder(1)

lPrim := .t.
lPrimFora := .t.

while nCCount == 0 .or. Len(aFaltantes) > 0 .or. lPrimFora

	if !lPrim
		lPrimFora := .f.
	endif

	nFalAntes := Len(aFaltantes) 	// armazena a quantidade de campos faltantes antes do processamento

	VD9->(DBSeek(xFilial("VD9")+cOXA052))

	// =============================
	// Executa laço calculando o DEF
	// =============================
	while !VD9->(eof()) .and. xFilial("VD9")+cOXA052 == VD9->VD9_FILIAL + VD9->VD9_CODDEF

		if (lPrim .and. VD9->VD9_TIPO $ "25") .or. ( !lPrim .and. !(VD9->VD9_TIPO $ "25") )
			VD9->(DBSkip())
			loop
		endif

		if !lPrim .and. aScan(aResolvidos, {|x| Alltrim(x[1]) == Alltrim(VD9->VD9_CPODEF)}) > 0
			VD9->(DBSkip())
			loop
		endif
		// Pula contas inativas pelo cadastro da conta
		if VD9->VD9_ATIVO == "0"
			VD9->(DBSkip())
			loop
		endif
		// verifica se a conta existe para a filial
		if VDA->(DBSeek(xFilial("VDA")+cOXA052+VD9->VD9_CODCON+cEmpAnt+cFilAnt))
			// Pula contas inativas para a filial em questão
			nCCount ++ // Incrementa o contador
			nVal := 0  // Valor da conta
			if VD9->VD9_TIPO == "5" // Se a conta representa um acumulado de outra devemos calcular
				cCodConAc:=FM_SQL("SELECT VD9.VD9_CODCON FROM "+RetSQLName("VD9")+" VD9 WHERE VD9.VD9_FILIAL='"+xFilial("VD9")+"' AND VD9.VD9_CPODEF='"+VD9->VD9_ACUMUL+"' AND VD9.D_E_L_E_T_=' '")
				nPos = aScan(aResolvidos, {|x| Alltrim(x[1]) == Alltrim(VD9->VD9_ACUMUL)})
				if nPos > 0
					nVal += aResolvidos[nPos,2]
					for nCntFor = Month(dOXA052) to 1 step -1
						dDataSeek := ctod("01/"+ STRZERO(nCntFor,2)+"/"+Right(STRZERO(Year(dOXA052),4),2))-1
						if VDC->(DBSeek(xFilial("VDC")+cOXA052+dtos(dDataSeek)+Alltrim(cCodConAc)))
							nVal += VDC->VDC_VALOR
						endif
					next
				else
					nPos := aScan(aFaltantes,VD9->VD9_CPODEF) // verifica se essa conta é faltante para cálculo
					// adiciona a conta como faltante
					if nPos == 0
						aAdd(aFaltantes,VD9->VD9_CPODEF)
						aAdd(aFaltInfo,VD9->VD9_CPODEF+STR0017+VD9->VD9_ACUMUL)
					else
						aFaltInfo[nPos] := VD9->VD9_CPODEF+STR0017+VD9->VD9_ACUMUL
					endif
					VD9->(DBSkip())
					loop
				endif
			elseif VD9->VD9_TIPO == "2" // Se a conta representa uma expressão devemos calculá-la
				// se a função FMX_CALXPDEF retornar uma string, a conta é faltante, caso contrário o resultado está em nVal
				cResFalt :=  FMX_CALXPDEF(VD9->VD9_CODCON,VD9->VD9_EXPRES,aResolvidos,nVal)
				if !Empty(cResFalt)
					nPos := aScan(aFaltantes,VD9->VD9_CPODEF) // verifica se essa conta é faltante para cálculo
					// adiciona a conta como faltante
					if nPos == 0
						aAdd(aFaltantes,VD9->VD9_CPODEF)
						aAdd(aFaltInfo,VD9->VD9_CPODEF+cResFalt)
					else
						aFaltInfo[nPos] := VD9->VD9_CPODEF+cResFalt
					endif
					// pega a próxima conta para cálculo
					VD9->(DBSkip())
					loop
				endif
			elseif VD9->VD9_TIPO $ "34" // Se a conta é tipo 3, pega da contabilidade (CT7)
				aCenCus := {}
				if !Empty(VD9->VD9_CCUSTS)
					if VD9->(FieldPos("VD9_CCUSTA")) > 0 
						cStrCC := Alltrim(VD9->VD9_CCUSTS)+Alltrim(VD9->VD9_CCUSTA)+Alltrim(VD9->VD9_CCUSTB)+Alltrim(VD9->VD9_CCUSTC)
					else
						cStrCC := Alltrim(VD9->VD9_CCUSTS)
					endif
					nInicio = 1
					for nCntFor = 1 to Len(cStrCC)
						if Subs(cStrCC,nCntFor,1) == ","
							aAdd(aCenCus,Subs(cStrCC,nInicio, nCntFor-nInicio))
							nInicio = nCntFor + 1
						endif
					next
					if nInicio < Len(cStrCC)
						aAdd(aCenCus,Subs(cStrCC,nInicio, nCntFor-nInicio))
					endif
				endif
				// PONTO DE ENTRADA PARA ALTERACAO DO VETOR aOrc
				If ExistBlock("OA052CC1")
					ExecBlock("OA052CC1",.f.,.f.)
				EndIf
				//
				VDE->(DBSeek(xFilial("VDE")+VD9->VD9_CODDEF+VD9->VD9_CODCON))
				while !VDE->(eof()) .and. xFilial("VDE")+VD9->VD9_CODDEF+VD9->VD9_CODCON == VDE->VDE_FILIAL+VDE->VDE_CODDEF+VDE->VDE_CODCON
					if VDE->(FieldPos("VDE_CCUSTO")) > 0 .and. !Empty(VDE->VDE_CCUSTO)
						aCenCusAnt = aClone(aCenCus)
						aCenCus := {VDE->VDE_CCUSTO}
					endif
					CT1->(DBSeek(xFilial("CT1")+Alltrim(VDE->VDE_CCTERP)))
					while !CT1->(eof()) .and. xFilial("CT1")+Alltrim(VDE->VDE_CCTERP) == Left(CT1->CT1_FILIAL+CT1->CT1_CONTA,Len(xFilial("CT1")+Alltrim(VDE->VDE_CCTERP)))
						nRecCT1 := CT1->(Recno())
						if Len(aCenCus) > 0
							nTemp := 0
							nTemp2 := 0
							nTemp3 := 0
							for nCntFor := 1 to Len(aCenCus)
								if CTT->(DBSeek(xFilial("CTT")+aCenCus[nCntFor]))
									if VDE->VDE_TIPSAL == "1"
										nTemp := SaldoCCus(CT1->CT1_CONTA,aCenCus[nCntFor],dOXA052,"01","1",1)
									elseif VDE->VDE_TIPSAL == "2"
										dDataFim := dOXA052
										dDataIni := ctod("01/"+STRZERO(month(dDataFim),2)+"/"+Right(STRZERO(Year(dDataFim),4),2))
										nTemp = SaldoCCus(CT1->CT1_CONTA,aCenCus[nCntFor],dDataFim,"01","1",1)
										nTemp = nTemp - SaldoCCus(CT1->CT1_CONTA,aCenCus[nCntFor],dDataIni - 1,"01","1",1)
									endif
									if VDE->VDE_OPER == "1"
										nTemp = -nTemp
									endif
									nVal += nTemp
								endif
							next
						else
							nTemp := 0
							nTemp2 := 0
							nTemp3 := 0
							if VDE->VDE_TIPSAL == "1"
								nTemp := SALDOCONTA(CT1->CT1_CONTA,dOXA052,"01","1",1)
							elseif VDE->VDE_TIPSAL == "2"
								dDataFim := dOXA052
								dDataIni := ctod("01/"+STRZERO(month(dDataFim),2)+"/"+Right(STRZERO(Year(dDataFim),4),2))
								nTemp = SaldoConta(CT1->CT1_CONTA,dDataFim,"01","1",1)
								nTemp = nTemp - SaldoConta(CT1->CT1_CONTA,dDataIni - 1,"01","1",1)
							endif
							if VDE->VDE_OPER == "1"
								nTemp = -nTemp
							endif
							nVal += nTemp
						endif
						CT1->(DBGoto(nRecCT1))
						CT1->(DBSkip())
					enddo
					//
					if VDE->(FieldPos("VDE_CCUSTO")) > 0 .and.  !Empty(VDE->VDE_CCUSTO)
						aCenCus = aClone(aCenCusAnt)
					endif
					VDE->(DBSkip())
				enddo
			endif
			if !Empty(VD9->VD9_CODFOR) .and. VD9->VD9_TIPO == "1" // se a conta é formula, basta calcular...
				nPos = VAL(VD9->VD9_CODFOR)
				if nPos == 0
					nVal := 0
				elseif nPos > Len(aRetDef)
					MsgInfo(STR0013+" ("+Alltrim(VD9->VD9_CODFOR)+").",STR0014)
				else
					nVal := aRetDef[nPos]
				endif
			endif

			IF VD9->VD9_TIPO=="4"
				if nVal < 0
					nVal := 0
				endif
			endif

			// cria registro com o valor
			DBSelectArea("VDC")
			reclock("VDC",.t.)
			VDC->VDC_FILIAL := xFilial("VDC")
			VDC->VDC_CODDEF := cOXA052
			VDC->VDC_CODCON := VD9->VD9_CODCON
			VDC->VDC_DATA   := dOXA052
			VDC->VDC_VALOR  := nVal
			msunlock()
			oProcTTP:IncRegua2()

			// remove a conta dos faltantes e insere nos resolvidos
			nPos := aScan(aFaltantes,VD9->VD9_CPODEF)
			if nPos > 0
				aDel(aFaltantes,nPos)
				aSize(aFaltantes, Len(aFaltantes)-1)
				aDel(aFaltInfo,nPos)
				aSize(aFaltInfo, Len(aFaltInfo)-1)
			endif
			aAdd(aResolvidos,{VD9->VD9_CPODEF, IIF(nVal==NIL,0,nVal) })
		endif

		VD9->(DBSkip())
	enddo
	//
	lPrim := .f.
	// se o processamento foi feito e as contas faltantes permanecem as mesmas,
	// isso só pode indicar referência circular e é impossível calcular tudo
	if nFalAntes > 0 .and. Len(aFaltantes) == nFalAntes
		// mostra a mensagem e aborta
		MsgStop(STR0012 + " : "+STRZERO(Len(aFaltantes),4))
		DisarmTransaction()
		lAbortou := .t.
		IF (nHandle := FCREATE("OXA051DUMP.TXT", FC_NORMAL)) != -1
			for nCntFor = 1 to Len(aFaltInfo)
				FWRITE(nHandle, aFaltInfo[nCntFor]+CHR(13)+CHR(10))
			next
			FCLOSE(nHandle)
		ENDIF
		exit
	endif
	// Se ele rodou e não fez nada, aborta
	if nCCount == 0 .or. Len(aResolvido) == 0
		nCCount := 0
		exit
	endif
enddo
// grava cabeçalho
if nCCount > 0 .and. !lAbortou
	DBSelectArea("VD7")
	DBSeek(xFilial("VD7")+cOXA052)
	DBSelectArea("VDB")
	reclock("VDB",.t.)
	VDB->VDB_FILIAL := xFilial("VDB")
	VDB->VDB_CODDEF := cOXA052
	VDB->VDB_DATA   := dOXA052
	VDB->VDB_FREQUE := VD7->VD7_FREQUE
	msunlock()
endif

END TRANSACTION

if nCCount > 0 .and. !lAbortou
	MsgInfo(STR0006)
endif

Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |FMX_CALXPDEF| Autor |  Luis Delorme         | Data | 30/04/12 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Montagem da Pergunte                                         |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function FMX_CALXPDEF(cCodDEF,cExprDEF,aResolv,nValCon)
Local nCntFor

Local bBlock:=ErrorBlock(), bErro := ErrorBlock( { |e| FS_CheckBug(e,cCodDEF,cExprDEF) } )

// remove espaços em branco de tudo
cExprDEF := Alltrim(cExprDEF)
nPos = AT(" ",cExprDEF)
while nPos > 0
	cExprDEF := STUFF(cExprDEF,nPos,1,"")
	nPos = AT(" ",cExprDEF)
enddo
//
// inicia a analise léxica
//
nPC := 1
cPalavra := ""
aPalavras := {}
//
while nPC <= Len(cExprDEF)
	cLetra := subs(cExprDEF,nPc,1)
	if cLetra $ "()+-*/"
		if Empty(cPalavra)
			aAdd(aPalavras,cLetra)
		else
			if Left(cPalavra,1)=="@"
				cConta := subs(cPalavra,2)
				nPos := aScan(aResolv, {|x| Alltrim(x[1]) == Alltrim(cConta)})
				if nPos == 0
					return STR0015+ Alltrim(cConta)
				endif
			endif
			aAdd(aPalavras,cPalavra)
			aAdd(aPalavras,cLetra)
			cPalavra := ""
		endif
	else
		cPalavra = cPalavra + cLetra
	endif
	nPc++
enddo
if Left(cPalavra,1)=="@"
	cConta := subs(cPalavra,2)
	nPos := aScan(aResolv, {|x| Alltrim(x[1]) == Alltrim(cConta)})
	if nPos == 0
		return STR0015 + Alltrim(cConta)
	endif
endif
aAdd(aPalavras,cPalavra)
//
// Verifica e substitui as contas pelos valores
//
cExpr := ""
for nCntFor := 1 to Len(aPalavras)
	if Left(aPalavras[nCntFor],1)=="@"
		cConta := subs(aPalavras[nCntFor],2)
		nPos := aScan(aResolv, {|x| Alltrim(x[1]) == Alltrim(cConta)})
		aPalavras[nCntFor] := "("+Alltrim(str(aResolv[nPos,2]))+")"
	endif
	cExpr := Alltrim(cExpr + " " + aPalavras[nCntFor])
next
nVal := &(cExpr)
//
ErrorBlock(bBlock)
//
return ""
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | CriaSx1    | Autor |  Luis Delorme         | Data | 30/04/12 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Montagem da Pergunte                                         |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function CriaSx1()
Local aP := {}
Local i := 0
Local cSeq
Local cMvCh
Local cMvPar
Local aHelp := {}
/*
Característica do vetor p/ utilização da função SX1
---------------------------------------------------
[n,1] --> texto da pergunta
[n,2] --> tipo do dado
[n,3] --> tamanho
[n,4] --> decimal
[n,5] --> objeto G=get ou C=choice
[n,6] --> validacao
[n,7] --> F3
[n,8] --> definicao 1
[n,9] --> definicao 2
[n,10] -> definicao 3
[n,11] -> definicao 4
[n,12] -> definicao 5
*/
AADD(aP,{STR0007,"C",TamSX3("VD7_CODDEF")[1],0,"G","OX052VP(1)","VD7","","","","",""})
AADD(aP,{STR0008,"D",8,                     0,"G","OX052VP(2)","",   "","","","",""})
//
aHelp :=  { "","","" }
//
For i:=1 To Len(aP)
	cSeq   := StrZero(i,2,0)
	cMvPar := "mv_par"+cSeq
	cMvCh  := "mv_ch"+IIF(i<=9,Chr(i+48),Chr(i+87))
	//
	PutSx1(cPerg,;
	cSeq,;
	aP[i,1],aP[i,1],aP[i,1],;
	cMvCh,;
	aP[i,2],;
	aP[i,3],;
	aP[i,4],;
	0,;
	aP[i,5],;
	aP[i,6],;
	aP[i,7],;
	"",;
	"",;
	cMvPar,;
	aP[i,8],aP[i,8],aP[i,8],;
	"",;
	aP[i,9],aP[i,9],aP[i,9],;
	aP[i,10],aP[i,10],aP[i,10],;
	aP[i,11],aP[i,11],aP[i,11],;
	aP[i,12],aP[i,12],aP[i,12],;
	aHelp[i],;
	{},;
	{},;
	"")
Next i
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | OX052VP    | Autor |  Luis Delorme         | Data | 30/04/12 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Validacao da Pergunte                                        |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OX052VP(nParVP)

if nParVP == 1
	DBSelectArea("VD7")
	if DBSeek(xFilial("VD7")+MV_PAR01) .and. VD7->VD7_ATIVO == "0"
		MsgStop(STR0009)
		return .f.
	endif
	DBSelectArea("VD8")
	if !DBSeek(xFilial("VD8")+MV_PAR01+cEmpAnt+xFilial("VDB"))
		MsgStop(STR0010)
		return .f.
	endif
elseif nParVP == 2
	if Month(MV_PAR02) == Month(MV_PAR02+1)
		MsgStop(STR0011)
		return .f.
	endif
endif

return .t.


Function FS_CheckBug(e,cCodFormul,cDesFormul)
Local lRet := .t.
if e:gencode > 0
	Aviso(cCodFormul,cDesFormul+CHR(13)+CHR(10)+e:errorstack,{""},3)
	lRet := .f.
Endif
Return(lRet)
