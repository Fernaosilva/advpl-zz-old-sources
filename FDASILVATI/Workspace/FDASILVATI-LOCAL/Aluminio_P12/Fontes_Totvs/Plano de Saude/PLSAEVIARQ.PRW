#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSAEVIARQ.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PLSAEVIMP บAutor  ณTOTVS              บ Data ณ  04/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para importa็ใo de arquivo excel para o reajuste    บฑฑ
ฑฑบ          ณ da TDE.                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SEGMENTO SAUDE                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PLSAEVIMP()
LOCAL nHandle	:= 0
LOCAL cRegistro := ""
LOCAL cPathTmp := cGetFile('csv |*.csv|',STR0001,0,,.F.,GETF_LOCALHARD+GETF_NETWORKDRIVE) //"Analise de arquivos" //"Selecione o Diret๓rio"			GETF_RETDIRECTORY+
LOCAL cTitulo := STR0002 //"Criticas de importa็ใo"

If Empty(cPathTmp)
	Return()
Endif

If MsgYesNo(STR0003) //"Deseja realmente importar o arquivo ?"
	
	Processa( {|| nHandle := ProcArqCSV(cPathTmp) },STR0004,STR0005,.T. ) //"Processa o arquivo" ### "Importando..."  
Else
	MsgInfo(STR0006) //"Processo de Importa็ใo interrompido!"
	
Endif
                     
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ProcArqCSV บAutor  ณTOTVS             บ Data ณ  04/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para processamento do arquivo excel.				    บฑฑ
ฑฑบ          ณ 			                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SEGMENTO SAUDE                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ProcArqCSV(cPathTmp)
Local nH , nTam , nBuff , cBuff , cTXTBuff := ""
LOCAL nRegistro	:= 1
Local lGera		:= .F.
Local lDatBran 	:= .F.
PRIVATE nLinha	:= 0

nH := fopen(cPathTmp)      

if nH == -1	
	MsgAlert(STR0007) //"Nใo foi possivel criar o arquivo: Verifique se a planilha encontra-se aberta na sua esta็ใo de trabalho. Caso esteja, feche-a e tente novamente!"
	Return -1 // Falha de abertura 
Endif
nTam := fseek(nH,0,2)
fseek(nH,0)
If nTam <= 0 
	fclose(nH)
	
	MsgAlert(STR0008) //"Arquivo nใo foi criado corretamente: Tamanho do arquivo invalido!"
	Return -2 // Tamanho do arquivo invalido
Endif   

While nTam > 0 .or. !empty(cTXTBuff)
              
	nLinha ++
	
	If nLinha > 1
		IncProc(STR0009+StrZero(nRegistro, 10) ) //"Importando Registro "
		nRegistro ++
	EndIf		
		
		If len(cTXTBuff) < 10000 .and. nTam > 0
		
		// Mantem um buffer minimo de 10K do arquivo em mem๓ria
		nBuff := min(10000,nTam)
		cBuff := space(nBuff)
		nRead := fread(nH,@cBuff,nBuff)
		If nRead<>nBuff
			fclose(nH)
			
			MsgAlert(STR0010) //"Nใo foi possivel Ler o Arquivos!"
			Return -3 // Falha de Leitura
		Endif
		cTXTBuff += left(cBuff,nBuff)
		nTam := nTam - nBuff
	Endif
	
	// Identifica linhas do arquivo com CRLF e LF
	nPos := at(chr(10),cTXTBuff)
	If nPos > 0
		IF substr(cTXTBuff,nPos-1,1) == chr(13)
			cLine := substr(cTXTBuff,1,nPos-2)
			
		Else
			cLine := substr(cTXTBuff,1,nPos-1)
			
		Endif
		cTXTBuff := substr(cTXTBuff,nPos+1)
	Else
		cLine := cTXTBuff
		cTXTBuff := ''
		
	Endif
	                                             `
	aExplodeLine := {}
	cConteudo := ""
	
	If !Empty(cLine)
		//cLine := StrTran(cLine, '"') //, "")
		cLine := ';'+cLine
		cLine := StrTran(cLine, ';;','; ;')
		//conout(StrZero(nLinha), 5)
		// Valida Linha: Se nao for tipo 1, ignora a linha.   s
		aExplodeLine := StrToArray(cLine,";")
	
		If Len(aExplodeLine) > 0 .And. nLinha > 1
			GravaDados(aExplodeLine,@lGera,@lDatBran)
		Endif	
	Endif
	
Enddo

If lDatBran
	MsgInfo(STR0023)//"Foram encontrados registros no Arquivo com Data de Vigencia Final em aberto ou registros na tabela BD4 com data de Vigencia Final preenchido!"
Else
	If lGera
		MsgInfo(STR0011)//"Arquivo Importado com Sucesso!"
	Else
		MsgInfo(STR0024) //"Foram encontrados registros com conteudo de chave nao encontrado BA8!. Verificar conteudo da tabela!"
	EndIf	
Endif	

// Fecha o arquivo.
fclose(nH)

Return(1)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GravaDados บAutor  ณTOTVS             บ Data ณ  04/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para grava็ao dos dados no banco de dados.		    บฑฑ
ฑฑบ          ณ 			                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SEGMENTO SAUDE                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GravaDados(aExplodeLine,lGera,lDatBran)
LOCAL llinha	 := !aExplodeLine[1] == "id"

If Len(aExplodeLine) > 1
	If lLinha
		
		dbSelectArea("BA8")
		BA8->(dbsetorder(1))//BA8_FILIAL, BA8_CODTAB, BA8_CDPADP, BA8_CODPRO
		If BA8->(MsSeek(xFilial("BA8")+PADL(aExplodeLine[3],TamSx3("BA8_CODTAB")[1],"0")+PADL(aExplodeLine[4],TamSx3("BA8_CDPADP")[1],"0")+;
				PADR(aExplodeLine[2],TamSx3("BA8_CODPRO")[1],'')))
		
			dDVigIni := CTOD(Alltrim(aExplodeLine[11])) + 1
			
			dbSelectArea("BD4")
			BD4->(dbsetorder(1))//BD4_FILIAL, BD4_CODTAB, BD4_CDPADP, BD4_CODPRO, BD4_CODIGO, BD4_VIGINI
			If BD4->(MsSeek(xFilial("BD4")+BA8->(BA8_CODTAB+BA8_CDPADP+BA8_CODPRO)+aExplodeLine[5]))
			
				While !BD4->(EOF()) .And. BA8->(BA8_FILIAL+BA8_CODTAB+BA8_CDPADP+BA8_CODPRO)+aExplodeLine[5] == BD4->BD4_FILIAL+BD4->BD4_CODTAB+BD4->BD4_CDPADP+BD4->BD4_CODPRO+BD4->BD4_CODIGO
					
					If BD4->BD4_VIGFIM == CTOD("") 	
						If !aExplodeLine[11] == ("/  /").And.(BD4->BD4_VIGINI == CTOD("").OR. BD4->BD4_VIGINI < (CTOD(aExplodeLine[11])+1) )	
							BD4->(RECLOCK("BD4",.F.))
							BD4->BD4_VIGFIM := (CTOD(aExplodeLine[11]))
							dDatProx := BD4->BD4_VIGFIM + 1
							BD4->(MsUnlock())
							
							BD4->(RECLOCK("BD4",.T.))
							BD4->BD4_FILIAL := xFilial("BD4")
							BD4->BD4_CODPRO := Alltrim(aExplodeLine[2])
							BD4->BD4_CODTAB := PADL(aExplodeLine[3],TamSx3("BD4_CODTAB")[1],"0")
							BD4->BD4_CDPADP := PADL(aExplodeLine[4],TamSx3("BD4_CDPADP")[1],"0")
							BD4->BD4_CODIGO := Alltrim(aExplodeLine[5])
							BD4->BD4_VALREF := Val(aExplodeLine[6])
							BD4->BD4_PORMED := Alltrim(aExplodeLine[7])
							BD4->BD4_VLMED  := Val(aExplodeLine[8])
							BD4->BD4_PERACI := Val(aExplodeLine[9])
							BD4->BD4_VIGINI := dDVigIni
							BD4->BD4_CODSB1 := Alltrim(aExplodeLine[12])
							BD4->BD4_CODTES := Alltrim(aExplodeLine[13])
							BD4->BD4_CODTPA := Alltrim(aExplodeLine[14])
							BD4->BD4_CONSFT := Alltrim(aExplodeLine[15])
							BD4->BD4_CODREA := Alltrim(aExplodeLine[16])
							BD4->BD4_REGANT := Val(aExplodeLine[17])
							BD4->(MsUnlock())   
							lGera:= .T.
						Else
							lDatBran := .T.
						EndIf
					Else
						lDatBran := .T.
					EndIf
					BD4->(dbSkip())
				EndDo	
			Else
				BD4->(RECLOCK("BD4",.T.))
				BD4->BD4_FILIAL := xFilial("BD4")
				BD4->BD4_CODPRO := Alltrim(aExplodeLine[2])
				BD4->BD4_CODTAB := PADL(aExplodeLine[3],TamSx3("BD4_CODTAB")[1],"0")
				BD4->BD4_CDPADP := PADL(aExplodeLine[4],TamSx3("BD4_CDPADP")[1],"0")
				BD4->BD4_CODIGO := Alltrim(aExplodeLine[5])
				BD4->BD4_VALREF := Val(aExplodeLine[6])
				BD4->BD4_PORMED := Alltrim(aExplodeLine[7])
				BD4->BD4_VLMED  := Val(aExplodeLine[8])
				BD4->BD4_PERACI := Val(aExplodeLine[9])
				BD4->BD4_VIGINI := dDVigIni
				BD4->BD4_CODSB1 := Alltrim(aExplodeLine[12])
				BD4->BD4_CODTES := Alltrim(aExplodeLine[13])
				BD4->BD4_CODTPA := Alltrim(aExplodeLine[14])
				BD4->BD4_CONSFT := Alltrim(aExplodeLine[15])
				BD4->BD4_CODREA := Alltrim(aExplodeLine[16])
				BD4->BD4_REGANT := Val(aExplodeLine[17])
				BD4->(MsUnlock())
				lGera:= .T.
			EndIf
		Endif
	Endif
Endif

Return()   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PLSAEVEXP  บAutor  ณTOTVS             บ Data ณ  04/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para Exporta็ao dos dados da planilha excel. 	    บฑฑ
ฑฑบ          ณ 			                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SEGMENTO SAUDE                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PLSAEVEXP(cCodInt,cCodigo,cCodPad)
//BF8->BF8_CODINT,BF8->BF8_CODIGO,BF8->BF8_CODPAD   

Processa( {|| PLEXEEXP(cCodInt,cCodigo,cCodPad) },STR0004,"Exportando",.T. )         

Return

Function PLEXEEXP(cCodInt,cCodigo,cCodPad)
LOCAL cSql
LOCAL aStru 	:= {}
LOCAL aHeader 	:= {}
LOCAL cDirDocs  := MsDocPath() 
Local cArquivo 	:= CriaTrab(,.F.)
Local cPath		:= AllTrim(GetTempPath())
Local oExcelApp
Local nHandle
Local cCrLf 	:= Chr(13) + Chr(10)
Local nX := 0
Local cQuery 	:= ""
Local cNomeAlu 	:= ""
Local cCodCur 	:= ""                                                                                            `
Local cDescCur 	:= ""
Local cCodCli  	:= ""
Local dDtFat
                 
aStru := {	{"Filial"				, "C", 	08, 0},; //BD4_FILIAL	1
			{"Codigo AMB"			, "C", 	16, 0},; //BD4_CODPRO	2
			{"Cod. Tabela"		, "C", 	07, 0},; //BD4_CODTAB	3
			{"Cd.Pad.Saude"		, "C", 	02, 0},; //BD4_CDPADP	4
			{"Un.Med.Valor"		, "C",		03, 0},; //BD4_CODIGO	5
			{"Referencia"			, "N", 	13, 4},; //BD4_VALREF	6		
			{"Porte Med."			, "C", 	06, 0},; //BD4_PORMED	7
			{"Valor Medio"		, "N", 	17, 2},; //BD4_VLMED		8
			{"% Acima Aud."		, "N", 	17, 2},; //BD4_PERACI	9
			{"Vigencia Ini"		, "D", 	08, 0},; //BD4_VIGINI	10
			{"Vigencia Fim"		, "D", 	08, 0},; //BD4_VIGFIM	11
			{"Produto ERP"		, "C", 	30, 0},; //BD4_CODSB1	12
			{"Tipo Saida"			, "C", 	03, 0},; //BD4_CODTES	13
			{"Tp. Part."			, "C", 	02, 0},; //BD4_CODTPA	14
			{"Cons.Fat.Mul"		, "C", 	01, 0},; //BD4_CONSFT	15
			{"Cod. Reajust"		, "C", 	06, 0},; //BD4_CODREA	16
			{"Registro Ant"		, "N", 	10, 0}}  //BD4_REGANT	17
																	
cPathTmp 	:= cGetFile("*.*",STR0017,0,,.T.,GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_RETDIRECTORY) //"Selecione o diret๓rio"
nHandle := MsfCreate(cPathTmp+"\"+"TDE_"+cValToChar(cCodInt+cCodigo)+".CSV",0)

ProcRegua(1)

If nHandle > 0
	
	// Grava o cabecalho do arquivo
	IncProc(STR0018) //"Aguarde! Gerando arquivo de integra็ใo com Excel..."
	
	aEval(aStru, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(aStru), ";", "") ) } )
	fWrite(nHandle, cCrLf ) // Pula linha
	                         
	BD4->(dbGotop())
	nx := 0
	
	cSQL := " SELECT BD4_FILIAL, BD4_CODPRO,BD4_CODTAB,BD4_CDPADP,BD4_CODIGO,BD4_VALREF,BD4_PORMED,
	cSQL += " BD4_VLMED,BD4_PERACI,BD4_VIGINI,BD4_VIGFIM,BD4_CODSB1,BD4_CODTES,BD4_CODTPA,BD4_CONSFT,BD4_CODREA
	cSQL += " FROM "+RetSQLName("BD4")+" BD4 " 
	cSQL += " WHERE BD4_FILIAL  = '"+xFilial("BD4")+"' " 
	cSQL += " AND BD4_CODTAB = '"+cCodInt+cCodigo+"' " 
	cSQL += " AND BD4_CDPADP = '"+cCodPad+"' " 
	cSQL += " AND BD4_CODIGO = 'REA'"
	cSQL += " AND BD4_VIGFIM = '' "
	cSQL += " AND BD4.D_E_L_E_T_ = ''"
	cSQL += " GROUP BY BD4_FILIAL, BD4_CODPRO,BD4_CODTAB,BD4_CDPADP,BD4_CODIGO,BD4_VALREF,BD4_PORMED,
	cSQL += " BD4_VLMED,BD4_PERACI,BD4_VIGINI,BD4_VIGFIM,BD4_CODSB1,BD4_CODTES,BD4_CODTPA,BD4_CONSFT,BD4_CODREA
	cSQL += " ORDER BY BD4_CODPRO
	
	If Select("PLSBD4") > 0
		PLSBD4->(DbCloseArea())
	EndIf
	
	PLSQuery(cSQL,"PLSBD4")

	While !PLSBD4->(EOF())			
			                
		nX ++
		IncProc( STR0018+Alltrim(str(nx))) //"Aguarde! Gerando arquivo de integra็ใo com Excel..."
		
		fWrite(nHandle, Transform((PLSBD4->BD4_FILIAL)	,"@!")+ ";" )
		fWrite(nHandle, Transform((PLSBD4->BD4_CODPRO)	,"@R 99999999")+ ";" )
		fWrite(nHandle, Transform((PLSBD4->BD4_CODTAB)	,"@R 9999999")+ ";" )
		fWrite(nHandle, Transform(PLSBD4->BD4_CDPADP		,"@R 99")+ ";" )
		fWrite(nHandle, Transform((PLSBD4->BD4_CODIGO)	,"@!")+ ";" )
		fWrite(nHandle, Transform(PLSBD4->BD4_VALREF		,"@R 999999999")+ ";" )
		fWrite(nHandle, Transform((PLSBD4->BD4_PORMED)	, "@!")+ ";" )
		fWrite(nHandle, Transform(PLSBD4->BD4_VLMED		,"@R 99999999999")+ ";" )
		fWrite(nHandle, Transform(PLSBD4->BD4_PERACI		, "@R 99999999999")+ ";" )
		fWrite(nHandle, Transform((PLSBD4->BD4_VIGINI)	, "@!")+ ";" )
		fWrite(nHandle, Transform((PLSBD4->BD4_VIGFIM)	, "@!")+ ";" )
		fWrite(nHandle, Transform((PLSBD4->BD4_CODSB1)	, "@!")+ ";" )
		fWrite(nHandle, Transform((PLSBD4->BD4_CODTES)	, "@!")+ ";" )
		fWrite(nHandle, Transform((PLSBD4->BD4_CODTPA)	, "@!")+ ";" )
		fWrite(nHandle, Transform((PLSBD4->BD4_CONSFT)	, "@!")+ ";" )
		fWrite(nHandle, Transform((PLSBD4->BD4_CODREA)	, "@!")+ ";" )
		
		dbSelectArea("BD4")
		BD4->(dbsetorder(1))//BD4_FILIAL, BD4_CODTAB, BD4_CDPADP, BD4_CODPRO, BD4_CODIGO, BD4_VIGINI
		If BD4->(MsSeek(xFilial("BD4")+PLSBD4->BD4_CODTAB+PLSBD4->BD4_CDPADP+PLSBD4->BD4_CODPRO+PLSBD4->BD4_CODIGO))
			fWrite(nHandle, Transform(BD4->BD4_REGANT		, "@!")+ ";" )
		EndIf
		
	   	fWrite(nHandle, cCrLf ) // Pula linha
		PLSBD4->( DbSkip() )		   
	Enddo

	IncProc(STR0019) //"Aguarde! Abrindo o arquivo..."
	
	fClose(nHandle)
	
	If ! ApOleClient( 'MsExcel' ) 
		MsgAlert(STR0020) //'MsExcel nao instalado'
		Return
	EndIf
	
	MsgAlert(STR0021) //'Arquivo Gerado com Sucesso!'
Else                         
	MsgAlert(STR0022) //"ERRO"
	
Endif	
    
Return()