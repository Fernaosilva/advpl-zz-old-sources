#INCLUDE "LOJA560.CH"
#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLOJA560   บAutor  ณVendas Clientes     บ Data ณ  23/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Esta funcao tem como objetivo gerar o arquivo magnetico comบฑฑ
ฑฑบ          ณ as informacoes de produtos do Ato Cotep                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LOJA560()
Local lOpcao    := 0				// Opcao selecionada


// ### "Gera็ใo de Arquivo Eletr๔nico" ### " Este programa ira gerar um arquivo texto, com as informacoes necessarias dos produtos/servi็os "
// ### "Cancelar" ### "Parโmetros" ### "Gera Arquivo"
lOpcao := Aviso( STR0006, STR0007, {STR0008, STR0010 } )

do Case
	Case lOpcao == 1
		Return( .F. )
	Case lOpcao == 2
		LJGeraTxt()
EndCase

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJGeraTxt บAutor  ณVendas Clientes     บ Data ณ  23/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Chama a funcao de geracao do arquivo.                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJA560                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LJGeraTxt()

// "Tabela de Produtos"
Processa( {|| LJRunProc() } , STR0001)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJRunProc บAutor  ณVendas Clientes     บ Data ณ  23/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera o arquivo com as informacoes necessarias.             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJA560                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LJRunProc()

Local cLinha  	 := ""						// Linha do arquivo com a string
Local cArq    	 := ""          			// Arquivo temporแrio
Local cCGCM	  	 := ""						// CGC do cleinte
Local cInscrE 	 := ""						// Inscri็ใo estadual
Local cInscrM 	 := "" 						// Inscricao estadual
Local cRazao  	 := ""						// Razใo Social
Local nTot	  	 := 0						// Total de registros
Local nPreco	 := 0						// Preco do produto
Local nTamB1PRV1 := TAMSX3("B1_PRV1")[1]   // Tamanho do campo B1_PRV1
Local nDecB1PRV1 := TAMSX3("B1_PRV1")[2]   // Decimal do campo B1_PRV1
Local nVlrAliq   :=0                       //Valor da aliquota
Local cTipProd   :=''                     //Tributa็ใo do Produto
Local cTesPdr    := SuperGetMv("MV_TESSAI",,"501")
Local nAliqPdr   := SuperGetMv("MV_ICMPAD",,"18")
Local oArqTxt	 := LJCArquivo():Arquivo(GetClientDir(),"TABPRO.TXT")
Local lCenVenda  := SuperGetMv("MV_LJCNVDA",,.F.)	//Integra com cenario de vendas

cArq := GetClientDir() + "TABPRO.TXT"

If oArqTxt:Existe()
	oArqTxt:Apagar()
Endif

oArqTxt:Criar()

/* Registro Tipo P1 - IDENTIFICAวรO DO ESTABELECIMENTO USUมRIO DO ECF */
cCGCM    := TiraCarac(SM0->M0_CGC)
cInscrE  := TiraCarac(SM0->M0_INSC)
cInscrM  := PadL(TiraCarac(SM0->M0_INSCM), 14, "0" ) // colocar aqui IM do cliente
cRazao   := PadR(SM0->M0_NOMECOM, 50)

cLinha   := "P1" + cCGCM + cInscrE + cInscrM + cRazao

oArqTxt:Escrever(cLinha)

nCont := 0

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1") , .T. )

While !SB1->(Eof()) 
	IncProc()   

    dbSelectArea("SF4")
    SF4->(dbSetOrder(1))

    //Buscando o codigo da TES do Produto
    If !Empty(SB1->B1_TS)
    	SF4->(dbSeek(xFilial("SB1")+SB1->B1_TS))
    Else
    	SF4->(dbSeek(xFilial("SB1")+cTesPdr))
    End	

    //Situacao Tributaria do Produto
    cTipProd := SF4->F4_LFICM
	
    //Buscando o preco do produto   
    If lCenVenda
		LjxeValPre(@nPreco, SB1->B1_COD, /*cCliente*/, /*cLoja*/)
    Else	
		dbSelectArea("SB0")
		SB0->(dbSetOrder(1))
		SB0->(dbSeek(xFilial("SB1")+SB1->B1_COD))
    EndIf    

    //Valor da Aliquota do Produto
    nVlrAliq := SB1->B1_PICM

    If nVlrAliq == 0
    	nVlrAliq := nAliqPdr 
    EndIf	

    
    If cTipProd == 'O'
    	cTipProd := 'F'
    EndIf
    
    If cTipProd == 'T'
    	cTipProd := cTipProd + AllTrim(Str(nVlrAliq,2))
    Else
    	cTipProd := cTipProd + '00'	
    EndIf	
    
    /* Registro Tipo P2 - RELAวรO DE MERCADORIAS E SERVIวOS */    
    If lCenVenda 
	    cLinha := 	"P2" 				+ cCGCM + PadL(SB1->B1_COD, 14)	+ PadR(SB1->B1_DESC, 50)  + ;
			   PadR(SB1->B1_UM, 6)	+ cTipProd 				+ LJRetNum(nPreco, nTamB1PRV1, nDecB1PRV1)
    Else
	    cLinha := 	"P2" 				+ cCGCM + PadL(SB1->B1_COD, 14)	+ PadR(SB1->B1_DESC, 50)  + ;
	    	   PadR(SB1->B1_UM, 6)	+ cTipProd 				+ LJRetNum(SB0->B0_PRV1, nTamB1PRV1, nDecB1PRV1)
    EndIf	   
    
    nCont := nCont + 1
    
    oArqTxt:Escrever(cLinha)
    
    SB1->(dbSkip())
End

/* Registro Tipo P9 - RELAวรO DE MERCADORIAS E SERVIวOS */
cLinha := "P9" + cCGCM + cInscrE + LJRetNum(nCont,6 ,0 )

oArqTxt:Escrever(cLinha)

oArqTxt:Fechar()

ProcRegua(nTot)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTiraCarac บAutor  ณVendas Clientes     บ Data ณ  23/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tira caracteres da string.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametro ณ ExpC1 - Expressao a ser tratada pela funcao                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ ExpC1 - Retorna a string sem os caracteres desejados.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJA560                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TiraCarac(cCarac)

Local cRet := cCarac
Local nTam := Len(cCarac)
   
cRet := StrTran(cRet,"-","")
cRet := StrTran(cRet,"/","")
cRet := StrTran(cRet,".","")
cRet := StrTran(cRet,"(","")
cRet := StrTran(cRet,")","")
cRet := cRet + Space(nTam - Len(cRet))

Return(cRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJRetNum  บAutor  ณVendas Clientes     บ Data ณ  23/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ ExpN1 - Campo do arquivo                                   บฑฑ
ฑฑบ          ณ ExpN2 - Tamanho do campo                                   บฑฑ
ฑฑบ          ณ ExpN3 - Tamanho do decimal do campo                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ ExpC  - Retona uma string                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJA560                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LJRetNum(nCampo, nTam, nDec)

Local cRet		// Retorno da funcao
   
cRet := StrZero(nCampo * If(nDec==Nil, 1, 10**nDec), nTam)

Return(cRet)

