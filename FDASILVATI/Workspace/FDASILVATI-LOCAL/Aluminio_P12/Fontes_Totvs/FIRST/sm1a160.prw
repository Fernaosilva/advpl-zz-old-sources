#include "Dbstruct.ch"
#INCLUDE "sm1A160.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"       
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm1A160  ³ Autor ³ Paulo Carnelossi      ³ Data ³ 03/05/04   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutencao de Cadastro Campos p/ Impr. Layout    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function sm1A160()

If IsAdmin(cUsuario())
	dbSelectArea("SAF")
	If FieldPos("AF_LAYOUT") == 0
	   M1A160CriaCpo()
	EndIf
	Popular_SAF()
	AxCadastro("SAF",STR0001)   // "Campos para Layout de Impressao"
EndIf

return

Static Function menudef()

Return axmenudef()



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Popular_SAF ºAutor  ³Paulo Carnelossi   º Data ³ 10/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Popular SAF com os campos para uso no configurador de       º±±
±±º          ³layout de impressao de Nota Fiscal de Saida                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Popular_SAF()
// Posicao Array (aDbfCria) -->   1 - AF_TIPO
// Posicao Array (aDbfCria) -->   2 - AF_CAMPO
// Posicao Array (aDbfCria) -->   3 - AF_DESCCPO
// Posicao Array (aDbfCria) -->   4 - AF_ALIAS
// Posicao Array (aDbfCria) -->   5 - AF_ORDEM
// Posicao Array (aDbfCria) -->   6 - AF_EXPRES

Local aDbfCria := {}
Local aDbfCriaSAE := {}
Local aStruDbf := {}
Local cArqCpos, x, nCtd, xConteudo
Local cIndKey, cChave, cCampo, nPosCpo
Local cFile, nHandFile
Local cLabelDoc  := FieldDIC("A1_CGC",SD_FTITLE,"SA1")
Local aArea := getArea()

dbSelectArea("SAF")
dbSetOrder(1)

// Deve incluir os registros com os campos para layout de nota fiscal de saida
If ! dbSeek(xFilial("SAF")+ '1' )
	Field_NFSaida( @aDbfCria )
EndIf 

If ! dbSeek(xFilial("SAF")+ '2' )
	Field_NFEntrada( @aDbfCria )
EndIf                                                                    

// Deve incluir os registros com os campos para layout do boleto bancario
If ! dbSeek(xFilial("SAF")+ '3' )
	Field_BoletoBancario( @aDbfCria )
EndIf

// Deve incluir os registros com os campos para layout do Orçamento
If ! dbSeek(xFilial("SAF")+ '4' )
	Field_Orc( @aDbfCria, @aDbfCriaSAE )
EndIf

// Deve incluir os registros com os campos para layout do Pedido de Venda
If ! dbSeek(xFilial("SAF")+ '5' )
	Field_Pdv( @aDbfCria, @aDbfCriaSAE )
EndIf

// Deve incluir os registros com os campos para layout do Pedido de Compra
If ! dbSeek(xFilial("SAF")+ '6' )
	Field_Pdc( @aDbfCria, @aDbfCriaSAE )
EndIf

// Deve incluir os registros com os campos para layout da Etiqueta de Expedicao
If ! dbSeek(xFilial("SAF")+ '7' )
	FIELD_ETQT( @aDbfCria, @aDbfCriaSAE )
EndIf
	
If ! empty(aDbfCria)
	//
	// estrutura da tabela SAF
	//
	aStruDbf := {}
	aAdd(aStruDbf,{ 'AF_LAYOUT' , 'C', 001, 0})
	aAdd(aStruDbf,{ 'AF_TIPO'   , 'C', 001, 0})
	aAdd(aStruDbf,{ 'AF_CAMPO'  , 'C', 020, 0})
	aAdd(aStruDbf,{ 'AF_DESCCPO', 'C', 050, 0})
	aAdd(aStruDbf,{ 'AF_ALIAS'  , 'C', 005, 0})
	aAdd(aStruDbf,{ 'AF_ORDEM'  , 'C', 003, 0})
	aAdd(aStruDbf,{ 'AF_EXPRES' , 'C', 200, 0})
	aAdd(aStruDbf,{ 'AF_FILIAL' , 'C', 002, 0})
	
	cArqCpos := CriaTrab(aStruDbf)
	DbUseArea(.T.,,cArqCpos,'SAFTMP',.F.,.F.)
	
	For x := 1 TO Len(aDbfCria)
	   RecLock("SAFTMP",.T.)
	     For nCtd := 1 TO Len(aStruDbf)-1
	         xConteudo := If(aStruDbf[nCtd][DBS_TYPE] == "D", STOD(aDbfCria[x][nCtd]),aDbfCria[x][nCtd])
	         FieldPut(nCtd, xConteudo)
	     Next 
	     SAFTMP->AF_FILIAL := xFilial("SAF")			     
	   MsUnLock()
	Next

	dbSelectArea("SAF")
	dbSetOrder(1)
	cIndKey := IndexKey()

	dbSelectArea("SAFTMP")
	SAFTMP->(dbGotop())

	While SAFTMP->(! Eof())
		cChave := SAFTMP->&cIndKey

		dbSelectArea("SAF")
		If !dbSeek(xFilial("SAF")+cChave)
			//popular o registro
			Reclock("SAF", .T.)

			For nCtd := 1 TO FCOUNT()
				cCampo := FieldName(nCtd)
				nPosCpo := SAFTMP->(FieldPos(cCampo))
				If nPosCpo > 0
					FieldPut(nCtd, SAFTMP->(FieldGet(nPosCpo)))
				EndIf
			Next
            SAF->AF_FILIAL := xFilial("SAF")
			MsUnLock()
      
		EndIf    

		dbSelectArea("SAFTMP")
		dbSkip()

	End   

	dbSelectArea("SAFTMP")
	dbCloseArea()
	Ferase(cArqCpos+GetDBExtension())

	dbSelectArea("SAF")
	
	If !Empty(aDbfCriaSAE)
		//
		// estrutura da tabela SAE
		//
		aStruDbf := {}
		aAdd(aStruDbf,{ 'AE_COD'    , 'C', 003, 0})
		aAdd(aStruDbf,{ 'AE_TIPO'   , 'C', 001, 0})
		aAdd(aStruDbf,{ 'AE_CAMPO'  , 'C', 020, 0})
		aAdd(aStruDbf,{ 'AE_DESCCPO', 'C', 050, 0})
		aAdd(aStruDbf,{ 'AE_LINHA'  , 'N', 003, 0})
		aAdd(aStruDbf,{ 'AE_COLUNA' , 'N', 003, 0})
		aAdd(aStruDbf,{ 'AE_LINFIM' , 'N', 003, 0})		
		aAdd(aStruDbf,{ 'AE_COLFIM' , 'N', 003, 0})								
		aAdd(aStruDbf,{ 'AE_ALIAS'  , 'C', 005, 0})
		aAdd(aStruDbf,{ 'AE_ORDEM'  , 'C', 003, 0})
		aAdd(aStruDbf,{ 'AE_FILIAL' , 'C', 002, 0})
				
		cArqCpos := CriaTrab(aStruDbf)
		DbUseArea(.T.,,cArqCpos,'SAETMP',.F.,.F.)
		
		For x := 1 TO Len(aDbfCriaSAE)
		   RecLock("SAETMP",.T.)
		     For nCtd := 1 TO Len(aStruDbf)-1
		         xConteudo := If(aStruDbf[nCtd][DBS_TYPE] == "D", STOD(aDbfCriaSAE[x][nCtd]),aDbfCriaSAE[x][nCtd])
		         FieldPut(nCtd, xConteudo)
		     Next 
		     SAETMP->AE_FILIAL := xFilial("SAE")
		   MsUnLock()
		Next
	
		dbSelectArea("SAE")
		dbSetOrder(1)
		cIndKey := IndexKey()
	
		dbSelectArea("SAETMP")
		SAETMP->(dbGotop())
	
		While SAETMP->(! Eof())
			cChave := SAETMP->&cIndKey
	
			dbSelectArea("SAE")
			If !dbSeek(xFilial("SAE")+cChave)
				//popular o registro
				Reclock("SAE", .T.)
	
				For nCtd := 1 TO FCOUNT()
					cCampo := FieldName(nCtd)
					nPosCpo := SAETMP->(FieldPos(cCampo))
					If nPosCpo > 0
						FieldPut(nCtd, SAETMP->(FieldGet(nPosCpo)))
					EndIf
				Next
	            SAE->AE_FILIAL := xFilial("SAE")
				MsUnLock()
	      
			EndIf    
	
			dbSelectArea("SAETMP")
			dbSkip()
	
		EndDo
	
		dbSelectArea("SAETMP")
		dbCloseArea()
		Ferase(cArqCpos+GetDBExtension())
	
		dbSelectArea("SAE")	
	EndIf
	
EndIf		

restArea(aArea)

Return .T. 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Field_Orc     ºAutor  ³Daniel Matos       º Data ³  22.7.2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega o arrauy para ser populada a tabela SAF com os       º±±
±±º          ³ registros para o configurador de layout de impressao do      º±±
±±º          ³ orçamento                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Field_Orc( aDbfCria, aDbfCriaSAE )

aAdd(aDbfCria, {"4","1","LABEL_TITULO","LABEL TITULO","SC5","010",'"O R Ç A M E N T O"'})
aAdd(aDbfCria, {"4","1","LABEL_NUMERO_ORC","LABEL NUMERO ORC","SC5","020",'"Orçamento:"'})
aAdd(aDbfCria, {"4","1","LABEL_DATA_EMISSAO","LABEL DATA EMISSAO","SC5","030",'"Emissão:"'})
aAdd(aDbfCria, {"4","1","LABEL_CLASSIF_FISCAL","LABEL CLASSIF FISCAL","SC5","040","UPPER('CLASS. FISCAL:')"})
aAdd(aDbfCria, {"4","1","LABEL_EMITENTE_RAZAO","LABEL EMITENTE RAZAO SOCIAL","SC5","050",'"Razão Social:"'})
aAdd(aDbfCria, {"4","1","LABEL_EMITENTE_ENDER","LABEL EMITENTE ENDERECO","SC5","060",'"Endereço:"'})
aAdd(aDbfCria, {"4","1","LABEL_EMITENTE_MUNIC","LABEL EMITENTE MUNICIPIO","SC5","070",'"Cidade:"'})
aAdd(aDbfCria, {"4","1","LABEL_EMITENTE_UF","LABEL EMITENTE UF","SC5","080",'"UF:"'})
aAdd(aDbfCria, {"4","1","LABEL_EMITENTE_CEP","LABEL EMITENTE CEP","SC5","090","UPPER('CEP:')"})
aAdd(aDbfCria, {"4","1","LABEL_EMITENTE_FONE","LABEL EMITENTE FONE","SC5","100",'"TEL.:"'})
aAdd(aDbfCria, {"4","1","LABEL_EMITENTE_CNPJ","LABEL EMITENTE CNPJ","SC5","110",'"CNPJ/CPF:"'})
aAdd(aDbfCria, {"4","1","LABEL_EMITENTE_INSCR","LABEL EMITENTE INSCR ESTADUAL","SC5","120","UPPER('INSCR.EST.:')"})
aAdd(aDbfCria, {"4","1","NUMERO_ORC","NUMERO_ORC","SC5","130","SC5->C5_NUM"})
aAdd(aDbfCria, {"4","1","DATA_EMISSAO","DATA_EMISSAO","SC5","140","DTOC(SC5->C5_EMISSAO)"})
aAdd(aDbfCria, {"4","1","DESC_CLASSIF_FISCAL","DESCRIÇÃO CLASSIF FISCAL","SC5","150","CCFOPNFD"})
aAdd(aDbfCria, {"4","1","COD_CLASSIF_FISCAL","COD CLASSIF FISCAL","SC5","160","CCFOPNF"})
aAdd(aDbfCria, {"4","1","EMITENTE_RAZAO_SOC","EMITENTE RAZAO SOCIAL","SC5","170","ALLTRIM(ACADFIL[3][1][1])"})
aAdd(aDbfCria, {"4","1","EMITENTE_ENDERECO","EMITENTE ENDERECO","SC5","180","ALLTRIM(ACADFIL[3][1][3])+' - '+ALLTRIM(ACADFIL[3][1][9])"})
aAdd(aDbfCria, {"4","1","EMITENTE_MUNICIPIO","EMITENTE MUNICIPIO / UF","SC5","190","ALLTRIM(ACADFIL[3][1][7])+' / '+ALLTRIM(ACADFIL[3][1][8])"})
aAdd(aDbfCria, {"4","1","EMITENTE_UF","EMITENTE UF","SC5","200","ACADFIL[3][1][8]"})
aAdd(aDbfCria, {"4","1","EMITENTE_CEP","EMITENTE CEP","SC5","210","ACADFIL[3][1][10]"})
aAdd(aDbfCria, {"4","1","EMITENTE_FONE","EMITENTE FONE","SC5","220","ACADFIL[3][1][5]"})
aAdd(aDbfCria, {"4","1","EMITENTE_CNPJ","EMITENTE CNPJ","SC5","230","ACADFIL[3][1][4]"})
aAdd(aDbfCria, {"4","1","EMITENTE_INSCR_EST","EMITENTE INSCR ESTADUAL","SC5","240","ACADFIL[3][1][11]"})
aAdd(aDbfCria, {"4","1","LABEL_CODIGO_PRODUTO","LABEL CODIGO PRODUTO","SC6","250",'"Código"'})
aAdd(aDbfCria, {"4","1","LABEL_PRODUTO_DESCRI","LABEL PRODUTO DESCRICAO","SC6","260",'"Descrição"'})
aAdd(aDbfCria, {"4","1","LABEL_UNIDADE","LABEL UNIDADE","SC6","270",'"UM"'})
aAdd(aDbfCria, {"4","1","LABEL_QUANTIDADE","LABEL QUANTIDADE","SC6","280",'"Qtde"'})
aAdd(aDbfCria, {"4","1","LABEL_VALOR_UNITARIO","LABEL VALOR UNITARIO","SC6","290",'"Prc.Unit."'})
aAdd(aDbfCria, {"4","1","LABEL_VALOR_TOTAL","LABEL VALOR TOTAL","SC6","300",'"Prc.Total"'})
aAdd(aDbfCria, {"4","1","LABEL_ALIQUOTA_IPI","LABEL ALIQUOTA IPI","SC6","310",'"Aliq.IPI"'})
aAdd(aDbfCria, {"4","1","LABEL_ALIQUOTA_ICMS","LABEL ALIQUOTA ICMS","SC6","320",'"Aliq.ICMS"'})
aAdd(aDbfCria, {"4","1","LABEL_VALOR_IPI","LABEL VALOR IPI","SC6","330",'"Valor IPI"'})
aAdd(aDbfCria, {"4","1","FATURA_NUMERO","FATURA_NUMERO","SC5","340",""})
aAdd(aDbfCria, {"4","1","FATURA_DATA","FATURA DATA","SC5","350",""})
aAdd(aDbfCria, {"4","1","FATURA_VALOR","FATURA VALOR","SC5","360","V225"})
aAdd(aDbfCria, {"4","1","BOR_VERT_CAB","BORDA VERTICAL CABECALHO","","370","REPLICATE('|', 100)"})
aAdd(aDbfCria, {"4","1","LABEL_REMET_CEP","LABEL REMETENTE CEP","","380",'"CEP:"'})
aAdd(aDbfCria, {"4","1","LABEL_REMET_RAZ_SOCI","LABEL REMETENTE RAZAO SOCIAL","","390",'"RAZAO SOCIAL:"'})
aAdd(aDbfCria, {"4","1","LABEL_REMET_END","LABEL REMETENTE ENDERECO","","400",'"ENDERECO:"'})
aAdd(aDbfCria, {"4","1","LABEL_REMET_CIDADE","LABEL REMETENTE MUNICIPIO","","410",'"MUNICIPIO:"'})
aAdd(aDbfCria, {"4","1","LABEL_REMET_TEL","LABEL REMETENTE TELEFONE","","420","UPPER('TELEFONE:')"})
aAdd(aDbfCria, {"4","1","LABEL_REMET_CNPJ/CPF","LABEL REMETENTE CNPJ / CPF","","430",'"CNPJ/CPF:"'})
aAdd(aDbfCria, {"4","1","LABEL_INSC_ESTAD","LABEL REMETENTE INSCRICAO ESTADUAL","","440",'"INSC.ESTAD.:"'})
aAdd(aDbfCria, {"4","1","REMET_RAZAO_SOCIAL","REMETENTE RAZAO SOCIAL","","450","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_NOME')"})
aAdd(aDbfCria, {"4","1","REMET_ENDERECO","REMETENTE ENDERECO","","460","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_END')"})
aAdd(aDbfCria, {"4","1","REMET_MUNICIPIO","REMETENTE MUNICIPIO","","470","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_MUN')"})
aAdd(aDbfCria, {"4","1","REMET_UF","REMETENTE","","480","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_EST')"})
aAdd(aDbfCria, {"4","1","REMET_CEP","REMETENTE CEP","","490","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_CEP')"})
aAdd(aDbfCria, {"4","1","REMET_TEL","REMETENTE TELEFONE","","500","POSICIONE('SA1',1,SC5->C5_PESSOA,A1_FONE)"})
aAdd(aDbfCria, {"4","1","REMET_CNPJ/CPF","REMETENTE CNPJ / CPF","","510","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_CGC')"})
aAdd(aDbfCria, {"4","1","REMET_INSC_EST","REMETENTE INSRICAO ESTADUAL","","520","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_INSCR')"})
aAdd(aDbfCria, {"4","1","EMITENTE_FAX","EMITENTE FAX","","530","ACADFIL[3][1][12]"})
aAdd(aDbfCria, {"4","1","EMITENTE_EMAIL","EMITENTE E-MAIL","","540","ACADFIL[3][1][13]"})
aAdd(aDbfCria, {"4","1","LABEL_REMET_UF","LABEL REMETENTE UF","","550",'"UF:"'})
aAdd(aDbfCria, {"4","1","LABEL_EMITENTE_FAX","LABEL EMITENTE FAX","","560",'"FAX:"'})
aAdd(aDbfCria, {"4","1","LABEL_EMITENTE_EMAIL","LABEL EMITENTE EMAIL","","570",'"E-MAIL:"'})
aAdd(aDbfCria, {"4","1","SEP_VERT_CAB","SEPARADOR VERTICAL CABECALHO","","580","REPLICATE('|', 200)"})
aAdd(aDbfCria, {"4","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO","","590","REPLICATE('-', 200)"})
aAdd(aDbfCria, {"4","1","LABEL_ORCAMENTO","LABEL ORCAMENTO","","600",'"ORÇAMENTO: "'})
aAdd(aDbfCria, {"4","1","LABEL_EMISSAO","LABEL EMISSAO","","610",'"EMISSAO: "'})
aAdd(aDbfCria, {"4","1","LABEL_REM_CIDADE","LABEL REMETENTE CIDADE","","620",'"CIDADE:"'})
aAdd(aDbfCria, {"4","1","LABEL_REM_CPFCNPJ","LABEL REMETENTE CPF/CNPJ","","630",'"CNPJ/CPF:"'})
aAdd(aDbfCria, {"4","1","LABEL_FAT_CAB","LABEL FATURA CABECALHO","","640",'"FATURAS:"'})
aAdd(aDbfCria, {"4","1","LABEL_FAX_CAB","LABEL FAX CABECALHO","","650",'"FAX:"'})
aAdd(aDbfCria, {"4","1","LABEL_MAIL_CAB","LABEL EMAIL CABECALHO","","660",'"EMAIL: "'})
aAdd(aDbfCria, {"4","1","LABEL_NCM","LABEL NCM","","670",'"NCM"'})
aAdd(aDbfCria, {"4","2","CODIGO_PRODUTO","CODIGO PRODUTO","SC6","680","SC6->C6_CODPROD"})
aAdd(aDbfCria, {"4","2","PRODUTO_DESCRICAO","PRODUTO DESCRICAO","SC6","690","POSICIONE('SB1',1,SC6->C6_CODPROD,'B1_DESCRI')"})
aAdd(aDbfCria, {"4","2","PRODUTO_DESCRICAO_AU","PRODUTO_ ESCRICAO AUX","SC6","700","POSICIONE('SB1',1,SC6->C6_CODPROD,'B1_DESCRIAUX')"})
aAdd(aDbfCria, {"4","2","_NCM_IT","_NCM_IT","SC6","710","cCodNCM"})
aAdd(aDbfCria, {"4","2","UNIDADE","UNIDADE","SC6","720","ALLTRIM(POSICIONE('SB1',1,SC6->C6_CODPROD,'B1_CODUM'))"})
aAdd(aDbfCria, {"4","2","QUANTIDADE","QUANTIDADE","SC6","730","TRANSFORM(SC6->C6_QUANT, '@E 9999.99')"})
aAdd(aDbfCria, {"4","2","VALOR_UNITARIO","VALOR UNITARIO","SC6","740","TRANSFORM(SC6->C6_PRCUNI, '@E 999,999.99')"})
aAdd(aDbfCria, {"4","2","VALOR_TOTAL","VALOR TOTAL","SC6","750","TRANSFORM(SC6->C6_TOTAL, '@E 999,999.99')"})
aAdd(aDbfCria, {"4","2","ALIQUOTA_IPI","ALIQUOTA IPI","SC6","760","TRANSFORM(SC6->C6_IPI, '@E 99')"})
aAdd(aDbfCria, {"4","2","ALIQUOTA_ICMS","ALIQUOTA ICMS","SC6","770","TRANSFORM(SC6->C6_PICM, '@E 99')"})
aAdd(aDbfCria, {"4","2","VALOR_IPI","VALOR IPI","SC6","780","TRANSFORM(SC6->C6_VALIPI, '@E 999,999.99')"})
aAdd(aDbfCria, {"4","3","LABEL_IMPOSTO_BASE_I","LABEL IMPOSTO BASE ICMS","SC5","790",'"Base ICMS:"'})
aAdd(aDbfCria, {"4","3","LABEL_IMPOSTO_VALOR_","LABEL IMPOSTO VALOR ICMS","SC5","800",'"Valor ICMS:"'})
aAdd(aDbfCria, {"4","3","LABEL_IMPOSTO_BASE_I","LABEL IMPOSTO BASE ICMS RET","SC5","810",'"Base ICMS Retido:"'})
aAdd(aDbfCria, {"4","3","LABEL_IMPOSTO_VALOR_","LABEL IMPOSTO VALOR ICMS RET","SC5","820",'"Valor ICMS Retido:"'})
aAdd(aDbfCria, {"4","3","LABEL_VALOR_TOTAL_OR","LABEL VALOR TOTAL ORC","SC5","830",'"Valor Total:"'})
aAdd(aDbfCria, {"4","3","LABEL_VALOR_TOTAL_ME","LABEL VALOR TOTAL MERCADORIA","SC5","840",'"Valor Mercadorias:"'})
aAdd(aDbfCria, {"4","3","LABEL_VALOR_TOTAL_DE","LABEL VALOR TOTAL DESCONTO","SC5","850",'"Valor Desconto:"'})
aAdd(aDbfCria, {"4","3","LABEL_VALOR_TOTAL_FR","LABEL VALOR TOTAL FRETE","SC5","890",'"Valor Frete:"'})
aAdd(aDbfCria, {"4","3","LABEL_VALOR_TOTAL_IP","LABEL VALOR TOTAL IPI","SC5","900",'"Valor IPI:"'})
aAdd(aDbfCria, {"4","3","MENSAGEM_NOTA","MENSAGEM NOTA","SC5","910","SC5->C5_MENNOTA"})
aAdd(aDbfCria, {"4","3","VALOR_TOTAL_ORC","VALOR TOTAL ORC","SC5","920","TRANSFORM(SC5->C5_VALBRUT, '9,999,999.99')"})
aAdd(aDbfCria, {"4","3","IMPOSTO_BASE_ICMS","IMPOSTO BASE ICMS","SC5","930","TRANSFORM(SC5->C5_BASEICM, '@E 9,999,999.99')"})
aAdd(aDbfCria, {"4","3","IMPOSTO_VALOR_ICMS","IMPOSTO VALOR ICMS","SC5","940","TRANSFORM(SC5->C5_VALICM, '@E 9,999,999.99')"})
aAdd(aDbfCria, {"4","3","IMPOSTO_BASE_ICMS_RE","IMPOSTO BASE ICMS RET","SC5","950","TRANSFORM(SC5->C5_BRICMS, '@E 9,999,999.99')"})
aAdd(aDbfCria, {"4","3","IMPOSTO_VALOR_ICMS_R","IMPOSTO VALOR ICMS RET","SC5","960","TRANSFORM(SC5->C5_ICMSRET, '@E 9,999,999.99')"})
aAdd(aDbfCria, {"4","3","VALOR_TOTAL_MERCADOR","VALOR TOTAL MERCADORIA","SC5","970","TRANSFORM(SC5->C5_VALMERC, '9,999,999.99')"})
aAdd(aDbfCria, {"4","3","VALOR_TOTAL_DESCONTO","VALOR TOTAL DESCONTO","SC5","980","TRANSFORM(SC5->C5_VALDESC, '9,999,999.99')"})
aAdd(aDbfCria, {"4","3","VALOR_TOTAL_FRETE","VALOR TOTAL FRETE","SC5","990","TRANSFORM(SC5->C5_FRETE, '9,999,999.99')"})
aAdd(aDbfCria, {"4","3","VALOR_TOTAL_IPI","VALOR TOTAL IPI","SC5","1000","TRANSFORM(SC5->C5_VALIPI, '9,999,999.99')"})
aAdd(aDbfCria, {"4","3","SEP_VERT_ROD","SEPARADOR VERTICAL RODAPE","","1010","REPLICATE('|', 200)"})
aAdd(aDbfCria, {"4","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE","","1020","REPLICATE('-', 200)"})
aAdd(aDbfCria, {"4","3","LABEL_IMP_BAS_ICM_RE","LABEL IMPOSTO BASE ICMS RETIDO","","1030",'"BASE ICMS RETIDO: "'})
aAdd(aDbfCria, {"4","3","LABEL_VAL_IMP_ICMS_R","LABEL VALOR DO IMPOSTO ICMS RETIDO","","1040",'"VALOR ICMS RET: "'})
aAdd(aDbfCria, {"4","3","LABEL_ORCAMENTO_ROD","LABEL ORCAMENTO NO RODAPE","","1050",'"ORÇAMENTO: "'})
aAdd(aDbfCria, {"4","3","NUM_ORCAMENTO_ROD","NUMERO DO ORCAMENTO NO RODAPE","","1060","SC5->C5_NUM"})
aAdd(aDbfCria, {"4","3","LABEL_FAT_CAB","LABEL FATURA CABECALHO","","1070",'"FATURAS:"'})
aAdd(aDbfCria, {"4","3","LABEL_MEN_NOTA","LABEL MENSAGEM DA NOTA NO RODAPE","","1080",'"MENSAGEM DA NOTA:"'})
aAdd(aDbfCria, {"4","3","LABEL_NCM","LABEL DO NCM","","1090",'"NCM:"'})
aAdd(aDbfCria, {"4","3","_NCM_","NCM","","1100",""})

aAdd(aDbfCriaSAE, {"004","1","LABEL_TITULO","LABEL TITULO",2,55,2,80,"SC5","010"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_NUMERO_ORC","LABEL NUMERO ORC",0,0,0,0,"SC5","020"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_DATA_EMISSAO","LABEL DATA EMISSAO",0,0,0,0,"SC5","030"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_CLASSIF_FISCAL","LABEL CLASSIF FISCAL",12,2,12,17,"SC5","040"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_EMITENTE_CEP","LABEL EMITENTE CEP",5,67,5,70,"SC5","050"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_EMITENTE_FONE","LABEL EMITENTE FONE",7,33,7,37,"SC5","060"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_EMITENTE_CNPJ","LABEL EMITENTE CNPJ",6,35,6,43,"SC5","070"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_EMITENTE_INSCR","LABEL EMITENTE INSCR ESTADUAL",6,64,6,74,"SC5","080"})
aAdd(aDbfCriaSAE, {"004","1","NUMERO_ORC","NUMERO ORC",11,22,11,32,"SC5","090"})
aAdd(aDbfCriaSAE, {"004","1","DATA_EMISSAO","DATA EMISSAO",11,68,11,78,"SC5","100"})
aAdd(aDbfCriaSAE, {"004","1","DESC_CLASSIF_FISCAL","DESCRIÇÃO CLASSIF FISCAL",12,19,12,80,"SC5","110"})
aAdd(aDbfCriaSAE, {"004","1","COD_CLASSIF_FISCAL","COD CLASSIF FISCAL",12,83,12,90,"SC5","120"})
aAdd(aDbfCriaSAE, {"004","1","EMITENTE_RAZAO_SOC","EMITENTE RAZAO SOCIAL",3,52,3,75,"SC5","130"})
aAdd(aDbfCriaSAE, {"004","1","EMITENTE_ENDERECO","EMITENTE ENDERECO",4,41,4,91,"SC5","140"})
aAdd(aDbfCriaSAE, {"004","1","EMITENTE_MUNICIPIO","EMITENTE MUNICIPIO",5,47,5,67,"SC5","150"})
aAdd(aDbfCriaSAE, {"004","1","EMITENTE_CEP","EMITENTE CEP",5,71,5,83,"SC5","160"})
aAdd(aDbfCriaSAE, {"004","1","EMITENTE_FONE","EMITENTE FONE",7,39,7,51,"SC5","170"})
aAdd(aDbfCriaSAE, {"004","1","EMITENTE_CNPJ","EMITENTE CNPJ",6,44,6,64,"SC5","180"})
aAdd(aDbfCriaSAE, {"004","1","EMITENTE_INSCR_EST","EMITENTE INSCR ESTADUAL",6,75,6,88,"SC5","190"})
aAdd(aDbfCriaSAE, {"004","1","FATURA_NUMERO","FATURA NUMERO",21,2,24,12,"SC5","200"})
aAdd(aDbfCriaSAE, {"004","1","FATURA_DATA","FATURA DATA",21,14,24,24,"SC5","210"})
aAdd(aDbfCriaSAE, {"004","1","FATURA_VALOR","FATURA VALOR",21,26,24,36,"SC5","220"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_CODIGO_PRODUTO","LABEL CODIGO PRODUTO",25,2,25,11,"SC6","230"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_PRODUTO_DESCRI","LABEL PRODUTO DESCRICAO",25,13,25,43,"SC6","240"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_UNIDADE","LABEL UNIDADE",25,55,25,57,"SC6","250"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_QUANTIDADE","LABEL QUANTIDADE",25,62,25,66,"SC6","260"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_VALOR_UNITARIO","LABEL VALOR UNITARIO",25,72,25,78,"SC6","270"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_VALOR_TOTAL","LABEL VALOR TOTAL",25,82,25,92,"SC6","280"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_ALIQUOTA_IPI","LABEL ALIQUOTA IPI",25,94,25,103,"SC6","290"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_ALIQUOTA_ICMS","LABEL ALIQUOTA ICMS",25,105,25,113,"SC6","300"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_VALOR_IPI","LABEL VALOR IPI",25,115,25,124,"SC6","310"})
aAdd(aDbfCriaSAE, {"004","1","EMITENTE_EMAIL","EMITENTE E-MAIL",7,80,7,118,"","320"})
aAdd(aDbfCriaSAE, {"004","1","EMITENTE_FAX","EMITENTE FAX",7,58,7,70,"","330"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_INSC_ESTAD","LABEL REMETENTE INSCRICAO ESTADUAL",18,58,18,80,"","340"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_REMET_CEP","LABEL REMETENTE CEP",17,2,17,6,"","350"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_REMET_CIDADE","LABEL REMETENTE MUNICIPIO",16,2,16,9,"","360"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_REMET_END","LABEL REMETENTE ENDERECO",15,2,15,11,"","370"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_REMET_RAZ_SOCI","LABEL REMETENTE RAZAO SOCIAL",14,2,14,15,"","380"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_REMET_TEL","LABEL REMETENTE TELEFONE",17,58,17,80,"","390"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_REMET_UF","LABEL REMETENTE UF",16,58,16,70,"","400"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_EMITENTE_EMAIL","LABEL EMITENTE EMAIL",0,0,0,0,"","410"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_EMITENTE_FAX","LABEL EMITENTE FAX",0,0,0,0,"","420"})
aAdd(aDbfCriaSAE, {"004","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",9,2,9,129,"","430"})
aAdd(aDbfCriaSAE, {"004","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",1,2,1,129,"","440"})
aAdd(aDbfCriaSAE, {"004","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",24,2,24,129,"","450"})
aAdd(aDbfCriaSAE, {"004","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",19,2,19,129,"","460"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_PED_VEN","LABEL PEDIDO DE VENDA",11,2,11,20,"","470"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_EMISSAO","LABEL EMISSAO",11,58,11,67,"","480"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_REMET_CNPJ/CPF","LABEL REMETENTE CNPJ / CPF",18,2,18,12,"","490"})
aAdd(aDbfCriaSAE, {"004","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",26,2,26,129,"","500"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_FAT_CAB","LABEL FATURA CABECALHO",20,4,20,18,"","510"})
aAdd(aDbfCriaSAE, {"004","1","REMET_RAZAO_SOCIAL","REMETENTE RAZAO SOCIAL",14,16,14,25,"","520"})
aAdd(aDbfCriaSAE, {"004","1","REMET_ENDERECO","REMETENTE ENDERECO",15,16,15,66,"","530"})
aAdd(aDbfCriaSAE, {"004","1","REMET_MUNICIPIO","REMETENTE MUNICIPIO",16,16,16,46,"","540"})
aAdd(aDbfCriaSAE, {"004","1","REMET_CEP","REMETENTE CEP",17,16,17,25,"","550"})
aAdd(aDbfCriaSAE, {"004","1","REMET_CNPJ/CPF","REMETENTE CNPJ / CPF",18,16,18,38,"","560"})
aAdd(aDbfCriaSAE, {"004","1","REMET_TEL","REMETENTE TELEFONE",17,69,17,80,"","570"})
aAdd(aDbfCriaSAE, {"004","1","REMET_INSC_EST","REMETENTE INSRICAO ESTADUAL",18,69,18,80,"","580"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_FAX_CAB","LABEL FAX CABECALHO",7,53,7,57,"","590"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_MAIL_CAB","LABEL EMAIL CABECALHO",7,73,7,78,"","600"})
aAdd(aDbfCriaSAE, {"004","1","LABEL_NCM","LABEL NCM",25,49,25,53,"","610"})
aAdd(aDbfCriaSAE, {"004","2","CODIGO_PRODUTO","CODIGO PRODUTO",27,2,46,11,"SC6","620"})
aAdd(aDbfCriaSAE, {"004","2","PRODUTO_DESCRICAO","PRODUTO DESCRICAO",27,13,46,43,"SC6","630"})
aAdd(aDbfCriaSAE, {"004","2","PRODUTO_DESCRICAO_AU","PRODUTO DESCRICAO AUX",0,0,0,0,"SC6","640"})
aAdd(aDbfCriaSAE, {"004","2","_NCM_IT","_NCM_IT",27,49,46,53,"SC6","650"})
aAdd(aDbfCriaSAE, {"004","2","UNIDADE","UNIDADE",27,55,46,57,"SC6","660"})
aAdd(aDbfCriaSAE, {"004","2","QUANTIDADE","QUANTIDADE",27,59,46,66,"SC6","670"})
aAdd(aDbfCriaSAE, {"004","2","VALOR_UNITARIO","VALOR UNITARIO",27,68,46,78,"SC6","680"})
aAdd(aDbfCriaSAE, {"004","2","VALOR_TOTAL","VALOR TOTAL",27,80,46,92,"SC6","690"})
aAdd(aDbfCriaSAE, {"004","2","ALIQUOTA_IPI","ALIQUOTA IPI",27,100,46,102,"SC6","700"})
aAdd(aDbfCriaSAE, {"004","2","ALIQUOTA_ICMS","ALIQUOTA ICMS",27,111,46,113,"SC6","710"})
aAdd(aDbfCriaSAE, {"004","2","VALOR_IPI","VALOR IPI",27,115,46,124,"SC6","720"})
aAdd(aDbfCriaSAE, {"004","3","LABEL_VALOR_TOTAL_OR","LABEL VALOR TOTAL ORC",59,76,59,88,"SC5","730"})
aAdd(aDbfCriaSAE, {"004","3","LABEL_IMPOSTO_BASE_I","LABEL IMPOSTO BASE ICMS RET",54,4,54,21,"SC5","740"})
aAdd(aDbfCriaSAE, {"004","3","LABEL_IMPOSTO_VALOR_","LABEL IMPOSTO VALOR ICMS RET",54,70,54,84,"SC5","750"})
aAdd(aDbfCriaSAE, {"004","3","LABEL_VALOR_TOTAL_ME","LABEL VALOR TOTAL MERCADORIA",56,4,56,22,"SC5","760"})
aAdd(aDbfCriaSAE, {"004","3","LABEL_VALOR_TOTAL_DE","LABEL VALOR TOTAL DESCONTO",56,70,56,85,"SC5","770"})
aAdd(aDbfCriaSAE, {"004","3","LABEL_VALOR_TOTAL_FR","LABEL VALOR TOTAL FRETE",57,4,57,17,"SC5","780"})
aAdd(aDbfCriaSAE, {"004","3","LABEL_VALOR_TOTAL_IP","LABEL VALOR TOTAL IPI",58,4,58,14,"SC5","790"})
aAdd(aDbfCriaSAE, {"004","3","MENSAGEM_NOTA","MENSAGEM NOTA",52,4,52,100,"SC5","800"})
aAdd(aDbfCriaSAE, {"004","3","VALOR_TOTAL_ORC","VALOR TOTAL ORC",59,89,59,108,"SC5","810"})
aAdd(aDbfCriaSAE, {"004","3","IMPOSTO_BASE_ICMS","IMPOSTO BASE ICMS",54,23,54,45,"SC5","820"})
aAdd(aDbfCriaSAE, {"004","3","IMPOSTO_VALOR_ICMS","IMPOSTO VALOR ICMS",54,86,54,100,"SC5","830"})
aAdd(aDbfCriaSAE, {"004","3","IMPOSTO_BASE_ICMS_RE","IMPOSTO BASE ICMS RET",55,23,55,45,"SC5","840"})
aAdd(aDbfCriaSAE, {"004","3","IMPOSTO_VALOR_ICMS_R","IMPOSTO VALOR ICMS RET",55,86,55,100,"SC5","850"})
aAdd(aDbfCriaSAE, {"004","3","VALOR_TOTAL_MERCADOR","VALOR TOTAL MERCADORIA",56,23,56,45,"SC5","860"})
aAdd(aDbfCriaSAE, {"004","3","VALOR_TOTAL_DESCONTO","VALOR TOTAL DESCONTO",56,86,56,100,"SC5","870"})
aAdd(aDbfCriaSAE, {"004","3","VALOR_TOTAL_FRETE","VALOR TOTAL FRETE",57,23,57,45,"SC5","880"})
aAdd(aDbfCriaSAE, {"004","3","VALOR_TOTAL_IPI","VALOR TOTAL IPI",58,23,58,45,"SC5","890"})
aAdd(aDbfCriaSAE, {"004","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE",47,2,47,129,"","900"})
aAdd(aDbfCriaSAE, {"004","3","LABEL_IMP_BAS_ICM_RE","LABEL IMPOSTO BASE ICMS RETIDO",55,4,55,21,"","910"})
aAdd(aDbfCriaSAE, {"004","3","LABEL_VAL_IMP_ICMS_R","LABEL VALOR DO IMPOSTO ICMS RETIDO",55,70,55,84,"","920"})
aAdd(aDbfCriaSAE, {"004","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE",63,2,63,129,"","930"})
aAdd(aDbfCriaSAE, {"004","3","LABEL_ORCAMENTO_ROD","LABEL ORCAMENTO NO RODAPE",64,90,64,106,"","940"})
aAdd(aDbfCriaSAE, {"004","3","NUM_ORCAMENTO_ROD","NUMERO DO ORCAMENTO NO RODAPE",64,107,64,120,"","950"})
aAdd(aDbfCriaSAE, {"004","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE",65,2,65,129,"","960"})
aAdd(aDbfCriaSAE, {"004","3","LABEL_MEN_NOTA","LABEL MENSAGEM DA NOTA NO RODAPE",51,4,51,80,"","970"})
aAdd(aDbfCriaSAE, {"004","3","LABEL_NCM","LABEL DO NCM",60,4,60,9,"","980"})
aAdd(aDbfCriaSAE, {"004","3","_NCM_","NCM",60,11,62,80,"","990"})

Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Field_Pdv     ºAutor  ³Daniel Matos       º Data ³  11.9.2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega o arrauy para ser populada a tabela SAF com os       º±±
±±º          ³ registros para o configurador de layout de impressao do      º±±
±±º          ³ Pedido de Venda                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Field_Pdv( aDbfCria, aDbfCriaSAE )

aAdd(aDbfCria, {"5","1","LABEL_TITULO","LABEL TITULO","SC5","010",'"P E D I D O  D E  V E N D A"'})
aAdd(aDbfCria, {"5","1","LABEL_NUMERO_PDV","LABEL NUMERO PEDIDO VENDA","SC5","020",'"Pedido de Venda:"'})
aAdd(aDbfCria, {"5","1","LABEL_DATA_EMISSAO","LABEL DATA EMISSAO","SC5","030",'"Emissão:"'})
aAdd(aDbfCria, {"5","1","LABEL_CLASSIF_FISCAL","LABEL CLASSIF FISCAL","SC5","040","UPPER('CLASS. FISCAL:')"})
aAdd(aDbfCria, {"5","1","LABEL_EMITENTE_RAZAO","LABEL EMITENTE RAZAO SOCIAL","SC5","050",'"Razão Social:"'})
aAdd(aDbfCria, {"5","1","LABEL_EMITENTE_ENDER","LABEL EMITENTE ENDERECO","SC5","060",'"Endereço:"'})
aAdd(aDbfCria, {"5","1","LABEL_EMITENTE_MUNIC","LABEL EMITENTE MUNICIPIO","SC5","070",'"Cidade:"'})
aAdd(aDbfCria, {"5","1","LABEL_EMITENTE_UF","LABEL EMITENTE UF","SC5","080",'"UF:"'})
aAdd(aDbfCria, {"5","1","LABEL_EMITENTE_CEP","LABEL EMITENTE CEP","SC5","090","UPPER('CEP:')"})
aAdd(aDbfCria, {"5","1","LABEL_EMITENTE_FONE","LABEL EMITENTE FONE","SC5","100",'"TEL.:"'})
aAdd(aDbfCria, {"5","1","LABEL_EMITENTE_CNPJ","LABEL EMITENTE CNPJ","SC5","110",'"CNPJ/CPF:"'})
aAdd(aDbfCria, {"5","1","LABEL_EMITENTE_INSCR","LABEL EMITENTE INSCR EST","SC5","120","UPPER('INSCR.EST.:')"})
aAdd(aDbfCria, {"5","1","NUMERO_PDV","NUMERO PEDIDO DE VENDA","SC5","130","SC5->C5_NUM"})
aAdd(aDbfCria, {"5","1","DATA_EMISSAO","DATA EMISSAO","SC5","140","DTOC(SC5->C5_EMISSAO)"})
aAdd(aDbfCria, {"5","1","DESC_CLASSIF_FISCAL","DESCRIÇÃO CLASSIF FISCAL","SC5","150","CCFOPNFD"})
aAdd(aDbfCria, {"5","1","COD_CLASSIF_FISCAL","COD_CLASSIF_FISCAL","SC5","160","CCFOPNF"})
aAdd(aDbfCria, {"5","1","EMITENTE_RAZAO_SOC","EMITENTE RAZAO SOCIAL","SC5","170","ALLTRIM(ACADFIL[3][1][1])"})
aAdd(aDbfCria, {"5","1","EMITENTE_ENDERECO","EMITENTE ENDERECO","SC5","180","ALLTRIM(ACADFIL[3][1][3])+' - '+ALLTRIM(ACADFIL[3][1][9])"})
aAdd(aDbfCria, {"5","1","EMITENTE_MUNICIPIO","EMITENTE MUNICIPIO / UF","SC5","190","ALLTRIM(ACADFIL[3][1][7])+' / '+ALLTRIM(ACADFIL[3][1][8])"})
aAdd(aDbfCria, {"5","1","EMITENTE_UF","EMITENTE UF","SC5","200","ACADFIL[3][1][8]"})
aAdd(aDbfCria, {"5","1","EMITENTE_CEP","EMITENTE CEP","SC5","210","ACADFIL[3][1][10]"})
aAdd(aDbfCria, {"5","1","EMITENTE_FONE","EMITENTE FONE","SC5","220","ACADFIL[3][1][5]"})
aAdd(aDbfCria, {"5","1","EMITENTE_CNPJ","EMITENTE CNPJ","SC5","230","ACADFIL[3][1][4]"})
aAdd(aDbfCria, {"5","1","EMITENTE_INSCR_EST","EMITENTE INSCR ESTADUAL","SC5","240","ACADFIL[3][1][11]"})
aAdd(aDbfCria, {"5","1","LABEL_CODIGO_PRODUTO","LABEL CODIGO PRODUTO","SC6","250",'"Código"'})
aAdd(aDbfCria, {"5","1","LABEL_PRODUTO_DESCRI","LABEL PRODUTO DESCRICAO","SC6","260",'"Descrição"'})
aAdd(aDbfCria, {"5","1","LABEL_UNIDADE","LABEL UNIDADE","SC6","270",'"UM"'})
aAdd(aDbfCria, {"5","1","LABEL_QUANTIDADE","LABEL QUANTIDADE","SC6","280",'"Qtde"'})
aAdd(aDbfCria, {"5","1","LABEL_VALOR_UNITARIO","LABEL VALOR UNITARIO","SC6","290",'"Prc.Unit."'})
aAdd(aDbfCria, {"5","1","LABEL_VALOR_TOTAL","LABEL VALOR TOTAL","SC6","300",'"Prc.Total"'})
aAdd(aDbfCria, {"5","1","LABEL_ALIQUOTA_IPI","LABEL ALIQUOTA IPI","SC6","310",'"Aliq.IPI"'})
aAdd(aDbfCria, {"5","1","LABEL_ALIQUOTA_ICMS","LABEL ALIQUOTA ICMS","SC6","320",'"Aliq.ICMS"'})
aAdd(aDbfCria, {"5","1","LABEL_VALOR_IPI","LABEL VALOR IPI","SC6","330",'"Valor IPI"'})
aAdd(aDbfCria, {"5","1","FATURA_NUMERO","FATURA NUMERO","SC5","340",""})
aAdd(aDbfCria, {"5","1","FATURA_DATA","FATURA DATA","SC5","350",""})
aAdd(aDbfCria, {"5","1","FATURA_VALOR","FATURA VALOR","SC5","360","V225"})
aAdd(aDbfCria, {"5","1","BOR_VERT_CAB","BORDA VERTICAL CABECALHO","","370","REPLICATE('|', 100)"})
aAdd(aDbfCria, {"5","1","LABEL_REMET_CEP","LABEL REMETENTE CEP","","380",'"CEP:"'})
aAdd(aDbfCria, {"5","1","LABEL_REMET_RAZ_SOCI","LABEL REMETENTE RAZAO SOCIAL","","390",'"RAZAO SOCIAL:"'})
aAdd(aDbfCria, {"5","1","LABEL_REMET_END","LABEL REMETENTE ENDERECO","","400",'"ENDERECO:"'})
aAdd(aDbfCria, {"5","1","LABEL_REMET_CIDADE","LABEL REMETENTE MUNICIPIO","","410",'"MUNICIPIO:"'})
aAdd(aDbfCria, {"5","1","LABEL_REMET_TEL","LABEL REMETENTE TELEFONE","","420","UPPER('TELEFONE:')"})
aAdd(aDbfCria, {"5","1","LABEL_REMET_CNPJ/CPF","LABEL REMETENTE CNPJ / CPF","","430",'"CNPJ/CPF:"'})
aAdd(aDbfCria, {"5","1","LABEL_INSC_ESTAD","LABEL REMETENTE INSCRICAO ESTADUAL","","440",'"INSC.ESTAD.:"'})
aAdd(aDbfCria, {"5","1","REMET_RAZAO_SOCIAL","REMETENTE RAZAO SOCIAL","","450","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_NOME')"})
aAdd(aDbfCria, {"5","1","REMET_ENDERECO","REMETENTE ENDERECO","","460","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_END')"})
aAdd(aDbfCria, {"5","1","REMET_MUNICIPIO","REMETENTE MUNICIPIO","","470","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_MUN')"})
aAdd(aDbfCria, {"5","1","REMET_UF","REMETENTE","","480","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_EST')"})
aAdd(aDbfCria, {"5","1","REMET_CEP","REMETENTE CEP","","490","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_CEP')"})
aAdd(aDbfCria, {"5","1","REMET_TEL","REMETENTE TELEFONE","","500","POSICIONE('SA1',1,SC5->C5_PESSOA,A1_FONE)"})
aAdd(aDbfCria, {"5","1","REMET_CNPJ/CPF","REMETENTE CNPJ / CPF","","510","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_CGC')"})
aAdd(aDbfCria, {"5","1","REMET_INSC_EST","REMETENTE INSRICAO ESTADUAL","","520","POSICIONE('SA1',1,SC5->C5_PESSOA,'A1_INSCR')"})
aAdd(aDbfCria, {"5","1","EMITENTE_FAX","EMITENTE FAX","","530","ACADFIL[3][1][12]"})
aAdd(aDbfCria, {"5","1","EMITENTE_EMAIL","EMITENTE E-MAIL","","540","ACADFIL[3][1][13]"})
aAdd(aDbfCria, {"5","1","LABEL_REMET_UF","LABEL REMETENTE UF","","550",'"UF:"'})
aAdd(aDbfCria, {"5","1","LABEL_EMITENTE_FAX","LABEL EMITENTE FAX","","560",'"FAX:"'})
aAdd(aDbfCria, {"5","1","LABEL_EMITENTE_EMAIL","LABEL EMITENTE EMAIL","","570",'"E-MAIL:"'})
aAdd(aDbfCria, {"5","1","SEP_VERT_CAB","SEPARADOR VERTICAL CABECALHO","","580","REPLICATE('|', 200)"})
aAdd(aDbfCria, {"5","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO","","590","REPLICATE('-', 200)"})
aAdd(aDbfCria, {"5","1","LABEL_PED_VENDA","LABEL PEDIDO DE VENDA","","600",'"PEDIDO VENDA: "'})
aAdd(aDbfCria, {"5","1","LABEL_EMISSAO","LABEL EMISSAO","","610",'"EMISSAO: "'})
aAdd(aDbfCria, {"5","1","LABEL_REM_CIDADE","LABEL REMETENTE CIDADE","","620",'"CIDADE:"'})
aAdd(aDbfCria, {"5","1","LABEL_REM_CPFCNPJ","LABEL REMETENTE CPF/CNPJ","","630",'"CNPJ/CPF:"'})
aAdd(aDbfCria, {"5","1","LABEL_FAT_CAB","LABEL FATURA CABECALHO","","640",'"FATURAS:"'})
aAdd(aDbfCria, {"5","1","LABEL_FAX_CAB","LABEL FAX CABECALHO","","650",'"FAX:"'})
aAdd(aDbfCria, {"5","1","LABEL_MAIL_CAB","LABEL EMAIL CABECALHO","","660",'"EMAIL: "'})
aAdd(aDbfCria, {"5","1","LABEL_NCM","LABEL NCM","","670",'"NCM"'})
aAdd(aDbfCria, {"5","2","CODIGO_PRODUTO","CODIGO PRODUTO","SC6","680","SC6->C6_CODPROD"})
aAdd(aDbfCria, {"5","2","PRODUTO_DESCRICAO","PRODUTO DESCRICAO","SC6","690","POSICIONE('SB1',1,SC6->C6_CODPROD,'B1_DESCRI')"})
aAdd(aDbfCria, {"5","2","PRODUTO_DESCRICAO_AU","PRODUTO DESCRICAO AUX","SC6","700","POSICIONE('SB1',1,SC6->C6_CODPROD,'B1_DESCRIAUX')"})
aAdd(aDbfCria, {"5","2","_NCM_IT","_NCM_IT","SC6","710","cCodNCM"})
aAdd(aDbfCria, {"5","2","UNIDADE","UNIDADE","SC6","720","ALLTRIM(POSICIONE('SB1',1,SC6->C6_CODPROD,'B1_CODUM'))"})
aAdd(aDbfCria, {"5","2","QUANTIDADE","QUANTIDADE","SC6","730","TRANSFORM(SC6->C6_QUANT, '@E 9999.99')"})
aAdd(aDbfCria, {"5","2","VALOR_UNITARIO","VALOR UNITARIO","SC6","740","TRANSFORM(SC6->C6_PRCUNI, '@E 999,999.99')"})
aAdd(aDbfCria, {"5","2","VALOR_TOTAL","VALOR TOTAL","SC6","750","TRANSFORM(SC6->C6_TOTAL, '@E 999,999.99')"})
aAdd(aDbfCria, {"5","2","ALIQUOTA_IPI","ALIQUOTA IPI","SC6","760","TRANSFORM(SC6->C6_IPI, '@E 99')"})
aAdd(aDbfCria, {"5","2","ALIQUOTA_ICMS","ALIQUOTA ICMS","SC6","770","TRANSFORM(SC6->C6_PICM, '@E 99')"})
aAdd(aDbfCria, {"5","2","VALOR_IPI","VALOR IPI","SC6","780","TRANSFORM(SC6->C6_VALIPI, '@E 999,999.99')"})
aAdd(aDbfCria, {"5","3","LABEL_IMPOSTO_BASE_I","LABEL IMPOSTO BASE ICMS","SC5","790",'"Base ICMS:"'})
aAdd(aDbfCria, {"5","3","LABEL_IMPOSTO_VALOR_","LABEL IMPOSTO VALOR ICMS","SC5","800",'"Valor ICMS:"'})
aAdd(aDbfCria, {"5","3","LABEL_IMPOSTO_BASE_I","LABEL IMPOSTO BASE ICMS RET","SC5","810",'"Base ICMS Retido:"'})
aAdd(aDbfCria, {"5","3","LABEL_IMPOSTO_VALOR_","LABEL IMPOSTO VALOR ICMS RET","SC5","820",'"Valor ICMS Retido:"'})
aAdd(aDbfCria, {"5","3","LABEL_VALOR_TOTAL_OR","LABEL VALOR TOTAL ORCAMENTO","SC5","830",'"Valor Total:"'})
aAdd(aDbfCria, {"5","3","LABEL_VALOR_TOTAL_ME","LABEL VALOR TOTAL MERCADORIA","SC5","840",'"Valor Mercadorias:"'})
aAdd(aDbfCria, {"5","3","LABEL_VALOR_TOTAL_DE","LABEL VALOR TOTAL DESCONTO","SC5","850",'"Valor Desconto:"'})
aAdd(aDbfCria, {"5","3","LABEL_VALOR_TOTAL_FR","LABEL VALOR TOTAL FRETE","SC5","860",'"Valor Frete:"'})
aAdd(aDbfCria, {"5","3","LABEL_VALOR_TOTAL_IP","LABEL VALOR TOTAL IPI","SC5","870",'"Valor IPI:"'})
aAdd(aDbfCria, {"5","3","MENSAGEM_NOTA","MENSAGEM DA NOTA","SC5","880","SC5->C5_MENNOTA"})
aAdd(aDbfCria, {"5","3","VALOR_TOTAL_ORC","VALOR TOTAL ORC","SC5","890","TRANSFORM(SC5->C5_VALBRUT, '9,999,999.99')"})
aAdd(aDbfCria, {"5","3","IMPOSTO_BASE_ICMS","IMPOSTO BASE ICMS","SC5","900","TRANSFORM(SC5->C5_BASEICM, '@E 9,999,999.99')"})
aAdd(aDbfCria, {"5","3","IMPOSTO_VALOR_ICMS","IMPOSTO VALOR ICMS","SC5","910","TRANSFORM(SC5->C5_VALICM, '@E 9,999,999.99')"})
aAdd(aDbfCria, {"5","3","IMPOSTO_BASE_ICMS_RE","IMPOSTO BASE ICMS RET","SC5","920","TRANSFORM(SC5->C5_BRICMS, '@E 9,999,999.99')"})
aAdd(aDbfCria, {"5","3","IMPOSTO_VALOR_ICMS_R","IMPOSTO VALOR ICMS RET","SC5","930","TRANSFORM(SC5->C5_ICMSRET, '@E 9,999,999.99')"})
aAdd(aDbfCria, {"5","3","VALOR_TOTAL_MERCADOR","VALOR TOTAL MERCADORIA","SC5","940","TRANSFORM(SC5->C5_VALMERC, '9,999,999.99')"})
aAdd(aDbfCria, {"5","3","VALOR_TOTAL_DESCONTO","VALOR TOTAL DESCONTO","SC5","950","TRANSFORM(SC5->C5_VALDESC, '9,999,999.99')"})
aAdd(aDbfCria, {"5","3","VALOR_TOTAL_FRETE","VALOR TOTAL FRETE","SC5","960","TRANSFORM(SC5->C5_FRETE, '9,999,999.99')"})
aAdd(aDbfCria, {"5","3","VALOR_TOTAL_IPI","VALOR TOTAL IPI","SC5","970","TRANSFORM(SC5->C5_VALIPI, '9,999,999.99')"})
aAdd(aDbfCria, {"5","3","SEP_VERT_ROD","SEPARADOR VERTICAL RODAPE","","980","REPLICATE('|', 200)"})
aAdd(aDbfCria, {"5","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE","","990","REPLICATE('-', 200)"})
aAdd(aDbfCria, {"5","3","LABEL_IMP_BAS_ICM_RE","LABEL IMPOSTO BASE ICMS RETIDO","","1000",'"BASE ICMS RETIDO: "'})
aAdd(aDbfCria, {"5","3","LABEL_VAL_IMP_ICMS_R","LABEL VALOR DO IMPOSTO ICMS RETIDO","","1010",'"VALOR ICMS RET: "'})
aAdd(aDbfCria, {"5","3","LABEL_PDV_VENDA_ROD","LABEL PEDIDO DE VENDA NO RODAPE","","1020",'"PEDIDO DE VENDA: "'})
aAdd(aDbfCria, {"5","3","NUM_PDV_VENDA_ROD","NUMERO DO PEDIDO DE VENDA NO RODAPE","","1030","SC5->C5_NUM"})
aAdd(aDbfCria, {"5","3","LABEL_FAT_CAB","LABEL FATURA CABECALHO","","1040",'"FATURAS:"'})
aAdd(aDbfCria, {"5","3","LABEL_MEN_NOTA","LABEL MENSAGEM DA NOTA NO RODAPE","","1050",'"MENSAGEM DA NOTA:"'})
aAdd(aDbfCria, {"5","3","LABEL_NCM","LABEL DO NCM","","1060",'"NCM:"'})
aAdd(aDbfCria, {"5","3","_NCM_","NCM","","1070",""})

aAdd(aDbfCriaSAE, {"005","1","LABEL_TITULO","LABEL TITULO",2,50,2,80,"SC5","010"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_NUMERO_PDV","LABEL NUMERO PEDIDO VENDA",0,0,0,0,"SC5","020"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_DATA_EMISSAO","LABEL DATA EMISSAO",0,0,0,0,"SC5","030"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_CLASSIF_FISCAL","LABEL CLASSIF FISCAL",12,2,12,17,"SC5","040"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_EMITENTE_CEP","LABEL EMITENTE CEP",5,67,5,70,"SC5","050"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_EMITENTE_FONE","LABEL EMITENTE FONE",7,33,7,37,"SC5","060"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_EMITENTE_CNPJ","LABEL EMITENTE CNPJ",6,35,6,43,"SC5","070"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_EMITENTE_INSCR","LABEL EMITENTE INSCR_EST",6,64,6,74,"SC5","080"})
aAdd(aDbfCriaSAE, {"005","1","NUMERO_PDV","NUMERO PEDIDO VENDA",11,22,11,32,"SC5","090"})
aAdd(aDbfCriaSAE, {"005","1","DATA_EMISSAO","DATA EMISSAO",11,68,11,78,"SC5","100"})
aAdd(aDbfCriaSAE, {"005","1","DESC_CLASSIF_FISCAL","DESCRIÇÃO CLASSIF FISCAL",12,19,12,80,"SC5","110"})
aAdd(aDbfCriaSAE, {"005","1","COD_CLASSIF_FISCAL","COD CLASSIF FISCAL",12,83,12,90,"SC5","120"})
aAdd(aDbfCriaSAE, {"005","1","EMITENTE_RAZAO_SOC","EMITENTE RAZAO SOC",3,52,3,75,"SC5","130"})
aAdd(aDbfCriaSAE, {"005","1","EMITENTE_ENDERECO","EMITENTE ENDERECO",4,41,4,91,"SC5","140"})
aAdd(aDbfCriaSAE, {"005","1","EMITENTE_MUNICIPIO","EMITENTE MUNICIPIO",5,47,5,67,"SC5","150"})
aAdd(aDbfCriaSAE, {"005","1","EMITENTE_CEP","EMITENTE CEP",5,71,5,83,"SC5","160"})
aAdd(aDbfCriaSAE, {"005","1","EMITENTE_FONE","EMITENTE FONE",7,39,7,51,"SC5","170"})
aAdd(aDbfCriaSAE, {"005","1","EMITENTE_CNPJ","EMITENTE CNPJ",6,44,6,64,"SC5","180"})
aAdd(aDbfCriaSAE, {"005","1","EMITENTE_INSCR_EST","EMITENTE INSCR ESTADUAL",6,75,6,88,"SC5","190"})
aAdd(aDbfCriaSAE, {"005","1","FATURA_NUMERO","FATURA NUMERO",21,2,24,12,"SC5","200"})
aAdd(aDbfCriaSAE, {"005","1","FATURA_DATA","FATURA DATA",21,14,24,24,"SC5","210"})
aAdd(aDbfCriaSAE, {"005","1","FATURA_VALOR","FATURA VALOR",21,26,24,36,"SC5","220"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_CODIGO_PRODUTO","LABEL CODIGO PRODUTO",25,2,25,11,"SC6","230"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_PRODUTO_DESCRI","LABEL PRODUTO DESCRICAO",25,13,25,43,"SC6","240"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_UNIDADE","LABEL UNIDADE",25,55,25,57,"SC6","250"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_QUANTIDADE","LABEL QUANTIDADE",25,62,25,66,"SC6","260"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_VALOR_UNITARIO","LABEL VALOR UNITARIO",25,72,25,78,"SC6","270"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_VALOR_TOTAL","LABEL VALOR TOTAL",25,82,25,92,"SC6","280"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_ALIQUOTA_IPI","LABEL ALIQUOTA IPI",25,94,25,103,"SC6","290"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_ALIQUOTA_ICMS","LABEL ALIQUOTA ICMS",25,105,25,113,"SC6","300"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_VALOR_IPI","LABEL VALOR IPI",25,115,25,124,"SC6","310"})
aAdd(aDbfCriaSAE, {"005","1","EMITENTE_EMAIL","EMITENTE E-MAIL",7,80,7,118,"","320"})
aAdd(aDbfCriaSAE, {"005","1","EMITENTE_FAX","EMITENTE FAX",7,58,7,70,"","330"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_INSC_ESTAD","LABEL REMETENTE INSCRICAO ESTADUAL",18,58,18,80,"","340"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_REMET_CEP","LABEL REMETENTE CEP",17,2,17,6,"","350"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_REMET_CIDADE","LABEL REMETENTE MUNICIPIO",16,2,16,9,"","360"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_REMET_END","LABEL REMETENTE ENDERECO",15,2,15,11,"","370"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_REMET_RAZ_SOCI","LABEL REMETENTE RAZAO SOCIAL",14,2,14,15,"","380"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_REMET_TEL","LABEL REMETENTE TELEFONE",17,58,17,80,"","390"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_REMET_UF","LABEL REMETENTE UF",16,58,16,70,"","400"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_EMITENTE_EMAIL","LABEL EMITENTE EMAIL",0,0,0,0,"","410"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_EMITENTE_FAX","LABEL EMITENTE FAX",0,0,0,0,"","420"})
aAdd(aDbfCriaSAE, {"005","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",9,2,9,129,"","430"})
aAdd(aDbfCriaSAE, {"005","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",1,2,1,129,"","440"})
aAdd(aDbfCriaSAE, {"005","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",24,2,24,129,"","450"})
aAdd(aDbfCriaSAE, {"005","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",19,2,19,129,"","460"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_PED_VEN","LABEL PEDIDO DE VENDA",11,2,11,20,"","470"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_EMISSAO","LABEL EMISSAO",11,58,11,67,"","480"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_REMET_CNPJ/CPF","LABEL REMETENTE CNPJ / CPF",18,2,18,12,"","490"})
aAdd(aDbfCriaSAE, {"005","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",26,2,26,129,"","500"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_FAT_CAB","LABEL FATURA CABECALHO",20,4,20,18,"","510"})
aAdd(aDbfCriaSAE, {"005","1","REMET_RAZAO_SOCIAL","REMETENTE RAZAO SOCIAL",14,16,14,25,"","520"})
aAdd(aDbfCriaSAE, {"005","1","REMET_ENDERECO","REMETENTE ENDERECO",15,16,15,66,"","530"})
aAdd(aDbfCriaSAE, {"005","1","REMET_MUNICIPIO","REMETENTE MUNICIPIO",16,16,16,46,"","540"})
aAdd(aDbfCriaSAE, {"005","1","REMET_CEP","REMETENTE CEP",17,16,17,25,"","550"})
aAdd(aDbfCriaSAE, {"005","1","REMET_CNPJ/CPF","REMETENTE CNPJ / CPF",18,16,18,38,"","560"})
aAdd(aDbfCriaSAE, {"005","1","REMET_TEL","REMETENTE TELEFONE",17,69,17,80,"","570"})
aAdd(aDbfCriaSAE, {"005","1","REMET_INSC_EST","REMETENTE INSRICAO ESTADUAL",18,69,18,80,"","580"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_FAX_CAB","LABEL FAX CABECALHO",7,53,7,57,"","590"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_MAIL_CAB","LABEL EMAIL CABECALHO",7,73,7,78,"","600"})
aAdd(aDbfCriaSAE, {"005","1","LABEL_NCM","LABEL NCM",25,49,25,53,"","610"})
aAdd(aDbfCriaSAE, {"005","2","CODIGO_PRODUTO","CODIGO PRODUTO",27,2,46,11,"SC6","620"})
aAdd(aDbfCriaSAE, {"005","2","PRODUTO_DESCRICAO","PRODUTO DESCRICAO",27,13,46,43,"SC6","630"})
aAdd(aDbfCriaSAE, {"005","2","PRODUTO_DESCRICAO_AU","PRODUTO DESCRICAO AUX",0,0,0,0,"SC6","640"})
aAdd(aDbfCriaSAE, {"005","2","_NCM_IT","_NCM_IT",27,49,46,53,"SC6","650"})
aAdd(aDbfCriaSAE, {"005","2","UNIDADE","UNIDADE",27,55,46,57,"SC6","660"})
aAdd(aDbfCriaSAE, {"005","2","QUANTIDADE","QUANTIDADE",27,59,46,66,"SC6","670"})
aAdd(aDbfCriaSAE, {"005","2","VALOR_UNITARIO","VALOR UNITARIO",27,68,46,78,"SC6","680"})
aAdd(aDbfCriaSAE, {"005","2","VALOR_TOTAL","VALOR TOTAL",27,80,46,92,"SC6","690"})
aAdd(aDbfCriaSAE, {"005","2","ALIQUOTA_IPI","ALIQUOTA IPI",27,100,46,102,"SC6","700"})
aAdd(aDbfCriaSAE, {"005","2","ALIQUOTA_ICMS","ALIQUOTA ICMS",27,111,46,113,"SC6","710"})
aAdd(aDbfCriaSAE, {"005","2","VALOR_IPI","VALOR IPI",27,115,46,124,"SC6","720"})
aAdd(aDbfCriaSAE, {"005","3","LABEL_VALOR_TOTAL_OR","LABEL VALOR TOTAL ORC",59,76,59,88,"SC5","730"})
aAdd(aDbfCriaSAE, {"005","3","LABEL_IMPOSTO_BASE_I","LABEL IMPOSTO BASE ICMS RET",54,4,54,21,"SC5","740"})
aAdd(aDbfCriaSAE, {"005","3","LABEL_IMPOSTO_VALOR_","LABEL IMPOSTO VALOR ICMS RET",54,70,54,84,"SC5","750"})
aAdd(aDbfCriaSAE, {"005","3","LABEL_VALOR_TOTAL_ME","LABEL VALOR TOTAL MERCADORIA",56,4,56,22,"SC5","760"})
aAdd(aDbfCriaSAE, {"005","3","LABEL_VALOR_TOTAL_DE","LABEL VALOR TOTAL DESCONTO",56,70,56,85,"SC5","770"})
aAdd(aDbfCriaSAE, {"005","3","LABEL_VALOR_TOTAL_FR","LABEL VALOR TOTAL FRETE",57,4,57,17,"SC5","780"})
aAdd(aDbfCriaSAE, {"005","3","LABEL_VALOR_TOTAL_IP","LABEL VALOR TOTAL IPI",58,4,58,14,"SC5","790"})
aAdd(aDbfCriaSAE, {"005","3","MENSAGEM_NOTA","MENSAGEM NOTA",52,4,52,100,"SC5","800"})
aAdd(aDbfCriaSAE, {"005","3","VALOR_TOTAL_ORC","VALOR TOTAL ORC",59,89,59,108,"SC5","810"})
aAdd(aDbfCriaSAE, {"005","3","IMPOSTO_BASE_ICMS","IMPOSTO BASE ICMS",54,23,54,45,"SC5","820"})
aAdd(aDbfCriaSAE, {"005","3","IMPOSTO_VALOR_ICMS","IMPOSTO VALOR ICMS",54,86,54,100,"SC5","830"})
aAdd(aDbfCriaSAE, {"005","3","IMPOSTO_BASE_ICMS_RE","IMPOSTO BASE ICMS_RET",55,23,55,45,"SC5","840"})
aAdd(aDbfCriaSAE, {"005","3","IMPOSTO_VALOR_ICMS_R","IMPOSTO VALOR ICMS_RET",55,86,55,100,"SC5","850"})
aAdd(aDbfCriaSAE, {"005","3","VALOR_TOTAL_MERCADOR","VALOR TOTAL MERCADORIA",56,23,56,45,"SC5","860"})
aAdd(aDbfCriaSAE, {"005","3","VALOR_TOTAL_DESCONTO","VALOR TOTAL DESCONTO",56,86,56,100,"SC5","870"})
aAdd(aDbfCriaSAE, {"005","3","VALOR_TOTAL_FRETE","VALOR TOTAL FRETE",57,23,57,45,"SC5","880"})
aAdd(aDbfCriaSAE, {"005","3","VALOR_TOTAL_IPI","VALOR TOTAL IPI",58,23,58,45,"SC5","890"})
aAdd(aDbfCriaSAE, {"005","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE",47,2,47,129,"","900"})
aAdd(aDbfCriaSAE, {"005","3","LABEL_IMP_BAS_ICM_RE","LABEL IMPOSTO BASE ICMS RETIDO",55,4,55,21,"","910"})
aAdd(aDbfCriaSAE, {"005","3","LABEL_VAL_IMP_ICMS_R","LABEL VALOR DO IMPOSTO ICMS RETIDO",55,70,55,84,"","920"})
aAdd(aDbfCriaSAE, {"005","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE",63,2,63,129,"","930"})
aAdd(aDbfCriaSAE, {"005","3","LABEL_PED_VEND_ROD","LABEL PEDIDO DE VENDA NO ORCAMENTO",64,90,64,106,"","940"})
aAdd(aDbfCriaSAE, {"005","3","NM_PED_VEND_ROD","NUMERO DO PEDIDO DE VENDA NO RODAPE",64,107,64,120,"","950"})
aAdd(aDbfCriaSAE, {"005","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE",65,2,65,129,"","960"})
aAdd(aDbfCriaSAE, {"005","3","LABEL_MEN_NOTA","LABEL MENSAGEM DA NOTA NO RODAPE",51,4,51,80,"","970"})
aAdd(aDbfCriaSAE, {"005","3","LABEL_NCM","LABEL DO NCM",60,4,60,9,"","980"})
aAdd(aDbfCriaSAE, {"005","3","_NCM_","NCM",60,11,62,80,"","990"})

Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Field_Pdc     ºAutor  ³Daniel Matos       º Data ³  16.9.2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega o arrauy para ser populada a tabela SAF com os       º±±
±±º          ³ registros para o configurador de layout de impressao do      º±±
±±º          ³ Pedido de Compra                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Field_Pdc( aDbfCria, aDbfCriaSAE )

aAdd(aDbfCria, {"6","1","LABEL_TITULO","LABEL TITULO","","010",'"P E D I D O   D E   C O M P R A S"'})
aAdd(aDbfCria, {"6","1","LABEL_EMITENTE_CEP","LABEL EMITENTE CEP","SC7","020","UPPER('CEP:')"})
aAdd(aDbfCria, {"6","1","LABEL_EMITENTE_FONE","LABEL EMITENTE FONE","SC7","030",'"TEL.:"'})
aAdd(aDbfCria, {"6","1","LABEL_EMITENTE_CNPJ","LABEL EMITENTE CNPJ","SC7","040",'"CNPJ/CPF:"'})
aAdd(aDbfCria, {"6","1","LABEL_EMITENTE_INSCR","LABEL EMITENTE INSCR ESTADUAL","SC7","050","UPPER('INSCR.EST.:')"})
aAdd(aDbfCria, {"6","1","NUMERO_PDC","NUMERO PDC","SC7","060","SC7->C7_NUM"})
aAdd(aDbfCria, {"6","1","EMITENTE_RAZAO_SOC","EMITENTE RAZAO SOCIAL","SC7","070","ALLTRIM(ACADFIL[3][1][1])"})
aAdd(aDbfCria, {"6","1","EMITENTE_ENDERECO","EMITENTE ENDERECO","SC7","080","ACADFIL[3][1][3]"})
aAdd(aDbfCria, {"6","1","EMITENTE_MUNICIPIO","EMITENTE MUNICIPIO / UF","SC7","090","ALLTRIM(ACADFIL[3][1][7]) + '/' + ALLTRIM(ACADFIL[3][1][8])"})
aAdd(aDbfCria, {"6","1","EMITENTE_CEP","EMITENTE CEP","SC7","100","ACADFIL[3][1][10]"})
aAdd(aDbfCria, {"6","1","EMITENTE_FONE","EMITENTE FONE","SC7","110","ALLTRIM(ACADFIL[3][1][5])"})
aAdd(aDbfCria, {"6","1","EMITENTE_CNPJ","EMITENTE CNPJ","SC7","120","ACADFIL[3][1][4]"})
aAdd(aDbfCria, {"6","1","EMITENTE_INSCR_EST","EMITENTE INSCR ESTADUAL","SC7","130","ACADFIL[3][1][11]"})
aAdd(aDbfCria, {"6","1","LABEL_CODIGO_PRODUTO","LABEL CODIGO PRODUTO","SC8","140","CAPITAL('CODIGO')"})
aAdd(aDbfCria, {"6","1","LABEL_PRODUTO_DESCRI","LABEL PRODUTO DESCRICAO","SC8","150","CAPITAL('DESCRICAO DO MATERIAL')"})
aAdd(aDbfCria, {"6","1","LABEL_UNIDADE","LABEL UNIDADE","SC8","160",'"UM"'})
aAdd(aDbfCria, {"6","1","LABEL_QUANTIDADE","LABEL QUANTIDADE","SC8","170","CAPITAL('QUANTIDADE')"})
aAdd(aDbfCria, {"6","1","LABEL_VALOR_UNITARIO","LABEL VALOR UNITARIO","SC8","180","CAPITAL('VALOR UNITARIO')"})
aAdd(aDbfCria, {"6","1","LABEL_VALOR_TOTAL","LABEL VALOR TOTAL","SC8","190","CAPITAL('VALOR TOTAL')"})
aAdd(aDbfCria, {"6","1","LABEL_ENTREGA","LABEL ENTREGA","SC8","200","CAPITAL('ENTREGA')"})
aAdd(aDbfCria, {"6","1","LABEL_SOLICITACAO","LABEL SOLICITACAO","SC8","210","CAPITAL('SOLICT. COMPRA')"})
aAdd(aDbfCria, {"6","1","LABEL_REMET_CNPJ/CPF","LABEL REMETENTE CNPJ / CPF","","220","'CNPJ/CPF:'"})
aAdd(aDbfCria, {"6","1","LABEL_INSC_ESTAD","LABEL REMETENTE INSCRICAO ESTADUAL","","230","'I.E.:'"})
aAdd(aDbfCria, {"6","1","REMET_RAZAO_SOCIAL","REMETENTE RAZAO SOCIAL","","240","POSICIONE('SA1',1,SC7->C7_PESSOA,'A1_NOME')"})
aAdd(aDbfCria, {"6","1","REMET_ENDERECO","REMETENTE ENDERECO","","250","POSICIONE('SA1',1,SC7->C7_PESSOA,'A1_END')"})
aAdd(aDbfCria, {"6","1","REMET_CEP","REMETENTE CEP","","260","POSICIONE('SA1',1,SC7->C7_PESSOA,'A1_CEP')"})
aAdd(aDbfCria, {"6","1","REMET_TEL","REMETENTE TELEFONE","","270","POSICIONE('SA1',1,SC7->C7_PESSOA,A1_FONE)"})
aAdd(aDbfCria, {"6","1","REMET_CNPJ/CPF","REMETENTE CNPJ / CPF","","280","POSICIONE('SA1',1,SC7->C7_PESSOA,'A1_CGC')"})
aAdd(aDbfCria, {"6","1","REMET_INSC_EST","REMETENTE INSRICAO ESTADUAL","","290","POSICIONE('SA1',1,SC7->C7_PESSOA,'A1_INSCR')"})
aAdd(aDbfCria, {"6","1","EMITENTE_FAX","EMITENTE FAX","","300","ALLTRIM(ACADFIL[3][1][12])"})
aAdd(aDbfCria, {"6","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO","","310","REPLICATE('-', 200)"})
aAdd(aDbfCria, {"6","1","REMETENTE_RAZAO_SOC","RAZAO SOCIAL DO REMETENTE","SF2","150","POSICIONE('SA1',1,SF2->F2_PESSOA,'A1_NOME')"})
aAdd(aDbfCria, {"6","1","LABEL_PRODUTO_DESCRI","LABEL PRODUTO DESCRICAO","SC8","250",'"Descrição"'})
aAdd(aDbfCria, {"6","1","LABEL_QUANTIDADE","LABEL QUANTIDADE","SC8","270",'"Qtde"'})
aAdd(aDbfCria, {"6","1","LABEL_VALOR_TOTAL","LABEL VALOR TOTAL","SC8","290",'"Prc.Total"'})
aAdd(aDbfCria, {"6","1","LABEL_TEL_REMETENTE","LABEL TEL.: REMETENTE","","330",'"TEL.:"'})
aAdd(aDbfCria, {"6","1","TEL_REMET","TELEFONE DO REMETENTE","","340","POSICIONE('SA1',1,SC7->C7_PESSOA,'A1_FONE')"})
aAdd(aDbfCria, {"6","1","LAB_NUM_PED","LABEL NUM PEDIDO","","350",'"Nº. PEDIDO:"+SC7->C7_NUMPED"'})
aAdd(aDbfCria, {"6","1","LABEL_CONT_EMITENTE","LABEL CONTATO EMITENTE","","360",'"CONTATO: "'})
aAdd(aDbfCria, {"6","1","CONTATO_EMITENTE","CONTATO EMITENTE","","370","SC7->C7_CONTATO"})
aAdd(aDbfCria, {"6","1","DADOS_GERAIS_END_REM","DADOS GERAIS DO ENDERECO DO REMETENTE","","380","ALLTRIM(POSICIONE('SA1',1,SC7->C7_PESSOA,'A1_MUN'))+' /'+ALLTRIM(POSICIONE('SA1',1,SC7->C7_PESSOA,'A1_EST')) +' CEP:' + ALLTRIM(POSICIONE('SA1',1,SC7->C7_PESSOA,'A1_CEP'))"})
aAdd(aDbfCria, {"6","1","LBL_FAX_CABECALHO","LABEL FAX CABECALHO","","390",'"FAX.:"'})
aAdd(aDbfCria, {"6","2","CODIGO_PRODUTO","CODIGO_PRODUTO","SC8","400","SC8->C8_CODPROD"})
aAdd(aDbfCria, {"6","2","PRODUTO_DESCRICAO","PRODUTO DESCRICAO","SC8","410","POSICIONE('SB1',1,SC8->C8_CODPROD,'B1_DESCRI')"})
aAdd(aDbfCria, {"6","2","UNIDADE","UNIDADE","SC8","420","ALLTRIM(POSICIONE('SB1',1,SC8->C8_CODPROD,'B1_CODUM'))"})
aAdd(aDbfCria, {"6","2","QUANTIDADE","QUANTIDADE","SC8","430","TRANSFORM(SC8->C8_QUANT, '@E 9999.99')"})
aAdd(aDbfCria, {"6","2","VALOR_UNITARIO","VALOR_UNITARIO","SC8","440","TRANSFORM(SC8->C8_PRCUNI, '@E 999,999.99')"})
aAdd(aDbfCria, {"6","2","VALOR_TOTAL","VALOR_TOTAL","SC8","450","TRANSFORM(SC8->C8_TOTAL, '@E 999,999.99')"})
aAdd(aDbfCria, {"6","2","DATA_ENTREGA","DATA ENTREGA","SC8","460","DTOC(SC8->C8_DATPRF)"})
aAdd(aDbfCria, {"6","2","NUMERO_SOLICITACAO","NUMERO SOLICITACAO","SC8","470","SC8->C8_NUMSC"})
aAdd(aDbfCria, {"6","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE","","480","REPLICATE('-', 200)"})
aAdd(aDbfCria, {"6","3","LABEL_LOC_ENTREGA","LABEL LOCAL DE ENTREGA","","490","CAPITAL('LOCAL DE ENTREGA:')"})
aAdd(aDbfCria, {"6","3","LOCAL_ENTREGA","LOCAL DE ENTREGA","","500","(CENDERENT)"})
aAdd(aDbfCria, {"6","3","BAIRRO_RODAPE","BAIRRO RODAPE","","510","ALLTRIM(CBAIRROENT)+ ' - ' +ALLTRIM(CCIDENT)+ ' /' + ALLTRIM(CESTADOENT)"})
aAdd(aDbfCria, {"6","3","CEP_RODAPE","CEP RODAPE","","520",'"CEP: "'})
aAdd(aDbfCria, {"6","3","CEP_V_RODAPE","CEP V RODAPE","","530","ALLTRIM(CCEPENT)"})
aAdd(aDbfCria, {"6","3","LABEL_COBRANCA","LABEL COBRANCA","","540","CAPITAL('LOCAL DE COBRANCA: ')"})
aAdd(aDbfCria, {"6","3","COB_ENDERECO","COBRANCA ENDERECO","","550","ALLTRIM(CENDERCOB)"})
aAdd(aDbfCria, {"6","3","BAI_COBRANCA","BAIRRO CABRANCA","","560","ALLTRIM(CBAIRROCOB)+ ' - ' +ALLTRIM(CCIDCOB)+ ' /' + ALLTRIM(CESTADOCOB)"})
aAdd(aDbfCria, {"6","3","COB_CEP","CEP COBRANCA","","570","ALLTRIM(CCEPCOB)"})
aAdd(aDbfCria, {"6","3","LABEL_COND_PAG_ROD","LABEL CONDICAO DE PAGAMENTO RODAPE","","580","CAPITAL('CONDICAO DE PAGTO.:')"})
aAdd(aDbfCria, {"6","3","COND_PAG","CONDICAO DE PAGAMENTO RODAPE","","590","POSICIONE('SE6',1,SC7->C7_COND,'E6_DESCRI')"})
aAdd(aDbfCria, {"6","3","LABEL_DATA_EMI_RODAPE","LABEL DATA EMISSAO RODAPE","","600","CAPITAL('DATA DE EMISSAO:')"})
aAdd(aDbfCria, {"6","3","DATA_EMISSAO_ROD","DATA DE EMISSAO RODAPE","","610","DTOC(SC7->C7_EMISSAO)"})
aAdd(aDbfCria, {"6","3","LABEL_TOT_MERCA","LABEL TOTAL DE MERCADORIAS","","620","CAPITAL('TOTAL DAS MERCADORIAS:')"})
aAdd(aDbfCria, {"6","3","TOTAIS_MERC","TOTAIS DE MERCADORIAS","","630","TRANSFORM(AVALTOTPROD[1][1], '@E 999,999,999.99')"})
aAdd(aDbfCria, {"6","3","LABEL_OBSE_ROD","LABEL OBSERVACOES RODAPE","","640","CAPITAL('OBSERVACOES')"})
aAdd(aDbfCria, {"6","3","LABEL_ATENCAO","LABEL ATENCAO","","650","CAPITAL('NOTA: SO ACEITAREMOS A MERCADORIA SE NA SUA NOTA FISCAL CONSTAR O NUMERO DO NOSSO PEDIDO DE COMPRA.')"})
aAdd(aDbfCria, {"6","3","OBS_ITEMS","OBSERVACOES DOS ITEMS","","660","SUBSTR(COBSITE,3,129)"})

aAdd(aDbfCriaSAE, {"006","1","LABEL_EMITENTE_CEP","LABEL EMITENTE CEP",4,3,4,8,"SC7","010"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_EMITENTE_FONE","LABEL EMITENTE FONE",4,20,4,25,"SC7","020"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_EMITENTE_CNPJ","LABEL EMITENTE CNPJ",5,3,5,13,"SC7","030"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_EMITENTE_INSCR","LABEL EMITENTE INSCR ESTADUAL",6,3,6,16,"SC7","040"})
aAdd(aDbfCriaSAE, {"006","1","NUMERO_PDC","NUMERO PDC",4,116,4,121,"SC7","050"})
aAdd(aDbfCriaSAE, {"006","1","EMITENTE_RAZAO_SOC","EMITENTE RAZAO SOCIAL",2,3,2,70,"SC7","060"})
aAdd(aDbfCriaSAE, {"006","1","EMITENTE_CEP","EMITENTE CEP",4,8,4,20,"SC7","070"})
aAdd(aDbfCriaSAE, {"006","1","EMITENTE_FONE","EMITENTE FONE",4,25,4,40,"SC7","080"})
aAdd(aDbfCriaSAE, {"006","1","EMITENTE_CNPJ","EMITENTE CNPJ",5,14,5,32,"SC7","090"})
aAdd(aDbfCriaSAE, {"006","1","EMITENTE_INSCR_EST","EMITENTE INSCR ESTADUAL",6,16,6,35,"SC7","100"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_CODIGO_PRODUTO","LABEL CODIGO PRODUTO",10,2,10,11,"SC8","110"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_PRODUTO_DESCRI","LABEL PRODUTO DESCRICAO",10,13,10,43,"SC8","120"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_UNIDADE","LABEL UNIDADE",10,55,10,60,"SC8","130"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_QUANTIDADE","LABEL QUANTIDADE",10,61,10,71,"SC8","140"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_VALOR_UNITARIO","LABEL VALOR UNITARIO",10,72,10,86,"SC8","150"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_VALOR_TOTAL","LABEL VALOR TOTAL",10,90,10,103,"SC8","160"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_ENTREGA","LABEL ENTREGA",10,103,10,112,"SC8","170"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_SOLICITACAO","LABEL SOLICITACAO",10,113,10,128,"SC8","180"})
aAdd(aDbfCriaSAE, {"006","1","EMITENTE_FAX","EMITENTE FAX",4,45,4,55,"","190"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_INSC_ESTAD","LABEL REMETENTE INSCRICAO ESTADUAL",7,93,7,99,"","200"})
aAdd(aDbfCriaSAE, {"006","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",9,2,9,129,"","210"})
aAdd(aDbfCriaSAE, {"006","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",1,2,1,129,"","220"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_PED_VEN","LABEL PEDIDO DE VENDA",11,2,11,20,"","230"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_REMET_CNPJ/CPF","LABEL REMETENTE CNPJ / CPF",7,65,9,75,"","240"})
aAdd(aDbfCriaSAE, {"006","1","SEP_HOR_CAB","SEPARA HORIZONTAL CABECALHO",11,2,11,129,"","250"})
aAdd(aDbfCriaSAE, {"006","1","REMET_RAZAO_SOCIAL","REMETENTE RAZAO SOCIAL",4,65,4,110,"","260"})
aAdd(aDbfCriaSAE, {"006","1","REMET_ENDERECO","REMETENTE ENDERECO",5,65,5,115,"","270"})
aAdd(aDbfCriaSAE, {"006","1","REMET_CNPJ/CPF","REMETENTE CNPJ / CPF",7,74,7,91,"","280"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_TITULO","LABEL TITULO",2,65,2,100,"","290"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_TEL_REMETENTE","LABEL TEL.: REMETENTE",8,65,8,69,"","300"})
aAdd(aDbfCriaSAE, {"006","1","REMET_INSC_EST","REMETENTE INSRICAO ESTADUAL",7,99,7,121,"","310"})
aAdd(aDbfCriaSAE, {"006","1","TEL_REMET","TELEFONE DO REMETENTE",8,70,8,88,"","320"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_PED_VENDA","LABEL PEDIDO DE VENDA",2,100,2,108,"","330"})
aAdd(aDbfCriaSAE, {"006","1","LAB_NUM_PED","LABEL NUM PEDIDO",2,110,2,128,"","340"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_CONT_EMITENTE","LABEL CONTATO EMITENTE",8,90,8,99,"","350"})
aAdd(aDbfCriaSAE, {"006","1","CONTATO_EMITENTE","CONTATO EMITENTE",8,100,8,115,"","360"})
aAdd(aDbfCriaSAE, {"006","1","DADOS_GERAIS_END_REM","DADOS GERAIS DO ENDERECO DO REMETENTE",6,65,6,120,"","370"})
aAdd(aDbfCriaSAE, {"006","1","LABEL_FAX_CAB","LABEL FAX CABECALHO",4,40,4,44,"","380"})
aAdd(aDbfCriaSAE, {"006","2","CODIGO_PRODUTO","CODIGO PRODUTO",12,2,55,11,"SC8","390"})
aAdd(aDbfCriaSAE, {"006","2","PRODUTO_DESCRICAO","PRODUTO DESCRICAO",12,13,55,43,"SC8","400"})
aAdd(aDbfCriaSAE, {"006","2","UNIDADE","UNIDADE",12,55,55,57,"SC8","410"})
aAdd(aDbfCriaSAE, {"006","2","QUANTIDADE","QUANTIDADE",12,62,55,72,"SC8","420"})
aAdd(aDbfCriaSAE, {"006","2","VALOR_UNITARIO","VALOR UNITARIO",12,73,55,85,"SC8","430"})
aAdd(aDbfCriaSAE, {"006","2","VALOR_TOTAL","VALOR TOTAL",12,90,55,107,"SC8","440"})
aAdd(aDbfCriaSAE, {"006","2","DATA_ENTREGA","DATA ENTREGA",12,102,55,112,"SC8","450"})
aAdd(aDbfCriaSAE, {"006","2","NUMERO_SOLICITACAO","NUMERO SOLICITACAO",12,113,55,128,"SC8","460"})
aAdd(aDbfCriaSAE, {"006","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE",56,2,56,129,"","470"})
aAdd(aDbfCriaSAE, {"006","3","LABEL_LOC_ENTREGA","LABEL LOCAL DE ENTREGA",57,3,57,21,"","480"})
aAdd(aDbfCriaSAE, {"006","3","LOCAL_ENTREGA","LOCAL DE ENTREGA",57,22,57,60,"","490"})
aAdd(aDbfCriaSAE, {"006","3","BAIRRO_RODAPE","BAIRRO RODAPE",58,3,58,60,"","500"})
aAdd(aDbfCriaSAE, {"006","3","CEP_RODAPE","CEP RODAPE",59,3,59,8,"","510"})
aAdd(aDbfCriaSAE, {"006","3","CEP_V_RODAPE","CEP V RODAPE",59,8,59,19,"","520"})
aAdd(aDbfCriaSAE, {"006","3","LABEL_COBRANCA","LABEL COBRANCA",57,70,57,89,"","530"})
aAdd(aDbfCriaSAE, {"006","3","COB_ENDERECO","COBRANCA ENDERECO",57,89,57,128,"","540"})
aAdd(aDbfCriaSAE, {"006","3","BAI_COBRANCA","BAIRRO CABRANCA",58,70,58,128,"","550"})
aAdd(aDbfCriaSAE, {"006","3","CEP_RODAPE","CEP RODAPE",59,70,59,77,"","560"})
aAdd(aDbfCriaSAE, {"006","3","COB_CEP","CEP COBRANCA",59,77,59,88,"","570"})
aAdd(aDbfCriaSAE, {"006","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE",60,2,60,129,"","580"})
aAdd(aDbfCriaSAE, {"006","3","LABEL_COND_PAG_ROD","LABEL CONDICAO DE PAGAMENTO RODAPE",61,3,61,22,"","590"})
aAdd(aDbfCriaSAE, {"006","3","COND_PAG","CONDICAO DE PAGAMENTO RODAPE",62,14,62,22,"","600"})
aAdd(aDbfCriaSAE, {"006","3","LABEL_DATA_EMI_RODAPE","LABEL DATA EMISSAO RODAPE",61,40,61,60,"","610"})
aAdd(aDbfCriaSAE, {"006","3","DATA_EMISSAO_ROD","DATA DE EMISSAO RODAPE",62,48,62,60,"","620"})
aAdd(aDbfCriaSAE, {"006","3","LABEL_TOT_MERCA","LABEL TOTAL DE MERCADORIAS",61,90,61,120,"","630"})
aAdd(aDbfCriaSAE, {"006","3","TOTAIS_MERC","TOTAIS DE MERCADORIAS",62,98,62,120,"","640"})
aAdd(aDbfCriaSAE, {"006","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE",63,2,63,129,"","650"})
aAdd(aDbfCriaSAE, {"006","3","LABEL_OBSE_ROD","LABEL OBSERVACOES RODAPE",64,3,64,75,"","660"})
aAdd(aDbfCriaSAE, {"006","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE",66,2,66,129,"","670"})
aAdd(aDbfCriaSAE, {"006","3","LABEL_ATENCAO","LABEL ATENCAO",67,3,67,120,"","680"})
aAdd(aDbfCriaSAE, {"006","3","SEP_HOR_ROD","SEPARADOR HORIZONTAL RODAPE",68,2,68,129,"","690"})
aAdd(aDbfCriaSAE, {"006","3","OBS_ITEMS","OBSERVACOES DOS ITEMS",65,3,65,129,"","700"})

Return .T.




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Field_NFSaida(ºAutor  ³Reynaldo Miyashita º Data ³ 22.12.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega o arrauy para ser populada a tabela SAF com os       º±±
±±º          ³ registros para o configurador de layout de impressao da nota º±±
±±º          ³ fiscal de saida                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Field_NFSaida( aDbfCria )

	// registros com os campos para o layout da nota fiscal de saida 
	aAdd(aDbfCria, {'1','1',STR0002,STR0073,'SF2','010','"X"'} )
	aAdd(aDbfCria, {'1','1',STR0003,STR0074,'SF2','020','""'} )
	aAdd(aDbfCria, {'1','1',STR0004,STR0075,'SF2','030','SF2->F2_DOC'} )
	aAdd(aDbfCria, {'1','1',STR0005,STR0076,'SF2','040','""'} )
	aAdd(aDbfCria, {'1','1',STR0006,STR0077,'SF2','050','""'} )
	aAdd(aDbfCria, {'1','1',STR0007,STR0078,'SF2','060','""'} )
	aAdd(aDbfCria, {'1','1',STR0008,STR0079,'SF2','070','""'} )
	aAdd(aDbfCria, {'1','1',STR0009,STR0080,'SF2','080','""'} )
	aAdd(aDbfCria, {'1','1',STR0010,STR0081,'SF2','090','""'} )
	aAdd(aDbfCria, {'1','1',STR0011,STR0082,'SF2','095','""'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'1','1',STR0012,STR0083,'SF2','100','""'} )
	Else 
	   aAdd(aDbfCria, {'1','1',STR0145+cLabelDoc,cLabelDoc+STR0146,'SF2','100','""'} )	  //'EMITENTE_'###' DO EMITENTE'      
	EndIf   
	aAdd(aDbfCria, {'1','1',STR0013,STR0084,'SF2','110','SF4->F4_DESCRI'} )
	aAdd(aDbfCria, {'1','1',STR0014,STR0085,'SF2','120','SD2->D2_CFOP'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'1','1',STR0015,STR0086,'SF2','130','""'} )	   
	   aAdd(aDbfCria, {'1','1',STR0016,STR0087,'SF2','140','SA1->A1_INSCR'} )
	EndIf   
	aAdd(aDbfCria, {'1','1',STR0017,STR0088,'SF2','145','DTOC(SF2->F2_EMISSAO)'} )
	aAdd(aDbfCria, {'1','1',STR0018,STR0089,'SF2','150','POSICIONE("SA1",1,SF2->F2_PESSOA, "A1_NOME")'} )
	aAdd(aDbfCria, {'1','1',STR0019,STR0090,'SF2','155','""'} )
	aAdd(aDbfCria, {'1','1',STR0020,STR0091,'SF2','156','""'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'1','1',STR0021,STR0092,'SF2','160','SA1->A1_CGC'} )
	Else 
	   aAdd(aDbfCria, {'1','1',STR0147+cLabelDoc,cLabelDoc+STR0148,'SF2','160','SA1->A1_CGC'} ) //'REMETENTE_'###' DO REMETENTE'      
	EndIf   
	aAdd(aDbfCria, {'1','1',STR0022,STR0093,'SF2','170','SA1->A1_END'} )
	aAdd(aDbfCria, {'1','1',STR0023,STR0094,'SF2','180','SA1->A1_BAIRRO'} )
	aAdd(aDbfCria, {'1','1',STR0024,STR0095,'SF2','190','SA1->A1_CEP'} )
	aAdd(aDbfCria, {'1','1',STR0025,STR0096,'SF2','200','SA1->A1_MUN'} )
	aAdd(aDbfCria, {'1','1',STR0026,STR0097,'SF2','210','SA1->A1_FONE'} )
	aAdd(aDbfCria, {'1','1',STR0027,STR0098,'SF2','220','SA1->A1_EST'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'1','1',STR0028,STR0099,'SF2','230','""'} )
	EndIf   
	aAdd(aDbfCria, {'1','1',STR0029,STR0100,'SF2','240','""'} )
	aAdd(aDbfCria, {'1','2',STR0030,STR0101,'SD2','250','SD2->D2_CODPROD'} )
	aAdd(aDbfCria, {'1','2',STR0031,STR0102,'SD2','260','POSICIONE("SB1",1,SD2->D2_CODPROD,"B1_DESCRI")'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'1','2',STR0032,STR0103,'SD2','270','LERNCM(SD2->D2_CODPROD, ANCM)'} )
	   aAdd(aDbfCria, {'1','2',STR0033,STR0104,'SD2','280','SD2->D2_CLASFIS'} )	   
	EndIf   
	aAdd(aDbfCria, {'1','2',STR0034,STR0105,'SD2','290','SD2->D2_CODUM'} )
	aAdd(aDbfCria, {'1','2',STR0035,STR0106,'SD2','300','TRANSFORM(SD2->D2_QUANT, "9999999.99")'} )
	aAdd(aDbfCria, {'1','2',STR0036,STR0107,'SD2','310','TRANSFORM(SD2->D2_PRCUNI, "@E 999,999,999.99")'} )
	aAdd(aDbfCria, {'1','2',STR0037,STR0108,'SD2','320','TRANSFORM(SD2->D2_TOTAL, "@E 999,999,999.99")'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'1','2',STR0038,STR0109,'SD2','330','TRANSFORM(SD2->D2_PICM, "999.99")'} )
	   aAdd(aDbfCria, {'1','2',STR0039,STR0110,'SD2','340','TRANSFORM(SD2->D2_IPI, "999.99")'} )
	   aAdd(aDbfCria, {'1','2',STR0040,STR0111,'SD2','350','TRANSFORM(SD2->D2_VALIPI, "@E 999,999,999.99")'} )
	   aAdd(aDbfCria, {'1','3',STR0041,STR0112,'SF2','365','TRANSFORM(SF2->F2_BASEICM, "@E 999,999,999.99")'} )
	   aAdd(aDbfCria, {'1','3',STR0042,STR0113,'SF2','370','TRANSFORM(SF2->F2_VALICM, "@E 999,999,999.99")'} )
	   aAdd(aDbfCria, {'1','3',STR0043,STR0114,'SF2','380','TRANSFORM(SF2->F2_BRICMS, "@E 999,999,999.99")'} )
	   aAdd(aDbfCria, {'1','3',STR0044,STR0115,'SF2','390','TRANSFORM(SF2->F2_ICMSRET, "@E 999,999,999.99")'} )
	EndIf   
	aAdd(aDbfCria, {'1','3',STR0045,STR0116,'SF2','400','TRANSFORM(SF2->F2_VALMERC, "@E 999,999,999.99")'} )
	aAdd(aDbfCria, {'1','3',STR0046,STR0117,'SF2','410','TRANSFORM(SF2->F2_FRETE, "@E 999,999,999.99")'} )
	aAdd(aDbfCria, {'1','3',STR0047,STR0118,'SF2','420','TRANSFORM(0,"@E 999,999.99")'} )
	aAdd(aDbfCria, {'1','3',STR0048,STR0119,'SF2','430','TRANSFORM(SF2->F2_DESPESA, "@E 999,999,999.99")'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'1','3',STR0049,STR0120,'SF2','440','TRANSFORM(SF2->F2_VALIPI, "@E 999,999,999.99")'} )
	EndIf   
	aAdd(aDbfCria, {'1','3',STR0050,STR0121,'SF2','450','TRANSFORM(SF2->F2_VALBRUT, "@E 999,999,999.99")'} )
	aAdd(aDbfCria, {'1','3',STR0051,STR0122,'SF2','460','POSICIONE("SA1",1,SF2->F2_TRANSP, "A1_NOME")'} )
	aAdd(aDbfCria, {'1','3',STR0052,STR0123,'SF2','470','"FOB"'} )
	aAdd(aDbfCria, {'1','3',STR0053,STR0124,'SF2','480','""'} )
	aAdd(aDbfCria, {'1','3',STR0054,STR0125,'SF2','490','""'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'1','3',STR0055,STR0126,'SF2','500','""'} )
	Else 
	   aAdd(aDbfCria, {'1','3',STR0149+cLabelDoc,cLabelDoc+STR0150,'SF2','500','""'} )  //'TRANSP_'###' DA TRANSPORTADORA'   
	EndIf   
	aAdd(aDbfCria, {'1','3',STR0056,STR0127,'SF2','510','""'} )
	aAdd(aDbfCria, {'1','3',STR0057,STR0128,'SF2','520','""'} )
	aAdd(aDbfCria, {'1','3',STR0058,STR0129,'SF2','530','""'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'1','3',STR0059,STR0130,'SF2','540','""'} )
	EndIf   
	aAdd(aDbfCria, {'1','3',STR0060,STR0131,'SF2','550','TRANSFORM(SF2->F2_QTDVOL, "99999")'} )
	aAdd(aDbfCria, {'1','3',STR0061,STR0132,'SF2','560','SF2->F2_ESPVOL'} )
	aAdd(aDbfCria, {'1','3',STR0062,STR0133,'SF2','570','SF2->F2_MARCA'} )
	aAdd(aDbfCria, {'1','3',STR0063,STR0134,'SF2','580','""'} )
	aAdd(aDbfCria, {'1','3',STR0064,STR0135,'SF2','590','TRANSFORM(SF2->F2_PESLIQ, "9999999.99")'} )
	aAdd(aDbfCria, {'1','3',STR0065,STR0136,'SF2','600','TRANSFORM(SF2->F2_PESBRUT, "9999999.99")'} )
	aAdd(aDbfCria, {'1','3',STR0066,STR0137,'SF2','610','""'} )
	aAdd(aDbfCria, {'1','3',STR0067,STR0138,'SF2','620','""'} )
	aAdd(aDbfCria, {'1','3',STR0068,STR0139,'SF2','630','SF2->F2_DOC+"/"+SF2->F2_SERIE'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'1','3',STR0069,STR0140,'','640','"CLASSIFICACAO FISCAL"'} )
	EndIf   
	aAdd(aDbfCria, {'1','3',STR0070,STR0141,'SF2','360','SUBS(SF2->F2_MENNOTA,1, 150)'} )
	aAdd(aDbfCria, {'1','3',STR0071,STR0142,'SF2','361','SUBS(SF2->F2_MENNOTA,151,150)'} )
	aAdd(aDbfCria, {'1','3',STR0072,STR0143,'SF2','362','SUBS(SF2->F2_MENNOTA,301,150)'} )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Field_NFEntrada ºAutor  ³Fabio Alves Silva  º Data ³06.12.2006º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega o arrauy para ser populada a tabela SAF com os       º±±
±±º          ³ registros para o configurador de layout de impressao da nota º±±
±±º          ³ fiscal de entrada                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Field_NFEntrada( aDbfCria )

	// registros com os campos para o layout da nota fiscal de saida 
	aAdd(aDbfCria, {'2','1',STR0002,STR0073,'SF1','010','"X"'} )
	aAdd(aDbfCria, {'2','1',STR0003,STR0074,'SF1','020','""'} )
	aAdd(aDbfCria, {'2','1',STR0004,STR0075,'SF1','030','SF1->F1_DOC'} )
	aAdd(aDbfCria, {'2','1',STR0005,STR0076,'SF1','040','POSICIONE("SA1",1,SF1->F1_PESSOA, "A1_NOME")'} )
	aAdd(aDbfCria, {'2','1',STR0006,STR0077,'SF1','050','SA1->A1_END'} )
	aAdd(aDbfCria, {'2','1',STR0007,STR0078,'SF1','060','SA1->A1_BAIRRO'} )
	aAdd(aDbfCria, {'2','1',STR0008,STR0079,'SF1','070','SA1->A1_MUN'} )
	aAdd(aDbfCria, {'2','1',STR0009,STR0080,'SF1','080','SA1->A1_EST'} )
	aAdd(aDbfCria, {'2','1',STR0010,STR0081,'SF1','090','SA1->A1_FONE'} )
	aAdd(aDbfCria, {'2','1',STR0011,STR0082,'SF1','095','SA1->A1_CEP'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'2','1',STR0012,STR0083,'SF1','100','SA1->A1_CGC'} )
	Else 
	   aAdd(aDbfCria, {'2','1',STR0145+cLabelDoc,cLabelDoc+STR0146,'SF1','100','""'} )	  //'EMITENTE_'###' DO EMITENTE'      
	EndIf   
	aAdd(aDbfCria, {'2','1',STR0013,STR0084,'SF1','110','SF4->F4_DESCRI'} )
	aAdd(aDbfCria, {'2','1',STR0014,STR0085,'SF1','120','SD1->D1_CFOP'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'2','1',STR0015,STR0086,'SF1','130','""'} )	   
	   aAdd(aDbfCria, {'2','1',STR0016,STR0087,'SF1','140','SA1->A1_INSCR'} )
	EndIf   
	aAdd(aDbfCria, {'2','1',STR0017,STR0088,'SF1','145','DTOC(SF1->F1_EMISSAO)'} )
	aAdd(aDbfCria, {'2','1',STR0018,STR0089,'SF1','150','""'} )
	aAdd(aDbfCria, {'2','1',STR0019,STR0090,'SF1','155','""'} )
	aAdd(aDbfCria, {'2','1',STR0020,STR0091,'SF1','156','""'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'2','1',STR0021,STR0092,'SF1','160','""'} )
	Else 
	   aAdd(aDbfCria, {'2','1',STR0147+cLabelDoc,cLabelDoc+STR0148,'SF1','160','SA1->A1_CGC'} ) //'REMETENTE_'###' DO REMETENTE'      
	EndIf   
	aAdd(aDbfCria, {'2','1',STR0022,STR0093,'SF1','170','""'} )
	aAdd(aDbfCria, {'2','1',STR0023,STR0094,'SF1','180','""'} )
	aAdd(aDbfCria, {'2','1',STR0024,STR0095,'SF1','190','""'} )
	aAdd(aDbfCria, {'2','1',STR0025,STR0096,'SF1','200','""'} )
	aAdd(aDbfCria, {'2','1',STR0026,STR0097,'SF1','210','""'} )
	aAdd(aDbfCria, {'2','1',STR0027,STR0098,'SF1','220','""'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'2','1',STR0028,STR0099,'SF1','230','""'} )
	EndIf   
	aAdd(aDbfCria, {'2','1',STR0029,STR0100,'SF1','240','""'} )
	aAdd(aDbfCria, {'2','2',STR0030,STR0101,'SD1','250','SD1->D1_CODPROD'} )
	aAdd(aDbfCria, {'2','2',STR0031,STR0102,'SD1','260','POSICIONE("SB1",1,SD1->D1_CODPROD,"B1_DESCRI")'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'2','2',STR0032,STR0103,'SD1','270','LERNCM(SD1->D1_CODPROD, ANCM)'} )
	   aAdd(aDbfCria, {'2','2',STR0033,STR0104,'SD1','280','SD1->D1_CLASFIS'} )	   
	EndIf   
	aAdd(aDbfCria, {'2','2',STR0034,STR0105,'SD1','290','SD1->D1_CODUM'} )
	aAdd(aDbfCria, {'2','2',STR0035,STR0106,'SD1','300','TRANSFORM(SD1->D1_QUANT, "9999999.99")'} )
	aAdd(aDbfCria, {'2','2',STR0036,STR0107,'SD1','310','TRANSFORM(SD1->D1_PRCUNI, "@E 999,999,999.99")'} )
	aAdd(aDbfCria, {'2','2',STR0037,STR0108,'SD1','320','TRANSFORM(SD1->D1_TOTAL, "@E 999,999,999.99")'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'2','2',STR0038,STR0109,'SD1','330','TRANSFORM(SD1->D1_PICM, "999.99")'} )
	   aAdd(aDbfCria, {'2','2',STR0039,STR0110,'SD1','340','TRANSFORM(SD1->D1_IPI, "999.99")'} )
	   aAdd(aDbfCria, {'2','2',STR0040,STR0111,'SD1','350','TRANSFORM(SD1->D1_VALIPI, "@E 999,999,999.99")'} )
	   aAdd(aDbfCria, {'2','3',STR0041,STR0112,'SF1','365','TRANSFORM(SF1->F1_BASEICM, "@E 999,999,999.99")'} )
	   aAdd(aDbfCria, {'2','3',STR0042,STR0113,'SF1','370','TRANSFORM(SF1->F1_VALICM, "@E 999,999,999.99")'} )
	   aAdd(aDbfCria, {'2','3',STR0043,STR0114,'SF1','380','TRANSFORM(SF1->F1_BRICMS, "@E 999,999,999.99")'} )
	   aAdd(aDbfCria, {'2','3',STR0044,STR0115,'SF1','390','TRANSFORM(SF1->F1_ICMSRET, "@E 999,999,999.99")'} )
	EndIf   
	aAdd(aDbfCria, {'2','3',STR0045,STR0116,'SF1','400','TRANSFORM(SF1->F1_VALMERC, "@E 999,999,999.99")'} )
	aAdd(aDbfCria, {'2','3',STR0046,STR0117,'SF1','410','TRANSFORM(SF1->F1_FRETE, "@E 999,999,999.99")'} )
	aAdd(aDbfCria, {'2','3',STR0047,STR0118,'SF1','420','TRANSFORM(0,"@E 999,999.99")'} )
	aAdd(aDbfCria, {'2','3',STR0048,STR0119,'SF1','430','TRANSFORM(SF1->F1_DESPESA, "@E 999,999,999.99")'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'2','3',STR0049,STR0120,'SF1','440','TRANSFORM(SF1->F1_VALIPI, "@E 999,999,999.99")'} )
	EndIf   
	aAdd(aDbfCria, {'2','3',STR0050,STR0121,'SF1','450','TRANSFORM(SF1->F1_VALBRUT, "@E 999,999,999.99")'} )
	aAdd(aDbfCria, {'2','3',STR0051,STR0122,'SF1','460','POSICIONE("SA1",1,SF1->F1_TRANSP, "A1_NOME")'} )
	aAdd(aDbfCria, {'2','3',STR0052,STR0123,'SF1','470','"FOB"'} )
	aAdd(aDbfCria, {'2','3',STR0053,STR0124,'SF1','480','""'} )
	aAdd(aDbfCria, {'2','3',STR0054,STR0125,'SF1','490','""'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'2','3',STR0055,STR0126,'SF1','500','""'} )
	Else 
	   aAdd(aDbfCria, {'2','3',STR0149+cLabelDoc,cLabelDoc+STR0150,'SF1','500','""'} )  //'TRANSP_'###' DA TRANSPORTADORA'   
	EndIf   
	aAdd(aDbfCria, {'2','3',STR0056,STR0127,'SF1','510','""'} )
	aAdd(aDbfCria, {'2','3',STR0057,STR0128,'SF1','520','""'} )
	aAdd(aDbfCria, {'2','3',STR0058,STR0129,'SF1','530','""'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'1','3',STR0059,STR0130,'SF1','540','""'} )
	EndIf   
	aAdd(aDbfCria, {'2','3',STR0060,STR0131,'SF1','550','TRANSFORM(SF1->F1_QTDVOL, "99999")'} )
	aAdd(aDbfCria, {'2','3',STR0061,STR0132,'SF1','560','SF1->F1_ESPVOL'} )
	aAdd(aDbfCria, {'2','3',STR0062,STR0133,'SF1','570','SF1->F1_MARCA'} )
	aAdd(aDbfCria, {'2','3',STR0063,STR0134,'SF1','580','""'} )
	aAdd(aDbfCria, {'2','3',STR0064,STR0135,'SF1','590','TRANSFORM(SF1->F1_PESLIQ, "9999999.99")'} )
	aAdd(aDbfCria, {'2','3',STR0065,STR0136,'SF1','600','TRANSFORM(SF1->F1_PESBRUT, "9999999.99")'} )
	aAdd(aDbfCria, {'2','3',STR0066,STR0137,'SF1','610','""'} )
	aAdd(aDbfCria, {'2','3',STR0067,STR0138,'SF1','620','""'} )
	aAdd(aDbfCria, {'2','3',STR0068,STR0139,'SF1','630','SF1->F1_DOC+"/"+SF1->F1_SERIE'} )
	If cPaisLoc == "BRA"
	   aAdd(aDbfCria, {'2','3',STR0069,STR0140,'','640','"CLASSIFICACAO FISCAL"'} )
	EndIf   
	aAdd(aDbfCria, {'2','3',STR0070,STR0141,'SF1','360','SUBS(SF1->F1_MENNOTA,1, 150)'} )
	aAdd(aDbfCria, {'2','3',STR0071,STR0142,'SF1','361','SUBS(SF1->F1_MENNOTA,151,150)'} )
	aAdd(aDbfCria, {'2','3',STR0072,STR0143,'SF1','362','SUBS(SF1->F1_MENNOTA,301,150)'} )


Return .T. 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Field_BoletoBaºAutor  ³Reynaldo Miyashita º Data ³ 22.12.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega o arrauy para ser populada a tabela SAF com os       º±±
±±º          ³ registros para o configurador de layout de impressao do      º±±
±±º          ³ boleto bancario                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Field_BoletoBancario( aDbfCria )

	// campos para o layout do boleto bancario
	aAdd(aDbfCria, {'3','1',"BOL_LOC_PAG      ","LOCAL DE PAGAMENTO   ","SE1","010","iif(SA2->(dbSeek(xFilial('SA2')+SE1->E1_PESSOA+'1')),SA2->A2_MUN+'  '+SA2->A2_EST,SA1->A1_MUN+'  '+SA1->A1_EST)"})
	aAdd(aDbfCria, {'3','1',"BOL_VENCTO       ","VENCIMENTO           ","SE1","020","dtoc(SE1->E1_VENCTO)"})
	aAdd(aDbfCria, {'3','1',"BOL_DT_DOCTO     ","DATA DOCUMENTO       ","SE1","030","dtoc(SE1->E1_EMISSAO)"})
	aAdd(aDbfCria, {'3','1',"BOL_NRO_DOCTO    ","NUMERO DO DOCUMENTO  ","SE1","040","SE1->E1_NUM+SE1->E1_PARCELA"})
	aAdd(aDbfCria, {'3','1',"BOL_ESP_DOCTO    ","ESPECIE DO DOCUMENTO ","SE1","050","SE1->E1_TIPO"})
	aAdd(aDbfCria, {'3','1',"BOL_ACEITE       ","ACEITE               ","SE1","060",""})
	aAdd(aDbfCria, {'3','1',"BOL_DT_PROCTO    ","DATA DE PROCESSAMENTO","SE1","070","DTOC(dDataBase())"})
	aAdd(aDbfCria, {'3','1',"BOL_CARTEIRA     ","CARTEIRA             ","SE1","080","RetSitua(SE1->E1_SITUACA)"})
	aAdd(aDbfCria, {'3','1',"BOL_ESPECIE_NUMER","ESPECIE DO NUMERARIO ","SE1","090","GetMV('MV_SIMB'+Str( mv_par11,1,0 ))"})
	aAdd(aDbfCria, {'3','1',"BOL_VALOR        ","VALOR EM R$          ","SE1","100","transform( SE1->E1_VALOR ,'@E 999,999,999,999.99')"})
	aAdd(aDbfCria, {'3','1',"BOL_VALOR_MOEDA  ","VALOR EM OUTRA MOEDA ","SE1","110","transform( xMoeda(SE1->E1_VALOR ,Val(SE1->E1_MOEDA),mv_par11,SE1->E1_EMISSAO) ,'@E 999,999,999,999.99')"})
	aAdd(aDbfCria, {'3','1',"BOL_MENSAGEM1    ","MENSAGEM 1           ","SE1","120",""})
	aAdd(aDbfCria, {'3','1',"BOL_MENSAGEM2    ","MENSAGEM 2           ","SE1","121",""})
	aAdd(aDbfCria, {'3','1',"BOL_MENSAGEM3    ","MENSAGEM 3           ","SE1","122",""})
	aAdd(aDbfCria, {'3','1',"BOL_SACADO       ","SACADO               ","SE1","130","SA1->A1_PESSOA+'-'+SA1->A1_NOME"})
	aAdd(aDbfCria, {'3','1',"BOL_ENDERECO     ","ENDERECO/BAIRRO      ","SE1","140","iif(SA2->(dbSeek(xFilial('SA2')+SE1->E1_PESSOA+'1')),SA2->A2_END+' '+SA2->A2_BAIRRO ,SA1->A1_END+' '+SA1->A1_BAIRRO )"})
	aAdd(aDbfCria, {'3','1',"BOL_MUNICIPIO    ","MUNICIPIO/ESTADO/CEP ","SE1","150","iif(SA2->(dbSeek(xFilial('SA2')+SE1->E1_PESSOA+'1')),SA2->A2_MUN+' '+SA2->A2_EST+' '+TRANSFORM(SA2->A2_CEP,'@R 99999-999'),SA1->A1_MUN+space(01)+SA1->A1_EST+' '+TRANSFORM(SA1->A1_CEP,'@R 99999-999'))"})

Return( .T. )	
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1A160CriaCpºAutor  ³                   º Data ³   .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1A160CriaCpo()
Local aNewStru, cNewArq, nRegistros, nRegNew, cTipo, lContinua := .T.
Local nX, aRegSAF
Local cDirAtu := GetSmlString("MainDataDir","")

If Empty(cDirAtu)
	cDirAtu := "\DATA\"
EndIf	

dbSelectArea("SAF")
dbGoTop()
nRegistros := 0
While ! Eof() .And. SAF->AF_FILIAL == xFilial("SAF")
	nRegistros++
	dbSkip()
End

aNewStru := dbStruct()
cNewArq := "SAFIMP.BKP"
dbCreate(cNewArq, aNewStru, 'DBFCDXADS')
dbUseArea(.t.,'DBFCDXADS',cNewArq,cNewArq, .F., .F.)
dbSelectArea(cNewArq)
Append From &("SAF")

dbGoTop()
nRegNew := 0
While ! Eof() .And. SAF->AF_FILIAL == xFilial("SAF")
	nRegNew++
	dbSkip()
End	

If nRegistros != nRegNew
   lContinua := .F.
EndIf
   
dbCloseArea()

If lContinua
	dbSelectArea("SAF")
	dbCloseArea()
	Ferase(cDirAtu+"SAF"+GetDBExtension())
	Ferase(cDirAtu+"SAF"+OrdBagExt())
	
	ChkFile("SAF",.T.)
	Append From &("SAFIMP.BKP") VIA 'DBFCDXADS'
	dbCloseArea()
	
	dbSelectArea("SAF")
	dbGoTop()
	aRegSAF := {}
	While ! Eof() .And. SAF->AF_FILIAL == xFilial("SAF")
	  aAdd(aRegSAF, SAF->(Recno()))
	  dbSkip()
	End
	
	For nX := 1 To Len(aRegSAF)
	  dbGoto(aRegSAF[nX])
	  If Empty(SAF->AF_ALIAS)
	      cTipo := "1"
	  ElseIf Alltrim(SAF->AF_ALIAS) $ "SF2/SD2"
	      cTipo := "1"
	  ElseIf Alltrim(SAF->AF_ALIAS) $ "SF1/SD1"
	  		cTipo := "2"
	  Else
	      cTipo := "1"
	  EndIf   
	  RecLock("SAF", .F.)
	  SAF->AF_LAYOUT := cTipo
	  MsUnLock()
	Next
EndIf

dbSelectArea("SAF")
dbGoTop()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIELD_ETQT  ºAutor  ³GUILHERME SPADACCIAº Data ³27\09\2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega o arrauy para ser populada a tabela SAF com os     º±±
±±º          ³ registros para o configurador de layout de impressao da    º±±
±±º          ³ etiqueta de estoque                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FIELD_ETQT(aDbfCria, aDbfCriaSAE)

	aAdd(aDbfCria, {'7','1',STR0018,STR0089,'SF2','010','POSICIONE("SA1",1,SF2->F2_PESSOA, "A1_NOME")'} )
	aAdd(aDbfCria, {'7','1',STR0022,STR0093,'SF2','020','ALLTRIM(SA1->A1_END) + " - " + ALLTRIM(SA1->A1_BAIRRO) + " - " + ALLTRIM(SA1->A1_CEP)'} )
	aAdd(aDbfCria, {'7','1',STR0025,STR0096,'SF2','030','ALLTRIM(SA1->A1_MUN) +  " - " + ALLTRIM(SA1->A1_EST)'} )
	aAdd(aDbfCria, {'7','1',STR0023,STR0094,'SF2','040','SA1->A1_BAIRRO'} )
	aAdd(aDbfCria, {'7','1',STR0024,STR0095,'SF2','050','SA1->A1_CEP'} )
	aAdd(aDbfCria, {'7','1',STR0027,STR0098,'SF2','060','SA1->A1_EST'} )
	aAdd(aDbfCria, {'7','1',STR0151,STR0152,'SC5','070','POSICIONE("SC9",1,SF2->F2_DOC+SF2->F2_SERIE,"C9_PEDIDO")'})
	aAdd(aDbfCria, {'7','1',STR0051,STR0122,'SF2','080','POSICIONE("SA1",1,SF2->F2_TRANSP, "A1_NOME")'} )
	aAdd(aDbfCria, {'7','1',STR0004,STR0168,'SF2','090','SF2->F2_DOC'} )
	aAdd(aDbfCria, {'7','1',STR0068,STR0167,'SF2','100','SF2->F2_DOC+"/"+SF2->F2_SERIE'} )
	aAdd(aDbfCria, {'7','1',STR0017,STR0088,'SF2','110','DTOC(SF2->F2_EMISSAO)'} )
	aAdd(aDbfCria, {'7','1',STR0060,STR0131,'SF2','120','ALLTRIM(TRANSFORM(nVol, "99999"))'} )
	aAdd(aDbfCria, {'7','1',STR0153,STR0154,'SF2','130','SF2->F2_PEDCLI'} )
	aAdd(aDbfCria, {'7','1',STR0165,STR0166,'SF2','140','ALLTRIM(TRANSFORM(nPag, "99999")) + "/" + ALLTRIM(TRANSFORM(nVol, "99999"))'} )
	aAdd(aDbfCria, {'7','1',STR0155,STR0155,'SF2','150',STR0155} )
	aAdd(aDbfCria, {'7','1',STR0156,STR0156,'SF2','160',STR0156} )
	aAdd(aDbfCria, {'7','1',STR0157,STR0157,'SF2','170',STR0157} )
	aAdd(aDbfCria, {'7','1',STR0158,STR0158,'SF2','180',STR0158} )
	aAdd(aDbfCria, {'7','1',STR0159,STR0159,'SF2','190',STR0159} )
	aAdd(aDbfCria, {'7','1',STR0160,STR0160,'SF2','200',STR0160} )
	aAdd(aDbfCria, {'7','1',STR0161,STR0161,'SF2','210',STR0161} )
	aAdd(aDbfCria, {'7','1',STR0162,STR0162,'SF2','220',STR0162} )
	aAdd(aDbfCria, {'7','1',STR0163,STR0163,'SF2','230',STR0163} )
	aAdd(aDbfCria, {'7','1',STR0164,STR0164,'SF2','240',STR0164} )
	
					
Return
