#include "Protheus.ch"  
#include "WMSPgDwNew.ch"
#include "TBICONN.CH"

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
Function WMSPgDwNew(aParam) 
/*
Exemplo de chamda:
StartJob( "WMSPgDwNew", GetEnvServer(), .F., aParam )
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
Local cAliasD12    := ""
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

If !SuperGetMv("MV_WMSNEW",.F.,.F.)
	Return WMSPgDw(aParam)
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

CONOUT(STR0001) //-- Criando Tabela para importação de dados do SIGAWMS...

//-- Cria tabela temporaria de periodos
//-- antes de criá-la deve-se eliminar a tabela.
//WMSNewDwPerCreaFile(cAliasGir, cNameFilGiro, cEmp, cFil )
WMSNewDwPerCreaFile(cAliasGir, cAliasDW, cEmp, cFil )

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
CONOUT(STR0002) //-- Obtendo dados...
// -- 
dbSelectArea("D12")
cAliasD12 := GetNextAlias()

BeginSql Alias cAliasD12
SELECT DISTINCT D12_PRODUT, D12_LOCORI, D12_ENDER, D12_LOTECT
  FROM %table:D12% D12
 WHERE D12.D12_FILIAL = %xFilial:D12%
   AND D12.%NotDel%
EndSql
// -- Carrega array com Produto+Local+Lote+Data e saldos inicial e final
aRet := {}
While (cAliasD12)->(!Eof())
	For nx := 1 To Len(aDatas)
		nSalIni := CalcEstL((cAliasD12)->D12_PRODUT,(cAliasD12)->D12_LOCORI,aDatas[nx,1]+1,(cAliasD12)->D12_LOTECT,,(cAliasD12)->D12_ENDER)[1] //Saldo no inicio do mes
		nSalFin := CalcEstL((cAliasD12)->D12_PRODUT,(cAliasD12)->D12_LOCORI,aDatas[nx,2]+1,(cAliasD12)->D12_LOTECT,,(cAliasD12)->D12_ENDER)[1] //Saldo no final do mes
		If (nSeek := aScan(aRet,{|x|x[1]+x[2]+x[3]+DTOS(x[4])==(cAliasD12)->D12_PRODUT+(cAliasD12)->D12_LOCORI+(cAliasD12)->D12_ENDER+DTOS(aDatas[nx,2])}))==0
			aAdd(aRet, {	(cAliasD12)->D12_PRODUT,;
							(cAliasD12)->D12_LOCORI,;
							(cAliasD12)->D12_ENDER,;
							aDatas[nx,2], 0, 0})
			nSeek := Len(aRet)
		EndIf
		aRet[nSeek,5] += nSalIni
		aRet[nSeek,6] += nSalFin
	Next nx
	(cAliasD12)->(dbSkip())
EndDo
dbSelectArea(cAliasD12)
dbCloseArea()

For nx := 1 To Len(aRet)
	Reclock(cAliasGir,.T.)
	(cAliasGir)->M0_CODIGO  := cEmpAnt
	(cAliasGir)->M0_CODFIL  := cFilAnt
	(cAliasGir)->GIRO_PROD  := aRet[nx,1] //(cAliasD12)->D12_PRODUT
	(cAliasGir)->GIRO_LOCAL := aRet[nx,2] //(cAliasD12)->D12_LOCORI
	(cAliasGir)->GIRO_ENDER := aRet[nx,3] //(cAliasD12)->D12_ENDER
	(cAliasGir)->GIRO_DATA  := aRet[nx,4] //aDatas[nx,2]
	(cAliasGir)->GIRO_EST   := (aRet[nx,5]+aRet[nx,6])/2 //(nSalIni+nSalFin) / 2
	(cAliasGir)->GIRO_VENDA := 0
	MsUnlock()
Next nx

// --
dbSelectArea("D12")
cAliasD12 := GetNextAlias()	

BeginSql Alias cAliasD12

SELECT D12_PRODUT, D12_LOCORI, D12_ENDER, D12_DATINI, SUM(D12_QTDORI) SALDO
  FROM %table:D12% D12
 WHERE D12_FILIAL = %xFilial:D12%
   AND D12_DATINI >= %Exp:Dtos(dDtIni)% 
   AND D12_DATINI <= %Exp:Dtos(dDtFin)%
   AND D12_TM     > '500'
   AND D12.%NotDel%
 GROUP BY D12_PRODUT, D12_LOCORI, D12_ENDER, D12_DATINI

EndSql

TcSetField(cAliasD12,"D12_DATINI","D", 8, 0)

While (cAliasD12)->(!Eof())
	If	(cAliasGir)->(dbSeek(cEmpAnt+cFilAnt+(cAliasD12)->D12_PRODUT+(cAliasD12)->D12_LOCORI+(cAliasD12)->D12_ENDER))
		While !(cAliasGir)->(Eof()) .And. cEmpAnt+cFilAnt+(cAliasD12)->(D12_PRODUT+D12_LOCORI+D12_ENDER) == ;
				(cAliasGir)->(M0_CODIGO+M0_CODFIL+GIRO_PROD+GIRO_LOCAL+GIRO_ENDER)
			If MONTH((cAliasGir)->GIRO_DATA) == MONTH((cAliasD12)->D12_DATINI)
				Reclock(cAliasGir,.F.)
				(cAliasGir)->GIRO_VENDA += (cAliasD12)->SALDO
				// -- Se Saldo Medio Estoque = zero, entradas e saidas dentro do mesmo mes.
				If	(cAliasGir)->GIRO_EST == 0
					(cAliasGir)->GIRO_EST := (cAliasD12)->SALDO
				EndIf
				MsUnlock()
			EndIf
			(cAliasGir)->(dbSkip())
		EndDo
	EndIf
	(cAliasD12)->(dbSkip())
EndDo

dbSelectArea(cAliasD12)
dbCloseArea()

dbSelectArea("D12")
dbSetOrder(1)

dbSelectArea(cAliasGir)
dbCloseArea()

CONOUT(STR0003) //-- Importacao de dados finalizada...

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finalisando o ambiente para execucao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RESET ENVIRONMENT

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ WMSNewDwPerCreaFile  ³ Autor ³ Flavio Luiz Vicco     ³ Data ³ 04/04/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria/Abre arquivo temporario para Giro Medio do Estoque             ³±±
±±³          ³                                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³WMSNewDwPerCreaFile                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAWMS                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 
Function WMSNewDwPerCreaFile( cAliasDW ,; //Alias da tabela temporaria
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
Local nTamLocz := TamSX3("D12_ENDER")[1]
Local nTamVlr  := TamSX3("B2_VATU1")[1]
Local nDec     := TamSX3("B2_VATU1")[2]

//-- Elimina a Tabela Criada
//WMSNewDwDelFile({cEmp , cFil, cAliasDW }) 
WMSNewDwDelFile({cNameFile})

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
±±³Fun‡…o    ³   WMSNewDwDelFile    ³ Autor ³ Flavio Luiz Vicco     ³ Data ³ 04/04/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Elimina tabela temporaria para Giro Medio do Estoque                ³±±
±±³          ³                                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³WMSNewDwDelFile                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAWMS                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 
Function WMSNewDwDelFile(aParam)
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