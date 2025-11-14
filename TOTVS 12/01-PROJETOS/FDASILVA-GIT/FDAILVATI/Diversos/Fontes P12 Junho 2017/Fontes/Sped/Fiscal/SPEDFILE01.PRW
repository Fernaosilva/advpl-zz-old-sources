#INCLUDE "PROTHEUS.CH" 
#INCLUDE "ERROR.CH"
#INCLUDE "RWMAKE.CH"
#DEFINE MAXINDEX IIF("INFORMIX"$TcGetDB(),40,250)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aRegVld - Contem os registros validos, o tamanho fixo de cada um     ³
//³e os campos que sao de preenchimento obrigatorio                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
STATIC aRegVld := {;
{"0150", 19,{3,"Codigo Participante"}, {4,"Nome"}, {5,"Cod Pais"}, {11,"Endereco"}},;
{"0175", 6, {3,"Codigo Participante"}, {4,"Data da Alteracao"}, {5,"Numero do campo"}, {6,"Conteudo Anterior"}},;
{"0190", 4, {3,"Codigo da Unidade"}, {4,"Descricao da Unidade"}},;
{"0195", 5 },;
{"0200", 15,{3,"Codigo do Item"}, {4,"Descricao"}, {6,"Unidade de Medida"}, {7,"Tipo"}},;
{"0205", 6, {3,"Codigo do Item"}, {4,"Descricao"}, {5,"Data Inicial"}, {6,"Data Final"}},;
{"0210", 5, {3,"Codigo do Item"}, {4,"Unidade de Medida"}, {5,"Fator de Conversao"}},;
{"0400", 4, {3,"Codigo da Natureza"}, {4,"Descricao"}},;
{"0450", 4, {3,"Codigo da Info. Complementar"}, {4,"Descricao"}},;
{"0460", 4, {3,"Codigo da Observacao"}, {4,"Descricao"}},;
{"C100", 27,{3,"NFID"}, {4,"Tipo de operacao"}, {7,"ID do participante"}, {8,"Especie do documento"}, {10,"Serie"}, {11,"Numero do documento"}, {14,"Data Entrada/Saida"}},;
{"C105", 27,{3,"NFID"}, {4,"Numero do Item"}, {5,"Codigo do Item"}, {7,"Quantidade do Item"}, {10,"Valor total do Item"}, {11,"Valor total de Mercadorias"}, {16,"CFOP"}, {17,"Cod. Natureza"}},;
{"C110", 9, {3,"NFID"}, {4,"Numero do Item"}, {5,"Tipo do Tributo"}},;
{"C111", 7, {3,"NFID"}, {6,"Origem do Processo"}, {7,"Numero do Processo"}},;
{"C112", 12,{3,"NFID"}, {6,"Modelo do documento de Arrecadacao"}, {8,"Unidade Federativa"}, {10,"Valor do Documento"}, {11,"Data de Vencimento"}, {12,"Data de Pagamento"}},;
{"C113", 13,{3,"NFID"}, {6,"Indicador de Operacao"}, {7,"Tipo de emissao"}, {8,"ID do Participante"}, {9,"Especie do documento"},{10,"Serie"},{12,"Numero do Documento"},{13,"Data de Emissao"}},;
{"C114", 10,{3,"NFID"}, {6,"Especie do documento"}, {7,"Num. de Serie do Equipamento ECF"}, {8,"Num. de Caixa do Equipamento ECF"}, {9,"Numero do Documento"}, {10,"Data do Documento"}},;
{"C115", 14,{3,"NFID"}, {6,"Tipo de Transporte"}, {10,"Cod. Municipio Coleta"}, {14,"Cod. Municipio Entrega"}},;
{"C120", 7, {3,"NFID"}, {4,"Tipo de Documento"}, {5,"Numero do Documento"}},;
{"C140", 8, {3,"NFID"}, {4,"Tipo Emissao"},{5,"Tipo de Titulo"},{6,"Tipo de Pagamento"},{8,"Numero do titulo"}},;
{"C141", 7, {3,"NFID"}, {4,"Numero do titulo"},{5,"Parcela"},{6,"Data de Vencimento"},{7,"Valor da Parcela"}},;
{"C160", 15,{3,"NFID"}, {11,"Quantidade de Volumes"}, {12,"Peso Bruto"}, {13,"Peso Liquido"}},;
{"C165", 6, {3,"NFID"}, {4,"Numero do Item"}},;
{"C173", 11,{3,"NFID"}, {4,"Numero do Item"}, {5,"Numero do Lote"}, {6,"Quantidade do Lote"}, {7,"Data de Fabricacao"}, {8,"Data de Validade"}, {9,"Tipo de Refrencia da Base"}, {10,"Tipo de Medicamento"}, {11,"Preco de tabela"}},;
{"C174", 7, {3,"NFID"}, {4,"Numero do Item"}, {5,"Tipo de Arma"}, {6,"Numero de Serie"}, {7,"Descricap"}},;
{"C175", 8, {3,"NFID"}, {4,"Numero do Item"}, {5,"Tipo de operacao"}, {8,"Chassi do Veiculo"}},;
{"C176", 12,{3,"NFID"}, {4,"Numero do Item"}, {5,"Especie do documento", {6,"Numero do Documento"}, {7,"Serie do documento"}, {8,"Data da ultima Entrada"}, {9,"ID do Participante"}, {10,"Quantidade do item"}, {11,"Valor Unitario"}}},;
{"C177", 6, {3,"NFID"}, {4,"Numero do Item"}, {5,"Codigo do Selo"}, {6,"Quantidade do Selo"}},;
{"C178", 7, {3,"NFID"}, {4,"Numero do Item"}, {5,"Classe de Enquadramento"}, {6,"Valor por Unidade padrao"}, {7,"Quantidade"}},;
{"C179", 9, {3,"NFID"}, {4,"Numero do Item"}, {5,"Base ST Operacoes Interestaduais"}, {6,"Valor do ICMS-ST a Repassar/Deduzir"}},;
{"C195", 12,{3,"NFID"}},; //{6,"Codigo do Ajuste"}},;
{"C400", 6, {3,"Modelo de documento"}, {4,"Modelo do Equipamento ECF"}, {5,"Numero de Serie"}, {6,"Numero de Caixa"}},;
{"C405", 9, {3,"Numero de Caixa"}, {4,"Data da Reducao"}, {5,"Posicao do Contador de reinicio"}, {6,"Posicao do Contador de Reducao"}, {7,"Numero do COO na Reducao Z"}},;
{"C420", 8, {3,"Numero de Caixa"}, {4,"Codigo do totalizador"}, {6,"Data da Reducao"}, {8,"Valor Acumulado do Totalizador"}},;
{"C425", 24,{3,"Numero de Caixa"}, {4,"Data da Reducao"}, {5,"Numero do documento"}, {7,"Situacao Tributaria do ICMS"}, {8,"CFOP"}, {10,"Codigo do item"}, {11,"Quantidade do Item"}, {13,"Unidade de Medida"}},;
{"C450", 10, {3,"Numero de Caixa"}, {4,"Data da Reducao"}, {5,"Codigo do totalizador"}, {6,"Codigo do Municipio de Origem"}},;
{"C500", 9, {3,"NFID"}, {4,"Codigo da Classe de Consumo"}, {6,"Valor total Fornecido/Consumido"}},;
{"C600", 6, {3,"NFID"}, {4,"Codigo da Classe de Consumo"}, {5,"Valor total Fornecido/Consumido"}},;
{"C700", 7, {3,"NFID"}, {4,"Codigo da Classe de Consumo"}},;
{"C750", 10,{3,"NFID"}, {4,"Tipo de Serviço"}, {5,"Daat Inicial"}, {6,"Data Final"}, {7,"Periodo da Prestacao"}, {8,"Cod. Municipio"}, {9,"Codigo da Area"}, {10,"Identificacao do terminal"}},;
{"C790", 7, {3,"NFID"}, {4,"Numero do Item"}, {5,"Tipo de Receita"}, {7,"Codigo de Classificacao do Item"}},;
{"C800", 7, {3,"NFID"}, {5,"Cod. Municipio Origem"}, {6,"Cod. Municipio Destino"}},;
{"C805", 6, {3,"NFID"}, {4,"Chave do CT-e"}, {5,"Tipo do CT-e"}},;
{"C810", 16,{3,"NFID"}, {6,"Tipo de Frete"}, {8,"Cod. Municipio Origem"}, {9,"Cod. Municipio Destino"}, {10,"Valor Liq. do Frete"}},;
{"C820", 16,{3,"NFID"}, {5,"Cod. Municipio Origem"}, {6,"Cod. Municipio Destino"}, {7,"Tipo de Veiculo"}, {9,"Tipo de Navegacao"}, {11,"Valor Liquido do Frete"}, {15,"Valor Bruto do Frete"}},;
{"C830", 13,{3,"NFID"}, {4,"Cod. Municipio Origem"}, {5,"Cod. Municipio Destino"}, {8,"Tipo de Tarifa"}, {9,"Valor do Peso Taxado"}},;
{"C850", 10,{3,"NFID"}, {4,"Numero do Despacho"}, {5,"CNPJ Remetente"}, {7,"Cod. Muncipio Origem"}, {8,"CNPJ Destinatario"}, {10,"Cod. Muncipio Destino"}},;
{"C855", 12,{3,"NFID"}, {4,"Tipo de Trsnaporte"}, {8,"Cod. Municipio Coleta"}, {9,"CNPJ Entrega"}},;
{"C856", 13,{3,"NFID"}, {4,"Especie do documento"}, {5,"Serie do documento"}, {6,"Numero do documento"}, {7,"Data de Emissao do documento"}},;
{"C860", 16,{3,"NFID"}, {6,"Cod. Municipio Origem"}, {7,"Cod. Municipio Destino"}, {8,"Registro Operador"}, {9,"Natureza do Frete"}, {10,"Valor Liquido do Frete"}, {14,"Valor do Frete"}},;
{"C865", 19,{3,"NFID"}, {4,"Numero Sequencial do Modal"}, {5,"Tipo do Emitente"}, {6,"CNPJ Emitente"}, {7,"UF do Emitente"}, {8,"Inscricao Estadual do Emitente"}, {9,"Cod Municipio Origem"}, {6,"CNPJ Tomador"}, {7,"UF do Tomador"}, {8,"Inscricao Estadual do Tomador"}, {9,"Cod Municipio Destino"}},;
{"C900", 12,{3,"NFID"}, {4,"Cod Municipio Origem"}, {5,"Valor do Servico"}},;
{"E100", 7, {3,"ID da Apuracao"}, {4,"Tipo de Tributo"}, {6,"Data Inicial"}, {7,"Data Final"}},;
{"E110", 7, {3,"ID da Apuracao"}},;
{"E120", 7, {3,"ID da Apuracao"}, {4,"ID do Ajuste"}, {5,"Codigo do Ajuste"}, {7,"Valor do Ajuste"}},;
{"E130", 7, {3,"ID da Apuracao"}, {4,"ID do Ajuste"}, {5,"ID do Documento Fiscal"}, {7,"Valor do Ajuste"}},;
{"E150", 6, {3,"ID da Apuracao"}, {4,"Codigo da Info. Adic."}, {5,"Valor ref."}},;
{"E160", 12,{3,"ID da Apuracao"}, {4,"Codigo da Obrigacao a recolher"}, {5,"Valor da Obrigacao a recolher"}, {6,"Data de Vencimento"}, {7,"Codigo da Receita"}},;
{"E190", 8, {3,"ID da Apuracao"}},;
{"E200", 7, {3,"ID da Apuracao"}, {4,"Indicador do Periodo de Apuracao"}, {5,"Data Inicial"}, {6,"Data Final"}},;
{"E210", 9, {3,"ID da Apuracao"}, {4,"Codigo do Ajuste"}, {5,"Descricao do Ajuste"}, {6,"Tipo do Ajuste"}, {7,"Valor do Ajuste"}},;
{"H010", 12,{3,"Data do Inventario"}, {4,"Codigo do Item"}, {5,"Unidade de Medida"}, {6,"Quantidade"}, {7,"Valor Unitario"}, {8,"Valor Total"}, {9,"Indicador de Propriedade"}},;
{"I100", 13,{3,"Tipo de Documento"}, {4,"Numero do registro de Exportacao"}, {5,"Data da declaracao"}, {6,"Natueza da Exportacao"}, {11,"Data da Averbacao"}, {12,"Tipo de Conhecimento"}, {13,"Codigo do Pais(SISCOMEX)"}},;
{"I105", 11,{3,"Numero da Declaracao"}, {4,"Data Declaracao"}, {5,"NFID"}, {6,"Num Item"}, {7,"Codigo Item"}, {9,"Numero do Memorando"}, {10,"Quantidade"}, {11,"Unidade de Medida"}},;
{"I200", 8, {3,"Codigo do Ajuste"}, {4,"Data Fechamento"}, {5,"Saldo Credor"}, {6,"Total de Credito Apropriado"}, {7,"Total de Credito Recebido"}, {8,"Saldo Credor a Transportar"}},;
{"I210", 8, {3,"Codigo do Ajustes"}, {4,"Data Utilizacao"}, {5,"Numero Sequencial"}, {6,"Tipo de Utilizacao"}, {8,"Total de Credito Utilizado"}},;
{"I300", 10,{3,"Data de Fechamento"}, {4,"Codigo do Item"}, {5,"Numero do Tanque"}},;
{"I310", 15,{3,"Data de Fechamento"}, {4,"Codigo do Item"}, {5,"Numero do Tanque"}},;
{"I350", 5, {3,"Serie da Bomba"}, {5,"Tipo de Medicao"}},;
{"I360", 5, {3,"Serie da Bomba"}},;
{"I370", 6, {3,"Serie da Bomba"}, {4,"Numero Sequencial do Bico"}},;
{"I600", 6, {3,"Data da Totalização"}, {4,"ID Participante Administradora"}};
}


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReadFile ³ Autor ³ Liber De Esteban      ³ Data ³ 16-06-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Leitura do arquivo de informacoes fiscais                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cFileLocal -> Nome e endereco do arquivo para processamento ³±±
±±³          ³cTxtLog    -> Variavel para gravacao de mensagens de erro   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RdSpedFile(cFileMsg,cFileLocal,nKFile,cFileLog,cTxtLog)

Local	lArqValido	:=	.F.
Local	nHandle		:=	0
Local	nHdlLog		:=	0
Local	nTam		:=	0
Local	nX			:=	0
Local	nPos1		:=	0
Local	cLinha		:=	""
Local	cMsg		:=	""

PRIVATE aLogSPED	:=	{}
PRIVATE aReg		:=	{}
PRIVATE cReg		:=	""
PRIVATE nLinha		:=	0
PRIVATE cFileMWE	:=	cFileMsg

MemoWrite(cFileMsg,"Iniciando Importação...")

If nKFile == 9
	cTxtLog += "Parametro de persistencia do arquivo nao definido, assumido 0 (apagar)" +CHR(13)+CHR(10)
	nKFile := 0
EndIf

nHandle	:=	FOpen(cFileLocal)
nTam	:=	FSeek(nHandle,0,2)
FSeek(nHandle,0,0)

FT_FUse(cFileLocal)
FT_FGotop()
lArqValido := .T.

//Leitura do arquivo
If lArqValido
	//Funcao de abertura das tabelas do TSS
	InitSped()
	cTxtLog += "Importacao do arquivo iniciada em " + Time() + CHR(13)+CHR(10)
	MemoWrite(cFileMsg,"Lendo Arquivo Texto...")
	Sleep(3000) // Aguarda 3 segundos para liberar
	FT_FGotop()
	While (!FT_FEof())
		aReg	:= {}
		cLinha	:= ""
		cLinha  := Alltrim(FT_FREADLN())
		nLinha++
		If Substr(cLinha,1,1) <> "|" .or. Substr(cLinha,len(cLinha),1) <> "|"
			If nLinha == 1 .And. Substr(cLinha,1,1) <> "|" .And. At("|",cLinha) > 0
				nPos1  := At("|",cLinha)
				cLinha := Substr(cLinha,nPos1,len(cLinha))
			Else
				AADD(aLogSPED,{nLinha,"    ",0,"Registro sem delimitador '|' de abertura/encerramento"})
				FT_FSkip()
				Loop
			EndIf
		EndIf
		cReg	:= SubStr(cLinha,2,4)
		If Empty(cReg) .Or. len(Alltrim(cReg)) <> 4
			AADD(aLogSPED,{nLinha,cReg,0,"Registro invalido encontrado no arquivo"})
			FT_FSkip()
			Loop
		EndIf
		If SPRegToAr(cLinha)
			//Chamada da funcao de gravação do registro
			&('SPReg'+cReg+'()')
		EndIf
		FT_FSkip()
	EndDo
EndIf

FT_FUse()
FClose(nHandle)

FinishSped(.T.,.T.)

cTxtLog += "Importacao do arquivo concluida em " + Time() + CHR(13)+CHR(10)

MemoWrite(cFileMsg,"Gravando arquivo de LOG.")

//Grava arquivo de Log
nHdlLog	:=	MsFCreate ("/FTP/LOGS/"+cFileLog)
If (nHdlLog>=0)
	FWrite (nHdlLog, cTxtLog)
	cTxtLog := ""
	If len(aLogSPED) > 0
		cTxtLog := "|------------------------ Relatório de importação do arquivo -------------------------|" +CHR(13)+CHR(10)
		cTxtLog += "| Linha  |Reg.|Campo| Mensagem de Erro                                                |" +CHR(13)+CHR(10)
		cTxtLog += "|-------------------------------------------------------------------------------------|" +CHR(13)+CHR(10)	
		FWrite (nHdlLog, cTxtLog)
		For nX := 1 to len(aLogSPED)
			cTxtLog := ""
			cTxtLog += "|"+STRZERO(aLogSPED[nX,1],8)
			cTxtLog += "|"+PADR(aLogSPED[nX,2],4)
			cTxtLog += "|"+STRZERO(aLogSPED[nX,3],5)
			cTxtLog += "|"+PADR(aLogSPED[nX,4],65)
			cTxtLog += "|"+CHR(13)+CHR(10)
			FWrite (nHdlLog, cTxtLog)
		Next
		cTxtLog := "|-------------------------------------------------------------------------------------|" +CHR(13)+CHR(10)	
		cTxtLog += CHR(13)+CHR(10)
	Else
		cTxtLog := "Arquivo importado com sucesso" +CHR(13)+CHR(10)
	EndIf
	FWrite (nHdlLog, cTxtLog)
	FClose (nHdlLog)
EndIf

If File("/FTP/LOGS/"+cFileLog)
	cMsg := CHR(13)+CHR(10) + "Log do processamento: <log>" + Alltrim(cFileLog) + "<log> "
EndIf

If nKFile == 0
	Ferase(cFileLocal)
EndIf

MemoWrite(cFileMsg,"Importação Concluida." + cMsg)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SPRegToAr ³ Autor ³Liber de Esteban       ³ Data ³30.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Converte STRING separada por pipe (|) em array, para        ³±±
±±³          ³ gravacao no TSF.                                           ³±±
±±³          ³Valida o registro quanto ao tamanho e campos obrigatorios   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lOk -> Resultado da validacao efetuada no registro          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPRegtoAr(cLinha)

Local lOk		:= .T.
Local lVldObg	:= .T.
Local nX		:= 0
Local nPReg		:= 0
Local nPos1		:= At("|",cLinha)
Local nPos2		:= At("|",SubStr(cLinha,nPos1+1,len(cLinha)))
Local cField	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando array com os campos do registro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nPos2 > 0
	cField := Substr(cLinha,nPos1+1,nPos2-1)
	AADD(aReg,cField)
	cLinha := Substr(cLinha,nPos2+1,len(cLinha))
	nPos1  := At("|",cLinha)
	nPos2  := At("|",SubStr(cLinha,nPos1+1,len(cLinha)))
EndDo

nPReg := aScan (aRegVld, {|aX| Valtype(aX[1])=="C" .And. aX[1]==aReg[1]})
If nPReg > 0
	If !Empty(aReg[2])
		If len(aReg) >= aRegVld[nPReg][2]
			If lVldObg
				For nX := 3 to len(aRegVld[nPReg])
					If Empty(aReg[aRegVld[nPReg][nX][1]])
						AADD(aLogSPED,{nLinha,cReg,aRegVld[nPReg][nX][1],"Campo obrigatorio nao informado: " + aRegVld[nPReg][nX][2]})
						lOk := .F.
					EndIf
				Next
			EndIf
		Else
			AADD(aLogSPED,{nLinha,cReg,0,"Quantidade de campos do registro não confere com layout"})
			lOk := .F.
		EndIf
	Else
		AADD(aLogSPED,{nLinha,cReg,2,"Entidade nao informada"})
		lOk := .F.
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,0,"Registro invalido encontrado no arquivo"})
	lOk := .F.
EndIf

Return lOk

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SPConvDate³ Autor ³Liber de Esteban       ³ Data ³30.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida e converte campos de tipo D no arquivo de EFD        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³dData => Valor no formato Data                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cData -> Valor no formato string (ddmmaaaa)                 ³±±
±±³          ³cReturn -> Tipo do retorno (D ou C)                         ³±±
±±³          ³ D - Retorno da funcao sera tipo Date (ADVPL) - DD/MM/AA    ³±±
±±³          ³ C - Retorno da funcao sera no tipo Char (ADVPL) - AAAAMMDD ³±±
±±³          ³lNoEmpty -> Flag indicando se o campo e obrigatorio         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPConvDate(cData,nCmp,cReturn,lNoEmpty)

Local xRet
Local cMsg	 := ""
Local cData2 := ""
Local dData	 := STOD(cData2)

DEFAULT nCmp     := 0
DEFAULT cReturn  := "D"
DEFAULT lNoEmpty := .F.

If Empty(cData)
	If lNoEmpty
		cMsg := "O campo Data é de preenchimento obrigatório neste registro"
	EndIf
Else
	If len(cData) <> 8
		cMsg := "Tamanho do campo invalido, o campos do tipo Data devem conter 8 caracteres"
	Else
		cDia	:= SubStr(cData,1,2)
		cMes	:= SubStr(cData,3,2)
		cAno	:= SubStr(cData,5,4)
		cData2	:= cAno+cMes+cDia
		dData	:= STOD(cData2)
		cData3	:= DTOS(dData)
		If Empty(dData)
			cMsg := "Formato invalido para o tipo Data, utilizar o formato 'ddmmaaaa'"
		EndIf
	EndIf
EndIf

If !Empty(cMsg)
	cData3 := ""
	dData := STOD(cData3)
	AADD(aLogSPED,{nLinha,cReg,nCmp,cMsg})
EndIf

xRet := Iif(cReturn=="C",cData3,dData)

Return xRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0150  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             IDENTIFICACAO DOS PARTICIPANTES                ³±±
±±³          ³- Leitura do Registro 0150                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPReg0150()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED003")

If SPED003->(dbSeek (aReg[2]+aReg[3]))
	RecLock("SPED003", .F.)
Else
	RecLock("SPED003", .T.)
EndIf
SPED003->ID_ENT		:= aReg[2]
SPED003->ID_PART	:= aReg[3]
SPED003->NOME		:= aReg[4]
SPED003->CODPAIS	:= aReg[5]
SPED003->CNPJ		:= aReg[6]
SPED003->CPF		:= aReg[7]
SPED003->IE			:= aReg[8]
SPED003->SUFRAMA	:= aReg[9]
SPED003->COD_MUN	:= aReg[10]
SPED003->ENDERECO	:= aReg[11]
SPED003->NUM		:= aReg[12]
SPED003->BAIRRO		:= aReg[13]
SPED003->COMPL		:= aReg[14]
SPED003->CEP		:= aReg[15]
SPED003->FONE		:= aReg[16]
SPED003->FAX		:= aReg[17]
SPED003->EMAIL		:= aReg[18]
SPED003->CRC		:= aReg[19]

MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0175  ³ Autor ³Liber de Esteban       ³ Data ³24.09.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³         ALTERACAO NO CADASTRO DE PARTICIPANTES             ³±±
±±³          ³- Leitura do Registro 0175                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPReg0175()

Local cData := SPConvDate(aReg[4],4,"C",.T.)

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED003A")

If !Empty(cData)
	If SPED003A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+cData))
		RecLock("SPED003A", .F.)
	Else
		RecLock("SPED003A", .T.)
	EndIf
	SPED003A->ID_ENT	:= aReg[2]
	SPED003A->ID_PART	:= aReg[3]
	SPED003A->DTALT		:= SPConvDate(aReg[4],4)
	SPED003A->NCAMPO	:= Val(StrTran(aReg[5],",","."))
	SPED003A->CTANT		:= aReg[6]
	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0190  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³       TABELA DE IDENTIFICACAO DAS UNIDADES DE MEDIDA       ³±±
±±³          ³- Leitura do Registro 0190                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPReg0190()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED004A")

If SPED004A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED004A", .F.)
Else
	RecLock("SPED004A", .T.)
EndIf
SPED004A->ID_ENT	:= aReg[2]
SPED004A->CODUM		:= aReg[3]
SPED004A->DESCR		:= aReg[4]
MsUnLock()

ErrorBlock(bError)

Return .T.

Function SPReg0195()
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0200  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             TABELA DE IDENTIFICACAO DO ITEM                ³±±
±±³          ³- Leitura do Registro 0200                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPReg0200()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED004")

If SPED004->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED004", .F.)
Else
	RecLock("SPED004", .T.)
EndIf
SPED004->ID_ENT		:= aReg[2]
SPED004->CODITE		:= aReg[3]
SPED004->DESCR		:= aReg[4]
SPED004->COD_BAR	:= aReg[5]
SPED004->UM			:= aReg[6]
SPED004->TIPO		:= aReg[7]
SPED004->NCM		:= aReg[8]
SPED004->EX_TIPI	:= aReg[9]
SPED004->DTINI		:= SPConvDate(aReg[10],10)
SPED004->ALQICM		:= Val(StrTran(aReg[11],",","."))
SPED004->CODSERV	:= aReg[12]
SPED004->CODGEN		:= aReg[13]
SPED004->CODANP		:= aReg[14]
SPED004->ID_ANTE	:= aReg[15]
If Len(aReg)>=16
	SPED004->ALQIPI 	:= aReg[16]
Endif	
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0205  ³ Autor ³Liber de Esteban       ³ Data ³24.09.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             ALTERACOES NA DESCRICAO DE ITENS               ³±±
±±³          ³- Leitura do Registro 0205                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPReg0205()

Local cData := SPConvDate(aReg[5],5,"C",.T.)
bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED004C")

If !Empty(cData)
	If SPED004C->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+cData))
		RecLock("SPED004C", .F.)
	Else
		RecLock("SPED004C", .T.)
	EndIf
	SPED004C->ID_ENT	:= aReg[2]
	SPED004C->CODITE	:= aReg[3]
	SPED004C->DESCR		:= aReg[4]
	SPED004C->DTINI		:= SPConvDate(aReg[5],5)
	SPED004C->DTFIM		:= SPConvDate(aReg[6],6)
	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0210  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³    TABELA DE FATORES DE CONVERSAO DAS UNIDADES DE MEDIDA   ³±±
±±³          ³- Leitura do Registro 0210                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPReg0210()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED004B")

If SPED004B->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED004B", .F.)
Else
	RecLock("SPED004B", .T.)
Endif
SPED004B->ID_ENT		:= aReg[2]
SPED004B->CODITE		:= aReg[3]
SPED004B->UM			:= aReg[4]
SPED004B->FCONV			:= Val(StrTran(aReg[5],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0400  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³     TABELA DE IDENTIFICACAO DAS NATUREZAS DE OPERACAO      ³±±
±±³          ³- Leitura do Registro 0400                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPReg0400()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED005")

If SPED005->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED005", .F.)
Else
	RecLock("SPED005", .T.)
EndIf
SPED005->ID_ENT		:= aReg[2]
SPED005->CODNAT		:= aReg[3]
SPED005->DESCR		:= aReg[4]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0450  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³         INFORMACAO COMPLEMETAR DO DOCUMENTO FISCAL         ³±±
±±³          ³- Leitura do Registro 0450                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPReg0450()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED006")

If SPED006->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED006", .F.)
Else
	RecLock("SPED006", .T.)
EndIf
SPED006->ID_ENT		:= aReg[2]
SPED006->CODINF		:= aReg[3]
SPED006->DESCR		:= aReg[4]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0460  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              OBSERVACOES DO DOCUMENTO FISCAL               ³±±
±±³          ³- Leitura do Registro 0460                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPReg0460()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED007")

If SPED007->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED007", .F.)
Else
	RecLock("SPED007", .T.)
EndIf
SPED007->ID_ENT		:= aReg[2]
SPED007->CODOBS		:= aReg[3]
SPED007->DESCR		:= aReg[4]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC100  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              CABECALHO DO DOCUMENTO FISCAL                 ³±±
±±³          ³- Leitura do Registro C100                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC100()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED008")

If SPED008->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED008", .F.)
Else
	RecLock("SPED008", .T.)
EndIf
SPED008->ID_ENT		:= aReg[2]
SPED008->NFID		:= aReg[3]
SPED008->TPOPER		:= aReg[4]
SPED008->EMIT		:= aReg[5]
SPED008->TPPAGTO	:= aReg[6]
SPED008->IDPART		:= aReg[7]
SPED008->MODELO		:= aReg[8]
SPED008->SITUAC		:= aReg[9]
SPED008->SERIE		:= aReg[10]
SPED008->NUMERO		:= aReg[11]
SPED008->CHVNFE		:= aReg[12]
SPED008->DTEMIS		:= SPConvDate(aReg[13],12)
SPED008->DTES		:= SPConvDate(aReg[14],13)
SPED008->VLRTOTAL	:= Val(StrTran(aReg[15],",","."))
SPED008->VLRDESC	:= Val(StrTran(aReg[16],",","."))
SPED008->VLRABAT	:= Val(StrTran(aReg[17],",","."))
SPED008->VLRMERC	:= Val(StrTran(aReg[18],",","."))
SPED008->TPFRT		:= aReg[19]
SPED008->VLRFRT		:= Val(StrTran(aReg[20],",","."))
SPED008->VLRSEG		:= Val(StrTran(aReg[21],",","."))
SPED008->VLRDESP 	:= Val(StrTran(aReg[22],",","."))
SPED008->CODOBS		:= aReg[23]
SPED008->CTACONT	:= aReg[24]
SPED008->CAIXA		:= aReg[25]
SPED008->UF			:= aReg[26]
SPED008->CODCPL		:= aReg[27]
SPED008->SUBSER		:= aReg[27]
If Len(aReg)>=28
	SPED008->CIFFOB		:= aReg[28]
	SPED008->CODCLI		:= aReg[29]
	SPED008->TIPREC		:= aReg[30]
	SPED008->ORIGEM		:= aReg[31]	
Endif	
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC105  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³               ITENS DO DOCUMENTO FISCAL                    ³±±
±±³          ³- Leitura do Registro C105                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC105()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED008A")

If SPED008A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+PADR(aReg[4],6)+PADR(aReg[5],MAXINDEX)))
	RecLock("SPED008A", .F.)
Else
	RecLock("SPED008A", .T.)
EndIf
SPED008A->ID_ENT		:= aReg[2]
SPED008A->NFID			:= aReg[3]
SPED008A->NUMITE		:= aReg[4]
SPED008A->CODITE		:= aReg[5]
SPED008A->DESCRC		:= aReg[6]
SPED008A->QTD			:= Val(StrTran(aReg[7],",","."))
SPED008A->QTDCANC		:= Val(StrTran(aReg[8],",","."))
SPED008A->UM			:= aReg[9]
SPED008A->VLRMERC		:= Val(StrTran(aReg[10],",","."))
SPED008A->VLRTOTAL		:= Val(StrTran(aReg[11],",","."))
SPED008A->VLRDESC		:= Val(StrTran(aReg[12],",","."))
SPED008A->VLRCANC		:= Val(StrTran(aReg[13],",","."))
SPED008A->VLRACR		:= Val(StrTran(aReg[14],",","."))
SPED008A->MOVFIS		:= aReg[15]
SPED008A->CFOP			:= aReg[16]
SPED008A->CODNAT		:= aReg[17]
SPED008A->TPAPIPI		:= aReg[18]
SPED008A->ENQIPI		:= aReg[19]
SPED008A->QTDBSPIS		:= Val(StrTran(aReg[20],",","."))
SPED008A->ALPISVLR		:= Val(StrTran(aReg[21],",","."))
SPED008A->QTDBSCOF		:= Val(StrTran(aReg[22],",","."))
SPED008A->ALCOFVLR		:= Val(StrTran(aReg[23],",","."))
SPED008A->OUTVLR		:= Val(StrTran(aReg[24],",","."))
SPED008A->REDBICM		:= Val(StrTran(aReg[25],",","."))
SPED008A->CTACONT		:= aReg[26]
SPED008A->CODMUN		:= aReg[27]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC110  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              TRIBUTOS DO DOCUMENTO FISCAL                  ³±±
±±³          ³- Leitura do Registro C110                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC110()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED023")

If SPED023->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+PADR(aReg[4],6)+aReg[5]))
	RecLock("SPED023", .F.)
Else
	RecLock("SPED023", .T.)
EndIf
SPED023->ID_ENT		:= aReg[2]
SPED023->NFID		:= aReg[3]
SPED023->NUMITE		:= aReg[4]
SPED023->TPTRIB		:= aReg[5]
SPED023->CST		:= aReg[6]
SPED023->ALIQ		:= Val(StrTran(aReg[7],",","."))
SPED023->BASE		:= Val(StrTran(aReg[8],",","."))
SPED023->VLR		:= Val(StrTran(aReg[9],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC111  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                  PROCESSOS REFERENCIADOS                   ³±±
±±³          ³- Leitura do Registro C111                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC111()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED024A")
dbSelectArea("SPED024")

If SPED024A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED024A", .F.)
Else
	RecLock("SPED024A", .T.)
EndIf
SPED024A->ID_ENT	:= aReg[2]
SPED024A->NFID		:= aReg[3]
SPED024A->CODIGO	:= aReg[4]
SPED024A->COMPL		:= aReg[5]
MsUnLock()
//
If SPED024->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED024", .F.)
Else
	RecLock("SPED024", .T.)
EndIf
SPED024->ID_ENT		:= aReg[2]
SPED024->NFID		:= aReg[3]
SPED024->CODIGO		:= aReg[4]
SPED024->INDORI		:= aReg[6]
SPED024->NUMERO		:= aReg[7]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC112  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³         DOCUMENTOS DE ARRECADACAO REFERNCIADOS             ³±±
±±³          ³- Leitura do Registro C112                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC112()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED024A")
dbSelectArea("SPED025")

If SPED024A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED024A", .F.)
Else
	RecLock("SPED024A", .T.)
EndIf
SPED024A->ID_ENT	:= aReg[2]
SPED024A->NFID		:= aReg[3]
SPED024A->CODIGO	:= aReg[4]
SPED024A->COMPL		:= aReg[5]
MsUnLock()
//
If SPED025->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED025", .F.)
Else
	RecLock("SPED025", .T.)
EndIf
SPED025->ID_ENT	:= aReg[2]
SPED025->NFID		:= aReg[3]
SPED025->CODIGO		:= aReg[4]
SPED025->CODMOD		:= aReg[6]
SPED025->NUMDOC		:= aReg[7]
SPED025->UF			:= aReg[8]
SPED025->CODAUT		:= aReg[9]
SPED025->VLR		:= Val(StrTran(aReg[10],",","."))
SPED025->DTVCTO		:= SPConvDate(aReg[11],11)
SPED025->DTPGTO		:= SPConvDate(aReg[12],12)
//Para atender o registro 55 - UF Subst|Mes/Ano Fato Gerador|Num.Conv.(Ajustado:05/08/09)
If Len(aReg)>=13
   	SPED025->UFST		:= aReg[13]
   	SPED025->MAFTGER	:= aReg[14]
   	SPED025->NUMCONV	:= aReg[15]
	SPED025->BANCO		:= aReg[16]   
	SPED025->AGENCIA	:= aReg[17]   
Endif
MsUnLock()
ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC113  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³            DOCUMENTO FISCAL REFERNCIADO                    ³±±
±±³          ³- Leitura do Registro C113                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC113()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED024A")
dbSelectArea("SPED026")

If SPED024A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED024A", .F.)
Else
	RecLock("SPED024A", .T.)
EndIf
SPED024A->ID_ENT	:= aReg[2]
SPED024A->NFID		:= aReg[3]
SPED024A->CODIGO	:= aReg[4]
SPED024A->COMPL		:= aReg[5]
MsUnLock()
//
If SPED026->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED026", .F.)
Else
	RecLock("SPED026", .T.)
EndIf
SPED026->ID_ENT		:= aReg[2]
SPED026->NFID		:= aReg[3]
SPED026->CODIGO		:= aReg[4]
SPED026->INDOPER	:= aReg[6]
SPED026->INDEMIT	:= aReg[7]
SPED026->IDPART		:= aReg[8]
SPED026->MODELO		:= aReg[9]
SPED026->SERIE		:= aReg[10]
SPED026->SUBSER		:= aReg[11]
SPED026->NUMERO		:= aReg[12]
SPED026->DTEMIS		:= SPConvDate(aReg[13],13)
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC114  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             CUPOM FISCAL REFERNCIADO                       ³±±
±±³          ³- Leitura do Registro C114                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC114()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED024A")
dbSelectArea("SPED027")

If SPED024A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED024A", .F.)
Else
	RecLock("SPED024A", .T.)
EndIf
SPED024A->ID_ENT	:= aReg[2]
SPED024A->NFID		:= aReg[3]
SPED024A->CODIGO	:= aReg[4]
SPED024A->COMPL		:= aReg[5]
MsUnLock()
//
If SPED027->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED027", .F.)
Else
	RecLock("SPED027", .T.)
EndIf
SPED027->ID_ENT	:= aReg[2]
SPED027->NFID		:= aReg[3]
SPED027->CODIGO		:= aReg[4]
SPED027->MODELO		:= aReg[6]
SPED027->SERFAB		:= aReg[7]
SPED027->CXECF		:= aReg[8]
SPED027->NUMERO		:= aReg[9]
SPED027->DTEMIS		:= SPConvDate(aReg[10],10)
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC115  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             LOCAL DE COLETA / ENTREGA                      ³±±
±±³          ³- Leitura do Registro C115                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC115()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED024A")
dbSelectArea("SPED028")

If SPED024A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED024A", .F.)
Else
	RecLock("SPED024A", .T.)
EndIf
SPED024A->ID_ENT	:= aReg[2]
SPED024A->NFID		:= aReg[3]
SPED024A->CODIGO	:= aReg[4]
SPED024A->COMPL		:= aReg[5]
MsUnLock()
//
If SPED028->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED028", .F.)
Else
	RecLock("SPED028", .T.)
EndIf
SPED028->ID_ENT		:= aReg[2]
SPED028->NFID		:= aReg[3]
SPED028->CODIGO		:= aReg[4]
SPED028->TPTRANSP	:= aReg[6]
SPED028->CNPJCOL	:= aReg[7]
SPED028->IECOL		:= aReg[8]
SPED028->CPFCOL		:= aReg[9]
SPED028->CODMUNC	:= aReg[10]
SPED028->CNPJENT	:= aReg[11]
SPED028->IEENT		:= aReg[12]
SPED028->CPFENT		:= aReg[13]
SPED028->CODMUNE	:= aReg[14]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC120  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             COMPLEMENTO DE IMPORTACAO                      ³±±
±±³          ³- Leitura do Registro C120                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC120()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED013")

If SPED013->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+PADR(aReg[5],MAXINDEX)+aReg[4]))
	RecLock("SPED013", .F.)
Else
	RecLock("SPED013", .T.)
EndIf
SPED013->ID_ENT		:= aReg[2]
SPED013->NFID		:= aReg[3]
SPED013->TPDOCIMP	:= aReg[4]
SPED013->NUMDOC		:= aReg[5]
SPED013->VLRPIS		:= Val(StrTran(aReg[6],",","."))
SPED013->VLRCOF		:= Val(StrTran(aReg[7],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC140  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             TITULOS DO DOCUMENTO FISCAL                    ³±±
±±³          ³- Leitura do Registro C140                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC140()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED022")

If SPED022->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[8]))
	RecLock("SPED022", .F.)
Else
	RecLock("SPED022", .T.)
EndIf
SPED022->ID_ENT		:= aReg[2]
SPED022->NFID		:= aReg[3]
SPED022->TPEMIT		:= aReg[4]
SPED022->TPTIT		:= aReg[5]
SPED022->TPPGTO		:= aReg[6]
SPED022->DESCCOM	:= aReg[7]
SPED022->NUMTIT		:= aReg[8]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC141  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                   PARCELAS DO TITULO                       ³±±
±±³          ³- Leitura do Registro C141                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC141()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED022A")

If SPED022A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+PADR(aReg[4],MAXINDEX)+aReg[5]))
	RecLock("SPED022A", .F.)
Else
	RecLock("SPED022A", .T.)
EndIf
SPED022A->ID_ENT	:= aReg[2]
SPED022A->NFID		:= aReg[3]
SPED022A->NUMTIT	:= aReg[4]
SPED022A->NUMERO	:= aReg[5]
SPED022A->DTVENC	:= SPConvDate(aReg[6],6)
SPED022A->VLR		:= Val(StrTran(aReg[7],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC160  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                   VOLUME TRANSPORTADO                      ³±±
±±³          ³- Leitura do Registro C160                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC160()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED014")

If SPED014->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED014", .F.)
Else
	RecLock("SPED014", .T.)
EndIf
SPED014->ID_ENT		:= aReg[2]
SPED014->NFID		:= aReg[3]
SPED014->IDTRANSP	:= aReg[4]
SPED014->IDVEIC		:= aReg[5]
SPED014->CPFMOT		:= aReg[6]
SPED014->NOMMOT		:= aReg[7]
SPED014->HSAIDA		:= aReg[8]
SPED014->IDAUTSEF	:= aReg[9]
SPED014->NUMPASFI	:= aReg[10]
SPED014->QTDVOL		:= Val(StrTran(aReg[11],",","."))
SPED014->PSBRU		:= Val(StrTran(aReg[12],",","."))
SPED014->PSLIQ		:= Val(StrTran(aReg[13],",","."))
SPED014->TEMPER		:= Val(StrTran(aReg[14],",","."))
SPED014->UFID		:= aReg[15]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC165  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                 OPERACOES COM COMBUSTIVEIS                 ³±±
±±³          ³- Leitura do Registro C165                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC165()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED030")

If SPED030->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED030", .F.)
Else
	RecLock("SPED030", .T.)
EndIf
SPED030->ID_ENT		:= aReg[2]
SPED030->NFID		:= aReg[3]
SPED030->NUMITE		:= aReg[4]
SPED030->NUMTANQ	:= aReg[5]
SPED030->QTDARM		:= Val(StrTran(aReg[6],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC173  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³               OPERACOES COM MEDICAMENTOS                   ³±±
±±³          ³- Leitura do Registro C173                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC173()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED031")

If SPED031->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED031", .F.)
Else
	RecLock("SPED031", .T.)
EndIf
SPED031->ID_ENT		:= aReg[2]
SPED031->NFID		:= aReg[3]
SPED031->NUMITE		:= aReg[4]
SPED031->NUMLOT		:= aReg[5]
SPED031->QTDLOT		:= Val(StrTran(aReg[6],",","."))
SPED031->DTFAB		:= SPConvDate(aReg[7],7)
SPED031->DTVAL		:= SPConvDate(aReg[8],8)
SPED031->TPBCICST	:= aReg[9]
SPED031->TPMED		:= aReg[10]
SPED031->PRMAXTAB	:= Val(StrTran(aReg[11],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC174  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³               OPERACOES COM ARMAS DE FOGO                  ³±±
±±³          ³- Leitura do Registro C174                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC174()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED032")

If SPED032->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED032", .F.)
Else
	RecLock("SPED032", .T.)
EndIf
SPED032->ID_ENT		:= aReg[2]
SPED032->NFID		:= aReg[3]
SPED032->NUMITE		:= aReg[4]
SPED032->TPARMA		:= aReg[5]
SPED032->NUMSER		:= aReg[6]
SPED032->DESCR		:= aReg[7]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC175  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                OPERACOES COM VEICULOS                      ³±±
±±³          ³- Leitura do Registro C175                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC175()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED033")

If SPED033->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED033", .F.)
Else
	RecLock("SPED033", .T.)
EndIf
SPED033->ID_ENT		:= aReg[2]
SPED033->NFID		:= aReg[3]
SPED033->NUMITE		:= aReg[4]
SPED033->TPOPER		:= aReg[5]
SPED033->CNPJCONC	:= aReg[6]
SPED033->UFCONC		:= aReg[7]
SPED033->CHASSI		:= aReg[8]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC176  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³         RESSARCIMENTO DE ICMS EM OPERACOES COM ST          ³±±
±±³          ³- Leitura do Registro C176                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC176()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED034")

If SPED034->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED034", .F.)
Else
	RecLock("SPED034", .T.)
EndIf
SPED034->ID_ENT		:= aReg[2]
SPED034->NFID		:= aReg[3]
SPED034->NUMITE		:= aReg[4]
SPED034->MODELO		:= aReg[5]
SPED034->NUMERO		:= aReg[6]
SPED034->SERIE		:= aReg[7]
SPED034->DTULTENT	:= SPConvDate(aReg[8],8)
SPED034->IDPART		:= aReg[9]
SPED034->QTD		:= Val(StrTran(aReg[10],",","."))
SPED034->VLRUNIT	:= Val(StrTran(aReg[11],",","."))
SPED034->BASEST		:= Val(StrTran(aReg[12],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC177  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³         OPERACOES COM PRODUTOS CONTROLADOS POR SELO        ³±±
±±³          ³- Leitura do Registro C177                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC177()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED035")

If SPED035->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED035", .F.)
Else
	RecLock("SPED035", .T.)
EndIf
SPED035->ID_ENT		:= aReg[2]
SPED035->NFID		:= aReg[3]
SPED035->NUMITE		:= aReg[4]
SPED035->CODSELO	:= aReg[5]
SPED035->QTD		:= Val(StrTran(aReg[6],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC178  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³         TRIBUTACAO DE IPI POR UNIDADE DE PRODUTO           ³±±
±±³          ³- Leitura do Registro C178                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC178()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED036")

If SPED036->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED036", .F.)
Else
	RecLock("SPED036", .T.)
EndIf
SPED036->ID_ENT		:= aReg[2]
SPED036->NFID		:= aReg[3]
SPED036->NUMITE		:= aReg[4]
SPED036->CLASSENQ	:= aReg[5]
SPED036->VLR		:= Val(StrTran(aReg[6],",","."))
SPED036->QTD		:= Val(StrTran(aReg[7],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC179  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³               INFORMACOES COMPLEMENTARES ST                ³±±
±±³          ³- Leitura do Registro C179                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC179()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED037")

If SPED037->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED037", .F.)
Else
	RecLock("SPED037", .T.)
EndIf
SPED037->ID_ENT		:= aReg[2]
SPED037->NFID		:= aReg[3]
SPED037->NUMITE		:= aReg[4]
SPED037->BCORID		:= Val(StrTran(aReg[5],",","."))
SPED037->VLRREP		:= Val(StrTran(aReg[6],",","."))
SPED037->VLRCOMPL	:= Val(StrTran(aReg[7],",","."))
SPED037->BCRET		:= Val(StrTran(aReg[8],",","."))
SPED037->VLRRET		:= Val(StrTran(aReg[9],",","."))
//Para atender o registro 53 - Codigo de Antecipacao(Ajustado:05/08/09)
If Len(aReg)>=10
   SPED037->CODANTT		:= Val(StrTran(aReg[10],",","."))
Endif
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC195  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              LANCAMENTOS/AJUSTES DO DOCUMENTO              ³±±
±±³          ³- Leitura do Registro C195                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC195()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED009")
dbSelectArea("SPED009A")

If SPED009->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED009", .F.)
Else
	RecLock("SPED009", .T.)
EndIf
SPED009->ID_ENT			:= aReg[2]
SPED009->NFID			:= aReg[3]
SPED009->CODOBS			:= aReg[4]
SPED009->TXTCOMPL		:= aReg[5]
MsUnLock()
//
If !Empty(aReg[6])
	If SPED009A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+PADR(aReg[4],MAXINDEX)+PADR(aReg[8],MAXINDEX)+aReg[6]))
		RecLock("SPED009A", .F.)
	Else
		RecLock("SPED009A", .T.)
	EndIf
	SPED009A->ID_ENT		:= aReg[2]
	SPED009A->NFID			:= aReg[3]
	SPED009A->CODOBS		:= aReg[4]
	SPED009A->CODAJU		:= aReg[6]
	SPED009A->DESCCOM		:= aReg[7]
	SPED009A->CODITE		:= aReg[8]
	SPED009A->BSICM			:= Val(StrTran(aReg[9],",","."))
	SPED009A->ALQICM		:= Val(StrTran(aReg[10],",","."))
	SPED009A->VLRICMS		:= Val(StrTran(aReg[11],",","."))
	SPED009A->OUTVLR		:= Val(StrTran(aReg[12],",","."))
	MsUnLock()
EndIf
ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC400  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                      EQUIPAMENTOS ECF                      ³±±
±±³          ³- Leitura do Registro C400                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC400()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED039")

If SPED039->(dbSeek (aReg[2]+aReg[6]))
	RecLock("SPED039", .F.)
Else
	RecLock("SPED039", .T.)
EndIf
SPED039->ID_ENT		:= aReg[2]
SPED039->MODELO		:= aReg[3]
SPED039->MODECF		:= aReg[4]
SPED039->SERFAB		:= aReg[5]
SPED039->CAIXA		:= aReg[6]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC405  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                        REDUCAO Z                           ³±±
±±³          ³- Leitura do Registro C405                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC405()

Local cData := SPConvDate(aReg[4],4,"C",.T.)
bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED039A")

If !Empty(cData)
	If SPED039A->(dbSeek (aReg[2]+PADR(aReg[3],10)+cData))
		RecLock("SPED039A", .F.)
	Else
		RecLock("SPED039A", .T.)
	EndIf
	SPED039A->ID_ENT	:= aReg[2]
	SPED039A->CAIXA		:= aReg[3]
	SPED039A->DTRED		:= SPConvDate(aReg[4],4)
	SPED039A->CRO		:= Val(StrTran(aReg[5],",","."))
	SPED039A->CRZ		:= Val(StrTran(aReg[6],",","."))
	SPED039A->COOFIM	:= Val(StrTran(aReg[7],",","."))
	SPED039A->GTFIM		:= Val(StrTran(aReg[8],",","."))
	SPED039A->VLRBRUT	:= Val(StrTran(aReg[9],",","."))
	If Len(aReg)>=10
		SPED039A->COOINI	:= Val(StrTran(aReg[10],",","."))	
	Endif
	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC420  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                     TOTAIS REDUCAO Z                       ³±±
±±³          ³- Leitura do Registro C420                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC420()

Local cData := SPConvDate(aReg[6],6,"C",.T.)
bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED040")

If !Empty(cData)
	If SPED040->(dbSeek (aReg[2]+PADR(aReg[3],10)+cData+PADR(aReg[4],MAXINDEX)+aReg[7]))
		RecLock("SPED040", .F.)
	Else
		RecLock("SPED040", .T.)
	EndIf
	SPED040->ID_ENT		:= aReg[2]
	SPED040->CAIXA		:= aReg[3]
	SPED040->CODTOT		:= aReg[4]
	SPED040->DESCR		:= aReg[5]
	SPED040->DTRED		:= SPConvDate(aReg[6],6)
	SPED040->SEQ		:= aReg[7]
	SPED040->VLRACTOT	:= Val(StrTran(aReg[8],",","."))
	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC425  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                     ITENS REDUCAO Z                        ³±±
±±³          ³- Leitura do Registro C425                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC425()

Local cData := SPConvDate(aReg[4],4,"C",.T.)
bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED040A")

If !Empty(cData)
	If SPED040A->(dbSeek (aReg[2]+PADR(aReg[3],10)+cData+PADR(aReg[5],9)+PADR(aReg[10],MAXINDEX)+aReg[9]))
		RecLock("SPED040A", .F.)
	Else
		RecLock("SPED040A", .T.)
	EndIf
	SPED040A->ID_ENT	:= aReg[2]
	SPED040A->CXID		:= aReg[3]
	SPED040A->DTRED		:= SPConvDate(aReg[4],4)
	SPED040A->NUMDOC	:= aReg[5]
	SPED040A->SITUAC	:= aReg[6]
	SPED040A->CSTICM	:= aReg[7]
	SPED040A->CFOP		:= aReg[8]
	SPED040A->CODTOT	:= aReg[9]
	SPED040A->CODITE	:= aReg[10]
	SPED040A->QTD		:= Val(StrTran(aReg[11],",","."))
	SPED040A->QTDCANC	:= Val(StrTran(aReg[12],",","."))
	SPED040A->UNID		:= aReg[13]
	SPED040A->VLR		:= Val(StrTran(aReg[14],",","."))
	SPED040A->VLRPIS	:= Val(StrTran(aReg[15],",","."))
	SPED040A->VLRCOF	:= Val(StrTran(aReg[16],",","."))
	SPED040A->ALIQICM	:= Val(StrTran(aReg[17],",","."))
	SPED040A->BASEICM	:= Val(StrTran(aReg[18],",","."))
	SPED040A->VLRICM	:= Val(StrTran(aReg[19],",","."))
	SPED040A->CPFCNPJ	:= aReg[20]
	SPED040A->NOMADQ	:= aReg[21]
	SPED040A->ALIQISS	:= Val(StrTran(aReg[22],",","."))
	SPED040A->BASEISS	:= Val(StrTran(aReg[23],",","."))
	SPED040A->VLRISS	:= Val(StrTran(aReg[24],",","."))
	If Len(aReg)>=25
		SPED040A->BRICMS	:= Val(StrTran(aReg[25],",","."))
		SPED040A->ICMSRET	:= Val(StrTran(aReg[26],",","."))
		SPED040A->SERIE     := aReg[27]
		SPED040A->NUMITE    := aReg[28]		
	Endif
	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC450  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                 COMPLEMENTO - BILHETES                     ³±±
±±³          ³- Leitura do Registro C450                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC450()

Local cData := SPConvDate(aReg[4],4,"C",.T.)
bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED041")

If !Empty(cData)
	If SPED041->(dbSeek (aReg[2]+PADR(aReg[3],10)+cData+PADR(aReg[5],MAXINDEX)+aReg[6]))
		RecLock("SPED041", .F.)
	Else
		RecLock("SPED041", .T.)
	EndIf
	SPED041->ID_ENT		:= aReg[2]
	SPED041->CAIXA		:= aReg[3]
	SPED041->DTRED		:= SPConvDate(aReg[4],4)
	SPED041->CODTOT		:= aReg[5]
	SPED041->CODMUN		:= aReg[6]
	SPED041->VLRSERV	:= Val(StrTran(aReg[7],",","."))
	SPED041->QTDBIL		:= aReg[8]
	SPED041->VLBCICM	:= Val(StrTran(aReg[9],",","."))
	SPED041->VLRICMS	:= Val(StrTran(aReg[10],",","."))
	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC500  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³            INFORMACOES COMPLEMENTARES NFCEE                ³±±
±±³          ³- Leitura do Registro C500                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC500()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED010")

If SPED010->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED010", .F.)
Else
	RecLock("SPED010", .T.)
EndIf
SPED010->ID_ENT		:= aReg[2]
SPED010->NFID		:= aReg[3]
SPED010->IDCLCONS	:= aReg[4]
SPED010->CONSKWH	:= Val(StrTran(aReg[5],",","."))
SPED010->VLRFORC	:= Val(StrTran(aReg[6],",","."))
SPED010->VLRTERC	:= Val(StrTran(aReg[7],",","."))
SPED010->CHVCD115	:= aReg[8]
SPED010->NOMV115	:= aReg[9]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC600  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³            INFORMACOES COMPLEMENTARES GAS/AGUA             ³±±
±±³          ³- Leitura do Registro C600                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC600()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED012")

If SPED012->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED012", .F.)
Else
	RecLock("SPED012", .T.)
EndIf
SPED012->ID_ENT		:= aReg[2]
SPED012->NFID		:= aReg[3]
SPED012->IDCLCONS	:= aReg[4]
SPED012->VLRFORC	:= Val(StrTran(aReg[5],",","."))
SPED012->VLRTERC	:= Val(StrTran(aReg[6],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC700  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³   INFORMACOES COMPLEMENTARES COMUNICACAO/TELECOMUNICACAO   ³±±
±±³          ³- Leitura do Registro C700                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC700()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED011")

If SPED011->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED011", .F.)
Else
	RecLock("SPED011", .T.)
EndIf
SPED011->ID_ENT		:= aReg[2]
SPED011->NFID		:= aReg[3]
SPED011->IDCLCONS	:= aReg[4]
SPED011->VLRTERC	:= Val(StrTran(aReg[5],",","."))
SPED011->CHVCD115	:= aReg[6]
SPED011->NOMV115	:= aReg[7]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC750  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³           INFORMACOES SOBRE O TERMINAL FATURADO            ³±±
±±³          ³- Leitura do Registro C750                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC750()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED011A")

If SPED011A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED011A", .F.)
Else
	RecLock("SPED011A", .T.)
EndIf
SPED011A->ID_ENT	:= aReg[2]
SPED011A->NFID		:= aReg[3]
SPED011A->TPSERV	:= aReg[4]
SPED011A->DTINI		:= SPConvDate(aReg[5],5)
SPED011A->DTFIM		:= SPConvDate(aReg[6],6)
SPED011A->PERFIS	:= aReg[7]
SPED011A->CODMUN	:= aReg[8]
SPED011A->IDAREA	:= aReg[9]
SPED011A->IDTERM	:= aReg[10]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC790  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³          INFORMACOES COMPLEMENTARES POR ITEM               ³±±
±±³          ³- Leitura do Registro C790                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC790()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED029")

If SPED029->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED029", .F.)
Else
	RecLock("SPED029", .T.)
EndIf
SPED029->ID_ENT		:= aReg[2]
SPED029->NFID		:= aReg[3]
SPED029->NUMITE		:= aReg[4]
SPED029->TPREC		:= aReg[5]
SPED029->IDPARTRP	:= aReg[6]
SPED029->CODCLASS	:= aReg[7]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC800  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              INFORMACOES COMPLEMENTARES NFST               ³±±
±±³          ³- Leitura do Registro C800                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC800()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED016")

If SPED016->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED016", .F.)
Else
	RecLock("SPED016", .T.)
EndIf
SPED016->ID_ENT		:= aReg[2]
SPED016->NFID		:= aReg[3]
SPED016->IDVEIC		:= aReg[4]
SPED016->CODMUNO	:= aReg[5]
SPED016->CODMUND	:= aReg[6]
SPED016->UFID		:= aReg[7]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC805  ³ Autor ³Liber de Esteban       ³ Data ³24.09.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              INFORMACOES COMPLEMENTARES CT-e               ³±±
±±³          ³- Leitura do Registro C805                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC805()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED016A")

If SPED016A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED016A", .F.)
Else
	RecLock("SPED016A", .T.)
EndIf
SPED016A->ID_ENT	:= aReg[2]
SPED016A->NFID		:= aReg[3]
SPED016A->CHVCTE	:= aReg[4]
SPED016A->TPCTE		:= aReg[5]
SPED016A->CHVCTRF	:= aReg[6]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC810  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              INFORMACOES COMPLEMENTARES CTR                ³±±
±±³          ³- Leitura do Registro C810                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC810()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED017")

If SPED017->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED017", .F.)
Else
	RecLock("SPED017", .T.)
EndIf
SPED017->ID_ENT		:= aReg[2]
SPED017->NFID		:= aReg[3]
SPED017->IDCONSIG	:= aReg[4]
SPED017->IDREDESP	:= aReg[5]
SPED017->TPFRTRED	:= aReg[6]
SPED017->IDVEIC		:= aReg[7]
SPED017->CODMUNO	:= aReg[8]
SPED017->CODMUND	:= aReg[9]
SPED017->VLRLIQ		:= Val(StrTran(aReg[10],",","."))
SPED017->VLRSECCA	:= Val(StrTran(aReg[11],",","."))
SPED017->VLRDESP	:= Val(StrTran(aReg[12],",","."))
SPED017->VLRPDG		:= Val(StrTran(aReg[13],",","."))
SPED017->OUTVLR		:= Val(StrTran(aReg[14],",","."))
SPED017->VLRTOTAL	:= Val(StrTran(aReg[15],",","."))
SPED017->UFID		:= aReg[16]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC820  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              INFORMACOES COMPLEMENTARES CTAQ               ³±±
±±³          ³- Leitura do Registro C820                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC820()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED018")

If SPED018->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED018", .F.)
Else
	RecLock("SPED018", .T.)
EndIf
SPED018->ID_ENT		:= aReg[2]
SPED018->NFID		:= aReg[3]
SPED018->IDCONSIG	:= aReg[4]
SPED018->CODMUNO	:= aReg[5]
SPED018->CODMUND	:= aReg[6]
SPED018->TPVEIC		:= aReg[7]
SPED018->IDVEIC		:= aReg[8]
SPED018->TPNAVEG	:= aReg[9]
SPED018->NUMVIAG	:= aReg[10]
SPED018->VLRLIQ		:= Val(StrTran(aReg[11],",","."))
SPED018->VLRDESPO	:= Val(StrTran(aReg[12],",","."))
SPED018->VLRDESCD	:= Val(StrTran(aReg[13],",","."))
SPED018->OUTVLR		:= Val(StrTran(aReg[14],",","."))
SPED018->VLRBRU		:= Val(StrTran(aReg[15],",","."))
SPED018->VLRMM		:= Val(StrTran(aReg[16],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC830  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              INFORMACOES COMPLEMENTARES CTAE               ³±±
±±³          ³- Leitura do Registro C830                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC830()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED019")

If SPED019->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED019", .F.)
Else
	RecLock("SPED019", .T.)
EndIf
SPED019->ID_ENT		:= aReg[2]
SPED019->NFID		:= aReg[3]
SPED019->CODMUNO	:= aReg[4]
SPED019->CODMUND	:= aReg[5]
SPED019->IDVEIC		:= aReg[6]
SPED019->NUMVOO		:= aReg[7]
SPED019->TPTAR		:= aReg[8]
SPED019->PSTAX		:= Val(StrTran(aReg[9],",","."))
SPED019->VLRTER		:= Val(StrTran(aReg[10],",","."))
SPED019->VLRRED		:= Val(StrTran(aReg[11],",","."))
SPED019->OUTVLR		:= Val(StrTran(aReg[12],",","."))
SPED019->VLRADV		:= Val(StrTran(aReg[13],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC850  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                     CARGA TRANSPORTADA                     ³±±
±±³          ³- Leitura do Registro C850                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC850()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED015")

If SPED015->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED015", .F.)
Else
	RecLock("SPED015", .T.)
EndIf
SPED015->ID_ENT		:= aReg[2]
SPED015->NFID		:= aReg[3]
SPED015->DESPAC		:= aReg[4]
SPED015->CPFCNPJR	:= aReg[5]
SPED015->IEREM		:= aReg[6]
SPED015->CODMNO		:= aReg[7]
SPED015->CPFCNPJD	:= aReg[8]
SPED015->IEDEST		:= aReg[9]
SPED015->CODMND		:= aReg[10]
MsUnLock()

ErrorBlock(berror)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC856  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³          IDENTIFICACAO DOS DOCUMENTOS FISCAIS              ³±±
±±³          ³- Leitura do Registro C856                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC856()

Local cData := SPConvDate(aReg[7],7,"C",.T.)
bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED015B")

If !Empty(cData)
	If SPED015B->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+PADR(aReg[5],3)+PADR(aReg[6],9)+cData))
		RecLock("SPED015B", .F.)
	Else
		RecLock("SPED015B", .T.)
	EndIf

	SPED015B->ID_ENT		:= aReg[2]
	SPED015B->NFID			:= aReg[3]
	SPED015B->MODELO		:= aReg[4]
	SPED015B->SERIE			:= aReg[5]
	SPED015B->NUMERO		:= aReg[6]
	SPED015B->DTEMIS		:= SPConvDate(aReg[7],7)
	SPED015B->CHVNFE		:= aReg[8]
	SPED015B->VLRTOTAL		:= Val(StrTran(aReg[9],",","."))
	SPED015B->VLRMERC		:= Val(StrTran(aReg[10],",","."))
	SPED015B->QTDVOL		:= Val(StrTran(aReg[11],",","."))
	SPED015B->PSBRU			:= Val(StrTran(aReg[12],",","."))
	SPED015B->PSLIQ			:= Val(StrTran(aReg[13],",","."))
	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC855  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                  LOCAL DE COLETA/ENTREGA                   ³±±
±±³          ³- Leitura do Registro C855                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC855()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED015A")

If SPED015A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED015A", .F.)
Else
	RecLock("SPED015A", .T.)
EndIf
SPED015A->ID_ENT	:= aReg[2]
SPED015A->NFID		:= aReg[3]
SPED015A->TPTRANSP	:= aReg[4]
SPED015A->CNPJCOL	:= aReg[5]
SPED015A->CPFCOL	:= aReg[6]
SPED015A->IECOL		:= aReg[7]
SPED015A->CODMUNC	:= aReg[8]
SPED015A->CNPJENT	:= aReg[9]
SPED015A->CPFENT	:= aReg[10]
SPED015A->IEENT		:= aReg[11]
SPED015A->CODMUNE	:= aReg[12]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC860  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³   INFORMACOES COMPLEMENTARES DE CONHECIMENTO MULTIMODAL    ³±±
±±³          ³- Leitura do Registro C860                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC860()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED020")

If SPED020->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED020", .F.)
Else
	RecLock("SPED020", .T.)
EndIf
SPED020->ID_ENT		:= aReg[2]
SPED020->NFID		:= aReg[3]
SPED020->IDCONSIG	:= aReg[4]
SPED020->IDREDESP	:= aReg[5]
SPED020->CODMUNO	:= aReg[6]
SPED020->CODMUND	:= aReg[7]
SPED020->ROTM		:= aReg[8]
SPED020->NATFRT		:= aReg[9]
SPED020->VLRLIQ		:= Val(StrTran(aReg[10],",","."))
SPED020->VLRGRIS	:= Val(StrTran(aReg[11],",","."))
SPED020->VLRPDG		:= Val(StrTran(aReg[12],",","."))
SPED020->OUTVLR		:= Val(StrTran(aReg[13],",","."))
SPED020->VLRTOTAL	:= Val(StrTran(aReg[14],",","."))
SPED020->IDVEIC		:= aReg[15]
SPED020->UFID		:= aReg[16]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC865  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                  DESCRICAO DOS MODAIS                      ³±±
±±³          ³- Leitura do Registro C865                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC865()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED021")

If SPED021->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED021", .F.)
Else
	RecLock("SPED021", .T.)
EndIf
SPED021->ID_ENT		:= aReg[2]
SPED021->NFID		:= aReg[3]
SPED021->NUMSEQ		:= aReg[4]
SPED021->TPEMIT		:= aReg[5]
SPED021->CNPJEMI	:= aReg[6]
SPED021->UFEMI		:= aReg[7]
SPED021->IEEMI		:= aReg[8]
SPED021->CODMUNO	:= aReg[9]
SPED021->CNPJTOM	:= aReg[10]
SPED021->UFTOM		:= aReg[11]
SPED021->IETOM		:= aReg[12]
SPED021->CODMUND	:= aReg[13]
SPED021->MODELO		:= aReg[14]
SPED021->SERIE		:= aReg[15]
SPED021->SUBSER		:= aReg[16]
SPED021->NUMERO		:= aReg[17]
SPED021->DTEMIS		:= SPConvDate(aReg[18],18)
SPED021->VLRTOTAL	:= Val(StrTran(aReg[19],",","."))
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC900  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                 BILHETES DE PASSAGEM                       ³±±
±±³          ³- Leitura do Registro C900                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegC900()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED042")

If SPED042->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED042", .F.)
Else
	RecLock("SPED042", .T.)
EndIf
SPED042->ID_ENT		:= aReg[2]
SPED042->NFID		:= aReg[3]
SPED042->CODMUNO	:= aReg[4]
SPED042->VLRSERV	:= Val(StrTran(aReg[5],",","."))
SPED042->VLRSEG		:= Val(StrTran(aReg[6],",","."))
SPED042->VLRDESP	:= Val(StrTran(aReg[7],",","."))
SPED042->VLRDESC	:= Val(StrTran(aReg[8],",","."))
SPED042->VLRTOTAL	:= Val(StrTran(aReg[9],",","."))
SPED042->CODOBS		:= aReg[10]
SPED042->CTACONT	:= aReg[11]
SPED042->IDRMD		:= aReg[12]
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegE100  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             PERIODO DE APURACAO DO ICMS                    ³±±
±±³          ³- Leitura do Registro E100                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegE100()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED044")

If SPED044->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED044", .F.)
Else
	RecLock("SPED044", .T.)
EndIf
SPED044->ID_ENT		:= aReg[2]
SPED044->APID		:= aReg[3]
SPED044->TPIMP		:= aReg[4]
SPED044->UFST		:= aReg[5]
SPED044->DTINI		:= SPConvDate(aReg[6],6)
SPED044->DTFIM		:= SPConvDate(aReg[7],7)
MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegE110  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                    APURACAO DO ICMS                        ³±±
±±³          ³- Leitura do Registro E110                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegE110()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED045")

If SPED045->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED045", .F.)
Else
	RecLock("SPED045", .T.)
EndIf
SPED045->ID_ENT		:= aReg[2]
SPED045->APID		:= aReg[3]
SPED045->SCRDANT	:= Val(StrTran(aReg[4],",","."))
SPED045->VEXTRA		:= Val(StrTran(aReg[5],",","."))
SPED045->VSTDEV		:= Val(StrTran(aReg[6],",","."))
SPED045->VSTRES		:= Val(StrTran(aReg[7],",","."))

MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegE120  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                AJUSTES DA APURACAO DO ICMS                 ³±±
±±³          ³- Leitura do Registro E120                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegE120()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED046A")

If SPED046A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED046A", .F.)
Else
	RecLock("SPED046A", .T.)
EndIf
SPED046A->ID_ENT	:= aReg[2]
SPED046A->APID		:= aReg[3]
SPED046A->AJUSTID	:= aReg[4]
SPED046A->CODAJ		:= aReg[5]
SPED046A->DESCAJ	:= aReg[6]
SPED046A->VLRAJ		:= Val(StrTran(aReg[7],",","."))

MsUnLock()

ErrorBlock(berror)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegE130  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                AJUSTES DA APURACAO DO ICMS                 ³±±
±±³          ³- Leitura do Registro E130                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegE130()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED046B")

If SPED046B->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+PADR(aReg[4],MAXINDEX)+PADR(aReg[5],MAXINDEX)+PADR(aReg[6],6)))
	RecLock("SPED046B", .F.)
Else
	RecLock("SPED046B", .T.)
EndIf
SPED046B->ID_ENT	:= aReg[2]
SPED046B->APID		:= aReg[3]
SPED046B->AJUSTID	:= aReg[4]
SPED046B->NFID		:= aReg[5]
SPED046B->NUMITE	:= aReg[6]
SPED046B->VLRAJ		:= Val(StrTran(aReg[7],",","."))

MsUnLock()

ErrorBlock(berror)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegE150  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³         INFORMACOES ADICIONAIS DA APURACAO DO ICMS         ³±±
±±³          ³- Leitura do Registro E150                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegE150()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED047")

If SPED047->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED047", .F.)
Else
	RecLock("SPED047", .T.)
EndIf
SPED047->ID_ENT		:= aReg[2]
SPED047->APID		:= aReg[3]
SPED047->CODIGO		:= aReg[4]
SPED047->VLR		:= Val(StrTran(aReg[5],",","."))
SPED047->DESCR		:= aReg[6]

MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegE160  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              OBRIGACOES DO ICMS A RECOLHER                 ³±±
±±³          ³- Leitura do Registro E160                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegE160()

Local cChave := aReg[2]+PADR(aReg[3],MAXINDEX)+PADR(aReg[4],3)

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED047A")

If len(aReg) >= 14
	cChave += PADR(aReg[14],2)+PADR(aReg[13],MAXINDEX)
EndIf

If SPED047A->(dbSeek (cChave))
	RecLock("SPED047A", .F.)
Else
	RecLock("SPED047A", .T.)
EndIf
SPED047A->ID_ENT	:= aReg[2]
SPED047A->APID		:= aReg[3]
SPED047A->CODIGO	:= aReg[4]
SPED047A->VLR		:= Val(StrTran(aReg[5],",","."))
SPED047A->DTVECT	:= SPConvDate(aReg[6],6)
SPED047A->CODREC	:= aReg[7]
SPED047A->NUMPROC	:= aReg[8]
SPED047A->INDPROC	:= aReg[9]
SPED047A->DESPROC	:= aReg[10]
SPED047A->TXTCOMPL	:= aReg[11]
SPED047A->CODOBS	:= aReg[12]
If len(aReg) >= 13
	SPED047A->NUMGNRE	:= aReg[13]
EndIf
If len(aReg) >= 14
	SPED047A->UFGNRE	:= aReg[14]
EndIf

MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegE190  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³           TABELA DE AJUSTES DE APURACAO DE ICMS            ³±±
±±³          ³- Leitura do Registro E190                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegE190()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED046")

If SPED046->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED046", .F.)
Else
	RecLock("SPED046", .T.)
EndIf
SPED046->ID_ENT		:= aReg[2]
SPED046->AJUSTID	:= aReg[3]
SPED046->CODOBS		:= aReg[4]
SPED046->NUMDA		:= aReg[5]
SPED046->NUMPROC	:= aReg[6]
SPED046->INDPROC	:= aReg[7]
SPED046->DESPROC	:= aReg[8]

MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegE200  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                     APURACAO DO IPI                        ³±±
±±³          ³- Leitura do Registro E200                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegE200()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED048")

If SPED048->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED048", .F.)
Else
	RecLock("SPED048", .T.)
EndIf
SPED048->ID_ENT		:= aReg[2]
SPED048->APID		:= aReg[3]
SPED048->INDAPUR	:= aReg[4]
SPED048->DTINI		:= SPConvDate(aReg[5],5)
SPED048->DTFIM		:= SPConvDate(aReg[6],6)
SPED048->SCRDANT	:= Val(StrTran(aReg[7],",","."))

MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegE210  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                AJUSTES DA APURACAO DO IPI                  ³±±
±±³          ³- Leitura do Registro E210                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegE210()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED049")

If SPED049->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED049", .F.)
Else
	RecLock("SPED049", .T.)
EndIf
SPED049->ID_ENT		:= aReg[2]
SPED049->APID		:= aReg[3]
SPED049->CODAJ		:= aReg[4]
SPED049->DESCAJ		:= aReg[5]
SPED049->INDAJ		:= aReg[6]
SPED049->VLR		:= Val(StrTran(aReg[7],",","."))
SPED049->NUMDOC		:= aReg[8]
SPED049->INDDOC		:= aReg[9]

MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegH010  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                DETALHAMENTO DO INVENTARIO                  ³±±
±±³          ³- Leitura do Registro H010                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegH010()

Local cData := SPConvDate(aReg[3],3,"C",.T.)
bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED043")

If !Empty(cData)
	If SPED043->(dbSeek (aReg[2]+cData+aReg[4]))
		RecLock("SPED043", .F.)
	Else
		RecLock("SPED043", .T.)
	EndIf
	SPED043->ID_ENT	    := aReg[2]
	SPED043->DTINV		:= SPConvDate(aReg[3],3)
	SPED043->CODITE	    := aReg[4]
	SPED043->UM			:= aReg[5]
	SPED043->QTD		:= Val(StrTran(aReg[6],",","."))
	SPED043->VLRUNIT	:= Val(StrTran(aReg[7],",","."))
	SPED043->VLRTOT		:= Val(StrTran(aReg[8],",","."))
	SPED043->INDPROP	:= aReg[9]
	SPED043->IDPART		:= aReg[10]
	SPED043->CODOBS		:= aReg[11]
	SPED043->CTACONT	:= aReg[12]
	
	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegI100  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³               INFORMACOES SOBRE EXPORTACOES                ³±±
±±³          ³- Leitura do Registro I100                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegI100()

Local cData := SPConvDate(aReg[5],5,"C",.T.)
bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED080")

If !Empty(cData)
	If SPED080->(dbSeek (aReg[2]+PADR(aReg[4],11)+cData))
		RecLock("SPED080", .F.)
	Else
		RecLock("SPED080", .T.)
	EndIf
	SPED080->ID_ENT		:= aReg[2]
	SPED080->TPDOC		:= aReg[3]
	SPED080->NRODE		:= aReg[4]
	SPED080->DTDE		:= SPConvDate(aReg[5],5)
	SPED080->NATEXP		:= aReg[6]
	SPED080->NRORE		:= aReg[7]
	SPED080->DTRE		:= SPConvDate(aReg[8],8)
	SPED080->CHCEMB		:= aReg[9]
	SPED080->DTCHC		:= SPConvDate(aReg[10],10)
	SPED080->DTAVB		:= SPConvDate(aReg[11],11)
	SPED080->TPCHC		:= aReg[12]
	SPED080->PAIS		:= aReg[13]
	If Len(aReg)>=14
		SPED080->NDECL    := aReg[14]
		SPED080->AVB      := aReg[15]
		SPED080->NCOMPR   := aReg[16]
		SPED080->DTEXP	  := SPConvDate(aReg[17],17)		
	Endif	
	
	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegI105  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             DOCUMENTOS FISCAIS DE EXPORTACAO               ³±±
±±³          ³- Leitura do Registro I105                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegI105()

Local cData := SPConvDate(aReg[4],4,"C",.T.)
bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED081")

If !Empty(cData)
	If SPED081->(dbSeek (aReg[2]+PADR(aReg[3],11)+cData+PADR(aReg[5],MAXINDEX)+aReg[6]))
		RecLock("SPED081", .F.)
	Else
		RecLock("SPED081", .T.)
	EndIf
	SPED081->ID_ENT		:= aReg[2]
	SPED081->NRODE		:= aReg[3]
	SPED081->DTDE		:= SPConvDate(aReg[4],4)
	SPED081->NFID		:= aReg[5]
	SPED081->NUMITE		:= aReg[6]
	SPED081->CODITE		:= aReg[7]
	SPED081->IDPART		:= aReg[8]
	SPED081->NRMEMO		:= aReg[9]
	SPED081->QTD		:= Val(StrTran(aReg[10],",","."))
	SPED081->UNID		:= aReg[11]
	If Len(aReg)>=12
		SPED081->CODREL		:= aReg[12]	
	Endif
	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegI200  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             CONTROLE DE CREDITOS FISCAIS                   ³±±
±±³          ³- Leitura do Registro I200                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegI200()

Local cData := SPConvDate(aReg[4],4,"C",.T.)
bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED082")

If !Empty(cData)
	If SPED082->(dbSeek (aReg[2]+aReg[3]+cData))
		RecLock("SPED082", .F.)
	Else
		RecLock("SPED082", .T.)
	EndIf
	SPED082->ID_ENT		:= aReg[2]
	SPED082->CODAJ		:= aReg[3]
	SPED082->DTFECH		:= SPConvDate(aReg[4],4)
	SPED082->SLDCRD		:= Val(StrTran(aReg[5],",","."))
	SPED082->CRDAPR		:= Val(StrTran(aReg[6],",","."))
	SPED082->CRDREC		:= Val(StrTran(aReg[7],",","."))
	SPED082->SLCRFIM	:= Val(StrTran(aReg[8],",","."))
EndIf

MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegI210  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             UTILIZACAO DE CREDITOS FISCAIS                 ³±±
±±³          ³- Leitura do Registro I210                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegI210()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED083")

If SPED083->(dbSeek (aReg[2]+PADR(aReg[3],8)+aReg[4]))
	RecLock("SPED083", .F.)
Else
	RecLock("SPED083", .T.)
EndIf
SPED083->ID_ENT		:= aReg[2]
SPED083->CODAJ		:= aReg[3]
SPED083->NUMSEQ		:= aReg[4]
SPED083->DTUTIL		:= SPConvDate(aReg[5],5,,.T.)
SPED083->TPUTIL		:= aReg[6]
SPED083->NRDOC		:= aReg[7]
SPED083->VLRCRD		:= Val(StrTran(aReg[8],",","."))

MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegI300  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              MOVIMENTACAO DO COMBUSTIVEIS                  ³±±
±±³          ³- Leitura do Registro I300                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegI300()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED084")

cData := SPConvDate(aReg[3],3,"C",.T.)

If !Empty(cData)
	If SPED084->(dbSeek (aReg[2]+PADR(aReg[4],MAXINDEX)+cData+aReg[5]))
		RecLock("SPED084", .F.)
	Else
		RecLock("SPED084", .T.)
	EndIf
	SPED084->ID_ENT		:= aReg[2]
	SPED084->DTFECH		:= SPConvDate(aReg[3],3)
	SPED084->CODITE		:= aReg[4]
	SPED084->NUMTQ		:= aReg[5]
	SPED084->ESTAB		:= Val(StrTran(aReg[6],",","."))
	SPED084->VOLENT		:= Val(StrTran(aReg[7],",","."))
	SPED084->VOLVEND	:= Val(StrTran(aReg[8],",","."))
	SPED084->VLPERD		:= Val(StrTran(aReg[9],",","."))
	SPED084->VLGAN		:= Val(StrTran(aReg[10],",","."))
	
	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegI310  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             VOLUME DE VENDAS DE COMBUSTIVEIS               ³±±
±±³          ³- Leitura do Registro I310                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegI310()

Local cData := SPConvDate(aReg[3],3,"C",.T.)
bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED085")

If !Empty(cData)
	If SPED085->(dbSeek (aReg[2]+PADR(aReg[4],MAXINDEX)+cData+PADR(aReg[5],MAXINDEX)+aReg[6]))
		RecLock("SPED085", .F.)
	Else
		RecLock("SPED085", .T.)
	EndIf
	SPED085->ID_ENT		:= aReg[2]
	SPED085->DTFECH		:= SPConvDate(aReg[3],3)
	SPED085->CODITE		:= aReg[4]
	SPED085->NUMTQ		:= aReg[5]
	SPED085->BICO		:= aReg[6]
	SPED085->NRINT      := aReg[7]
	SPED085->MTINT      := aReg[8]
	SPED085->NMINT      := aReg[9]
	SPED085->CNPJ       := aReg[10]
	SPED085->CPF        := aReg[11]
	SPED085->VLFECH		:= Val(StrTran(aReg[12],",","."))
	SPED085->VLABER		:= Val(StrTran(aReg[13],",","."))
	SPED085->AFER		:= Val(StrTran(aReg[14],",","."))
	SPED085->VOLVEN		:= Val(StrTran(aReg[15],",","."))
	
	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegI350  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                          BOMBAS                            ³±±
±±³          ³- Leitura do Registro I350                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegI350()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED086")

If SPED086->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)))
	RecLock("SPED086", .F.)
Else
	RecLock("SPED086", .T.)
EndIf
SPED086->ID_ENT     := aReg[2]
SPED086->SERIE      := aReg[3]
SPED086->FABRIC     := aReg[4]
SPED086->TPMED      := aReg[5]

MsUnLock()

ErrorBlock(berror)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegI360  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                     LACRES DA BOMBA                        ³±±
±±³          ³- Leitura do Registro I360                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegI360()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED086A")

If SPED086A->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED086A", .F.)
Else
	RecLock("SPED086A", .T.)
EndIf
SPED086A->ID_ENT     := aReg[2]
SPED086A->SERIE      := aReg[3]
SPED086A->NUMLAC     := aReg[4]
SPED086A->DTAPL      := aReg[5]

MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegI370  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                      BICOS DA BOMBA                        ³±±
±±³          ³- Leitura do Registro I370                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegI370()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED086B")

If SPED086B->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+PADR(aReg[4],3)))
	RecLock("SPED086B", .F.)
Else
	RecLock("SPED086B", .T.)
EndIf
SPED086B->ID_ENT     := aReg[2]
SPED086B->SERIE      := aReg[3]
SPED086B->NUMBICO    := aReg[4]
SPED086B->CODITE     := aReg[5]
SPED086B->NUMTQ      := aReg[6]

MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegI400  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³            INFORMACOES SOBRE VALORES AGREGADOS             ³±±
±±³          ³- Leitura do Registro I400                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegI400()

bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED087")

If SPED087->(dbSeek (aReg[2]+PADR(aReg[3],MAXINDEX)+aReg[4]))
	RecLock("SPED087", .F.)
Else
	RecLock("SPED087", .T.)
EndIf
SPED087->ID_ENT		:= aReg[2]
SPED087->CODITE		:= aReg[3]
SPED087->MUN		:= aReg[4]
SPED087->VLR		:= Val(StrTran(aReg[5],",","."))

MsUnLock()

ErrorBlock(berror)

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegI600  ³ Autor ³Liber de Esteban       ³ Data ³27.06.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³        OPERACOES COM CARTOES DE CREDITO E/OU DEBITO        ³±±
±±³          ³- Leitura do Registro I600                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SPRegI600()

Local cData := SPConvDate(aReg[3],3,"C",.T.)
bError := ErrorBlock({|e| ErrorTSS(e) })
dbSelectArea("SPED088")

If !Empty(cData)
	If SPED088->(dbSeek (aReg[2]+cData+aReg[4]))
		RecLock("SPED088", .F.)
	Else
		RecLock("SPED088", .T.)
	EndIf
	SPED088->ID_ENT		:= aReg[2]
	SPED088->DTFECH     := SPConvDate(aReg[3],3)
	SPED088->IDPART     := aReg[4]
	SPED088->TOTCRED    := Val(StrTran(aReg[5],",","."))
	SPED088->TOTDEB     := Val(StrTran(aReg[6],",","."))

	MsUnLock()
EndIf

ErrorBlock(berror)

Return .T.

Function ErrorTSS( e )

If (e:GenCode == EG_NOALIAS) .Or. (e:GenCode == EG_NOVAR)
	If e:Operation $	"SPED003,SPED003A,SPED004,SPED004A,SPED004B,SPED004C,SPED005,SPED006,SPED007,SPED008,"+;
						"SPED008A,SPED009,SPED009A,SPED010,SPED011,SPED011A,SPED012,SPED013,SPED014,SPED015,"+;
						"SPED015A,SPED015B,SPED016,SPED016A,SPED017,SPED018,SPED019,SPED020,SPED021,SPED022,"+;
						"SPED022A,SPED023,SPED024,SPED024A,SPED025,SPED026,SPED027,SPED028,SPED029,SPED030,"+;
						"SPED031,SPED032,SPED033,SPED034,SPED035,SPED036,SPED037,SPED039,SPED039A,SPED040,"+;
						"SPED040A,SPED041,SPED042,SPED043,SPED044,SPED045,SPED046,SPED046A,SPED046B,SPED047,SPED047A,"+;
						"SPED048,SPED049,SPED080,SPED081,SPED082,SPED083,SPED084,SPED085,SPED086,SPED086A,"+;
						"SPED086B,SPED087,SPED088"
						 
		LoadDicSped(e:Operation)
	EndIf
	Return
Else
	ConOut("Totvs Sped Services - Internal error:"+e:errorstack)
	MemoWrite(cFileMWE,"Totvs Sped Services - Internal error:"+e:errorstack)
	DisarmTransaction()
	BREAK
	Return('DEFAULTERRORPROC')
Endif


