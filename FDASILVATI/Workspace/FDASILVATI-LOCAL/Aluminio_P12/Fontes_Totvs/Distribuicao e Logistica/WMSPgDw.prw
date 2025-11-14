#INCLUDE "WMSPGDW.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ WMSPgDw  ³ Autor ³ Flavio Luiz Vicco     ³ Data ³ 04/04/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta tabela temporaria no banco para carregar informacoes ³±±
±±³          ³ para o painel de gestao off-line Giro Medio do Estoque     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³WMSPgDw()                                                   ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAWMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function WMSPgDw(aParam) 
/*
Exemplo de chamda:
StartJob( "WMSPgDw", GetEnvServer(), .F., aParam )
*/
//Local aParam  := {"99","01","TMPDW9901147",STOD("20070101"),STOD("20070331")}
Local cEmp  := aParam[1]  //Empresa
Local cFil  := aParam[2]  //Filial
Local cAliasDw := ALLTRIM(aParam[3])  //Alias
Local dDtIni := STOD("") //aParam[4]
Local dDtFin := STOD("") //aParam[5]

Local cAliasGir := 'GIRO'

//Local cNameFile    := ""
//Local cNameFilGiro := ""
Local cAliasSDB    := ""
Local nX           := 0
Local dDataIni := CTOD("")
Local dDataFin := CTOD("")
Local aDatas   := {}
Local aRet     := {}
Local nAnoIni  := 0
Local nAnoFin  := 0
Local nMesIni  := 0
Local nMesFin  := 0
Local nSeek    := 0

If SuperGetMv("MV_WMSNEW",.F.,.F.)
	Return WMSPgDwNew(aParam)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preparando o ambiente para execucao                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// -- Evita que se consuma licenca
RpcSetType ( 3 )

PREPARE ENVIRONMENT EMPRESA cEmp FILIAL cFil MODULO "WMS"

dDtIni := aParam[4]
dDtFin := aParam[5]

//cNameFile   := cAliasDW //+ cEmp + cFil 

cNameFilGiro:= cAliasDW //cAliasGir //+ cEmp + cFil 

CONOUT(STR0001) //"Criando Tabela para importação de dados do SIGAWMS..."

//-- Cria tabela temporaria de periodos
//-- antes de criá-la deve-se eliminar a tabela.
//WMSDwPerCreaFile(cAliasGir, cNameFilGiro, cEmp, cFil )
WMSDwPerCreaFile(cAliasGir, cAliasDW, cEmp, cFil )

nAnoIni := YEAR(dDtIni)
nAnoFin := YEAR(dDtFin)

nMesIni := MONTH(dDtIni)
nMesFin := MONTH(dDtFin)

If nAnoFin > YEAR(dDataBase)
	nAnoFin := YEAR(dDataBase)
EndIf

If nMesFin > MONTH(dDataBase) 
	nMesFin := MONTH(dDataBase)
EndIf

If nAnoIni == nAnoFin .And. nMesIni < nMesFin
	For nX := nMesIni To nMesFin
		dDataIni := CTOD("01/"+StrZero(nX,2)+"/"+Substr(Str(nAnoIni,4),3,2))
		dDataFin := LastDay(dDataIni)
		AADD(aDatas,{dDataIni,dDataFin})
	Next nX
ElseIf nAnoIni < nAnoFin
	nMesAux := nMesFin
	nMesFin := nMesIni+(12-nMesIni)
	For nX := nMesIni To nMesFin
		dDataIni := CTOD("01/"+StrZero(nX,2)+"/"+Substr(Str(nAnoIni,4),3,2))
		dDataFin := LastDay(dDataIni)
		AADD(aDatas,{dDataIni,dDataFin})
	Next nx
	nMesFin := nMesAux
	For nX := 1 To nMesFin
		dDataIni := CTOD("01/"+StrZero(nX,2)+"/"+Substr(Str(nAnoFin,4),3,2))
		dDataFin := LastDay(dDataIni)
		AADD(aDatas,{dDataIni,dDataFin})
	Next nx	
EndIf	

// -- Alimenta tabela temporaria
CONOUT(STR0002) //"Obtendo dados..."
// -- 
dbSelectArea("SDB")
cAliasSDB := GetNextAlias()

BeginSql Alias cAliasSDB

SELECT DISTINCT DB_PRODUTO, DB_LOCAL, DB_LOCALIZ, DB_LOTECTL

FROM %table:SDB% SDB
	
WHERE SDB.DB_FILIAL = %xFilial:SDB%
	AND SDB.%NotDel%
	AND SDB.DB_ATUEST = 'S'
	AND SDB.DB_ESTORNO<>'S'

EndSql
// -- Carrega array com Produto+Local+Lote+Data e saldos inicial e final
aRet := {}
While (cAliasSDB)->(!Eof())
	For nx := 1 To Len(aDatas)
		nSalIni := CalcEstL((cAliasSDB)->DB_PRODUTO,(cAliasSDB)->DB_LOCAL,aDatas[nx,1]+1,(cAliasSDB)->DB_LOTECTL,,(cAliasSDB)->DB_LOCALIZ)[1] //Saldo no inicio do mes
		nSalFin := CalcEstL((cAliasSDB)->DB_PRODUTO,(cAliasSDB)->DB_LOCAL,aDatas[nx,2]+1,(cAliasSDB)->DB_LOTECTL,,(cAliasSDB)->DB_LOCALIZ)[1] //Saldo no final do mes
		If (nSeek := aScan(aRet,{|x|x[1]+x[2]+x[3]+DTOS(x[4])==(cAliasSDB)->DB_PRODUTO+(cAliasSDB)->DB_LOCAL+(cAliasSDB)->DB_LOCALIZ+DTOS(aDatas[nx,2])}))==0
			aAdd(aRet, {	(cAliasSDB)->DB_PRODUTO,;
							(cAliasSDB)->DB_LOCAL,;
							(cAliasSDB)->DB_LOCALIZ,;
							aDatas[nx,2], 0, 0})
			nSeek := Len(aRet)
		EndIf
		aRet[nSeek,5] += nSalIni
		aRet[nSeek,6] += nSalFin
	Next nx
	(cAliasSDB)->(dbSkip())
EndDo
dbSelectArea(cAliasSDB)
dbCloseArea()

For nx := 1 To Len(aRet)
	Reclock(cAliasGir,.T.)
	(cAliasGir)->M0_CODIGO  := cEmpAnt
	(cAliasGir)->M0_CODFIL  := cFilAnt
	(cAliasGir)->GIRO_PROD  := aRet[nx,1] //(cAliasSDB)->DB_PRODUTO
	(cAliasGir)->GIRO_LOCAL := aRet[nx,2] //(cAliasSDB)->DB_LOCAL
	(cAliasGir)->GIRO_ENDER := aRet[nx,3] //(cAliasSDB)->DB_LOCALIZ
	(cAliasGir)->GIRO_DATA  := aRet[nx,4] //aDatas[nx,2]
	(cAliasGir)->GIRO_EST   := (aRet[nx,5]+aRet[nx,6])/2 //(nSalIni+nSalFin) / 2
	(cAliasGir)->GIRO_VENDA := 0
	MsUnlock()
Next nx

// --
dbSelectArea("SDB")
cAliasSDB := GetNextAlias()	

BeginSql Alias cAliasSDB

SELECT DB_PRODUTO, DB_LOCAL, DB_LOCALIZ, DB_DATA, SUM(DB_QUANT) SALDO

FROM  %table:SDB% SDB

WHERE DB_FILIAL = %xFilial:SDB%
	AND DB_DATA  >= %Exp:Dtos(dDtIni)% 
	AND DB_DATA  <= %Exp:Dtos(dDtFin)%
	AND DB_ATUEST = 'S'
	AND DB_ESTORNO<>'S'
	AND DB_TM > '500'
	AND SDB.%NotDel%

GROUP BY DB_PRODUTO, DB_LOCAL, DB_LOCALIZ, DB_DATA

EndSql

TcSetField(cAliasSDB,"DB_DATA","D", 8, 0)

While (cAliasSDB)->(!Eof())
	If	(cAliasGir)->(dbSeek(cEmpAnt+cFilAnt+(cAliasSDB)->DB_PRODUTO+(cAliasSDB)->DB_LOCAL+(cAliasSDB)->DB_LOCALIZ))
		While !(cAliasGir)->(Eof()) .And. cEmpAnt+cFilAnt+(cAliasSDB)->(DB_PRODUTO+DB_LOCAL+DB_LOCALIZ) == ;
				(cAliasGir)->(M0_CODIGO+M0_CODFIL+GIRO_PROD+GIRO_LOCAL+GIRO_ENDER)
			If MONTH((cAliasGir)->GIRO_DATA) == MONTH((cAliasSDB)->DB_DATA)
				Reclock(cAliasGir,.F.)
				(cAliasGir)->GIRO_VENDA += (cAliasSDB)->SALDO
				// -- Se Saldo Medio Estoque = zero, entradas e saidas dentro do mesmo mes.
				If	(cAliasGir)->GIRO_EST == 0
					(cAliasGir)->GIRO_EST := (cAliasSDB)->SALDO
				EndIf
				MsUnlock()
			EndIf
			(cAliasGir)->(dbSkip())
		EndDo
	EndIf
	(cAliasSDB)->(dbSkip())
EndDo

dbSelectArea(cAliasSDB)
dbCloseArea()

dbSelectArea("SDB")
dbSetOrder(1)

dbSelectArea(cAliasGir)
dbCloseArea()

CONOUT(STR0003) //"Importacao de dados finalizada..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finalisando o ambiente para execucao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RESET ENVIRONMENT

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ WMSDwPerCreaFile  ³ Autor ³ Flavio Luiz Vicco     ³ Data ³ 04/04/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria/Abre arquivo temporario para Giro Medio do Estoque             ³±±
±±³          ³                                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³WMSDwPerCreaFile                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAWMS                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 
Function WMSDwPerCreaFile( cAliasDW ,; //Alias da tabela temporaria
       cNameFile ,; //Nome do arquivo da tabela temporaria
       cEmp   ,; //Codigo da Empresa 
       cFil   ;  //Codigo da Filial 
        )

Local cNameIndex := cNameFile + "1"
Local cRdd     := "TOPCONN"
Local aFields  := {}
Local nTam     := TamSX3("B2_USAI")[1]
Local nTamPrd  := TamSX3("B2_COD")[1]
Local nTamLoc  := TamSX3("B2_LOCAL")[1]
Local nTamLocz := TamSX3("DB_LOCALIZ")[1]
Local nTamVlr  := TamSX3("B2_VATU1")[1]
Local nDec     := TamSX3("B2_VATU1")[2]

//-- Elimina a Tabela Criada
//WMSDwDelFile({cEmp , cFil, cAliasDW }) 
WMSDwDelFile({cNameFile})

//-- Os nomes M0_ devem ser respeitados para que o roteiro do DW identifique 
//-- quais são os atributos referentes a Empresa e Filial.
//-- Campos obrigatorios
AADD(aFields, { "M0_CODIGO"  ,"C", 2       ,0  })
AADD(aFields, { "M0_CODFIL"  ,"C", TamSX3("B2_FILIAL")[1] ,0  })

//-- Campos adicionais
AADD(aFields, { "GIRO_PROD"   ,"C", nTamPrd  ,0  })
AADD(aFields, { "GIRO_LOCAL"  ,"C", nTamLoc  ,0  })
AADD(aFields, { "GIRO_ENDER"  ,"C", nTamLocz ,0  })
AADD(aFields, { "GIRO_DATA"   ,"D", 8        ,0  })
AADD(aFields, { "GIRO_EST"    ,"N", nTamVlr  ,nDec  })
AADD(aFields, { "GIRO_VENDA"  ,"N", nTamVlr  ,nDec  })

If	(lRet := MSCreate( cNameFile , aFields , cRdd ))
	//-- Abre o arquivo em modo Exclusivo
	DbUseArea(.T.,cRdd,cNameFile,cAliasDW,.F.,.F.)
	dbCreateIndex( cNameIndex, "M0_CODIGO + M0_CODFIL + GIRO_PROD + GIRO_LOCAL + GIRO_ENDER", { || M0_CODIGO + M0_CODFIL + GIRO_PROD + GIRO_LOCAL})
EndIf

Return (cNameFile)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   WMSDwDelFile    ³ Autor ³ Flavio Luiz Vicco     ³ Data ³ 04/04/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Elimina tabela temporaria para Giro Medio do Estoque                ³±±
±±³          ³                                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³WMSDwDelFile                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAWMS                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 
Function WMSDwDelFile(aParam)
//Local cEmp  := aParam[1]  //Empresa
//Local cFil  := aParam[2]  //Filial
//Local cAliasDw := aParam[1]  //cAliasDw
Local cNameFile := aParam[1] //+cEmp+cFil
Local lRet := .F.
 
//-- Elimina a Tabela Criada 
If TcCanOpen(cNameFile)
	MsErase(cNameFile)
EndIf
 
Return (lRet)