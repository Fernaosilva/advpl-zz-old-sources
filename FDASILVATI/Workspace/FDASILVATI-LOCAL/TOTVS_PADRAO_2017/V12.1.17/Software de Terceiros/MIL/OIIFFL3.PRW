#include "protheus.ch"
#include "OIIFFL3.ch"

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | OIIFFL3    | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Cadastro Geral Peças e-DATADIF 32                            |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OIIFFL3()
// Variaveis da ParamBox
Local aSay    := {}
Local aButton := {}
Local nOpc    := 0
//
Local cTitulo := STR0001
Local cDesc1  := STR0002 +" " + STR0003
Local cDesc2  := " "
Local cDesc3  := " "
//
Private cPerg := "OIIFFL3"
//
CriaSX1()
//
aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )
//
aAdd( aButton, { 5, .T., {|| Pergunte(cPerg,.T. )    }} )
aAdd( aButton, { 1, .T., {|| nOpc := 1, FechaBatch() }} )
aAdd( aButton, { 2, .T., {|| FechaBatch()           }} )
//
Pergunte(cPerg,.f.)
//
FormBatch( cTitulo, aSay, aButton )
//
If nOpc <> 1
	Return
Endif
//#############################################################################
RptStatus( {|lEnd| RunProc(@lEnd)}, STR0004, STR0005, .T.)
//#############################################################################

//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | RunProc    | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Cadastro Geral Peças e-DATADIF 32                            |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function RunProc(lEnd)
Local nCntFor
Local cArquivo := ""
Local cString := ""
Local aVetNome := {} 
Local aVetTam := {} 
Local aVetData := {} 
Local aVetHora := {} 
Local aVetNome2:={}, aVetTam2:={}, aVetData2:={}, aVetHora2:={}
//
// Posiciona na marca para pegar o grupo de peças
//
DBSelectArea("VE4")
DBSetOrder(1)
if !DBSeek(xFilial("VE4")+MV_PAR01)
	MsgStop(STR0006)
	return .f.
endif
//
DBSelectArea("VE1")
DBSetOrder(1)
DBSeek(xFilial("VE1") + MV_PAR01 )
//
cAliasSB1 := GetNextAlias()
BeginSql Alias cAliasSB1
	SELECT MAX(R_E_C_N_O_) NRO
	FROM %Table:SB1% SB1
EndSql
nRecNoB1 := (cAliasSB1)->(NRO)
(cAliasSB1)->(DBCloseArea())
//
cAliasSB5 := GetNextAlias()
BeginSql Alias cAliasSB5
	SELECT MAX(R_E_C_N_O_) NRO
	FROM %Table:SB5% SB5
EndSql
nRecNoB5 := (cAliasSB5)->(NRO)+1
(cAliasSB5)->(DBCloseArea())
//
//#############################################################################
//# Faz leituras do arquivos textos                                           #
//#############################################################################
//
aDir( Alltrim(MV_PAR02)+"FL3*.TXT" ,aVetNome,aVetTam,aVetData,aVetHora)
aDir( Alltrim(MV_PAR02)+"SALVA\FL3*.TXT" ,aVetNome2,aVetTam2,aVetData2,aVetHora2)
//
for nCntFor := 1 to Len(aVetNome)
	cArquivo := Alltrim(aVetNome[nCntFor])
	if !File(Alltrim(MV_PAR02)+cArquivo)
		MsgStop(STR0007+cArquivo+"'.",STR0008)
	else
		if aScan(aVetNome2,cArquivo) > 0
			if !MsgYesNo(STR0009,STR0008)
				loop
			endif
		endif
	    //
		FT_FUse( Alltrim(MV_PAR02)+Alltrim(cArquivo) )
      	//                                                     
		cString += CHR(10)+cArquivo
		//
		FT_FGotop()
		if FT_FEof()
			MsgInfo(STR0010,STR0008)
			return .t.
		endif
		// ----------------------------------------------------------------------
		// APENAS DOCUMENTACAO - IDENTICO AO LAYOUT - NÃO TRANSFORMAR EM STR !!!!
		// ----------------------------------------------------------------------			
		aLayout = {;
		{ "01","Código do processo", "AN",3,0},;
		{ "02","Número da peça", "AN",20,0},;
		{ "03","Nome da Peça", "AN", 13,0},;
		{ "04","Preço Sugerido ao Público", "N", 11, 2},;
		{ "05","Preço Distribuidor sem IPI", "N", 11, 2},;
		{ "06","Preço Garantia", "N", 11, 2},;
		{ "07","Aplicação da peça", "AN", 1,0},;
		{ "08","Lote Econômico ou Fornec. DSH", "AN", 2,0},;
		{ "09","Quantidade mínima - Desconto 01", "N", 7,0},;
		{ "10","Quantidade mínima - Desconto 02", "N", 7,0},;
		{ "11","Quantidade mínima - Desconto 03", "N", 7,0},;
		{ "12","Classe de desconto", "AN", 2,0},;
		{ "13","Alíquota de IPI", "N", 4, 2},;
		{ "14","Peso", "N", 7, 3},;
		{ "15","Item fiscal", "N", 1,0},;
		{ "16","Brancos", "AN", 1,0},;
		{ "17","Classificação fiscal", "AN", 10,0},;
		{ "18","Alíquota de PIS", "N", 4, 2},;
		{ "19","Alíquota de Cofins", "N", 4, 2},;
		{ "20","Depósito Preferencial de Atendimento", "AN", 2,0},;
		{ "21","Brancos", "AN", 65,0}}
		
		While ! FT_FEof()
			lCRCErro := .f.
			//
			cStr := FT_FReadLN()	// Le a proxima linha do arquivo
			//
			if Left(cStr,3) == "FL3"
				aSaida = STProcLin(cStr, aLayout)
				lRet = FS_FL3(aLayout, aSaida)
			endif
			aSaida = STProcLin(cStr,aLayout)
			//
			FT_FSkip()
		Enddo
	endif
next
//
FT_FUse()
//#############################################################################
//# Move o arquivo para o diretorio SALVA                                     #
//#############################################################################
for nCntFor := 1 to Len(aVetNome)
	cArquivo := Alltrim(aVetNome[nCntFor])
	Copy File &(Alltrim(MV_PAR02)+cArquivo) to &(Alltrim(MV_PAR02)+"SALVA\"+cArquivo)
	Dele File &(Alltrim(MV_PAR02)+cArquivo)
next
//
if cString == ""
	MsgStop(STR0011,STR0008)
else
	MsgInfo(STR0012 + cString,STR0008)
endif
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_FL3     | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Cadastro Geral Peças e-DATADIF 32                            |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_FL3 (aLayout, aSaida)

cCtaCtb := VE4->VE4_CTACTB
cCenCus := VE4->VE4_CENCUS
cAlmox  := VE4->VE4_ALMPAD
cTesEnt := VE4->VE4_TESENT
cTesSai := VE4->VE4_TESSAI
cCodFab := VE4->VE4_CODFAB
cGruIte := VE4->VE4_GRUITE
cCodFor := VE4->VE4_CODFOR
cLojFor := VE4->VE4_LOJFOR
nIndGar := VE4->VE4_INDGAR
cFEstCo := IIF(VE4->VE4_FESTCO=="0","N","S")
DBSelectArea("SB1")
DBSetOrder(7)
lProduto := DBSeek(xFIlial("SB1")+VE4->VE4_GRUITE+aSaida[2])
lB5_STATUS := (SB5->(FieldPos("B5_STATUS")) > 0 )
	
if lProduto
	cCodInt := SB1->B1_COD
else
	cCodInt := GetSXENum("SB1","B1_COD")
	ConfirmSX8()
endif
// Campos sem definicao
cMonoFasico := " "
cPICMEnt := "0"

if !lProduto
	nRecNoB1 ++
	cString := "INSERT INTO "+ RetSQLName("SB1")+ " ("
	cString += "B1_FILIAL,B1_COD,B1_GRUPO,B1_CODITE,B1_TIPO,B1_UM,B1_SEGUM,B1_LOCPAD,B1_PICM,B1_TE,"
	cString += "B1_TS,B1_TIPOCQ,B1_FABRIC,B1_CONTRAT,B1_LOCALIZ,B1_IRRF,B1_CONTSOC,B1_ENVOBR,B1_SITPROD,"
	cString += "B1_MONO,B1_FLAGSUG,B1_CLASSVE,B1_APROPRI,B1_FANTASM,B1_TIPODEC,B1_UREV,B1_PERINV,B1_GRADE,"
	cString += "B1_PROC,B1_LOJPROC,B1_FORAEST,B1_ANUENTE,B1_BALANCA,B1_IMPZFRC,B1_CONV,B1_ORIGEM,B1_DTREFP1,"
	cString += "B1_DESC,B1_IPI,B1_CONTA,B1_QE,B1_GRUDES,B1_ATIVO,B1_CLASSE," 
	cString += "B1_POSIPI,B1_PICMENT,"
	cString += "B1_CC,B1_PRV1,B1_PIS,B1_COFINS, R_E_C_N_O_,B1_MSBLQL, B1_PESBRU, B1_PPIS, B1_PCOFINS ) "
	cString += "VALUES ( '"
	cString += xFilial("SB1")+"','"+cCodInt+"','"+VE4->VE4_GRUITE+"','"+aSaida[2]+"','ME','PC','PC','"+VE4->VE4_ALMPAD+"',0,'"+VE4->VE4_TESENT+"','"+VE4->VE4_TESSAI+"','"
	cString += "M','"+VE1->VE1_DESMAR+"','N','N','N','N','0','N','N','1','1','D','N','N','"+dtos(dDataBase)+"',180,'N','"+VE4->VE4_CODFOR+"','"
	cString += VE4->VE4_LOJFOR+"','"+IIF(VE4->VE4_FESTCO=="0","N","S")+"','2','0','N',1,'0','"+dtos(dDataBase)+"','"+aSaida[3]+"',"
	cString += STR(aSaida[13])+",'"+VE4->VE4_CTACTB+"',"+"1"+",'"+aSaida[12]+"','"+"S"+"','"
	cString += "   "+"','"
	cString += aSaida[17]+"',"+cPICMEnt+",'"
	cString += VE4->VE4_CENCUS+"',"+STR(aSaida[4])+",'"+cMonofasico+"','"+cMonofasico+"',"+STR(nRecNoB1)+",'2' ,"
	cString +=  STRZERO(aSaida[14])+", "+STRZERO(aSaida[18])+", "+STRZERO(aSaida[19])+" "
	cString += " )"
else
	cString := "UPDATE "+ RetSQLName("SB1")+" "
	cString += "SET B1_FILIAL='"+ xFilial("SB1")+"',B1_COD='"+ cCodInt+"',B1_GRUPO='"+ VE4->VE4_GRUITE+"',B1_CODITE='"+ aSaida[2]+"',"
	cString += "B1_LOCPAD='"+ VE4->VE4_ALMPAD +"',B1_TE='"+ VE4->VE4_TESENT+"',B1_TS='"+ VE4->VE4_TESSAI +"',B1_FABRIC='"+ VE1->VE1_DESMAR +"',"
	cString += "B1_PROC='"+ VE4->VE4_CODFOR +"',B1_LOJPROC='"+ VE4->VE4_LOJFOR +"',B1_FORAEST='"+ IIF(VE4->VE4_FESTCO=="0","N","S") +"',B1_UREV='"+ dtos(dDataBase)+"',"
	cString += "B1_DTREFP1='"+ dtos(dDataBase)+"',B1_TIPO='ME',B1_UM='PC',B1_SEGUM='PC',B1_PICM=0,B1_TIPOCQ='M',B1_CONTRAT='N',B1_LOCALIZ='N',B1_IRRF='N',"
	cString += "B1_CONTSOC='N',B1_ENVOBR='0',B1_SITPROD='N',B1_MONO='N',B1_FLAGSUG='1',B1_CLASSVE='1',"
	cString += "B1_APROPRI='D',B1_FANTASM='N',B1_TIPODEC='N',B1_PERINV=180,B1_GRADE='N',B1_ANUENTE='2',B1_BALANCA='0',"
	cString += "B1_IMPZFRC='N',B1_CONV=1,B1_ORIGEM='0',B1_PIS='"+cMonofasico+"',B1_COFINS='"+cMonofasico+"',"
	cString += "B1_DESC='"+aSaida[3]+"',B1_IPI="+STR(aSaida[13])+",B1_CONTA='"+cCtaCtb+"',B1_QE="+STRZERO(1)+","
	cString += "B1_GRUDES=' ',B1_ATIVO='"+iif(SUBSTR(cStr,1,1)=="E","N","S")+"',B1_CLASSE=' '"
	cString += ",B1_PICMENT="+cPICMENT
	cString += ",B1_POSIPI='"+aSaida[17]+"'"
    cString += ",B1_PRV1="+STR(aSaida[4])
    cString += ",B1_PPIS="+STR(aSaida[18])
    cString += ",B1_PCOFINS="+STR(aSaida[19])
    cString += ",B1_PESBRU="+STRZERO(aSaida[14])
	cString += ",B1_CC= '"+VE4->VE4_CENCUS + "'"
	cString += " WHERE B1_COD='"+SB1->B1_COD+"' AND B1_FILIAL = '"+xFilial("SB1")+"'"
endif
if TCSqlExec(cString) < 0
	MsgStop(TCSQLERROR(),STR0008)
	return .f.
endif
//
nPrePub := aSaida[4]
nPreRep := aSaida[5]
nPreGar := aSaida[6]
//
if lProduto
	//
	cString := "UPDATE "+ RetSQLName("SB5")+" "
	cString += "SET B5_FILIAL='"+xFilial("SB5")+"',B5_PRV2="+STR(aSaida[5])+",B5_CEME=' ',"
	cString += "B5_DTREFP2='"+DTOS(dDataBase)+"',B5_DTREFP3='"+DTOS(dDataBase)+"',B5_PRV3="+STR(aSaida[6])+","
	cString += "B5_PRV7="+STR(aSaida[4]) 
	cString += " WHERE B5_COD='"+cCodInt+"' AND B5_FILIAL = '"+xFilial("SB5")+"'"
else
	cString := "INSERT INTO "+ RetSQLName("SB5")+ " ("
	cString += "B5_FILIAL,B5_COD,B5_PRV2,B5_PRV3,B5_CEME,B5_DTREFP2,B5_DTREFP3,"
	cString += "B5_PRV4,B5_PRV6,B5_PRV7,B5_PRV5, R_E_C_N_O_ " 
	cString += IIF(lB5_STATUS,",B5_STATUS ","")
	cString += " ) VALUES ( '"
	cString += xFilial("SB5")+"','"+cCodInt+"',"+STR(nPreRep)+","+STR(nPrePub)+",' ','"+DTOS(dDataBase)+"','"+DTOS(dDataBase)+"',"
	cString += STR(nPreGar)+","+STR(nPreRep)+","+STR(nPrePub)+","+STR(nPreRep)+"," +STR(nRecNoB5) 
	cString += " )"
endif
if TCSqlExec(cString) < 0
	MsgStop(TCSQLERROR(),STR0008)
	return .f.
endif
return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | CriaSx1    | Autor |  Luis Delorme         | Data | 17/04/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Montagem da Pergunte                                         |##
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
AADD(aP,{STR0013 ,"C",TamSX3("VE1_CODMAR")[1],0,"G","","VE1","","","","",""})
AADD(aP,{STR0014 ,"C",40,                     0,"G","","",   "","","","",""})
//
aHelp :=  { "",""}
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
##|Função    | STProcLin  | Autor |  Luis Delorme         | Data | 21/12/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Interpretação do Layout e retorno do valor                   |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/

Static Function STProcLin(_cStr, aLayout)

Local nColAtu := 1
Local ni 
Local nValor
Local cValor
Local aRet := {}

for ni = 1 to Len (aLayout)
	
	if (aLayout[ni,3]=="AN")
		cValor = Subs(_cStr,nColAtu,aLayout[ni,4])
		nColAtu +=aLayout[ni,4]
		aAdd(aRet,cValor)
	elseif (aLayout[ni,3]=="N")
		nValor = Val(Subs(_cStr,nColAtu,aLayout[ni,4]))
		nValor = nValor / (10 ** aLayout[ni,5])
		nColAtu +=aLayout[ni,4]
		aAdd(aRet,nValor) 
	endif

next

return aRet