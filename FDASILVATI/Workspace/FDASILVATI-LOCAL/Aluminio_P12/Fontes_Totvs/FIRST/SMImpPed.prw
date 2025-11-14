#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#Include 'ISAMQry.ch.


#Define  drSeAmbienteTeste   (FindFunction("u_fXYAntonio") .and. (u_fXYAntonio()=="Meu Teste"))

//-------------------------------------------------------------------
/*/{Protheus.doc} SmImpIntegra
Importa arquivo txt com dados de Pedido de Venda ou Compras automaticamente.

@author Antonio C Ferreira

@since 14/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Function SmImpIntegra(lTela)
Local oLogger       := Logger():New("Importação balança")
Local cArquivo   := GetMV("MV_ARQBALA")
Local cMensagem  := ""
Local oActions   := nil

Default lTela := .F. //Nao apresentar mensagem em tela no processo de integracao.
Begin Sequence

	If  Empty(cArquivo)  //nao integra com a balanca
		If lTela
			MsgStop("Importação de arquivo de balança não ativada!")
		EndIf
		Break
	EndIf

	If  !( File(cArquivo) )
		Break
	EndIf

	FwMSGRun(, {|| SmImpPED(.F., cArquivo, @oLogger, lTela) }, "Importação do arquivo de Balança. Por favor aguarde...")

	oLogger:Show({	"RESUMO", "PEDIDOS DE VENDA GERADOS: ", "PEDIDOS DE COMPRA GERADOS: ", ;
		"PROBLEMAS NA INTEGRACAO TXT Linha: ", "PROBLEMAS DO PEDIDO DE VENDA: ", ;
		"PROBLEMAS DO PEDIDO DE COMPRA: ", "Erro no layout de importação"})

End Sequence

Return .T.



//-------------------------------------------------------------------
/*/{Protheus.doc} SmImpPED
Importa arquivo txt com dados de Pedido de Venda ou Compras

@author Guilherme Froes
@author Antonio C Ferreira

@since 29/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Function SMImpPED(lTela, cArquivo, oLogger, lFindFile)
Local oReader       := nil
Local cLine         := ""
Local cTxt		    := ""
Local cTxt2	        := ""

Local cContador     := ""             //Contador
Local cCodRef	    := ""             //Código de Produto
Local cDtPesag      := ""             //Data da Primeira Pesagem
Local dDTPesag      := CtoD(Space(8)) //Converte Data da Primeira Pesagem
Local cPesoLiq      := ""             //Peso Liquido com Desconto - Quantidade
Local cVlUnit       := ""             //Valor Unitário
Local cCGC          := ""             //CNPJ/CPF sem mascara
Local cMaskCGC      := ""             //CNPJ/CPF com mascara
Local cTipReg       := ""             //Define se trata-se de Pedido de Venda ou de Compra
Local cNumImport    := "01"           //Numero de importacao do mesmo registro
Local nNI           := 0              //Contador do Numero de importacao do mesmo registro

Local nTProc        := 0              //Total de processamento
Local nTIgnor       := 0              //Total de registros ignorados
Local nTJaProc      := 0              //Total ja processado anteriormente
Local nTErro        := 0              //Total nao processou por erro
Local nTRegs        := 0              //Total registros gravados

Local lJaImportado  := .F.            //Se o registro ja existe na intermediaria
Local cStatus       := ""             //Status da importacao
Local aStatus       := {}             //Apresenta o status do processamento.

Local cMensagem     := ""             //Mensagem de erro do processamento.
Local cError

Local oLayout

DEFAULT lTela     := .T.              //Se apresenta tela
DEFAULT cArquivo  := ""               //Se utiliza arquivo passado em parametro
Default lFindFile := .F.

If  !lFindFile .And. (!lTela .Or. !Empty(cArquivo))
	cTxt := cArquivo

Else
	Default cArquivo := GetMV("MV_ARQBALA")
	cTxt := cGetFile("*.TXT", "Abrir Arquivo...", 1, cArquivo, .T., GETF_LOCALHARD+GETF_LOCALFLOPPY,.T.)
    
	cTxt2 := StrTran(cTxt,"\"," \ ")
    
	If  Empty(cTxt) .Or. (Aviso("Mensagem do Usuário", "Confirme o processamento do arquivo: " + cTxt2, {"Importar","Cancelar"}) == 2)
		Aviso("Mensagem do Usuário", "Rotina cancelada!", {"Sair"})
	Return .F.
	EndIf

EndIf

oReader := BufferedReader():New(cTxt)

DbSelectArea("SA1")
DbSetOrder(3)  //A1_FILIAL+A1_CGC

DbSelectArea("SB1")
DbSetOrder(8)  //B1_FILIAL+B1_CODPRF

DbSelectArea("SZM")
DBSetOrder(1)  //ZM_FILIAL+ZM_CONT+DTOS(ZM_DTPRIM)+ZM_NIMPORT
	
Do  While !( oReader:EndOfStream() )

cLine   	   := oReader:ReadLine()
    
If  Empty(cLine)
	Loop
EndIf

lJaImportado := .F.

cContador	   := Substr(cLine, 001, 10)	   //Contador
cCodRef	   := Substr(cLine, 026, 10) 	   //Código de Produto
cDtPesag	   := Substr(cLine, 747, 08)	   //Data da Primeira Pesagem
cDtPesag     := Left(cDtPesag,2)+"/"+ substr(cDtPesag,3,2)+"/"+ Right(cDtPesag,4)
dDTPesag	   := CtoD(cDTPesag) 			   //Converte Data da Primeira Pesagem
cPesoLiq	   := Substr(cLine, 854, 14)  	   //Peso Liquido com Desconto - Quantidade
cVlUnit	   := Substr(cLine, 868, 14)	   //Valor Unitário
cCGC		   := Alltrim(Substr(cLine, 912, 20))	   //CNPJ
cMaskCGC     := IIF(Len(AllTrim(cCgc)) == 11,  Transform(cCgc,"@R 999.999.999-99"), Transform(cCgc,"@R 99.999.999/9999-99"))
cTipReg 	   := Substr(cLine, 932, 01)      //Define se trata-se de Pedido de Venda ou de Compra
cNumImport   := "01"                        //Numero de importacao do mesmo registro

++nTProc  //Total de processamento

//---------------- Valida se o registro ja foi importado anteriormente -----------------------------	

If  DbSeek(xFilial("SZM") + cContador + DtoS(dDTPesag)) //Verifica se já existe pedido importado
    
	nNI := 0
	Do  While !( Eof() ) .And. (ZM_FILIAL+ZM_CONT+DTOS(ZM_DTPRIM) == xFilial("SZM")+cContador+DtoS(dDTPesag))
	++nNI
        
	If  (ZM_STATUS $ "12")  //1=Intermediaria;2=Importado
		lJaImportado := .T.
		Exit
	ElseIf (ZM_STATUS == "9")  //9=Erro
		If  !(lTela .Or. lFindFile)
			lJaImportado := .T.  //Para importacao automatica sem tela, não irá reprocessar registro com erro.
			Exit
		EndIf
            
		RecLock("SZM", .F.)
		SZM->ZM_STATUS	:= "5"  //5=Corrigido
		MsUnLock()
	EndIf
    
	DbSkip()
EndDo
    
If  lJaImportado
	++nTJaProc
	Loop  //Se ja importado passa parao proximo.
EndIf
    
cNumImport := StrZero(nNI+1,2) //Mais uma tentativa deste registro
    
EndIf

//---------------- Validacoes irrelevantes (nao gera log) -----------------------------	
If  Empty(cTipReg)  //Caso nao tenha a definicao de Entrada ou Saida, sera ignorado.
++nTIgnor
Loop
EndIf
If  Empty(cPesoLiq) .Or. (Val(cPesoLiq) <= 0)  //Existe a movimentacao de caminhao vazio, portanto deve ser ignorado.
++nTIgnor
Loop
EndIf

//---------------- Validacoes relevantes (gera log) -----------------------------
cStatus   := "1"  //1=Intermediaria
cMensagem := ""

If  Empty(cCodRef)
cMensagem += "Codigo do Produto em branco!" + CRLF
EndIf
If  !( SB1->(DbSeek(xFilial("SB1") + cCodRef)) ) //Busca pelo código do Produto e valor Unitário do mesmo
cMensagem += "Codigo de referencia do produto nao encontrado no cadastro de Produtos! Codigo: " + cCodRef + CRLF
EndIf
If  Empty(JustChars(cCGC, "0123456789"))
cMensagem += "CNPJ/CPF em branco!" + CRLF
ElseIf  !( SA1->(DbSeek(xFilial("SA1") + cMaskCGC)) ) //Busca pelo código do Cliente
cMensagem += "CNPJ/CPF nao encontrado no cadastro de Cliente! CNPJ/CPF: " + cMaskCGC + CRLF
EndIf
If  !( cTipReg $ "SE")
cMensagem += "Tipo de movimentação não definido. Tipo informado: " + cTipReg + CRLF
EndIf

If  !( Empty(cMensagem) )
cStatus   := "9" //9=Erro
        //Indica a linha do registro no arquivo TXT e a mensagem de erro. 
cMensagem := "Linha: " + CValToChar(nTProc) + CRLF + cMensagem
Conout("SMImpPED: " + cMensagem)
        
oLogger:Put("PROBLEMAS NA INTEGRACAO TXT Linha: ", cMensagem)
EndIf

//---------------- Gravacao da intermediaria -----------------------------	

RecLock("SZM", .T.)
SZM->ZM_FILIAL  := xFilial("SZM")
SZM->ZM_CONT    := cContador
SZM->ZM_DTPRIM  := dDTPesag
SZM->ZM_CODPROD := cCodRef
SZM->ZM_QUANTD  := cPesoLiq
SZM->ZM_PRCUNI  := cVlUnit
SZM->ZM_TPPED   := cTipReg
SZM->ZM_CGC     := cCGC
SZM->ZM_STATUS  := cStatus     //1=Intermediaria;2=Importado;3=Cancelado;5=Corrigido;9=Erro
SZM->ZM_MSGERRO := cMensagem
SZM->ZM_TXT     := cLine
SZM->ZM_NIMPORT := cNumImport
MsUnlock()

If  (cStatus == "9")
++nTErro
Else
++nTRegs
EndIf

EndDo

oReader:Close()

If  lTela
aStatus := {{"Total de registros"  , nTProc  },;
	{"Registros ignorados" , nTIgnor },;
	{"Já importados antes" , nTJaProc},;
	{"Com erro no processo", nTErro  },;
	{"Sem erro no processo", nTRegs  }}
            	
fStatus("1", aStatus)
EndIf

If !File("/system/import_balanca_txt.json")
	oLogger:Put("Erro no layout de importação", "Arquivo não existe")
ElseIf !SmJson2Obj(SmSysGet("/system/import_balanca_txt.json"), @oLayout, @cError)
	oLogger:Put("Erro no layout de importação", cError)
Else

	nTRegs := 0
	//---------------- Gerar Pedidos de Venda -----------------------------	
	
	SmImpPV(lTela, @oLogger, @nTErro, @nTRegs, oLayout)
	
	//---------------- Gerar Pedidos de Compra -----------------------------	
	
	SmImpPC(lTela, @oLogger, @nTErro, @nTRegs, oLayout)
	
	If nTErro > 0 .Or. nTRegs > 0
	oLogger:Put("RESUMO", 	"Total de registros importados sem erro: " + CValToChar(nTRegs) + CRLF ;
		+	"Total de registros importados com erro: " + CValToChar(nTErro))
	EndIf
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} SmImpPV
Importacao de dados para pedido de venda

@author Guilherme Froes
@author Antonio C Ferreira

@since 29/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Function SmImpPV(lTela, oLogger, nTErro, nTRegs, oLayout)

Local   aSay     := {}
Local   aButton  := {}
Local   nOpc     := 0
Local   Titulo   := 'IMPORTACAO DE PEDIDO DE VENDA'
Local   cDesc1   := 'Esta rotina executa a importacao de pedido de venda'
Local   cDesc2   := ''
Local   cDesc3   := ''
Local   lOk      := .T.

DEFAULT lTela := .T.

If  lTela
	aAdd( aSay, cDesc1 )
	aAdd( aSay, cDesc2 )
	aAdd( aSay, cDesc3 )
    
	aAdd( aButton, { 1, .T., { |o| nOpc := 1, o:oWnd:End() } } )
	aAdd( aButton, { 2, .T., { |o| o:oWnd:End()            } } )
    
	FormBatch( Titulo, aSay, aButton )
    
	If  (nOpc == 1)
    
		Processa( { || fPedidoVenda(lTela, @oLogger, @nTErro, @nTRegs, oLayout) },'Aguarde','Processando...',.F.)
        
	EndIf
Else

	fPedidoVenda(lTela, @oLogger, @nTErro, @nTRegs, oLayout)

EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} fPedidoVenda
Importacao de dados para pedido de venda

@author Guilherme Froes
@author Antonio C Ferreira

@since 29/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function fPedidoVenda(lTela, oLogger, nTErro, nTGrava, oLayout)

Local aDados    := {}    //Dados do Pedido de Venda para inclusao
Local cMensagem := ""    //Mensagem do log de erro
Local lMensagem := .F.   //Se ja gerou alguma mensagem de erro

Local nRegIni   := 0     //Registro inicial para calculo de total de registros para o ProcRegua().
Local nTTotal   := 0     //Total processado
Local nTTrava   := 0     //Total que nao conseguiu acesso exclusivo.

Local cCodPed   := ""    //Codigo do Pedido Gerado
Local cContador := ""    //Codigo identificador do registro importado no arquivo TXT.
Local cCodRefe  := ""    //Codigo de referencia para localizar o produto
Local cCGC      := ""    //CNPJ/CPF
Local nTamCGC   := 0     //Define pelo tamanho se trata de (11) CPF e (14) CNPJ
Local nQuant    := 0     //Quantidade para o pedido de venda
Local cCodProd  := ""    //Codigo do produto no First
Local nValorUni := 0     //Valor unitario do produto, se zerado o sistema irá assumir o valor padrao.
Local cPessoa   := ""    //Pessoa Fisica ou Juridica

Local aStatus   := {}    //Apresenta o status do processamento.
Local cPerg     := "M4M010"

DEFAULT lTela := .T.

PergPedVen()
Pergunte(cPerg,.F.)

DbSelectArea("SA1")
DbSetOrder(3) //A1_FILIAL+A1_CGC

DbSelectArea("SB1")
DbSetOrder(8) //B1_FILIAL+B1_CODPRF

DbSelectArea("SZM")
DBSetOrder(2)  //ZM_FILIAL+ZM_TPPED+ZM_STATUS+ZM_CONT

If  DbSeek(xFilial("SZM")+"S1")  //Posiciona no primeiro Tipo Pedido de Saida e Intermediaria pendente.
	nRegIni := Recno()
    
	If  lTela
		ProcRegua(RecCount() - nRegIni + 1)  //Calcula uma media de registros a serem processados
	EndIf
EndIf

Do  While SZM->( !(Eof()) .And. (ZM_TPPED == "S") .And. (ZM_STATUS == "1") )

cCodPed   := ""
cContador := SZM->ZM_CONT
cCodRefe  := SZM->ZM_CODPROD
cCGC      := SZM->ZM_CGC
nTamCGC   := Len(AllTrim(cCgc))				//Insere Picture no CNPJ/CPF para consultar CLIENTE
cCgc      := IIF(nTamCgc == 11,  Transform(cCgc,"@R 999.999.999-99"), Transform(cCgc,"@R 99.999.999/9999-99"))
nQuant    := Val(SZM->ZM_QUANTD)/1000
nValorUni := Val(SZM->ZM_PRCUNI)/100
    
++nTTotal  //Total processado.
    
If  lTela
	IncProc("Pedido de Venda: CNPJ/CPF: " + cCGC)
EndIf
    
If  !( SZM->(SimpleLock()) )  //Se nao conseguiu travar, passa para o proximo
	++nTTrava  //Nao conseguiu acesso exclusivo
	DbSkip()
	Loop
EndIf

cMensagem := ""   //Mensagem do log de erro.

If  (nQuant <= 0)
	cMensagem += "Quantidade do produto zerada! Codigo: " + cCodRefe
EndIf
    
SA1->(DbSetOrder(3)) //A1_FILIAL+A1_CGC
If  SA1->(DbSeek(xFilial("SA1") + cCGC)) //Busca pelo código do Cliente
	cPessoa := SA1->A1_PESSOA
Else
	cMensagem += "CNPJ/CPF nao encontrado no cadastro de Cliente! CNPJ/CPF: " + cCGC + CRLF
EndIf

SB1->(DbSetOrder(8)) //B1_FILIAL+B1_CODPRF
If  SB1->(DbSeek(xFilial("SB1") + cCodRefe)) //Busca pelo código do Produto e valor Unitário do mesmo
	cCodProd		:= SB1->B1_CODPROD
Else
	cMensagem += "Codigo do produto nao encontrado no cadastro de Produtos! Codigo: " + cCodRefe + CRLF
EndIf
    
If  Empty(cMensagem)

        //Acumula dados para geração de Pedido de Venda
	aaDd (aDados, SZM->ZM_DTPRIM)
	aaDd (aDados, cCodProd)
	aaDd (aDados, nQuant)
	aaDd (aDados, nValorUni)
	aaDd (aDados, cPessoa)
	aaDd (aDados, cContador)
	aAdd (aDados, "")
	aAdd (aDados, SZM->ZM_TXT)

	fGeraPV(aDados, @cCodPed, @cMensagem, oLayout)
    
EndIf

If  !( Empty(cMensagem) )
	++nTErro  //Gerou erro no processamento
        
	RecLock("SZM", .F.)
	SZM->ZM_STATUS 	:= "9" //Erro na improtacao
	SZM->ZM_MSGERRO 	:= cMensagem
	MsUnLock()
        
	oLogger:Put("PROBLEMAS DO PEDIDO DE VENDA: ",  "Registro: "+SZM->ZM_CONT + CRLF + cMensagem)
        
Else
	++nTGrava  //Gravou o pedido com sucesso
        
	RecLock("SZM", .F.)
	SZM->ZM_STATUS 	:= "2" //Importado com sucesso
	SZM->ZM_PEDIDO 	:= cCodPed
	MsUnlock()

	oLogger:Put("PEDIDOS DE VENDA GERADOS: ", cCodPed)

EndIf

aDados := {}

DbSeek(xFilial("SZM")+"S1") //SZM - Reposiciona no primeiro do indice
 
EndDo

If  lTela
aStatus := {{"Total processado"    , nTTotal },;
	{"Sem acesso exclusivo", nTTrava },;
	{"Com erro no processo", nTErro  },;
	{"Gravou os pedidos"   , nTGrava }}
            	
fStatus("2", aStatus)
EndIf

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} fGeraPV
Importacao de dados para pedido de venda

@author Guilherme Froes
@author Antonio C Ferreira

@since 29/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function fGeraPV(aDados, cCodPed, cMensagem, oLayout)

Local lRet     := .T.
Local aCposCab := {}
Local aCposDet := {}
Local aCposFin := {}
Local aAux     := {}
Local aArea 	 := GetArea()
Local nOpc     := 3 // Incluir
Local nI
Local oAux
Local cError

oLayout := oLayout[#"importacoes", "SC5"]
oAux := oLayout[#"cabecalho"]

For nI := 1 To Len(oAux:aKeys)
	aAdd(aCposCab, { oAux:aKeys[nI], Eval(&("{|aDados| "+oAux:aValues[nI]+"}"), aDados) })
Next
/*
aAdd( aCposCab, { 'C5_PESSOA' , aDados[5]} )
aAdd( aCposCab, { 'C5_IDTXT'  , aDados[6]} )
*/
oAux := oLayout[#"itens"]

For nI := 1 To Len(oAux:aKeys)
	aAdd(aAux, { oAux:aKeys[nI], Eval(&("{|aDados| "+oAux:aValues[nI]+"}"), aDados) })
Next
/*
aAdd( aAux, { 'C6_ITEM'    , '01'        } )
aAdd( aAux, { 'C6_CODPROD' , aDados[2]   } )
aAdd( aAux, { 'C6_QUANT'   , aDados[3]   } )
*/

If  (aDados[4] > 0)
	aAdd( aAux, { 'C6_PRCUNI'  , aDados[4]   } )
EndIf


aAdd( aCposDet, aAux )

If  (nOpc <> 3)
	dbSelectArea( 'SC5' )
	dbSetOrder( 1 )

	DbSeek(xFilial("SC5")+aCposCab[1][2])
EndIf

lRet := fGravaPV('SC5', 'SC6', aCposCab, aCposDet, aCposFin, nOpc, @cCodPed, @cMensagem, oLayout)

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} fGravaPV
Gravacao dos dados do pedido de venda pelo MVC

@author Guilherme Froes
@author Antonio C Ferreira

@since 29/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function fGravaPV( cMaster, cDetail, aCpoMaster, aCpoDetail, aCpoFin, nOpc, cCodPed, cMensagem, oLayout)

Local  oAux, oStruct
Local  nI       := 0
Local  nJ       := 0
Local  nPos     := 0
Local  aAux	  := {}
Local  aC  	  := {}
Local  aH       := {}
Local  nItErro  := 0
Local  lAux     := .T.
Local  aErro    := {}
Local oModel    := FWLoadModel( 'SM4M010' )
Local oModelSC5 := oModel:GetModel( 'SC5MASTER' )
Local oModelSC6 := oModel:GetModel( 'SC6DETAIL' )
Local oModelDES := oModel:GetModel( 'SC5DESCON' )
Local oModelFIN := oModel:GetModel( 'SC5FINANC' )

Local bOldError := ErrorBlock( {|x| SmImpVErro(x, @cMensagem) } ) // controla o erro de execucao.

Private dDataBase := Date()

//Variaveis do FIRST para o MVC
Private aRelImp    := MaFisRelImp("MT100",{"SC5","SC6"})
Private aNfvRetIr  := {}//Variável  usada no SmallXFis para calcular o acumulado de IR. Rafael Almeida 05/01/2010
Private aNFBasRet  := {}//Variável  usada no SmallXFis para calcular o acumulado de PIS/COFINS/CSLL. Rafael Almeida 05/01/2010
Private bDoRefresh := {|| }
Private bRefresh   := {|| (A010Refresh()),Eval(bDoRefresh)}	//Efetua o Refresh da NF
Private lSMOS      := .T.
Private aHeadSDE   := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aColsSDE   := {}
Private cRotina := "Pdv"

DEFAULT cMensagem := ""

dbSelectArea( cDetail )
dbSetOrder( 1 )

dbSelectArea( cMaster )
dbSetOrder( 1 )

// Temos que definir qual a operação deseja: 3 – Inclusão / 4 – Alteração / 5 - Exclusão
oModel:SetOperation( nOpc )

// Antes de atribuirmos os valores dos campos temos que ativar o modelo
oModel:Activate()
oModelSC5:Activate()
oModelSC6:Activate()
oModelDES:Activate()
oModelFIN:Activate()

// Instanciamos apenas a parte do modelo referente aos dados de cabeçalho
oAux    := oModel:GetModel( cMaster + 'MASTER' )

// Obtemos a estrutura de dados do cabeçalho
oStruct := oAux:GetStruct()
aAux	:= oStruct:GetFields()

If  (nOpc <> 5)

	Begin Sequence

		For nI := 1 To Len( aCpoMaster )
            // Verifica se os campos passados existem na estrutura do cabeçalho
			If  ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoMaster[nI][1] ) } ) ) > 0

				// È feita a atribuicao do dado aos campo do Model do cabeçalho
				If  !( lAux := oModel:SetValue( cMaster + 'MASTER', aCpoMaster[nI][1], aCpoMaster[nI][2] ) )
						// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
						// o método SetValue retorna .F.
						cMensagem += "Modelo: MASTER: Problema de validacao no campo: " + aCpoMaster[nI][1] + " valor: " + CValToChar(aCpoMaster[nI][2]) + CRLF
						Break
				EndIf
			EndIf
		Next
        
		MaFisIni(oModelSC5:GetValue("C5_PESSOA"), "C", "N"/*cTipo*/, oModelSC5:GetValue("C5_TIPOCLI"), aRelImp,,.T.)

		If  !( Empty(cMensagem) ) //Caso ocorra erro de programacao
			cMensagem := Left(cMensagem,2000)
			Break
		EndIf
    
        // Intanciamos apenas a parte do modelo referente aos dados do item
		oAux     := oModel:GetModel( cDetail + 'DETAIL' )
        
        // Obtemos a estrutura de dados do item
		oStruct  := oAux:GetStruct()
		aAux	 := oStruct:GetFields()
        
		nItErro  := 0

    //Itens
		For nI := 1 to Len(aCpoDetail)
    
			//oModelSC6:AddLine()
        
			oModelSC6:SetValue("C6_ITEM", "01")
    
			For nJ := 1 to Len(aCpoDetail[nI])
				If !oModel:SetValue( cDetail + 'DETAIL', aCpoDetail[nI][nJ][1], aCpoDetail[nI][nJ][2] )
					cMensagem := SMErrorMVC(oModel)
					Break
				EndIf
			Next nB

			If  !( oModelSC6:VldLineData() )
				cMensagem := SMErrorMVC(oModel)
				Break
			EndIf
		Next nA

		If  !( Empty(cMensagem) ) //Caso ocorra erro de programacao
			cMensagem := Left(cMensagem,2000)
			Break
		EndIf

        // Instanciamos apenas a parte do modelo referente aos dados de cabeçalho
		oAux    := oModel:GetModel( 'SC5FINANC' )
        
        // Obtemos a estrutura de dados do cabeçalho
		oStruct := oAux:GetStruct()
		aAux	:= oStruct:GetFields()
        
		For nI := 1 To Len( aCpoFin )
            // Verifica se os campos passados existem na estrutura do cabeçalho
			If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoFin[nI][1] ) } ) ) > 0
            
                // È feita a atribuicao do dado aos campo do Model do cabeçalho
				If !( lAux := oModel:SetValue( 'SC5FINANC', aCpoFin[nI][1], aCpoFin[nI][2] ) )
                    // Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
                    // o método SetValue retorna .F.
					cMensagem += "Modelo: SC5FINANC: Problema de validacao no campo: " + aCpoFin[nI][1] + " valor: " + CValToChar(aCpoFin[nI][2]) + CRLF
					cMensagem += SMErrorMVC(oModel)
					Break
				EndIf
			EndIf
		Next

		If  !( Empty(cMensagem) ) //Caso ocorra erro de programacao
			cMensagem := Left(cMensagem,2000)
			Break
		EndIf
    
	End Sequence

EndIf

If  Empty( cMensagem )

	A010Refresh()  //Preenche TOT_VALMER

	If  !( oModel:VldData() ) .Or. !( oModel:CommitData() )
		cMensagem := "Erro na validacao/gravacao dos dados: " + SMErrorMVC(oModel) + CRLF
		If  (nItErro > 0)
			cMensagem += "Erro no Item:              " + ' [' + AllTrim( Str( nItErro  ) ) + ']' + CRLF
		EndIf
	Else
		cCodPed := oModel:GetValue( cMaster + "MASTER", "C5_NUM" )  //Obtem o codigo gerado.
	EndIf

EndIf

// Desativamos o Model
oModel:DeActivate()

Return Empty(cMensagem)


//-------------------------------------------------------------------
/*/{Protheus.doc} SmImpPC
Importa arquivo txt com dados de Pedido Compras

@author Antonio C Ferreira

@since 11/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Function SMImpPC(lTela, oLogger, nTErro, nTRegs, oLayout)

Local   aSay     := {}
Local   aButton  := {}
Local   nOpc     := 0
Local   Titulo   := 'IMPORTACAO DE PEDIDO DE COMPRA'
Local   cDesc1   := 'Esta rotina executa a importacao de pedido de compra'
Local   cDesc2   := ''
Local   cDesc3   := ''
Local   lOk      := .T.

DEFAULT lTela := .T.

If  lTela
	aAdd( aSay, cDesc1 )
	aAdd( aSay, cDesc2 )
	aAdd( aSay, cDesc3 )
    
	aAdd( aButton, { 1, .T., { |o| nOpc := 1, o:oWnd:End() } } )
	aAdd( aButton, { 2, .T., { |o| o:oWnd:End()            } } )
    
	FormBatch( Titulo, aSay, aButton )
    
	If  (nOpc == 1)
    
		Processa( { || fPedidoCompra(lTela, @oLogger, @nTErro, @nTRegs, oLayout) },'Aguarde','Processando...',.F.)
        
	EndIf

Else
    
	fPedidoCompra(lTela, @oLogger, @nTErro, @nTRegs, oLayout)
    
EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} fPedidoCompra
Importa arquivo txt com dados de Pedido Compras

@author Antonio C Ferreira

@since 11/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function fPedidoCompra(lTela, oLogger, nTErro, nTGrava, oLayout)

Local aDados    := {}    //Dados do Pedido de Venda para inclusao
Local cMensagem := ""    //Mensagem do log de erro
Local lMensagem := .F.   //Se ja gerou alguma mensagem de erro
Local lPedido   := .F.   //Se ja gerou algum pedido

Local nRegIni   := 0     //Registro inicial para calculo de total de registros para o ProcRegua().
Local nTTotal   := 0     //Total processado
Local nTTrava   := 0     //Total que nao conseguiu acesso exclusivo.

Local cCodPed   := ""    //Codigo do Pedido Gerado
Local cContador := ""    //Codigo identificador do registro importado no arquivo TXT.
Local cCodRefe  := ""    //Codigo de referencia para localizar o produto
Local cCGC      := ""    //CNPJ/CPF
Local nTamCGC   := 0     //Define pelo tamanho se trata de (11) CPF e (14) CNPJ
Local nQuant    := 0     //Quantidade para o pedido de venda
Local cCodProd  := ""    //Codigo do produto no First
Local nValorUni := 0     //Valor unitario do produto, se zerado o sistema irá assumir o valor padrao.
Local cPessoa   := ""    //Pessoa Fisica ou Juridica
Local cLocal    := ""    //Armazem padrão

Local aStatus   := {}    //Apresenta o status do processamento.

Local cPerg      := "M2M030"
DEFAULT lTela := .T.

SMPergunte(cPerg)

DbSelectArea("SA1")
DbSetOrder(3) //A1_FILIAL+A1_CGC

DbSelectArea("SB1")
DbSetOrder(8) //B1_FILIAL+B1_CODPRF

DbSelectArea("SZM")
DBSetOrder(2)  //ZM_FILIAL+ZM_TPPED+ZM_STATUS+ZM_CONT

If  DbSeek(xFilial("SZM")+"E1")  //Posiciona no primeiro Tipo Pedido de Saida e Intermediaria pendente.
	nRegIni := Recno()

	If  lTela
		ProcRegua(RecCount() - nRegIni + 1)  //Calcula uma media de registros a serem processados
	EndIf
EndIf

Do  While SZM->( !(Eof()) .And. (ZM_TPPED == "E") .And. (ZM_STATUS == "1") )

	cCodPed   := ""
	cContador := SZM->ZM_CONT
	cCodRefe  := SZM->ZM_CODPROD
	cCGC      := SZM->ZM_CGC
	nTamCGC   := Len(AllTrim(cCgc))				//Insere Picture no CNPJ/CPF para consultar CLIENTE
	cCgc      := IIF(nTamCgc == 11,  Transform(cCgc,"@R 999.999.999-99"), Transform(cCgc,"@R 99.999.999/9999-99"))
	nQuant    := Val(SZM->ZM_QUANTD)/1000
	nValorUni := Val(SZM->ZM_PRCUNI)/100
	    
	++nTTotal  //Total processado.
	
	If  lTela
		IncProc("Pedido de Compra: CNPJ/CPF: " + cCGC)
	EndIf
	    
	If  !( SZM->(SimpleLock()) )  //Se nao conseguiu travar, passa para o proximo
		++nTTrava  //Nao conseguiu acesso exclusivo
		DbSkip()
		Loop
	EndIf
	
	cMensagem := ""   //Mensagem do log de erro.
	
	If  (nQuant <= 0)
		cMensagem += "Quantidade do produto zerada! Codigo: " + cCodRefe
	EndIf
	    
	SA1->(DbSetOrder(3)) //A1_FILIAL+A1_CGC
	If  SA1->(DbSeek(xFilial("SA1") + cCGC)) //Busca pelo código do Cliente
		cPessoa := SA1->A1_PESSOA
	Else
		cMensagem += "CNPJ/CPF nao encontrado no cadastro de Cliente! CNPJ/CPF: " + cCGC + CRLF
	EndIf
	
	SB1->(DbSetOrder(8)) //B1_FILIAL+B1_CODPRF
	If  SB1->(DbSeek(xFilial("SB1") + cCodRefe)) //Busca pelo código do Produto
		cCodProd   := SB1->B1_CODPROD
		cLocal     := SB1->B1_LOCAL
	Else
		cMensagem += "Codigo do produto nao encontrado no cadastro de Produtos! Codigo: " + cCodRefe + CRLF
	EndIf
	    
	If nValorUni == 0 //Não alterar valor unitário caso ele tenha sido informado no arquivo importado
		cTabPrc := GetMV("MV_PRCENT")
		If  !( Empty(cTabPrc) )
			nValorUni := SmTabPrVen(cTabPrc, cCodProd, nQuant, cPessoa,,,,,, .T.)
		Else
			cMensagem += "Tabela de preco de entrada nao informada! Tabela: " + cTabPrc + CRLF
		EndIf
	EndIf
	
	If  (nValorUni <= 0)
		cMensagem += "Valor unitario zerado!" + CRLF
	EndIf
	
	If  Empty(cMensagem)
	
	        //Acumula dados para geração de Pedido de Compra.
		aaDd (aDados, SZM->ZM_DTPRIM)
		aaDd (aDados, cCodProd)
		aaDd (aDados, nQuant)
		aaDd (aDados, nValorUni)
		aaDd (aDados, cPessoa)
		aaDd (aDados, cContador)
		aaDd (aDados, cLocal)
		aAdd (aDados, SZM->ZM_TXT)
		fGeraPC(aDados, @cCodPed, @cMensagem, oLayout)
	    
	EndIf
	
	If  !( Empty(cMensagem) )
		++nTErro  //Gerou erro no processamento
	        
		RecLock("SZM", .F.)
		SZM->ZM_STATUS 	:= "9" //Erro na improtacao
		SZM->ZM_MSGERRO 	:= cMensagem
		MsUnLock()
	
		oLogger:Put("PROBLEMAS DO PEDIDO DE COMPRA: ", "Registro: "+SZM->ZM_CONT + CRLF + cMensagem)
	        
	Else
		++nTGrava  //Gravou o pedido com sucesso
	        
		RecLock("SZM", .F.)
		SZM->ZM_STATUS 	:= "2"     //Importado com sucesso
		SZM->ZM_PEDIDO 	:= cCodPed
		MsUnlock()
	        
		oLogger:Put("PEDIDOS DE COMPRA GERADOS: ", cCodPed)
	        
	EndIf
	
	aDados := {}
	
	DbSeek(xFilial("SZM")+"E1") //SZM - Reposiciona no primeiro do indice
    
EndDo

If  lTela
aStatus := {{"Total processado"    , nTTotal },;
	{"Sem acesso exclusivo", nTTrava },;
	{"Com erro no processo", nTErro  },;
	{"Gravou os pedidos"   , nTGrava }}
            	
fStatus("3", aStatus)
EndIf

Return .T.

					
//-------------------------------------------------------------------
/*/{Protheus.doc} fGeraPC
Gravacao dos dados do pedido de compra pelo MVC

@author Antonio C Ferreira

@since 11/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function fGeraPC(aDados, cCodPed, cMensagem, oLayout)

Local aArea    := GetArea()
Local oModel   := modeldef()
Local oCab     := oModel:GetModel("SC7MASTER")
Local oIte     := oModel:GetModel("SC8DETAIL")
Local aCampos1 := {}  //Campos do cabecalho do pedido
Local aCampos2 := {}  //Campos do item do pedido
Local nA       := 0
Local oAux
Local cError
Local nI

Local bOldError := ErrorBlock( {|x| SmImpVErro(x, @cMensagem) } ) // controla o erro de execucao.

Private aRelImp := MaFisRelImp("MT100",{"SC7","SC8"})
Private a030Var	:= {0,0,0,0,0,0,0,0,0,0}
Private bFolderRefresh	:= {|| .T. }				// Efetua o Refresh do Folder
Private bRefresh := {|| .T. }	//Efetua o Refresh da NF

oModel:SetOperation(3)
oModel:Activate()
oCab:Activate()
oIte:Activate()

DbSelectArea("SE6")
DbSetOrder(1) //E6_FILIAL+E6_CODCND
DbGoTop()

Begin Sequence

	oLayout := oLayout[#"importacoes", "SC7"]
	oAux := oLayout[#"cabecalho"]
	For nI := 1 To Len(oAux:aKeys)
		aAdd(aCampos1, { oAux:aKeys[nI], Eval(&("{|aDados| "+oAux:aValues[nI]+"}"), aDados) })
	Next
/*aadd(aCampos1, {"C7_STATUS", "1"           })
aadd(aCampos1, {"C7_PESSOA", aDados[5]     })
aadd(aCampos1, {"C7_IDTXT" , aDados[6]     })*/
	oAux := oLayout[#"itens"]
	For nI := 1 To Len(oAux:aKeys)
		aAdd(aCampos2, { oAux:aKeys[nI], Eval(&("{|aDados| "+oAux:aValues[nI]+"}"), aDados) })
	Next
/*aadd(aCampos2, {"C8_ITEM"   , "01"     })
aadd(aCampos2, {"C8_CODPROD", aDados[2]})
aadd(aCampos2, {"C8_QUANT"  , aDados[3]})
aadd(aCampos2, {"C8_PRCUNI" , 0})
aadd(aCampos2, {"C8_PRCUNI" , aDados[4]})
aadd(aCampos2, {"C8_PESSOA" , aDados[5]})*/

	If MaFisFound("NF")
		MaFisEnd()
		MaFisClear()
	EndIf

    //Valida Campos do Cabecalho do Pedido
	For nA := 1 to Len(aCampos1)
		If  !( oCab:SetValue(aCampos1[nA][1], aCampos1[nA][2]) )
			cMensagem := "Modelo: SC7MASTER: Problema de validacao no campo: " + aCampos1[nA][1] + " valor: " + CValToChar(aCampos1[nA][2]) + CRLF
			cMensagem += SMErrorMVC(oModel)
			Break
		EndIf
	Next nA
    
	If  !( Empty(cMensagem) ) //Caso ocorra erro de programacao
		cMensagem := Left(cMensagem,2000)
		Break
	EndIf
    
	MaFisIni(aDados[5], "F", "N", Nil, aRelImp,,.T.)//lVisual

    //Valida Campos do Item do Pedido
	For nA := 1 to Len(aCampos2)
		If  !( oIte:SetValue(aCampos2[nA][1], aCampos2[nA][2]) )
			cMensagem := "Modelo: SC8DETAIL: Problema de validacao no campo: " + aCampos2[nA][1] + " valor: " + CValToChar(aCampos2[nA][2]) + CRLF
			cMensagem += SMErrorMVC(oModel)
			Break
		EndIf
	Next nA
    
	If  !( Empty(cMensagem) ) //Caso ocorra erro de programacao
		cMensagem := Left(cMensagem,2000)
		Break
	EndIf
    
	MaFisToCols(oIte:aHeader, oIte:aCols,,"MT100")

	If  !( oModel:VldData() ) .Or. !( oModel:CommitData() )
		cMensagem := "Erro na validacao/gravacao dos dados: " + SMErrorMVC(oModel)
		Break
	EndIf
    
	cCodPed := oCab:GetValue("C7_NUMPED")  //Obtem o codigo gerado.
	MaFisEnd()
	MaFisClear()
End Sequence

// Desativamos o Model
oIte:DeActivate()
oCab:DeActivate()
oModel:DeActivate()


RestArea(aArea)

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados do pedido de compra

@author thiago.santos

@since 12/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStr1:= FWFormStruct(1,'SC7')
Local oStr2:= FWFormStruct(1,'SC8')

oModel := MPFormModel():New('SM2M030')
oModel:addFields('SC7MASTER',,oStr1)
oModel:addGrid('SC8DETAIL','SC7MASTER',oStr2)

oModel:getModel('SC7MASTER'):SetDescription('Pedido de Compra')
oModel:getModel('SC8DETAIL'):SetDescription('Itens do pedido')
oModel:SetDescription('Pedido de compra')
oModel:SetRelation( "SC8DETAIL", { { "C8_FILIAL", "xFilial( 'SC8' )" }, { "C8_NUMPED", "C7_NUMPED" } }, SC8->( IndexKey( 1 ) ) )

Return oModel



//-------------------------------------------------------------------
/*/{Protheus.doc} fStatus
Apresenta o Status do processamento para o usuário.

@author Antonio C Ferreira

@since 13/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------

STATIC Function fStatus(cProc, aStatus)

Local nA          := 0
Local oDlg        := nil
Local oIcon01     := nil        //Icone 01 informando o status da importacao do TXT.
Local oIcon02     := nil        //Icone 02 informando o status da geracao de pedido de venda.
Local oIcon03     := nil        //Icone 03 informando o status da geracao de pedido de compra.
Local nLin        := 10         //Linha inicial dos status na tela do dialogo

DEFINE FONT oBold BOLD


DEFINE MSDIALOG oDlg TITLE "Importação dados da Balança" FROM 0,0 TO 200,350 OF oDlg PIXEL

//-------------------------- Importacao TXT ------------------------------------------------------------------------------------------------    

@ (nLin-1), 010 ICON oIcon01 RESOURCE "Checked" When(.F.) OF oDlg PIXEL    //[] UnChecked / [ok] Checked / [X] NoChecked
@ nLin    , 022 SAY   "IMPORTACAO TXT" Font oBold     SIZE 80,7 PIXEL OF oDlg

If  (cProc == "1")  //Status da Importacao TXT
	For nA := 1 to Len(aStatus)
		nLin += 10
            //Tem que ser por funcao senao ira processar pelo ultimo valor de nA.
		fSay(@oDlg, nLin, aStatus[nA][1], aStatus[nA][2])
	Next nA
	nLin += 10
EndIf

//-------------------------- Geracao de Pedido de Venda ------------------------------------------------------------------------------------    

nLin += 10
@ (nLin-1), 010 ICON oIcon02 RESOURCE If(cProc >= "2", "Checked", "UnChecked") When(.F.) OF oDlg PIXEL    //[] UnChecked / [ok] Checked / [X] NoChecked
@ nLin    , 022 SAY   "GERAR PEDIDOS DE VENDA" Font oBold     SIZE 80,7 PIXEL OF oDlg

If  (cProc == "2")  //Status da Geracao do Pedido de Venda
	For nA := 1 to Len(aStatus)
		nLin += 10
            //Tem que ser por funcao senao ira processar pelo ultimo valor de nA.
		fSay(@oDlg, nLin, aStatus[nA][1], aStatus[nA][2])
	Next nA
	nLin += 10
EndIf

//-------------------------- Geracao de Pedido de Compra ------------------------------------------------------------------------------------    

nLin += 10
@ (nLin-1), 010 ICON oIcon03 RESOURCE If(cProc >= "3", "Checked", "UnChecked") When(.F.) OF oDlg PIXEL    //[] UnChecked / [ok] Checked / [X] NoChecked
@ nLin    , 022 SAY   "GERAR PEDIDOS DE COMPRA" Font oBold     SIZE 80,7 PIXEL OF oDlg
                                      
If  (cProc == "3")  //Status da Geracao do Pedido de Compra
	For nA := 1 to Len(aStatus)
		nLin += 10
            //Tem que ser por funcao senao ira processar pelo ultimo valor de nA.
		fSay(@oDlg, nLin, aStatus[nA][1], aStatus[nA][2])
	Next nA
	nLin += 10
EndIf

@ 073,130 BUTTON "&Continuar"       SIZE 40,14 PIXEL ACTION oDlg:End()
    
ACTIVATE MSDIALOG oDlg CENTER

Return .T.


STATIC Function fSay(oDlg, nLin, cDescricao, nValor)

@ (nLin-1), 030 SAY cDescricao      SIZE 70,7 PIXEL OF oDlg
@ nLin    , 100 SAY nValor   RIGHT  SIZE 15,7 PIXEL OF oDlg

Return .T.


Static Function SmImpVErro(oErro, cMensagem)

Default oErro     := nil
Default cMensagem := ""

Begin Sequence

	If  (ValType(oErro) != "O") .Or. (oErro:gencode <= 0)
		cMensagem := "Processo de geracao da intermediaria de importacao interrompido por erro desconhecido!"
		Break
	EndIf

	cMensagem += "CODIGO DO ERRO:" + Left(oErro:ERRORSTACK,3000) + CRLF
	cMensagem += "DESCRICAO DO ERRO:" + Left(oErro:DESCRIPTION,200)

End Sequence

Return Nil
