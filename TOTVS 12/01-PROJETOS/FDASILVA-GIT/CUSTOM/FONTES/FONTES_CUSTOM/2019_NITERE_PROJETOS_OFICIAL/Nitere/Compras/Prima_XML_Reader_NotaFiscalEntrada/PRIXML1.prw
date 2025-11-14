#INCLUDE "RWMAKE.CH"           // BIBLIOTECA COM FUNCOES SIMPLES
#INCLUDE "TOPCONN.CH"          // BIBLIOTECA COM FUNCOES PARA QUERYS
#INCLUDE "AP5MAIL.CH"          // BIBLIOTECA PARA FUNCOES DE ENVIO DE E-MAIL
#INCLUDE "PROTHEUS.CH"         // BIBLIOTECA RWMAKE ATUALIZADA
#INCLUDE "XMLXFUN.CH"

/** ------------------------------------------------------------------------------------------
{Protheus.doc} PRIXML1
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Nota Fiscal de Entrada - Leitura do arquivo XML e Gravação dos registros de Pre-Nota Fiscal de Entrada
@param: Nil
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIMA1A_1.00.01
@Uso: Protheus 11. TopConect. SqlServer
@PROCEXECSTART: Chamada por Menu Protheus11
@PROCEXECMAIN: PRIXML1(). Função principal de execução da rotina, preparação de ambiente
@PROCEXEC
D:\TOTVS11\NITERE\Protheus_Data\20150211_OFICIAL_NITERE_PROJETOS\Compras\Prima_XML_Reader_NotaFiscalEntrada\PRIXML1.prw
------------------------------------------------------------------------------------------ **/
User Function PRIXML1() 

Local cAlias      := "ZL7"

Private cCadastro := "Prima Projetos - Gerenciamento de Nota Fiscal Eletronica de Entrada - XML"
Private aRotina   := {}
Private cXmlFile  := ""
Private aCores    := {{"ZL7->ZL7_STATUS='1'", "BR_VERDE"} ,;
{"ZL7->ZL7_STATUS='0'", "BR_VERMELHO"}}

Public cXmlinfNFeIdgNfeLayout	:= ""		// Contem String da tag infNFe Id 
Public cXmlNfeLayout					:= ""		// Contem a Versão do Layout da Nota Fiscal Eletronica Ex: 2.0   3.10

aAdd(aRotina, {"Pesquisar"				,"AxPesqui",   0, 1})
aAdd(aRotina, {"Visualizar"				,"AxVisual",   0, 2})
aAdd(aRotina, {"Altera "   				,"U_PRIXML2('XML_ALTERA')",0,4})	
aAdd(aRotina, {"XML Importar"			,"U_PRIXML3()", 0, 3})		
aAdd(aRotina, {"XML Excluir"			,"U_PRIXML4()",   0, 4})		
aAdd(aRotina, {"XML Itens"				,"U_PRIXML5()",    0, 5})		
aAdd(aRotina, {"Gerar Pré-Nota"			,"U_PRIXML7()",   0, 8})	


DbSelectArea("ZL7")
DbSetOrder(1)
DbGoTop()

DbSelectArea("ZL8")
DbSetOrder(1)
DbGoTop()

DbSelectArea(cAlias)
DbSetOrder(1)
DbGoTop()

cTrbZ8            := CriaTrab(nil, .F.)
cKey              := IndexKey()
cFiltro           := "ZL7_RECEB <> '1'"

IndRegua(cAlias, cTrbZ8, cKey, , cFiltro, "Aguarde...")
mBrowse(6, 1, 22, 75, cAlias, , "ZL7_STATUS", , , , aCores, , , )
Return(.T.)






/** ------------------------------------------------------------------------------------------
{Protheus.doc} PRIXML2
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Nota Fiscal de Entrada - Altera campos do Cabeçãrio da Nota Fiscal
@param: cParRecebido NOme da rotina que sera executada
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIMA1A_1.00.01
------------------------------------------------------------------------------------------ **/
User Function PRIXML2(cParRecebido)

PUBLIC cPar01RotinaExecutar	:= cParRecebido

Do Case
Case UPPER(AllTrim(cPar01RotinaExecutar))  = "XML_ALTERA"
     MsgBox("Prima Informa. NUMERO DA NOTA FISCAL. Observe / Informe a quantidade de ZEROS a esquerda do Numero da Nota Fiscal (se houver)")
     Fun101AjustaItenNota(cParRecebido)
Endcase
Return()



/** ------------------------------------------------------------------------------------------
{Protheus.doc} PRIXML3()
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Nota Fiscal de Entrada - Leitura do arquivo XML e Gravação dos registros de Pre-Nota Fiscal de Entrada
@param: Nil
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIMA1A_1.00.01
------------------------------------------------------------------------------------------ **/

User Function PRIXML3()
Local cArq          := ""
Local cDrive        := ""
Local cDir          := ""
Local cNome         := ""
Local cExt          := ""
Local cError        := ""
Local cWarning      := ""
Private cArqsn      := ""

MsgInfo("Selecione o arquivo XML para importação.")

cArq                := cGetFile("Arquivo XML Referente NFe (.XML)|*.XML", "Seleciona arquivo XML Referente NFe.", 0, "C:\", .T., , .F.)

If (!File(cArq))
	MsgInfo("Arquivo XML informado não foi encontrado: " + cArq)
	Return(.F.)
Endif

SplitPath(cArq, @cDrive, @cDir, @cNome, @cExt)

If (CPYT2S(cArq, "\nfe\xml\"))
	oXml              := XmlParserFile("\nfe\xml\" + cNome + cExt, "_", @cError, @cWarning)
	cArqsn := "\nfe\xml\" + cNome + cExt
	MsgRun("Processando arquivo, aguarde...","Importação de XML",{|| U_PRIXML6(oXml,cArqsn) }) 
Else
	Alert("Falha na conexão com o servidor, contate o Administrador!!") 
	Return(.F.)
Endif
Return(.T.)









/** ------------------------------------------------------------------------------------------
{Protheus.doc} PRIXML4
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Nota Fiscal de Entrada - Excluir Registros de arquivo XML Importado
@param: Nil
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIXML4.00.01
------------------------------------------------------------------------------------------ **/

User Function PRIXML4()
Local cQuery := ""

If (MsgYesNo("Arquivo Eletronixo XML será excluído. Deseja continuar?"))
	cQuery     := "UPDATE " + RetSQLName("ZL7") + "            "
	cQuery     += " SET D_E_L_E_T_ = '*'                       "
	cQuery     += " WHERE ZL7_NNF = '" + ZL7->ZL7_NNF + "'     "
	cQuery     += " AND ZL7_SERIE = '" + ZL7->ZL7_SERIE + "'   "
	cQuery     += " AND ZL7_CLIENT = '" + ZL7->ZL7_CLIENT + "' "
	cQuery     += " AND ZL7_LOJA = '" + ZL7->ZL7_LOJA + "'     "
	TcSQLExec(cQuery)
	
	cQuery     := "UPDATE " + RetSQLName("ZL8") + "            "
	cQuery     += " SET D_E_L_E_T_ = '*'                       "
	cQuery     += " WHERE ZL8_NNF = '" + ZL7->ZL7_NNF + "'     "
	cQuery     += " AND ZL8_SERIE = '" + ZL7->ZL7_SERIE + "'   "
	cQuery     += " AND ZL8_CLIENT = '" + ZL7->ZL7_CLIENT + "' "
	cQuery     += " AND ZL8_LOJA = '" + ZL7->ZL7_LOJA + "'     "
	TcSQLExec(cQuery)
Endif
Return(.T.)








/** ------------------------------------------------------------------------------------------
{Protheus.doc} PRIXML5
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Nota Fiscal de Entrada - Exibe Itens do Arquivo XML
@param: Nil
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIXML5.00.01
------------------------------------------------------------------------------------------ **/
User Function PRIXML5()
Local cAlias      := "ZL8"
Private cCadastro := "Itens da NFe"
Private aRotina   := {}
Private aCores    := {{'ZL8->ZL8_STATUS="N"', 'BR_VERMELHO'} ,;
{'ZL8->ZL8_STATUS="R"', 'BR_AZUL'} ,;
{'ZL8->ZL8_STATUS="V"', 'BR_AMARELO'} ,;
{'ZL8->ZL8_STATUS="E"', 'BR_VERDE'}}

aAdd(aRotina, {"Pesquisar",    "AxPesqui",   0, 1})
aAdd(aRotina, {"Visualizar",   "AxVisual",   0, 2})
aAdd(aRotina, {"Alterar","AxAltera",0,4})

DbSelectArea(cAlias)
DbSetOrder(1)
DbGoTop()

cTrbZ8 := CriaTrab(nil, .F.)
cKey   := IndexKey()
cFiltro := "ZL8_NNF == '" + ZL7->ZL7_NNF + "'" + ;
" .AND. ZL8_SERIE == '" + ZL7->ZL7_SERIE + "'" + ;
" .AND. ZL8_CLIENT == '" + ZL7->ZL7_CLIENT + "'" + ;
" .AND. ZL8_LOJA == '" + ZL7->ZL7_LOJA + "'"

IndRegua(cAlias, cTrbZ8, cKey, , cFiltro, "Aguarde...")
mBrowse(6, 1, 22, 75, cAlias, , "ZL8_STATUS", , , , aCores, , ,)
Return(.T.)


















/** ------------------------------------------------------------------------------------------
{Protheus.doc} PRIXML6()
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Nota Fiscal de Entrada - Processa a Leitura do arquivo XML e Gravação dos registros de Pre-Nota Fiscal de Entrada
@param: Nil
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIXML6.00.01
------------------------------------------------------------------------------------------ **/

User Function PRIXML6(oXml,cArqsn)
Local cForCliCnpj   := ""
Local cCnpj         := ""
Local cNNF          := ""
Local cSerie        := ""
Local cQuery        := ""
Local cStatusF      := ""
Local cCodForn      := ""
Local cLoja         := ""
Local cUF           := ""
Local nItens        := 0
Local nI            := 0
Local nRegs         := 0
Local nPIPI         := 0
Local nVIPI         := 0

Do Case
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "11")
		cUF           := "RO"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "12")
		cUF           := "AC"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "13")
		cUF           := "AM"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "14")
		cUF           := "RR"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "15")
		cUF           := "PA"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "16")
		cUF           := "AP"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "17")
		cUF           := "TO"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "21")
		cUF           := "MA"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "22")
		cUF           := "PI"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "23")
		cUF           := "CE"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "24")
		cUF           := "RN"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "25")
		cUF           := "PB"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "26")
		cUF           := "PE"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "27")
		cUF           := "AL"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "28")
		cUF           := "SE"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "29")
		cUF           := "BA"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "31")
		cUF           := "MG"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "32")
		cUF           := "ES"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "33")
		cUF           := "RJ"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "35")
		cUF           := "SP"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "41")
		cUF           := "PR"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "42")
		cUF           := "SC"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "43")
		cUF           := "RS"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "50")
		cUF           := "MS"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "51")
		cUF           := "MT"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "52")
		cUF           := "GO"
	Case (AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_cUF:Text) = "53")
		cUF           := "DF"
	OtherWise
		cUF           := "EX"
EndCase

cCnpj               := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_emit:_CNPJ:Text)
cForCliCnpj         := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_emit:_xNome:Text)
cNNF                := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_nNF:Text)
cSerie              := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_serie:Text)

cQuery              := "SELECT A2_COD, A2_LOJA FROM " + RetSQLName("SA2") + " "
cQuery              += " WHERE A2_CGC = '" + cCnpj + "'                       "
cQuery              += " AND D_E_L_E_T_ = ''                                  "

If (Select("TMA") > 0)
	TMA->(DbCloseArea())
Endif

TcQuery cQuery NEW ALIAS "TMA"
DbSelectArea("TMA")
TMA->(DbGoTop())

If eof()
   MsgBox("Não sera possivel continuar. O emitente informado no arquivo XML não foi encontrado no cadastro CNPJ = " + cCnpj + "  Razão Social = " + cForCliCnpj)
   TMA->(DbCloseArea())
   Return(.F.)
Endif

If ((!Empty(TMA->A2_COD)) .AND. (!Empty(TMA->A2_LOJA)))
	cStatusF          := "1"
	cCodForn          := AllTrim(TMA->A2_COD)
	cLoja             := AllTrim(TMA->A2_LOJA)
Else
	cStatusF          := "0"
	cCodForn          := ""
	cLoja             := ""
Endif

TMA->(DbCloseArea())

cQuery              := "SELECT COALESCE(COUNT(*), 0) AS REGS FROM " + RetSQLName("ZL7") + " "
cQuery              += " WHERE ZL7_CNPJ = '" + cCnpj + "'                                   "
cQuery              += " AND ZL7_NNF = '" + cNNF + "'                                       "
cQuery              += " AND ZL7_SERIE = '" + cSerie + "'                                   "
cQuery              += " AND D_E_L_E_T_ = ''                                                "

If (Select("TMA") > 0)
	TMA->(DbCloseArea())
Endif

TcQuery cQuery NEW ALIAS "TMA"
DbSelectArea("TMA")
TMA->(DbGoTop())

If (TMA->REGS > 0)
	Alert("Este arquivo XML já foi importado para o sistema. Selecione outro")
	Return(.F.)
Endif

TMA->(DbCloseArea())


SAVE oXml XMLSTRING cXmlFile

RecLock("ZL7", .T.)
ZL7->ZL7_STATUS   := cStatusF
ZL7->ZL7_FILIAL   := xFilial("ZL7")
ZL7->ZL7_CLIENT   := cCodForn
ZL7->ZL7_LOJA     := cLoja
ZL7->ZL7_NNF      := cNNF
ZL7->ZL7_SERIE    := cSerie
ZL7->ZL7_CNPJ     := cCnpj

// Prima informa tratamento temporario apenas para liberação emergencial - NITERE
// Inicia tratamento para versão de Layout da nota fiscal 
// cXmlinfNFeIdgNfeLayout	:= AllTrim(oXml:_nfeProc:_NFe:_infNFe:_Id:versao:Text)		// Contem String da tag infNFe Id 
cXmlNfeLayout		:= "3.10"		// Contem a Versão do Layout da Nota Fiscal Eletronica Ex: 2.0   3.10


Do Case
Case cXmlNfeLayout	= "2.0"
			ZL7->ZL7_EMISSA   := CToD(SubStr(oXml:_nfeProc:_NFe:_infNFe:_ide:_dEmi:Text, 9, 2) + "/" + SubStr(oXml:_nfeProc:_NFe:_infNFe:_ide:_dEmi:Text, 6, 2) + "/" + SubStr(oXml:_nfeProc:_NFe:_infNFe:_ide:_dEmi:Text, 1, 4))
Case cXmlNfeLayout	= "3.10"
			ZL7->ZL7_EMISSA   := CToD(SubStr(oXml:_nfeProc:_NFe:_infNFe:_ide:_dhEmi:Text, 9, 2) + "/" + SubStr(oXml:_nfeProc:_NFe:_infNFe:_ide:_dhEmi:Text, 6, 2) + "/" + SubStr(oXml:_nfeProc:_NFe:_infNFe:_ide:_dhEmi:Text, 1, 4))
Endcase


If ((XmlChildEx(oXml:_nfeProc:_NFe:_infNFe, "_cobr") != nil) .AND. ;
	(XmlChildEx(oXml:_nfeProc:_NFe:_infNFe:_cobr:_dup, "_dVenc") != nil))
	ZL7->ZL7_DTVENC := CToD(SubStr(oXml:_nfeProc:_NFe:_infNFe:_cobr:_dup:_dVenc:Text, 9, 2) + "/" + ;
	SubStr(oXml:_nfeProc:_NFe:_infNFe:_cobr:_dup:_dVenc:Text, 6, 2) + "/" + ;
	SubStr(oXml:_nfeProc:_NFe:_infNFe:_cobr:_dup:_dVenc:Text, 1, 4))
Else
	ZL7->ZL7_DTVENC := dDataBase + 5
Endif
ZL7->ZL7_UF       := cUF
ZL7->ZL7_RAZAO    := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_emit:_xNome:Text)
ZL7->ZL7_IE       := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_emit:_IE:Text)
ZL7->ZL7_PAIS     := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit:_xPais:Text)
ZL7->ZL7_ENDERE   := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit:_xLgr:Text) + ", " + ;
AllTrim(oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit:_nro:Text)
If (XmlChildEx(oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit, "_CEP") != nil)
	ZL7->ZL7_CEP    := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit:_CEP:Text)
Else
	ZL7->ZL7_CEP    := ""
Endif

ZL7->ZL7_CIDADE   := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit:_xMun:Text)
ZL7->ZL7_BAIRRO   := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit:_xBairro:Text)
ZL7->ZL7_TOTNF    := Val(AllTrim(oXml:_nfeProc:_NFe:_infNFe:_total:_ICMSTot:_vNF:Text))
ZL7->ZL7_RECEB    := "0"

ZL7->ZL7_NFELET   := AllTrim(oXml:_nfeProc:_protNFe:_infProt:_chNFe:Text) // NFe
ZL7->ZL7_CHVNFE   := AllTrim(oXml:_nfeProc:_protNFe:_infProt:_chNFe:Text) // NFe


ZL7->ZL7_CODNFE   := AllTrim(oXml:_nfeProc:_protNFe:_infProt:_nProt:Text) // Cod NFe
ZL7->ZL7_EMINFE   := Ctod(SubStr(AllTrim(oXml:_nfeProc:_protNFe:_infProt:_dhRecbto:Text),9,2) + "/" + SubStr(AllTrim(oXml:_nfeProc:_protNFe:_infProt:_dhRecbto:Text),6,2) + "/" + SubStr(AllTrim(oXml:_nfeProc:_protNFe:_infProt:_dhRecbto:Text),1,4))// Emissao NFe
ZL7->ZL7_HORNFE   := SubStr(Alltrim(oXml:_nfeProc:_protNFe:_infProt:_dhRecbto:Text),AT('T',Alltrim(oXml:_nfeProc:_protNFe:_infProt:_dhRecbto:Text))+1,10)// Hora NFe
ZL7->ZL7_CREDNF   := Val(AllTrim(oXml:_nfeProc:_NFe:_infNFe:_total:_ICMSTot:_vNF:Text))
If Type("OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Transporta:_CNPJ")  <> "U"
	ZL7->ZL7_TRANSP   := "Empresa: " + Alltrim(OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Transporta:_xNome:Text) +", CNPJ: "+ Alltrim(OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Transporta:_CNPJ:Text)// Transp
Endif
If Type("OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Transporta:_IE")  <> "U"
	ZL7->ZL7_TRANSP   := "Empresa: " + Alltrim(OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Transporta:_xNome:Text) +", IE: "+ Alltrim(OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Transporta:_IE:Text)// Transp
Endif
If Type("OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Vol:_PesoL")  <> "U"
	ZL7->ZL7_PLIQUI   := Val(Alltrim(OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Vol:_PesoL:Text))// Peso Liquido
Endif
If Type("OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Vol:_PesoB")  <> "U"
	ZL7->ZL7_PBRUTO   := Val(Alltrim(OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Vol:_PesoB:Text))// Peso Bruto
Endif
If Type("OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Vol:_eSp")  <> "U"
	ZL7->ZL7_ESPEC1   := Alltrim(Alltrim(OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Vol:_eSp:Text))// Especie 1
Endif
If Type("OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Vol:_qVol")  <> "U"
	ZL7->ZL7_VOLUM1   := Val(Alltrim(OXml:_nfeProc:_Nfe:_InfNfe:_Transp:_Vol:_qVol:Text))// Volume 1
Endif
ZL7->ZL7_ENDXML   := cArqsn
//ZL7->ZL7_MEMXML   := Alltrim(cXmlFile)
ZL7->(MsUnlock())

nItens              := Iif(Type("oXml:_nfeProc:_NFe:_infNFe:_det") == "A", Len(oXml:_nfeProc:_NFe:_infNFe:_det), 1)

For nI := 1 To nItens
	cQuery            := "SELECT COALESCE(COUNT(B1_COD), 0) AS REGS FROM " + RetSQLName("SB1") + "                  "
	If (nItens != 1)
		cQuery          += " WHERE B1_COD = '" + AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det[nI]:_prod:_cProd:Text) + "' "
	Else
		cQuery          += " WHERE B1_COD = '" + AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det:_prod:_cProd:Text) + "'     "
	Endif
	cQuery            += " AND D_E_L_E_T_ = ''                                                                      "
	
	If (Select("TMA") > 0)
		TMA->(DbCloseArea())
	Endif
	
	TcQuery cQuery NEW ALIAS "TMA"
	DbSelectArea("TMA")
	TMA->(DbGoTop())
	
	If (TMA->(!Eof()))
		nRegs           := TMA->REGS
	Endif
	
	TMA->(DbCloseArea())
	
	If (nItens != 1)
		nPIPI           := Iif(Type("oXml:_nfeProc:_NFe:_infNFe:_det[nI]:_imposto:_IPI:_IPITrib:_pIPI") != "U", ;
		Val(AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det:_imposto:_IPI:_IPITrib:_pIPI:Text)), 0)
		nVIPI           := Iif(Type("oXml:_nfeProc:_NFe:_infNFe:_det[nI]:_imposto:_IPI:_IPITrib:_vIPI") != "U", ;
		Val(AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det:_imposto:_IPI:_IPITrib:_vIPI:Text)), 0)
	Else
		nPIPI           := Iif(Type("oXml:_nfeProc:_NFe:_infNFe:_det:_imposto:_IPI:_IPITrib:_pIPI") != "U", ;
		Val(AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det:_imposto:_IPI:_IPITrib:_pIPI:Text)), 0)
		nVIPI           := Iif(Type("oXml:_nfeProc:_NFe:_infNFe:_det:_imposto:_IPI:_IPITrib:_vIPI") != "U", ;
		Val(AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det:_imposto:_IPI:_IPITrib:_vIPI:Text)), 0)
	Endif
	
	RecLock("ZL8", .T.)
	ZL8->ZL8_CLIENT     := ZL7->ZL7_CLIENT
	ZL8->ZL8_LOJA       := ZL7->ZL7_LOJA
	ZL8->ZL8_FILIAL     := xFilial("ZL8")
	ZL8->ZL8_NNF        := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_nNF:Text)
	ZL8->ZL8_SERIE      := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_ide:_serie:Text)
	ZL8->ZL8_ITEM       := StrZero(nI, 4)
	If (nItens != 1)
		ZL8->ZL8_CODPRO   := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det[nI]:_prod:_cProd:Text)
		ZL8->ZL8_DESC     := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det[nI]:_prod:_xProd:Text)
		ZL8->ZL8_UM       := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det[nI]:_prod:_uCom:Text)
		ZL8->ZL8_UNITA    := Val(AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det[nI]:_prod:_vUnCom:Text))
		ZL8->ZL8_QTDE     := Val(AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det[nI]:_prod:_qCom:Text))
		ZL8->ZL8_TOTITE   := Val(AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det[nI]:_prod:_vProd:Text))
	Else
		ZL8->ZL8_CODPRO   := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det:_prod:_cProd:Text)
		ZL8->ZL8_DESC     := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det:_prod:_xProd:Text)
		ZL8->ZL8_UM       := AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det:_prod:_uCom:Text)
		ZL8->ZL8_UNITA    := Val(AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det:_prod:_vUnCom:Text))
		ZL8->ZL8_QTDE     := Val(AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det:_prod:_qCom:Text))
		ZL8->ZL8_TOTITE   := Val(AllTrim(oXml:_nfeProc:_NFe:_infNFe:_det:_prod:_vProd:Text))
	EndIf
	ZL8->ZL8_PIPI       := nPIPI
	ZL8->ZL8_VIPI       := nVIPI
	If (nRegs > 0)
		ZL8->ZL8_STATUS := "R"
	Else
		ZL8->ZL8_STATUS := "N"
	Endif
	ZL8->(MsUnlock())
Next nI
DbSelectArea("SA2")
SA2->(DbSetOrder(3))
SA2->(DbGoTop())
If SA2->(DbSeek(XFilial("SA2")+cCnpj))
   ApMsgInfo("Sucesso. Arquivo XML foi importado. Proxima etapa é realizar validação e ajustes mo cabeçãrio para possibilitar gerar Pre-Nota Fiscal para o Fornecedor '" + Alltrim(SA2->A2_NOME) + "'")
Else
	Alert("O Fornecedor desta Nf-e nao foi encontrado no Cadastro de Fornecedores. Solicite o Cadastro e faça correção no cabeção do arquivo XML - " + Alltrim(SA2->A2_NOME) )
Endif
Return(.T.)







/** ------------------------------------------------------------------------------------------
{Protheus.doc} PRIXML7
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Nota Fiscal de Entrada - Gera Pre-Nota Fiscal de Entrada a partir dos registros do arquivo XML
@param: Nil
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIMA1A_1.00.01
------------------------------------------------------------------------------------------ **/
User Function PRIXML7()

Local lLZ7Erro	:= .F.
Local lLZ8Erro	:= .F.

Local cQuery        := ""
Local cZL7_NNF   	:= ZL7->ZL7_NNF   	
Local cZL7_SERIE   	:= ZL7->ZL7_SERIE
Local cZL7_DOCESP  	:= ZL7->ZL7_DOCESP
Local cZL7_EMISSA  	:= ZL7->ZL7_EMISSA
Local cZL7_CLIENT  	:= ZL7->ZL7_CLIENT
Local cZL7_LOJA  	:= ZL7->ZL7_LOJA

Private aCab        := {}
Private aLinha      := {}
Private aItens      := {}
Private ItemSeq     := 1
Private lMsErroAuto := .F.

// Inicia processo de validação antes de aplicar execauto
DbSelectArea("ZL8")
If Empty(ZL7->ZL7_TIPONF)
   MsgBox("Não é possivel Gerar Pre-Nota. Campo Tipo de Nota Fiscal não foi informado")
   Return()
Endif
If Empty(ZL7->ZL7_NNF)
   MsgBox("Não é possivel Gerar Pre-Nota. Campo Numero de Nota Fiscal não foi informado")
   Return()
Endif
If Empty(ZL7->ZL7_SERIE)
   MsgBox("Não é possivel Gerar Pre-Nota. Campo Serie de Nota Fiscal não foi informado")
   Return()
Endif
If Empty(ZL7->ZL7_DOCESP)
   MsgBox("Não é possivel Gerar Pre-Nota. Campo Especie de Nota Fiscal não foi informado")
   Return()
Endif
If Empty(ZL7->ZL7_EMISSA)
   MsgBox("Não é possivel Gerar Pre-Nota. Campo Data Emissão de Nota Fiscal não foi informado")
   Return()
Endif
   
// Valida Itens da nota fiscal
// Inicia processo de gravar em ZL8 o que foi alterado em ZL7
cQuery  := "SELECT ZL8.R_E_C_N_O_ AS ZL8RECNO  "
cQuery  += " FROM	"+RetSqlName("ZL8")+" ZL8 "
cQuery  += " Where ZL8.D_E_L_E_T_  <> '*'  "
cQuery  += " AND ZL8.ZL8_FILIAL='"+xFilial("ZL8")+"'   "
cQuery  += " AND ZL8.ZL8_NNF + ZL8.ZL8_SERIE + ZL8.ZL8_CLIENT + ZL8.ZL8_LOJA = '"  + cZL7_NNF + cZL7_SERIE + cZL7_CLIENT + cZL7_LOJA + "'  "
ChangeQuery(cQuery)
TcQuery cQuery NEW ALIAS "TMP01"

dbSelectArea("TMP01")
dbGotop()
While !eof()
      dbSelectArea("ZL8")
      dbGoto(TMP01->ZL8RECNO)
      dbSelectArea("SB1")
      dbSetOrder(1)
      dbGotop()
      If !dbSeek(xFilial("SB1") + ZL8->ZL8_CODPRO )
         MsgBox("O codigo de material " + ZL8->ZL8_CODPRO + "   Item " + ZL8->ZL8_ITEM  + "  não foi encontrado no cadastro de material" )
         lLZ8Erro	:= .T.         
      Endif
      dbSelectArea("TMP01")
      dbSkip()
Enddo
DBSelectArea("TMP01")
TMP01->(DBCloseArea())
dbSelectArea("ZL7")      
If lLZ8Erro	= .T.         
   MsgBox("Não é possivel Gerar Pre-Nota. Realizar correções necessarias")
   Return()
Endif


aCab                := {{"F1_TIPO",    ZL7->ZL7_TIPONF,             nil} ,;
{"F1_FORMUL",  "N",             nil} ,;
{"F1_EMISSAO", ZL7->ZL7_EMISSA, nil} ,;
{"F1_FORNECE", ZL7->ZL7_CLIENT, nil} ,;
{"F1_LOJA",    ZL7->ZL7_LOJA,   nil} ,;
{"F1_SERIE",   ZL7->ZL7_SERIE,  nil} ,;
{"F1_DOC",     ZL7->ZL7_NNF,    nil} ,;
{"F1_ESPECIE", ZL7->ZL7_DOCESP, nil} ,;
{"F1_EST",     ZL7->ZL7_UF,     nil} ,;
{"F1_COND",    "60X",           nil} ,;
{"F1_NFELETR", ZL7->ZL7_NFELET, nil} ,;    		// = F1_NFELETR,C,9 Nota Fiscal Eletronica   
{"F1_CODNFE",  ZL7->ZL7_CODNFE, nil} ,;    		// = F1_CODNFE , C,50 Codigo verificacao NF-e  
{"F1_CHVNFE",  AllTrim(ZL7->ZL7_CHVNFE), nil} ,;   // = F1_CHVNFE , C,44 Chave NF-e  
{"F1_EMINFE",  ZL7->ZL7_EMINFE, nil} ,;
{"F1_HORNFE",  ZL7->ZL7_HORNFE, nil} ,;
{"F1_CREDNFE", ZL7->ZL7_CREDNF, nil} ,;
{"F1_NUMRPS",  ZL7->ZL7_NUMRPS, nil} ,;
{"F1_TRANSP",  ZL7->ZL7_TRANSP, nil} ,;
{"F1_PLIQUI",  ZL7->ZL7_PLIQUI, nil} ,;
{"F1_PBRUTO",  ZL7->ZL7_PBRUTO, nil} ,;
{"F1_ESPECI1", ZL7->ZL7_ESPEC1, nil} ,;
{"F1_VOLUME1", ZL7->ZL7_VOLUM1, nil} ,;
{"F1_ESPECI2", ZL7->ZL7_ESPEC2, nil} ,;
{"F1_VOLUME2", ZL7->ZL7_VOLUM2, nil} ,;
{"F1_ESPECI3", ZL7->ZL7_ESPEC3, nil} ,;
{"F1_VOLUME3", ZL7->ZL7_VOLUM3, nil} ,;
{"F1_ESPECI4", ZL7->ZL7_ESPEC4, nil} ,;
{"F1_VOLUME4", ZL7->ZL7_VOLUM4, nil}}



// Verifica se nota fiscal ja existe
DbSelectArea("SF1")
SF1->(DbSetOrder(1))
SF1->(DbGoTop())
If SF1->(DbSeek(XFilial('SF1')+ZL7->ZL7_NNF+ZL7->ZL7_SERIE+ZL7->ZL7_CLIENT+ZL7->ZL7_LOJA))
   MsgBox("Não é possivel continuar. Nota Fiscal / Serie para este fornecedor ja foi incluida" )
   Return()
Endif


// Ultima etapa. Solicita confirmação do usuario
If !(MsgYesNo("Confirma Geração da Pre-Nota Fiscal de Entrada. Arquivo Eletronixo XML será excluído. Deseja continuar?"))
   Return()
Endif


DbSelectArea("ZL8")
ZL8->(DbSetOrder(1))
ZL8->(DbGoTop())

If (ZL8->(DbSeek(xFilial("ZL8") + ZL7->ZL7_NNF + ZL7->ZL7_SERIE + ZL7->ZL7_CLIENT + ZL7->ZL7_LOJA)))
	While (ZL8->(!Eof()) .AND. ;
		ZL7->ZL7_NNF == ZL8->ZL8_NNF .AND. ;
		ZL7->ZL7_SERIE == ZL8->ZL8_SERIE .AND. ;
		ZL7->ZL7_CLIENT == ZL8->ZL8_CLIENT .AND. ;
		ZL7->ZL7_LOJA == ZL8->ZL8_LOJA)
		aAdd(aLinha, {"D1_ITEM", StrZero(ItemSeq, 4), nil})
		aAdd(aLinha, {"D1_COD", PadR(AllTrim(ZL8->ZL8_CODPRO), 15, " "), nil})
		aAdd(aLinha, {"D1_UM", ZL8->ZL8_UM, nil})
		aAdd(aLinha, {"D1_QUANT", ZL8->ZL8_QTDE, nil})
		aAdd(aLinha, {"D1_VUNIT", ZL8->ZL8_UNITA, nil})
		aAdd(aLinha, {"D1_TOTAL", ZL8->ZL8_QTDE * ZL8->ZL8_UNITA, nil})
		aAdd(aItens, aLinha)
		
		aLinha := {}
		ItemSeq += 1
		
		ZL8->(DbSkip())
	Enddo
	
	If (ZL7->ZL7_STATUS == "1")
		Processa({|nLastKey| Fun100GeraPreNota()}, "Gerando documento de Pré-Nota... " + ZL7->ZL7_NNF + "/" + ZL7->ZL7_SERIE)
	Else
		Alert("As atualizações ainda não foram executadas para esta Nota Fiscal de Entrada, favor verificar...")
	Endif
Endif










/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun100GeraPreNota
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Nota Fiscal de Entrada - Gera Pre-Nota Fiscal de Entrada a partir dos registros do arquivo XML
@param: Nil
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIMA1A_1.00.01
------------------------------------------------------------------------------------------ **/
Static Function Fun100GeraPreNota()

BEGIN TRANSACTION
MSExecAuto({|x,y,z| MATA140(x,y,z)}, aCab, aItens, 3)

If (lMsErroAuto)
	MsgStop("O documento não foi gerado, verifique o motivo e solicite a alteração do documento!!", "Prima")
	MostraErro()
	DisarmTransaction()
	break
Else
	ApMsgInfo("Pré-Nota gerada com sucesso, verifique na Rotina de Pré-Nota de Entrada!")
	
	If (RecLock("ZL7", .F.))
		Replace ZL7->ZL7_RECEB With "1"
		ZL7->(MsUnlock())
	Endif
	DbSelectArea("SF1")
	SF1->(DbSetOrder(1))
	SF1->(DbGoTop())
	If SF1->(DbSeek(XFilial('SF1')+ZL7->ZL7_NNF+ZL7->ZL7_SERIE+ZL7->ZL7_CLIENT+ZL7->ZL7_LOJA))
		If RecLock("SF1",.F.)
			Replace SF1->F1_CHVNFE  WITH ZL7->ZL7_NFELET
			Replace SF1->F1_CODNFE  With ZL7->ZL7_CODNFE
			Replace SF1->F1_EMINFE  With ZL7->ZL7_EMINFE
			Replace SF1->F1_HORNFE  With StrTran(ZL7->ZL7_HORNFE,":","")
			Replace SF1->F1_CREDNFE With ZL7->ZL7_CREDNF
			SF1->(MsUnLock())
		Endif
	Endif
Endif
END TRANSACTION

MsUnlockAll()
Return(.T.)









     




/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun101AjustaItenNota
Projeto Prima NITERE SUPORTE SOLUÇÃO FISCAL
Nota Fiscal de Entrada - Ajusta Itens da Nota Fiscal
@param: Nil
@author: PRIMA PPS PRIMA PROCESSAMENTO DE DADOS - Divisão Projetos - NITERE Solicitante. Projeto Funcional.Paulo Melo  Projeto Logico.Paulo Melo Codificação. Equipe Fiscal 
@since: 10/08/2014
@version:  PRIMA1A_1.00.01
------------------------------------------------------------------------------------------ **/
Static Function Fun101AjustaItenNota(cParRecebido)

Local cQuery        := ""
Local cZL7_NNF   	:= ZL7->ZL7_NNF   	
Local cZL7_SERIE   	:= ZL7->ZL7_SERIE
Local cZL7_DOCESP  	:= ZL7->ZL7_DOCESP
Local cZL7_EMISSA  	:= ZL7->ZL7_EMISSA
Local cZL7_CLIENT  	:= ZL7->ZL7_CLIENT
Local cZL7_LOJA  	:= ZL7->ZL7_LOJA

Private cString := "ZL7"

dbSelectArea(cString)
AxAltera("ZL7",RECNO(),4)

// Verifica se houve alteração
If ZL7->ZL7_NNF + ZL7->ZL7_SERIE + ZL7->ZL7_CLIENT + ZL7->ZL7_LOJA =  cZL7_NNF + cZL7_SERIE + cZL7_CLIENT + cZL7_LOJA
   Return()
Endif   


// Inicia processo de gravar em ZL8 o que foi alterado em ZL7
cQuery  := "SELECT ZL8.R_E_C_N_O_ AS ZL8RECNO  "
cQuery  += " FROM	"+RetSqlName("ZL8")+" ZL8 "
cQuery  += " Where ZL8.D_E_L_E_T_  <> '*'  "
cQuery  += " AND ZL8.ZL8_FILIAL='"+xFilial("ZL8")+"'   "
cQuery  += " AND ZL8.ZL8_NNF + ZL8.ZL8_SERIE + ZL8.ZL8_CLIENT + ZL8.ZL8_LOJA = '"  + cZL7_NNF + cZL7_SERIE + cZL7_CLIENT + cZL7_LOJA + "'  "
ChangeQuery(cQuery)
TcQuery cQuery NEW ALIAS "TMP01"

dbSelectArea("TMP01")
dbGotop()
While !eof()
      dbSelectArea("ZL8")
      dbGoto(TMP01->ZL8RECNO)
      RecLock( "ZL8", .F. )
      Replace ZL8->ZL8_NNF		With ZL7->ZL7_NNF
      Replace ZL8->ZL8_SERIE	With ZL7->ZL7_SERIE
      Replace ZL8->ZL8_CLIENT	With ZL7->ZL7_CLIENT
      Replace ZL8->ZL8_LOJA		With ZL7->ZL7_LOJA
	  	Replace ZL8->ZL8_DESC     With Posicione("SB1", 1, xFilial("SB1") + ZL8->ZL8_CODPRO, "SB1->B1_DESC")
	  	Replace ZL8->ZL8_UM       With Posicione("SB1", 1, xFilial("SB1") + ZL8->ZL8_CODPRO, "SB1->B1_UM")
      ZL8->( msUnlock() )
      dbSelectArea("TMP01")
      dbSkip()
Enddo
DBSelectArea("TMP01")
TMP01->(DBCloseArea())

dbSelectArea("ZL7")      
Return()