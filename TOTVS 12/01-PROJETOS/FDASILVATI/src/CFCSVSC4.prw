#Include 'Rwmake.ch'
#Include 'Protheus.ch'
#Include 'Topconn.ch'

User Function CFCSVSC4() //U_CFCSVSC4()
Local aSays 		:={}
Local aButtons		:={}
Local nOpca 		:= 0

Private cDelimit 	:= ';'
Private cArquivo	:= Space(254)
Private cDocumento	:= Space(09)

Private aCabec		:= {}
Private aItens		:= {}
Private aRegistro	:= {}
Private aInserido	:= {}
Private aAlterado	:= {}
Private aErro		:= {}
Private aProdVlr	:= {}
Private aDados		:= {}

Private cFilSC4		:= xFilial('SC4')
Private cFilSB1		:= xFilial('SB1')

AADD(aSays, 'Este programa tem como objetivo gerar registros na tabela SC4')
AADD(aSays, 'Previsão de Vendas.')
AADD(aButtons, { 5,.T.,{|| GetParam() } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|| nOpca:= 0, FechaBatch() }} )

FormBatch( 'Geração de Registros de Previsão de Vendas (SC4)', aSays, aButtons,, 220, 430 )

If nOpca == 1
	Processa({|lEnd| ImpCSV()}, 'Processando...')
Endif

Return Nil

Static Function GetParam()

Private lEnd		:= .F.
Private nPosAtu	:= 0
Private nEof		:= 0
Private aErro		:= {}
Private nLastKey	:= 0

Private aPergs 	:= {}
Private aRet 		:= {}

aAdd( aPergs ,{6,"Arquivo : ",cArquivo,"@!",'.T.','.T.',80,.T.,"Arquivos CSV (*.CSV) | *.CSV","C:\"})
aAdd( aPergs ,{1,"Caracter Demitador : ",cDelimit,"@!",'.T.',,'.T.',10,.T.})
aAdd( aPergs ,{1,"Documento : ",cDocumento,"@!",'.T.',,'.T.',100,.T.})
If !ParamBox(aPergs ,"Parametros ",aRet,,,.T.,,,,'CFCSVSC4.par',.T.,.T.)
	Return (Nil)
EndIf

cArquivo	:= aRet[1]
cDelimit	:= aRet[2]
cDocumento	:= aRet[3]

Return (Nil)

Static Function ImpCSV()

Private _cFile := ""
Private _xFile := ""
Private _cType := ""
Private _nTot  := 0

//Validando se existe o arquivo informado
If !File(cArquivo)
	MsgAlert("Inválido! Favor Informar um Arquivo *.CSV válido!")
EndIf                

nHdl := fopen(cArquivo,0)
_nTot:= fSeek(nHdl,0,2)
fClose(nHdl)

If _nTot > 0
	Processa({||Importa(),,"Importando registros. Aguarde..."})
EndIf

Return(Nil)


Static Function Importa()

Local _cBuffer			:= ""
Local aLinha 			:= {}
Local _cTexto			:= ""
Private nTotLinha		:= 0

Begin Transaction

FT_FUSE(cArquivo)

nTotLinha := FT_FLASTREC()

If nTotLinha < 2 //TOTAL LINHAS
	MsgAlert("Arquivo Incompleto!!! Favor verificar...")
	Return Nil
Endif

FT_FGOTOP()
_cBuffer := FT_FREADLN()    

aCab := StrToKArr(_cBuffer,cDelimit)

FT_FSKIP()
_cBuffer := FT_FREADLN()
ProcRegua(nTotLinha)
Do While !FT_FEOF()
	IncProc()
	
	aLinha 		:= StrToKArr(_cBuffer,cDelimit)

	If Len(aLinha) == Len(aCab) //Quantidade de Colunas deve ser igual a do cabeçalho. Não permitido deixar coluna sem valor. Incluir 0.
		For nI := 1 to nTotLinha
			aLinha 		:= StrToKArr(_cBuffer,cDelimit)
			aAdd(aRegistro,{aLinha[1],aLinha[2],aLinha[3],aLinha[4]})
			FT_FSKIP()
			_cBuffer := FT_FREADLN()
		Next
	Else
		MsgAlert("O arquivo não segue o Layout definido!!!")
		Return Nil
	Endif
	
Enddo
FT_FUSE()
End Transaction

//Executando a Gravação dos Dados
lNovo		:= .F.

ProcRegua(Len(aRegistro))

For nY := 1 to Len(aRegistro)

	IncProc()
	
	
	dbSelectArea('SB1')
	dbSetOrder(1)
	If !dbSeek(cFilSB1 + aRegistro[nY,2])
		aAdd(aErro,{'Produto não encontrado',aRegistro[nY,1],aRegistro[nY,2],aRegistro[nY,3],aRegistro[nY,4]})
		Loop
	Endif
	

	
	dbSelectArea('SC4')
	dbSetOrder(1)
	lNovo := !dbSeek(cFilSC4+aRegistro[nY,2]+Dtos(Ctod(aRegistro[nY,4])))
	
	If lNovo 
		If RecLock('SC4', .T.)
			SC4->C4_FILIAL	:= cFilSC4
			SC4->C4_PRODUTO	:= aRegistro[nY,2]
			SC4->C4_LOCAL	:= '01'
			SC4->C4_DOC		:= aRegistro[nY,1]
			SC4->C4_QUANT	:= Val(aRegistro[nY,3])
			SC4->C4_VALOR	:= VlrUltVend(aRegistro[nY,2])
			SC4->C4_DATA	:= Ctod(aRegistro[nY,4])
			aAdd(aInserido,{'Inserido',aRegistro[nY,1],aRegistro[nY,2],aRegistro[nY,3],aRegistro[nY,4]})
			MsUnlock()
		Endif
	Else
		If DateDiffMonth( dDataBase , Ctod(aRegistro[nY,4]) ) < 5
			aAdd(aAlterado,{'Bloqueado para Alteração por data',aRegistro[nY,2],aRegistro[nY,4],aRegistro[nY,3]})
		Else
			If RecLock('SC4', .F.)
				SC4->C4_QUANT	:= Val(aRegistro[nY,3])
				aAdd(aAlterado,{'Alterado',aRegistro[nY,1],aRegistro[nY,2],aRegistro[nY,3]})
				MsUnlock()
			Endif
		EndIf
	Endif
Next

For nI := 1 to Len(aInserido)
	aAdd(aDados,{aInserido[nI,1],aInserido[nI,2],aInserido[nI,3],aInserido[nI,4]})
Next
For nI := 1 to Len(aAlterado)
	aAdd(aDados,{aAlterado[nI,1],aAlterado[nI,2],aAlterado[nI,3],aAlterado[nI,4]})
Next
For nI := 1 to Len(aErro)
	aAdd(aDados,{aErro[nI,1],aErro[nI,2],aErro[nI,3],aErro[nI,4]})
Next

aHeader := {'Status','Produto','Data','Quantidade'}

cMsg := "Importação Finalizada!!!" + CRLF + CRLF
cMsg += "Registros Inseridos: " + cValtochar(Len(aInserido)) + "." + CRLF
cMsg += "Registros Alterados: " + cValtochar(Len(aAlterado)) + "." + CRLF
cMsg += "Registros não Importados: " + cValtochar(Len(aErro)) + "." + CRLF + CRLF

cMsg += "O Excel será aberto com o arquivo de Log."

If Len(aDados) > 0
	DlgToExcel({{"ARRAY","Log Importação SC4: " + cArquivo,aHeader,aDados}})
Endif
MsgInfo(cMsg)

Return Nil



Static Function VlrUltVend(cProduto)
Local nValor	:= 0
Local cAliasTmp	:= GetNextAlias()

Local cQuery	:= '' 
Local nPosVlr	:= 0

nPosVlr	:= aScan(aProdVlr,{|x| x[1] == Alltrim(cProduto)})

If nPosVlr == 0

	cQuery := " SELECT TOP 1 C6_PRCVEN "  
	cQuery += " FROM " + RetSqlName('SC6') 
	cQuery += " WHERE C6_FILIAL = '" + xFilial('SC6') + "' "
	cQuery += " AND C6_PRODUTO = '" + cProduto + "' "
	cQuery += " AND D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY C6_NUM DESC "
			
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,'TOPCONN', TCGenQry(,,cQuery),cAliasTmp, .F., .T.)
	aEval( SC6->(DbStruct()),{|x| If(x[2] != "C", TcSetField(cAliasTmp, AllTrim(x[1]), x[2], x[3], x[4]),Nil)})
	
	While (cAliasTmp)->(!Eof())
		nValor	:= cAliasTmp->C6_PRCVEN
		(cAliasTmp)->(dbSkip())
	endDo
	(cAliasTmp)->(dbCloseArea())
	
	aAdd(aProdVlr,{cProduto,nValor})
Else
	nValor := aProdVlr[nPosVlr,02]
Endif 
Return nValor