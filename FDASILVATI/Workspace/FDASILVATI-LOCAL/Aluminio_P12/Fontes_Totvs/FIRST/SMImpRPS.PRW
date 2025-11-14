#INCLUDE "SMImpRPS.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSOLE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SMImpRPS  ºAutor  ³Daniel A.M.Moreira  º Data ³  03/09/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do RPS - Recibo Provisorio de Servicos - referenteº±±
±±º          ³ao processo da Nota Fiscal Eletronica de Sao Paulo, atraves º±±
±±º          ³de arquivo .DOT com o modelo pre-definido pela Microsiga.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafis                                                     º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SMImpRPS()
Local aIndexSF3		:= {}
Local cTitulo		:= ""
Local cErro			:= ""
Local cSolucao		:= ""                         
Local cNfeServ		:= "2"//SuperGetMv("MV_NFESERV")
Local cFiltraSF3	:= ""
Local aPerg := {;
{"IMPRPS","01","Diretorio .DOT ?              ","¿Directorio .DOT ?            ",".DOT directory ?              ","mv_ch1","C",80,0,0,"G","FGetFile()","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"IMPRPS","02","Emissao inicial ?             ","¿Emision inicial ?            ","Initial issue ?               ","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"IMPRPS","03","Emissao final ?               ","¿Emision final ?              ","Final issue ?                 ","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"IMPRPS","04","Cliente inicial ?             ","¿Cliente inicial ?            ","Initial customer ?            ","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA1"},;
{"IMPRPS","05","Cliente final ?               ","¿Cliente final ?              ","Final customer ?              ","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA1"},;
{"IMPRPS","06","Quanto opcäo automatica ?     ","¿Respecto opcion autom. ?     ","Regarding auto option ?       ","mv_ch6","N",01,0,2,"C","","mv_par06","Imprimir","Imprimir","Print","","","Gravar","Grabar","Save","","","","","","","","","","","","","","","","",""},;
{"IMPRPS","07","Diretorio destino ?           ","¿Directorio destino ?         ","Target directory ?            ","mv_ch7","C",80,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"IMPRPS","08","RPS inicial ?                 ","¿RPS inicial ?                ","Initial RPS ?                 ","mv_ch8","C",09,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"IMPRPS","09","RPS final ?                   ","¿RPS final ?                  ","Final RPS ?                   ","mv_ch9","C",09,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"IMPRPS","10","Imprime cancelados ?          ","¿Imprime anulados ?           ","Print cancelled ?             ","mv_cha","N",01,0,1,"C","","mv_par10","Sim","Si" ,"Yes","","","Não","No" ,"No" ,"","","","","","","","","","","","","","","","",""},;
{"IMPRPS","11","Imprime HTML ?                ","¿Imprime HTML ?               ","Print HTML ?                  ","mv_chb","N",01,0,1,"C","","mv_par11","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""}}

CreateSX1(aPerg)

If !Pergunte("IMPRPS",.T.)
    Return
Endif

PRIVATE cWord		:= ""
PRIVATE cPath		:= AllTrim(mv_par01)
PRIVATE cArquivo	:= cPath//+Alltrim(mv_par02)
PRIVATE aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes  ³                                    
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := OemToAnsi(STR0017) //"Carta de Correcao"

If mv_par11 == 1
	cWord		:= OLE_CreateLink()
EndIf

If mv_par11 == 1
	If !File(AllTrim(mv_par01)/*+AllTrim(mv_par02)*/)
		cTitulo 	:= STR0001				//"Arquivo modelo não encontrado"	
		cErro		:= STR0002 /*+ Alltrim(mv_par02)*/	//"O arquivo modelo para impressão dos RPS " 
		cErro		+= STR0003 + Alltrim(mv_par01)	//"não foi encontrado no diretório "
		cErro		+= STR0004				//", indicado nas perguntas da rotina."
		cSolucao	:= STR0005				//"Verifique se o arquivo de retorno informado nas "
		cSolucao	:= STR0006 				//"Informe o diretório e o nome do arquivo "
		cSolucao	+= STR0007 				//"corretamente e processe a rotina novamente."
		xMagHelpFis(cTitulo,cErro,cSolucao)
		Return
	EndIF	
Endif

If mv_par11 == 1
	If (cWord < "0")
		cTitulo 	:= STR0008				//"MS-Word não localizado"	
		cErro		:= STR0009 				//"O programa MS-Word não está instalado nesta máquina. " 
		cErro		+= STR0010 				//"Apenas com a existência deste programa, é possível "
		cErro		+= STR0011				//"efetuar a impressão do RPS."
		cSolucao	:= STR0012				//"Instale o MS-Word nesta máquina ou efetue a impressão "
		cSolucao	:= STR0013 				//"em outra máquina que possua o programa instalado."
		xMagHelpFis(cTitulo,cErro,cSolucao)
		Return
	EndIf	
Endif
                                            
If Empty(cNfeServ)
	cTitulo 	:= STR0019 //"Parâmetro inexistente"
	cErro 		:= STR0020 //"O parâmetro MV_NFESERV não está definido no dicionário de dados. "
	cErro 		+= STR0021 //"Este parâmetro irá indicar como deverá ser composta a descrição "
	cErro 		+= STR0022 //"do serviço prestado no documento. Caso este parâmetro não seja "
	cErro 		+= STR0023 //"cadastrado, a descrição sempre será composta pelo conteúdo "
	cErro 		+= STR0024 //"da tabela 60 do SX5. O programa tem a opção de compor a descrição "
	cErro 		+= STR0025 //"do serviço prestado observando também a mensagem da nota fiscal "
	cErro 		+= STR0026 //"lançada no pedido de vendas. Para tanto, será necessário observar "
	cErro 		+= STR0027 //"a solução proposta abaixo: "
	cSolucao 	:= STR0028 //"Estrutura do parâmetro MV_NFESERV: "
	cSolucao 	+= STR0029 //"<indica se a descrição do serviço prestado na Nota Fiscal "
	cSolucao 	+= STR0030 //"Eletrônica deverá ser composta 1 = pelo pedido de vendas ou "
	cSolucao 	+= STR0031 //"descrição do SX5 ou 2 - somente pela descrição do SX5>."
	cSolucao 	+= STR0032 //" Para maiores referências, consultar a documentação que acompanha a rotina."
	xMagHelpFis(cTitulo,cErro,cSolucao)
Endif

If mv_par11 == 1
	OLE_SetProperty(cWord, oleWdVisible  ,.F. )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o filtro de usuario utilizando a funcao FilBrowse           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF3")
dbSetOrder(6)          
cFiltraSF3 := "F3_FILIAL == '" + xFilial("SF3") + "' .And. "
cFiltraSF3 += "Dtos(F3_ENTRADA) >= '" + Dtos(mv_par02) + "' .And. "
cFiltraSF3 += "Dtos(F3_ENTRADA) <= '" + Dtos(mv_par03) + "' .And. "
cFiltraSF3 += "F3_CLIEFOR >= '" + mv_par04 + "' .And. "
cFiltraSF3 += "F3_CLIEFOR <= '" + mv_par05 + "' .And. "
cFiltraSF3 += "F3_TIPO == 'S' .And. "
cFiltraSF3 += "!Empty(F3_CODISS) .And. "
cFiltraSF3 += "F3_NFISCAL >= '" + mv_par08 + "' .And. "
cFiltraSF3 += "F3_NFISCAL <= '" + mv_par09 + "' .And. "
cFiltraSF3 += "Left(F3_CFO,1) >= '5' .And. "
cFiltraSF3 += "F3_ESPECIE = 'RPS  '"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se considera ou nao os documentos cancelados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par10 == 2                     
	cFiltraSF3 += " .And. Empty(F3_DTCANC) .And. !('CANCELAD'$(F3_OBSERV))"
Endif

bFiltraBrw 	:= {|| FilBrowse("SF3",@aIndexSF3,@cFiltraSF3) }
Eval(bFiltraBrw)

MBrowse("SF3",cCadastro,aRotina)
EndFilBrw("SF3", aIndexSF3)

If mv_par11 == 1
	OLE_CloseLink(cWord) //fecha o Link com o Word
EndIf

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SMRPSImp ³ Autor ³ Daniel A.M.Moreira  º Data ³  03/09/2009 º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de Geracao e Impressao do RPS                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Alias do arquivo                                    ³±±
±±³          ³ExpN1 = Numero do registro                                  ³±±
±±³          ³ExpN2 = Numero da opcao selecionada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMImpRPS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SMRPSImp(cAlias,nReg,nOpcao)

Local aCadFil       := FWFilManut(cFilAnt)

Local cCli			:= ""
Local cCNPJCli		:= ""
Local cIMCli		:= ""
Local cEndCli		:= ""
Local cBairrCli		:= ""
Local cCepCli		:= ""
Local cMunCli		:= ""
Local cUFCli		:= ""
Local cEmailCli		:= ""           
Local cCodServ		:= ""
Local cCodAtiv		:= ""
Local cServ			:= ""                                                   
Local cDescrServ	:= ""                                                           
Local cChave		:= ""
Local cArqRPS		:= ""
Local cObserv       := ""
Local cOrigem
Local cExNCM        := ""
Local cTipo         := ""
Local cCodIss       := ""

Local nValDed 		:= 0
Local nValINSS 		:= 0
Local nValIRPJ 		:= 0
Local nValCSLL 		:= 0
Local nValCOF 		:= 0
Local nValPIS 		:= 0
Local nValBase 		:= 0
Local nAliquota 	:= 0
Local nValISS 		:= 0                                 
Local nValServ		:= 0
Local cTpMsgNFe   	:= AllTrim( GetMv("MV_NFESERV") )
Local nAgrup         := AllTrim( GetMv("MV_AGRSERV") )
Local nValTrib
Local nValBrut
Local nTotal

Local cHtmlModel  := GetMV("MV_JSONRPS")
Local cFile       := CriaTrab(, .F.)
Local cBrowser
Local oHtmlModel
Local cError
Local oAdvplml   
Local oFil       
Local lItem      := .T.
Local aScope     := {}
Local nQuant     := 0
Local cError
Local aObserv    := {}
Local cTrib      := ""
Local cAliq      := ""

Local aAreaSFT   := SFT->(GetArea())
Local aAreaSF2   := SF2->(GetArea())

If mv_par11 == 2
	If !File(cHtmlModel)
		MsgAlert("Arquivo de layout do relatório não encontrado! Altere o parâmetro MV_JSONRPS")
	ElseIf !SmJson2Obj(MemoRead(cHtmlModel), @oHtmlModel, @cError)
		MsgAlert("Arquivo de layout do relatório inválido! Corrija o arquivo. Erro:" + CRLF + cError)
	EndIf

	oAdvplml   := SmAdvpml():New(oHtmlModel)
	oFil       := FilialHash():New()
EndIf

If (cWord >= "0")
	OLE_CloseLink(cWord) //fecha o Link com o Word
	cWord:= OLE_CreateLink()
	OLE_NewFile(cWord,cArquivo)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao que faz o Word aparecer na Area de Transferencia do Windows,     ³
	//³sendo que para habilitar/desabilitar e so colocar .T. ou .F.            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcao == 3 //Manual
		OLE_SetProperty(cWord, oleWdVisible  ,.T. )
		OLE_SetProperty(cWord, oleWdPrintBack,.T. )
	Else 
		OLE_SetProperty(cWord, oleWdVisible  ,.F. ) 
		OLE_SetProperty(cWord, oleWdPrintBack,.F. ) 
	Endif
Endif

If nOpcao == 4
	SF3->(dbGoTop())
Endif

cChave := xFilial("SF3") + SF3->F3_CLIEFOR + SF3->F3_NFISCAL + SF3->F3_SERIE

Do While !(SF3->(Eof())) .And. cChave == xFilial("SF3") + SF3->F3_CLIEFOR + SF3->F3_NFISCAL + SF3->F3_SERIE
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Variaves para a impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIMCli		:= Space(TamSX3("A1_INSCR")[1])
	cEndCli		:= Space(TamSX3("A1_END")[1])
	cBairrCli	:= Space(TamSX3("A1_BAIRRO")[1])
	cCepCli		:= Space(TamSX3("A1_CEP")[1])
	cMunCli		:= Space(TamSX3("A1_MUN")[1])
	cUFCli		:= Space(TamSX3("A1_EST")[1])
	cEmailCli	:= Space(TamSX3("A1_EMAIL")[1])
	nValDed 	:= 0
	nValINSS 	:= 0
	nValIRPJ 	:= 0
	nValCSLL 	:= 0
	nValCOF 	:= 0
	nValPIS 	:= 0
	nValBase	:= 0
	nAliquota	:= 0
	nValISS		:= 0
	cCodServ	:= Space(TamSX3("F3_CODISS")[1])
	cCodAtiv	:= Space(TamSX3("F3_CNAE")[1])
	nValServ	:= 0
	cDescrServ	:= Space(TamSX3("X5_DESCRI")[1])
	cServ		:= cDescrServ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o SF2 para verificar a hora em que a NF foi emitida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTime := ""
	/* Não temos no First
	SF2->(dbSetOrder(1))
	If SF2->(dbSeek(xFilial("SF2")+AllTrim(SF3->F3_NFISCAL)+SF3->F3_SERIE))
		cTime := SF2->F2_HORA
	Endif
    */
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificando dados do cliente/fornecedor³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    dbSelectArea("SA1")
    dbSetOrder(1)
    MsSeek(xFilial("SA1")+SF3->F3_CLIEFOR)
	cCli		:= SA1->A1_NOME
	If RetPessoa(DelChar(SA1->A1_CGC,{"-","/","-"})) == "F"
		cCNPJCli := Transform(DelChar(SA1->A1_CGC,{"-","/","-"}),"@R 999.999.999-99")
	Else                                                      
		cCNPJCli := Transform(DelChar(SA1->A1_CGC,{"-","/","-"}),"@R 99.999.999/9999-99")
	Endif
	cIMCli		:= SA1->A1_INSCRM
	cEndCli		:= SA1->A1_END
	cBairrCli	:= SA1->A1_BAIRRO
	cCepCli		:= SA1->A1_CEP
	cMunCli		:= SA1->A1_MUN
	cUFCli		:= SA1->A1_EST
	cEmailCli	:= SA1->A1_EMAIL		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para trocar o cliente a ser impresso.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nValDed 	:= (Iif(SF3->(FieldPos("F3_ISSSUB")) > 0,SF3->F3_ISSSUB,0))+(Iif(SF3->(FieldPos("F3_ISSMAT")) > 0,SF3->F3_ISSMAT,0))
	nValBase	:= SF3->F3_BASEICM
	nAliquota	:= SF3->F3_ALIQICM
	nValISS		:= SF3->F3_VALICM
	cCodServ	:= SF3->F3_CODISS		
	cCodAtiv	:= SF3->F3_CNAE		
	nValServ	:= SF3->F3_VALCONT	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca a descricao do codigo de servicos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX5->(dbSetOrder(1))
	If (cTpMsgNfe == "1" .Or. cTpMsgNfe == "2" ) .And. SX5->(dbSeek(xFilial("SX5")+"98"+SF3->F3_CODISS))
		cServ := SX5->X5_DESCRI
	Endif              
	
	If SX5->(dbSeek(xFilial("SX5")+"98"+SF3->F3_CODISS))
		cDescrServ := SX5->X5_DESCRI
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o pedido para discriminar os servicos prestados no documento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SF2->(dbSetOrder(1))
	SF2->(dbSeek(xFilial("SF2")+AllTrim(SF3->F3_NFISCAL)+SF3->F3_SERIE))
	If cTpMsgNfe == "1"
		cObserv := ''
	ElseIf cTpMsgNfe == "2"
		cObserv := MsgNF()
	ElseIf cTpMsgNfe == "3"
		cObserv := cDescrServ + CRLF + MsgNFSe(xFilial("SF2") , AllTrim( SF3->F3_NFISCAL ),SF3->F3_SERIE ,SF3->F3_CLIEFOR, SF3->F3_CODISS,.T. )
	ElseIf cTpMsgNfe == "4"
		If nAgrup == "2"
			cObserv := DiscServ(SF3->F3_NFISCAL, SF3->F3_SERIE)
		Else
			If SFT->(DBSeek(xFilial("SFT")+"S"+SF3->F3_SERIE+SF3->F3_NFISCAL+SF3->F3_CLIEFOR))
				If SB1->(dbSeek(xFilial("SB1")+SFT->FT_PRODUTO))
					cObServ := SB1->B1_DESCRI
				EndIf
			EndIf
		EndIf	
	ElseIf cTpMsgNfe == "5"
		cObserv := MsgNFSe(xFilial("SF2") , AllTrim( SF3->F3_NFISCAL ),SF3->F3_SERIE ,SF3->F3_CLIEFOR, SF3->F3_CODISS,.T., cTpMsgNfe )
	ElseIf cTpMsgNfe == "6"
		cObserv := MsgNF()
		cObserv +=  MsgNFSe(xFilial("SF2") , AllTrim( SF3->F3_NFISCAL ),SF3->F3_SERIE ,SF3->F3_CLIEFOR, SF3->F3_CODISS,.T. , cTpMsgNfe)
	ElseIf cTpMsgNfe == "7" 
		cObserv := MsgNFSe(xFilial("SF2") , AllTrim( SF3->F3_NFISCAL ),SF3->F3_SERIE ,SF3->F3_CLIEFOR, SF3->F3_CODISS,.T. , cTpMsgNfe)
	EndIf
		
	//Tratamento para mensagens com múltiplas linhas
	//força que cada linha tenha 104 caracteres para que
	//A função quebratexto trate-as corretamente
	cObserv := StrTran(cObserv, CHR(10), CHR(13))
	cObserv := StrTran(cObserv, CHR(13) + CHR(13), CHR(13))
	aObserv := StrTokArr(cObserv, chr(13))
	cObserv := Join(aObserv, "", {|cTpt| cTpt + Space(IIF(Len(cTpt) % 104 > 0, 104 - Len(cTpt) % 104, 1)) })
	
	aObserv := QuebraTexto(cObserv, 104, Space(1))
	cServ 	:= NfeQuebra(cServ)	              
	cObserv := NfeQuebra(cObserv)
	
	If SFT->(DBSeek(xFilial("SFT")+"S"+SF3->F3_SERIE+SF3->F3_NFISCAL+SF3->F3_CLIEFOR))
		If SB1->(dbSeek(xFilial("SB1")+SFT->FT_PRODUTO))	
			cExNCM   := SB1->B1_EX_NCM
			cTipo    := SB1->B1_TIPO
			cCodIss  := SB1->B1_CODISS
		EndIf
	EndIf
	If SD2->(dbSeek(xFilial("SD2")+SF3->F3_NFISCAL+SF3->F3_SERIE))
		nTotal   := SD2->D2_TOTAL	
		nValBrut := SD2->D2_VALBRUT
		cOrigem  := IIF(!Empty(SD2->D2_CLASFIS),SubStr(SD2->D2_CLASFIS,1,1),'0')
	EndIf
	SmAliqImp(,cExNCM, cOrigem, cTipo, cCodIss, nValBrut, @nValTrib,,,@cAliq)
	
	//Tratamento para Lei 12.741 - Destaque do total de impostos na nota
	
	If nValTrib > 0

	//É necessário formatar a mensagem concatenada com a função PrpMsgAdi, para que a tabulação
	//Esteja de acordo com o layout esperado da DANFe (retrato ou paisagem)
		cTrib := "Valor Aprox dos Tributos: R$ ";
								+	ApplyPict("D2_VALBRUT", "SD2", nValTrib);
								+" ("+	cAliq;
			 					+") Fonte: IBPT."
		cObserv += cTrib
	EndIf

	If (cWord >= "0")
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Informacoes sobre a empresa que esta emitindo o RPS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		OLE_SetDocumentVar(cWord, "c_Empresa"	, aCadFil[3][1][1] )
		OLE_SetDocumentVar(cWord, "c_EndEmp"	, aCadFil[3][1][3] )
		OLE_SetDocumentVar(cWord, "c_BairrEmp"	, aCadFil[3][1][9] )
		OLE_SetDocumentVar(cWord, "c_CidEmp"	, aCadFil[3][1][7] )
		OLE_SetDocumentVar(cWord, "c_UFEmp"		, aCadFil[3][1][8] )
		OLE_SetDocumentVar(cWord, "c_CepEmp"	, aCadFil[3][1][10])
		OLE_SetDocumentVar(cWord, "c_TelEmp"	, aCadFil[3][1][5] )
		OLE_SetDocumentVar(cWord, "c_CNPJEmp"	, Transform(DelChar(aCadFil[3][1][4],{"-","/","-"}),"@R 99.999.999/9999-99"))
		OLE_SetDocumentVar(cWord, "c_IEEmp"		, aCadFil[3][1][11]    )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Informacoes sobre a emissao do RPS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		OLE_SetDocumentVar(cWord, "c_NumRps"	, Alltrim(SF3->F3_NFISCAL) + Iif(!Empty(SF3->F3_SERIE)," / " + Alltrim(SF3->F3_SERIE),"") )
		OLE_SetDocumentVar(cWord, "d_EmiRPS"	, SF3->F3_ENTRADA )
		//OLE_SetDocumentVar(cWord, "c_HorRPS"	, Transform(cTime,"@R 99:99" ))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Informacoes sobre o cliente do movimento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		OLE_SetDocumentVar(cWord, "c_Cli"		, cCli            )	
		OLE_SetDocumentVar(cWord, "c_CNPJCli"	, cCNPJCli        )	
		OLE_SetDocumentVar(cWord, "c_IMCli"		, cIMCli          )	
		OLE_SetDocumentVar(cWord, "c_EndCli"	, cEndCli         )	
		OLE_SetDocumentVar(cWord, "c_BairrCli"	, cBairrCli       )	
		OLE_SetDocumentVar(cWord, "c_CepCli"	, cCepCli         )	
		OLE_SetDocumentVar(cWord, "c_MunCli"	, cMunCli         )	
		OLE_SetDocumentVar(cWord, "c_UFCli"		, cUFCli          )			
		OLE_SetDocumentVar(cWord, "c_EmailCli"	, cEmailCli       )	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Informacoes sobre impostos               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		OLE_SetDocumentVar(cWord, "c_CodServ"	, cCodServ        )	
		OLE_SetDocumentVar(cWord, "c_DescrServ"	, cDescrServ      )	
		OLE_SetDocumentVar(cWord, "c_Serv"		, cServ           )	
		OLE_SetDocumentVar(cWord, "n_ValServ"	, Transform(nValServ,"@E 999,999,999.99") )	
		OLE_SetDocumentVar(cWord, "n_ValDed"	, Transform(nValDed,"@E 999,999,999.99")  )	
		OLE_SetDocumentVar(cWord, "n_ValBase"	, Transform(nValBase,"@E 999,999,999.99") )	
		OLE_SetDocumentVar(cWord, "n_Aliquota"	, Transform(nAliquota,"@E 999.99")        )	
		OLE_SetDocumentVar(cWord, "n_ValISS"	, Transform(nValISS,"@E 999,999,999.99")  )	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Informacoes sobre a Nota Fiscal Eletronica³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SF3->F3_NFELETR) 
			OLE_SetDocumentVar(cWord, "c_NumNfe"	, SF3->F3_NFELETR )	
			OLE_SetDocumentVar(cWord, "d_EmiNfe"	, SF3->F3_EMINFE  )	
			OLE_SetDocumentVar(cWord, "c_CodNfe"	, SF3->F3_CODNFE  )	
			OLE_SetDocumentVar(cWord, "n_ValCred"	, Transform(SF3->F3_CREDNFE,"@E 999,999,999.99") )
		Else
			OLE_SetDocumentVar(cWord, "c_NumNfe"	, Space(TamSX3("F3_NFELETR")[1]) )	
			OLE_SetDocumentVar(cWord, "d_EmiNfe"	, Space(TamSX3("F3_EMINFE")[1]) )	
			OLE_SetDocumentVar(cWord, "c_CodNfe"	, Space(TamSX3("F3_CODNFE")[1]) )	
			OLE_SetDocumentVar(cWord, "n_ValCred"	, Space(TamSX3("F3_CREDNFE")[1]) )
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Outras Informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		OLE_SetDocumentVar(cWord, "c_Obs"			, cObserv )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao que atualiza os campos da memoria para o Documento, utilizada logo apos a   ³
		//³funcao OLE_SetDocumentVar().														  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		OLE_UpdateFields(cWord)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se imprime ou salva os RPS gerados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcao == 4
			If mv_par06 == 1
				OLE_PrintFile(cWord,"ALL",,,)
			Else
				cArqRPS := StrZero(Val(SF3->F3_NFISCAL),6) + "_" + AllTrim(SF3->F3_SERIE) + ".DOC"
				OLE_SaveAsFile(cWord,AllTrim(mv_par07) + cArqRPS)
			EndIF
		EndIf
			
	Endif
	
	If mv_par11 == 2
		If (nOpcao == 5)
			
			aSize(aScope, 0)
			
			aAdd(aScope, {"oFil", oFil})
			AADD(aScope, {"nValDed", Transform(nValDed,"@E 999,999,999.99")})
			AADD(aScope, {"cObs", cObserv})
			AADD(aScope, {"cTrib", cTrib})
			AADD(aScope, {"aObs", aObserv})
			AADD(aScope, {"cServ", cServ})
			AADD(aScope, {"cDescrServ", cDescrServ})
		
			If !oAdvplml:OpenSection("PEDIDO", aScope, @cError)
				MsgAlert("Arquivo de layout do relatório inválido! Corrija o arquivo. Erro: " + cError)
				lItem := .F.
				Exit
			EndIf
		
			If !oAdvplml:DoSection("CABECALHO", aScope, @cError)
				MsgAlert("Arquivo de layout do relatório inválido! Corrija o arquivo. Erro: " + cError)
				lItem := .F.
				Exit
			EndIf
			
			If !oAdvplml:OpenSection("ITENS",aScope, @cError)
				MsgAlert("Arquivo de layout do relatório inválido! Corrija o arquivo. Erro: "+cError)
				lItem := .F.
				Exit
			EndIf	
			
			cFile := oAdvplml:GenerateHtml(cFile)
			If lItem .And. Empty(cFile)
				MsgAlert("Não foi possível gerar o relatório")
			EndIf
			
			If !lItem
				Exit
			EndIf
			
			If !SmIsHtml() .And. !Empty(cFile)
				cBrowser := oHtmlModel:Get("browser")
				If Empty(cBrowser)
					ShellExecute("open", cFile,"","", 1 )
				Else
					ShellExecute("open", cBrowser, cFile,"", 1 )
				EndIf
			EndIf
		
		EndIf
	EndIf
	
	SF3->(DbSkip())
	If nOpcao == 4
		cChave := xFilial("SF3") + SF3->F3_CLIEFOR + SF3->F3_NFISCAL + SF3->F3_SERIE
	Else
		cChave := ""
	Endif

Enddo

RestArea(aAreaSF2)
RestArea(aAreaSFT)
Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NfeQuebra ³ Autor ³Daniel A.M.Moreira  º Data ³  03/09/2009 º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua a quebra de acordo com os caracteres totais a serem  ³±±
±±³          ³impressos em determinado campo.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMImpRPS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NfeQuebra(cString)

cString := SubStr(cString,1,999)
cString := StrTran(cString," | ","|")	
cString := StrTran(cString,"|",chr(13))	

Return cString

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³	  1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()
Local lLoadAll   := FWIsAllMenu()
Local aRet

If lLoadAll .Or. mv_par11 == 1
	aRet :={	{ STR0014, "PesqBrw"		, 1 },;		//"Pesquisar"
					{ STR0015, "AxVisual" 	, 2 },;		//"Visualizar"
					{ STR0016, "SMRPSImp"	, 3 },;		//"Manual"
					{ STR0017, "SMRPSImp"	, 4 }}		//"Automatica"
Else
	aRet :={	{ STR0014, "PesqBrw"		, 1 },;		//"Pesquisar"
					{ STR0015, "AxVisual" 	, 2 };		//"Visualizar"
				}		//"Impressão HTML"
EndIf

If lLoadAll .Or. mv_par11 != 1
	aAdd(aRet, { "Impressão HTML", "SMRPSImp"	, 5 })
EndIf
	

Return(aRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NFePstServ³ Autor ³Daniel A.M.Moreira  º Data ³  03/09/2009 º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a forma/local da prestacao do servico.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = local onde esta estabelecido o cliente              ³±±
±±³          ³ExpC2 = estado onde o cliente esta estabelecido             ³±±
±±³          ³ExpC3 = local onde a empresa esta estabelecida              ³±±
±±³          ³ExpC4 = estado onde a empresa esta estabelecida             ³±±
±±³          ³ExpD5 = data do cancelamento do documento                   ³±±
±±³          ³ExpC6 = local de pagamento do imposto                       ³±±
±±³          ³ExpN7 = valor do ISS isento / outras                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retornos  ³RetC1 = situacao do RPS, podendo ser:                       ³±±
±±³          ³  T = Tributado no municipio                                ³±±
±±³          ³  I = Isento ou nao tributado, executado no municipio       ³±±
±±³          ³  F = Executado fora de SP                                  ³±±
±±³          ³  C = Cancelado                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMImpRPS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NFePstServ(cMunic,cEst,cMunExec,cEstExec,dDtCanc,cIssST,nIsenOutr)
                      
Local cPrestac	:= "T"
Local lDentro 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o municipio do cliente e o mesmo da empresa prestadora.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Alltrim(cMunic)$Alltrim(cMunExec) .And. Alltrim(cEst)==Alltrim(cEstExec)
	lDentro := .T.
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o documento e cancelado. Caso seja, nao e necessario informar a tributacao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(dDtCanc)
	cPrestac := "C" 
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o campo que indica em que local ocorrera o pagamento do imposto (F4_ISSST):³
	//³1 = Pagamento dentro do municipio (ira verificar se e tributado ou isento/outros)   ³
	//³2 = Pagamento fora do municipio                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cIssST == "2"
		cPrestac := "F"
	Else
		If cIssST == "1" 
			If nIsenOutr > 0
				cPrestac := "I"
			Else              
				cPrestac := "T"
			Endif
		Else        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso o campo de indicacao do pagamento do imposto nao exista ou esteja em branco,³
			//³sera analisado o municipio do cliente e a tributacao do documento.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lDentro        
				If nIsenOutr > 0
					cPrestac := "I"
				Else              
					cPrestac := "T"
				Endif
			Else 
				cPrestac := "T"
			Endif
		Endif
	Endif
Endif

Return cPrestac
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NfQtdServ ºAutor  ³Daniel A.M.Moreira  º Data ³  03/09/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a quantidade de servicos de um registro na tabela   º±±
±±º          ³SF3                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SMImpRPS                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NfQtdServ(cFilF3,cNF,cSerie,cCliFor,nAliq,cCodISS,lSFT)

Local cChave 	:= cFilF3+"S"+cSerie+cNF+cCliFor
Local nQtde		:= 0

If lSFT
	SFT->(dbSetOrder(1))
	SFT->(dbSeek(xFilial("SFT")+"S"+cSerie+cNF+cCliFor))
	
	Do While cChave == (xFilial("SFT")+"S"+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_CLIEFOR) .And. !(SFT->(Eof()))
	
		If SFT->FT_ALIQICM == nAliq .And. SFT->FT_CODISS == cCodISS
			nQtde += SFT->FT_QUANT    
		Endif
		
		SFT->(dbSkip())
		
	Enddo           
Else
	nQtde := 1
Endif

Return (nQtde)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetImpost ºAutor  ³Daniel A.M.Moreira  º Data ³  03/09/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o codigo do imposto e o valor                       º±±
±±º          ³Impostsos: IRRF, PIS, COFINS e CSLL retencao.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SMImpRPS                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RetImpost(cFilF3,cNF,cSerie,cCliFor,nValTot,lLimpa)

Local nX      := 0
Local cNFE	  := ""
Local aCampos := {}
Local aArqRet := {}
Local aIndice := {}
Local nValPis := 0
Local nValCsl := 0
Local nValCof := 0
Local nValIrf := 0

Default lLimpa := .F.
Default nValTot:= 0

If lLimpa
	aArqRet := {}
EndIf             

AADD(aCampos,{"TIPOIMP","C",002,0})
AADD(aCampos,{"VALIMP" ,"N",015,2})

cNFE :=	CriaTrab(aCampos)
dbUseArea(.T.,__LocalDriver,cNFE,"NFE")
IndRegua("NFE",cNFE,"TIPOIMP")
DbClearIndex()

AADD(aIndice,2)
AADD(aIndice,(xFilial("SE1")+cCliFor+cSerie+cNF))

SE1->(dbSetOrder(aIndice[1]))
SE1->(dbSeek(aIndice[2]))
//SumAbatRec(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_MOEDA,"V",SE1->E1_BAIXA,,@nValIrf,@nValCsl,@nValPis,@nValCof,0)	

If nValIrf > 0
	aadd(aArqRet,{nValIrf,"01"})
EndIf
If nValPis > 0
	aadd(aArqRet,{nValPis,"02"})
EndIf
If nValCof > 0
	aadd(aArqRet,{nValCof,"03"})
EndIf
If nValCsl > 0
	aadd(aArqRet,{nValCsl,"04"})
EndIf

nValTot := nValIrf+nValCof+nValPis+nValCsl

If len(aArqRet)>0
	For nX :=1 to Len(aArqRet)
		RECLOCK("NFE",.T.)
		NFE->TIPOIMP := aArqRet[nX][2]
		NFE->VALIMP  := aArqRet[nX][1]
		MsUnlock()
	Next nX
EndIf

Return(cNFE)



Function FGetFile()

Local cRootPath 	:= GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")
Local cNewPathArq	:= ""

If Right(cRootPath, 1) <> "\"
	cRootPath += "\"	
EndIf

If Empty(MV_PAR01)
	cNewPathArq	:= cGetFile( "Modelo de Documentos(*.DOT)  |*.DOT | " , "Selecione o arquivo *.DOT" )									
	                                                                          
	Iif ( !UPPER(cRootPath) $ UPPER(cNewPathArq) .And. !Empty( cNewPathArq ), cNewPathArq:=cRootPath+Substr(cNewPathArq,2,Len(cNewPathArq)),cNewPathArq:=Mv_Par01 )
	
	IF !Empty( cNewPathArq )
		IF Upper( Subst( AllTrim( cNewPathArq), - 3 ) ) == Upper( AllTrim( "DOT" ) )	
			Aviso( "Arquivo Selecionado:" , cNewPathArq , { "OK" } )
	    EndIF
	Else
	    Aviso("Cancelada a Seleção!","Você cancelou a seleção do arquivo." ,{ "OK" } )													
	    Return .T.
	EndIF
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Limpa o parametro para a Carga do Novo Arquivo                         ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	dbSelectArea("SX1")
	IF lAchou := ( SX1->( dbSeek( "IMPRPS" , .T. ) ) )
		RecLock("SX1",.F.,.T.)
		SX1->X1_CNT01 := cNewPathArq//Space( Len( SX1->X1_CNT01 ) )
		mv_par01 := cNewPathArq
		MsUnLock()
	EndIf
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} MsgNF
Retorna a mensagem da NF, juntando a mensagem digitada com a padrão

@return cRet Mensagem para a NF
@author Thiago Oliveira Santos
@since 25/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MsgNF
	Local cRet       := ""
	If SF2->(dbSeek(xFilial("SF2")+AllTrim(SF3->F3_NFISCAL)+SF3->F3_SERIE))
		cRet := MensNota(,.T.)
	EndIf
	
	Return cRet
Return