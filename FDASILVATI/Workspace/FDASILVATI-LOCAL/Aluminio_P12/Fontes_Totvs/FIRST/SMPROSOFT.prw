#Include "Protheus.ch"
#Include "SMPROSOFT.ch"

#Define cEOL chr(13)+chr(10)
//-------------------------------------------------------------------
/*/{Protheus.doc} SmProsoft
Exportação de arquivo txt com lançamentos contábeis no layout da 
Prosoft
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Function SMProsoft()
Local dDataDe     := CToD("")  				//Data inicial
Local dDataAte    := CTOD("01/01/2030")  	//Data final
Local cCtaDebDe   := ""  					//Conta de Debito inicial
Local cCtaDebAte  := Replicate("Z",20)  	//Conta de debito final
Local cCtaCredDe  := ""  					//Conta de credito inicial
Local cCtaCredAte := Replicate("Z",20)  	//Conta de credito final
Local nLancamen   := 1    					//Tipo : 1=Todos 2=não Exportados
Local cLocal      := ""  					//local do arquivo a ser gravado
Local cOrdem      := "00001" 				//Ordem do Temporário
Local lGeraLC2    := .F.						//Indica se gera LC2
Local cFil   	  := cFilAnt

Local aTemp       := {}  					//Arquivos Temporários

Local lOk         := .T. 					//indica se a gravação foi bem sucedida

//Carrega os parâmetros digitados pelo usuário 
If(LoadParam(@dDataDe,@dDataAte,@nLancamen,@cLocal,@cFil))
	
	//Define o caminho+nome do arquivo
	cLocal := AllTrim(cLocal) + FileName()
	
	//Filtra tabela CT2 de acordo com os parâmetros Digitados.
	FilterCT2(dDataDe,dDataAte,nLancamen,cFil)
	
	//Valida se há registros para Exportação
	If(!CT2->(EOF()))
	
		//Cria arquivo temporário
		aTemp=CriaTemp()
		
		//-------------------------------------------------------------
		//Grava em um arquivo temporário cada registro da CT2
		//-------------------------------------------------------------
		Processa({|| LoadTemp(@cOrdem, @cFil)},STR0001)//"Gerando Arquivo Temporário"
				
		//Exporta arquivo de Texto de acordo com as informações do temporário
		Processa({|| lOk:=ExportTxt(cLocal)},STR0002)//"Exportando Arquivo"
				
		If(lOk)
			MsgInfo(STR0003+cLocal)//"Arquivo Exportado para: "
		EndIf
		
		//Exclui Arquivo Temporário
		DelTemp(aTemp)
	Else
		Alert(STR0004)//"Não Há registros a serem exportados"
	EndIf
	
EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadParam
Carrega a tela de ParamBox e grava as perguntas em variáveis mv_par
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function LoadParam(dDataDe,dDataAte,nLancamen,cLocal,cFil)
Local aParam     := {}
Local cNomPerg   := "MPROSO"
Local lRet       := .T.

Aadd(aParam,{1,STR0010,dDataDe   ,"@D",,"",,60,.F.}) // "Data De:"
Aadd(aParam,{1,STR0011,dDataAte  ,"@D",,"",,60,.F.}) // "Data Até:"
Aadd(aParam,{3,STR0012,nLancamen ,{STR0013,STR0014},80,"",.T.}) //"Lançamentos:"  # "Todos","Somente não Exportados"
Aadd(aParam,{6,STR0015,cLocal    ,"@","ExistDir(mv_par04)",".T.",80,.T.,"*.*|*.*",STR0016,0,"C:\",.T.,GETF_RETDIRECTORY,.T.}) //"Local de Gravação:" # "Selecione o diretorio"
Aadd(aParam,{1,STR0017,cFil      ,"!@",,"",,40,.F.})

aParam[01][03] := ParamLoad(cNomPerg,aParam,01,aParam[01][03]) 
aParam[02][03] := ParamLoad(cNomPerg,aParam,02,aParam[02][03])
aParam[03][03] := ParamLoad(cNomPerg,aParam,03,aParam[03][03])
aParam[04][03] := ParamLoad(cNomPerg,aParam,04,aParam[04][03])
aParam[05][03] := ParamLoad(cNomPerg,aParam,05,aParam[05][03])

lRet := ParamBox(aParam,"Parâmetros Prosoft",,,,,,,,cNomPerg,.T.,.T.)

If(lRet)
	//Normaliza caminho
	If(!Right(AllTrim(mv_par04),1)$ '/\')
		mv_par04:=Pad(AllTrim(mv_par04)+'\',80)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Salva os parametros.                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ParamSave(cNomPerg,aParam,"1")      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transfere os valores escolhidos nos paramentros para as       ³
	//³variaveis usadas no programa.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dDataDe     := ParamLoad(cNomPerg,aParam,01,aParam[01][03]) 
	dDataAte    := ParamLoad(cNomPerg,aParam,02,aParam[02][03])
	nLancamen   := ParamLoad(cNomPerg,aParam,03,aParam[03][03])
	cLocal      := ParamLoad(cNomPerg,aParam,04,aParam[04][03])
	cFil        := ParamLoad(cNomPerg,aParam,05,aParam[05][03])
EndIf 
	
Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} CriaTemp
Cria Arquivo Temporário dos Tipos de Registros LC1 e LC2, o arquivo temporário
Contem a Exata quantidade de caracteres que o campo ocupará no TXT, e 
deve ser preenchido já formatado.

@obs verificar especificação Projeto: F11.5.4_FI Req: 001413 para o layout
do arquivo.

@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function CriaTemp()
Local cTempLC1   := ""
Local cTempLC2
Local aStruLC1   := {}
Local aStruLC2   := {}

//================================================================
// Estrutura do temporário do Registro LC1
//================================================================
Aadd(aStruLC1,{"TIPO"     ,"C",03,0})
Aadd(aStruLC1,{"ORDEM"    ,"C",05,0})
Aadd(aStruLC1,{"FILLER1"  ,"C",03,0})
Aadd(aStruLC1,{"MODO"     ,"C",01,0})
Aadd(aStruLC1,{"DATAE"     ,"C",08,0})
Aadd(aStruLC1,{"DOC"      ,"C",10,0})
Aadd(aStruLC1,{"LOTE"     ,"C",05,0})
Aadd(aStruLC1,{"ORIGEM"   ,"C",30,0})
Aadd(aStruLC1,{"QUANTCTA" ,"C",03,0})
Aadd(aStruLC1,{"CTADEBCOD","C",05,0})
Aadd(aStruLC1,{"CTADEBTER","C",14,0})
Aadd(aStruLC1,{"CTADEBCCU","C",05,0})
Aadd(aStruLC1,{"CTACRECOD","C",05,0})
Aadd(aStruLC1,{"CTACRETER","C",14,0})
Aadd(aStruLC1,{"CTACRECCU","C",05,0})
Aadd(aStruLC1,{"VALOR"    ,"C",16,0})
Aadd(aStruLC1,{"HISTORICO","C",240,0})
Aadd(aStruLC1,{"INDCONCDE","C",01,0})
Aadd(aStruLC1,{"INDCONCCR","C",01,0})
Aadd(aStruLC1,{"FILLER2"  ,"C",74,0})


//================================================================
// Estrutura do temporário do Registro LC2
//=================================================================
Aadd(aStruLC2,{"TIPO"     ,"C",03,0})
Aadd(aStruLC2,{"ORDEM"    ,"C",05,0})
Aadd(aStruLC2,{"PARTIDA"  ,"C",03,0})
Aadd(aStruLC2,{"DEBCRED"  ,"C",01,0})
Aadd(aStruLC2,{"ACESSO"   ,"C",05,0})
Aadd(aStruLC2,{"TERCEIRO" ,"C",14,0})
Aadd(aStruLC2,{"CCUSTO"   ,"C",05,0})
Aadd(aStruLC2,{"VALOR"    ,"C",16,0})
Aadd(aStruLC2,{"HISTORICO","C",240,0})
Aadd(aStruLC2,{"CONCILIAC","C",01,0})
Aadd(aStruLC2,{"FILLER"   ,"C",49,0})
Aadd(aStruLC2,{"RECNOPAI" ,"N",04,0})//Recno do registro LC1 que é pai

cTempLC1  := CriaTrab(aStruLC1,.T.)
DbUseArea(.T.,,cTempLC1,"LC1",.F.,.F.)
IndRegua("LC1","LC11","ORDEM",,,OemToAnsi(STR0005))//"Indexando Arquivo..."
dbClearIndex()
dbSetIndex("LC11"+OrdBagExt())

cTempLC2  := CriaTrab(aStruLC2,.T.)
DbUseArea(.T.,,cTempLC2,"LC2",.F.,.F.)
IndRegua("LC2","LC21","RECNOPAI",,,OemToAnsi(STR0005))//"Indexando Arquivo..."
dbClearIndex()
dbSetIndex("LC21"+OrdBagExt())

Return {cTempLC1,cTempLC2}

//-------------------------------------------------------------------
/*/{Protheus.doc} FilterCT2
Filtra a Tabela CT2 de Acordo com os parâmetros Digitados.

@param dDataDe Tipo: DATE Data Inicial
@param dDataAte Tipo: DATE Data Final
@param nLancamen   Tipo: NUMERIC Tipo de Lançamentos Aceitos
@param cFil Tipo: STRING Filial
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function FilterCT2(dDataDe,dDataAte,nLancamen,cFil)
Local cFilter    := ""
Local cTipoLan   := ""
//Define o Filtro
cFilter += 'CT2_FILIAL == "'+xFilial("CT2")+'"'
cFilter += '.And. DToS(CT2_DATA) >= "' + DToS(dDataDe) + '".And. DToS(CT2_DATA)<="' + DToS(dDataAte)+'"'
If (nLancamen == 2) //Somente não exportados
	cFilter += '.And. CT2_EXPPRO <> "1"'
EndIf
If !Empty(cFil)
	cFilter += '.And. CT2_FILORI == "'+cFil+'"'
EndIf
//Aplica Filtro
DBSelectArea("CT2")
Set Filter To &cFilter
DbSetOrder(1)
DbGoTop()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} CT2ToTemp
Passa as informações da Tabela CT2 para o Temporário
@param cOrdem Tipo: CHARACTER Ordem do arquivo Temporário
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function CT2ToTemp(cOrdem, cFil)
Local lGeraLC2   := .F. //Gera registro LC2?
Local nRecno     := 0   //Recno do registro
Local cChave     := ""  //parte da PK da CT2
Local nLinhasLC2 := 0

cChave := CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC)
nLinhasLC2 := LinhasLC2(cChave, cFil)
lGeraLC2 :=  nLinhasLC2 > 1//Checa se o registro da CT2 posicionado gera registro LC2

DBSelectArea("LC1")

RecLock("LC1",.T.)

LC1->TIPO       := "LC1"
LC1->ORDEM      := cOrdem 
LC1->FILLER1    := space(3)
LC1->MODO       := If(lGeraLC2,"2","1")
LC1->DATAE      := Formata(CT2->CT2_DATA,"DATA")
LC1->DOC        := Formata(CT2->CT2_DOC,"X",10)
LC1->LOTE       := Formata(Right(CT2->CT2_LOTE,5),"N",5)
LC1->ORIGEM     := Formata(CT2->CT2_ORIGEM,"X",30)
//Campos Diferenciados para Modo 1 ou Modo 2
If(!lGeraLC2)
	LC1->QUANTCTA   := Replicate('0',3)
	LC1->CTADEBCOD  := Formata(Left(CT2->CT2_DEBITO,5),"N",5)
	LC1->CTADEBTER  := Formata(FindPesCGC(),"CNPJ")
	LC1->CTADEBCCU  := Replicate('0',5)
	LC1->CTACRECOD  := Formata(Left(CT2->CT2_CREDIT,5),"N",5)
	LC1->CTACRETER  := Formata(FindPesCGC(),"CNPJ")
	LC1->CTACRECCU  := Replicate('0',5)
	LC1->VALOR      := Formata(CT2->CT2_VALOR,"R$")
	LC1->HISTORICO  := Formata(CT2->CT2_HIST,"X",240)
Else
	LC1->QUANTCTA   := Formata(nLinhasLC2,"N",3)   				//Número de Registros LC2
	LC1->CTADEBCOD  := space(5)  
	LC1->CTADEBTER  := space(14)
	LC1->CTADEBCCU  := space(5)
	LC1->CTACRECOD  := space(5)
	LC1->CTACRETER  := space(14)
	LC1->CTACRECCU  := space(5)
	LC1->VALOR      := space(16)
	LC1->HISTORICO  := space(240)
	nRecno := LC1->(Recno())
EndIf
LC1->INDCONCDE  := " "
LC1->INDCONCCR  := " "
LC1->FILLER2    := space(74)

MsUnlock()

//Atualiza Flag de já exportado
UpdateFlag()

If(lGeraLC2)
	GeraLC2(nRecno,cChave,cOrdem, cFil)
EndIf

cOrdem := Soma1(cOrdem)


Return
//-------------------------------------------------------------------
/*/{Protheus.doc} Formata
Formata um conteúdo em um determinado tipo de registro do TXT
(Definido pelo layout da Prosoft)

@param xCont Conteúdo a Ser Convertido
@param cTipo Tipo: CHARACTER Tipo do campo:
R$: 
Campo numérico de 16 posições onde as 13 primeiras posições são partes inteiras com zeros a esquerda, 14° posição é o ponto decimal e as duas últimas posições são a parte decimal com zeros a direita.
X:
Campo Alfanumérico alinhado à esquerda com brancos à direita.
N:
Campo numérico alinhado à direita com zeros à esquerda
DATA:
Campo numérico utilizado para datas, onde : DD-dia, MM-mês, AAAA-ano
CNPJ:
Campo numérico: Se CNPJ com 14 posições e se CPF com 11 posições, alinhado à esquerda com brancos à direita.

@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function Formata(xCont,cTipo,nLen)
Local xRet := Nil
Default nLen := 0
Do Case
	Case (cTipo=="R$")
		xRet := FmtRS(xCont) //Formatação R$
	Case (cTipo=="X")
		xRet := Pad(AllTrim(xCont),nLen)
	Case (cTipo=="N")
		xRet := FmtNum(xCont,nLen) //Formatação "N"
	Case (cTipo=="DATA")
		xRet := GravaData(xCont,.F.,5)//ddmmaaaa
	Case (cTipo=="CNPJ")
		xRet := FmtCNPJ(xCont) //Formatação CNPJ
EndCase

Return xRet
//-------------------------------------------------------------------
/*/{Protheus.doc} FmtRS
Formata um conteúdo para o formato R$

@param xCont Conteúdo a Ser Convertido
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function FmtRS(xCont)
Local cRet := ""

cRet := Transform(xCont,"@N 9999999999999.99")
cRet := PadL(AllTrim(cRet),16,"0")

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} FmtNum
Formata um conteúdo para o formato N

@param xCont Conteúdo a Ser Convertido
@param nLen Tamanho do campo
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function FmtNum(xCont,nLen)
Local cRet := ""

cRet := Transform(xCont, "@ "+replicate("9",nLen))
cRet := PadL(AllTrim(cRet),nLen,"0")

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} FmtCNPJ
Formata um conteúdo para o formato CNPJ

@param xCont Conteúdo a Ser Convertido
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function FmtCNPJ(xCont)
Local cRet := ""

cRet := Pad(AllTrim(xCont),14)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ExportTxt
Exporta o arquivo de texto

@param cLocal caminho a ser exportado
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function ExportTxt(cLocal)
Local nI         := 0
Local nHandle    := 0
Local cLinha     := ""
Local lRet       := .T.

//Cria arquivo
If(File(cLocal))
	FErase(cLocal)
EndIf
nHandle := FCreate(cLocal,,,.F.)

DBSelectArea("LC1")
DBGoTop()
ProcRegua(RecCount())

//Valida a criação do Arquivo
If(nHandle>-1)
	While !EOF()
		cLinha := ""
		//---------------------------------------------------------------
		// Adiciona cada campo do arquivo temporário ao arquivo
		//---------------------------------------------------------------
		For nI := 1 To FCount()
			cLinha += FieldGet(nI)
		Next
		
		//Grava uma linha no Arquivo
		FWrite(nHandle,cLinha+cEOL)
		
		//Grava todas as linhas do LC2 referentes a este registro
		GravaLC2(nHandle,Recno())
		
		DBSkip()
		IncProc(STR0009)//"Exportando Arquivo"
	EndDo
	
	//Fim da Gravação do Arquivo
    FClose(nHandle)
Else
	Help(2,"ERROGRAVACAO",STR0006,STR0007+cLocal)//"Problemas na gravação do arquivo"#"Verifique o acesso de gravação no caminho "
	lRet := .F.
EndIf


Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} DelTemp
Apaga o arquivo temporário

@param aTemp Arquivos temporários
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function DelTemp(aTemp)
//Exclusão do temporário
If Select("LC1") > 0
	dbSelectArea("LC1")
	dbCloseArea()
	Ferase(aTemp[1]+GetDBExtension())
	Ferase("LC11"+OrdBagExt())
EndIf

If Select("LC2") > 0
	dbSelectArea("LC2")
	dbCloseArea()
	Ferase(aTemp[2]+GetDBExtension())
	Ferase("LC21"+OrdBagExt())
EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} FileName
Retorna o Nome do Arquivo para a Exportação

@obs  O nome do arquivo deve conter a parte fixa CTBLCTOS, o código da empresa 
(recuperado do parâmetro MV_CODPROS) e uma parte variável de até 20 bytes, 
sendo preenchido a nosso critério, no First, a parte variável será preenchida 
com a data concatenada com o número de exportações do dia, recuperado do parâmetro MV_SEQPROS).
A extensão do arquivo deve ser .TXT.


@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function FileName()
Local cName      := "CTBLCTOS"+Left(AllTrim(GetMv("MV_CODPROS")),4) //Nome do Arquivo, apenas 4 caracteres de código
Local cComp      := GetMv("MV_SEQPROS") //Complemento do nome do arquivo

//Compara se a última sequência tem a data de hoje
If(STOD(Left(cComp,8))==dDataBase())
	cComp := Left(cComp,8) + Soma1(Substr(cComp,9))
Else
	cComp := DToS(dDataBase())+"000000000001"
EndIf

//Atualiza parâmetro
RecLock("SX6",.F.)
X6_CONTEUD := cComp
MsUnlock()

cName += cComp+".TXT"
Return cName
//-------------------------------------------------------------------
/*/{Protheus.doc} FindPesCGC
Retorna o CNPJ ou CPF da pessoa vinculada ao lanç. contabil
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function FindPesCGC()
Local cCodPes := Posicione("CTK",1,CT2->CT2_SEQUEN,"CTK_PESSOA") //Código da pessoa
Local cCGC    := ""
//Se há pessoa vinculada, procura o CNPJ
If(!Empty(cCodPes))
	cCGC := Posicione("SA1",1,cCodPes,"A1_CGC")
	//Remoção de . / e -
	cCGC := STRTran(cCGC,".","")
	cCGC := STRTran(cCGC,"/","")
	cCGC := STRTran(cCGC,"-","")
EndIf
Return cCGC
//-------------------------------------------------------------------
/*/{Protheus.doc} LinhasLC2
Checa quantas linhas de registro LC2 serão gerados pelo registro atual
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function LinhasLC2(cChave, cFil)
Local aArea    := GetArea()
Local aAreaCT2 := CT2->(GetArea())
Local nGera    := 0
//posiciona no registro pai
CT2->(MsSeek(cChave))

//verifica se é outra linha do mesmo lançamento
While CT2->(!EOF() .And. cChave == CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC) .And. IIf(Empty(cFil), .T., CT2->CT2_FILORI == cFil))
	nGera++
	//Se for partida dobrada, imprime 2 linhas.
	If (CT2->CT2_DC=="3")
		nGera++
	EndIf
	//passa para o próximo registro
	CT2->(DBSkip())
EndDo

RestArea(aAreaCT2)
RestArea(aArea)
Return nGera



//-------------------------------------------------------------------
/*/{Protheus.doc} GeraLC2
Gera os registros LC2 filhos de um lançamento.
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function GeraLC2(nRecno,cChave,cOrdem, cFil)
Local nPartida   := 1 //Número do lançamento Corrente.
Local nRecAnt    := 0 //Recno do Registro Anterior
//Cria linhas LC2 para cada lançamento filho
While (CT2->( !EOF().And. cChave == CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC) .And. IIf(Empty(cFil), .T., CT2->CT2_FILORI == cFil)))
	//Se for partida dobrada, gera um registro de Crédito e um de débito
	If(CT2->CT2_DC=="3")
		GeraPDLC2(nRecno,cOrdem,nPartida)
		nPartida := nPartida + 2
	Else
		RecLock("LC2",.T.)
	
		LC2->TIPO 		:= "LC2"
		LC2->ORDEM 	:= cOrdem
		LC2->PARTIDA 	:= Formata(nPartida,"N",3)
		LC2->DEBCRED 	:= If(CT2->CT2_DC=="1","D","C")
		LC2->ACESSO 	:= Formata(Left(Iif(CT2->CT2_DC=="1",CT2->CT2_DEBITO,CT2->CT2_CREDIT),5),"N",5)
		LC2->TERCEIRO := Formata(FindPesCGC(),"CNPJ")
		LC2->CCUSTO 	:= Replicate('0',5)
		LC2->VALOR 	:= Formata(CT2->CT2_VALOR,"R$")
		LC2->HISTORICO:= Formata(CT2->CT2_HIST,"X",240)
		LC2->CONCILIAC:= " "
		LC2->FILLER 	:= space(49)
		LC2->RECNOPAI := nRecno
		
		MsUnlock()
		nPartida++
	EndIf
	
	//Marca registro como já exportado
	UpdateFlag()
	
	//Preserva recno do registro anterior
	nRecAnt := CT2->(RECNO())
	
	CT2->(DBSkip())
	IncProc(STR0008)//"Gravando Arquivo Temporário"
EndDo

//Retorna uma posição para avaliar o próximo lançamento corretamente.
CT2->(DBGoTo(nRecAnt))

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GravaLC2
Grava os registros LC2 filhos de um lançamento.
@author Felipe Leno
@since 22/11/2012
/*/
//-------------------------------------------------------------------
Static Function GravaLC2(nHandle,nRecno)
Local cLinha     := ""
Local nI         := 0
Local aArea      := GetArea()

//Localiza registros da LC2 filhos do recno passado
DBSelectArea("LC2")
If(DBSeek(nRecno))
	//Grava todos os filhos do recno passado
	While( !EOF() .And. LC2->RECNOPAI==nRecno)
		cLinha := ""
		//---------------------------------------------------------------
		// Adiciona cada campo do arquivo temporário ao arquivo
		// Não grava o último campo porque é o recno do pai
		//---------------------------------------------------------------
		For nI := 1 To FCount()-1
			cLinha += FieldGet(nI)
		Next
		
		//Grava uma linha no Arquivo
		FWrite(nHandle,cLinha+cEOL)
		DBSkip()
	EndDo
EndIf

RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GeraPDLC2
Gera registro LC2 para lançamentos de Partida Dobrada
@author Felipe Leno
@since 23/11/2012
/*/
//-------------------------------------------------------------------
Static Function GeraPDLC2(nRecno,cOrdem,nPartida)

//Registro de Débito
RecLock("LC2",.T.)
LC2->TIPO 		:= "LC2"
LC2->ORDEM 	:= cOrdem
LC2->PARTIDA 	:= Formata(nPartida,"N",3)
LC2->DEBCRED 	:= "D"
LC2->ACESSO 	:= Formata(Left(CT2->CT2_DEBITO,5),"N",5)
LC2->TERCEIRO := Formata(FindPesCGC(),"CNPJ")
LC2->CCUSTO 	:= Replicate('0',5)
LC2->VALOR 	:= Formata(CT2->CT2_VALOR,"R$")
LC2->HISTORICO:= Formata(CT2->CT2_HIST,"X",240)
LC2->CONCILIAC:= " "
LC2->FILLER 	:= space(49)
LC2->RECNOPAI := nRecno
MsUnlock()


//Registro de Crédito
RecLock("LC2",.T.)
LC2->TIPO 		:= "LC2"
LC2->ORDEM 	:= cOrdem
LC2->PARTIDA 	:= Formata(nPartida+1,"N",3)
LC2->DEBCRED 	:= "C"
LC2->ACESSO 	:= Formata(Left(CT2->CT2_CREDIT,5),"N",5)
LC2->TERCEIRO := Formata(FindPesCGC(),"CNPJ")
LC2->CCUSTO 	:= Replicate('0',5)
LC2->VALOR 	:= Formata(CT2->CT2_VALOR,"R$")
LC2->HISTORICO:= Formata(CT2->CT2_HIST,"X",240)
LC2->CONCILIAC:= " "
LC2->FILLER 	:= space(49)
LC2->RECNOPAI := nRecno
MsUnlock()


Return
//-------------------------------------------------------------------
/*/{Protheus.doc} UpdateFlag
Marca que o registro já foi exportado
@author Felipe Leno
@since 23/11/2012
/*/
//-------------------------------------------------------------------
Static Function UpdateFlag()
Local aArea := GetArea()

RecLock("CT2",.F.)
CT2->CT2_EXPPRO := "1" //já exportado
MsUnlock()

RestArea(aArea)
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} LoadTemp
Carrega Arquivo temporário com os dados
@author Felipe Leno
@since 23/11/2012
/*/
//-------------------------------------------------------------------
Static Function LoadTemp(cOrdem, cFil)

ProcRegua(CT2->(RecCount()))

//===================================================
// Para cada registro da CT2, gera o arquivo temp.
//===================================================
While !CT2->(EOF())
	CT2ToTemp(@cOrdem, @cFil)
	CT2->(DBSkip())
	IncProc(STR0008)//"Gravando Arquivo Temporário"
EndDo
		
Return


