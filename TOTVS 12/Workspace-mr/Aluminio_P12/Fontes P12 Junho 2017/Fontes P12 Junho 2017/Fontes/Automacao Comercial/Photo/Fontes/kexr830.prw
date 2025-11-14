#INCLUDE "PROTHEUS.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "KEXR830.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXR830   บAutor  ณPriscila A. Prado   บ Data ณ  11/08/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpressao dos dados gerados no arquivo XML pela rotina      บฑฑ
ฑฑบ          ณKEXA340.                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function KEXR830()
Local lEnd      := .F.


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValidando os parametros no SX1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ValidPerg()

Pergunte("KEXR83")

Processa({|lEnd| MontaRel(), STR0008})		  //"Processando....."	

Return  

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXR830   บAutor  ณVendas e CRM        บ Data ณ 09/12/04    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta funcao foi criada com objetivo de fazer com que a 	  บฑฑ
ฑฑบ          ณfuncao ProcRegua funcionasse, pois a mesma deve ser chamada บฑฑ
ฑฑบ			 ณpelo "Processa"											  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿					          
*/
Function MontaRel()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefinicoes de variaveisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cCadastro := STR0001 //"Geracao do arquivo XML"
Local cEstrut   := {}
Local cFathor   := {}
Local aXM       := {}
local errStr, warnStr 
Local cXML
Local nNunLV 	:=0
Local nNumLh 	:=0
Local nlinhaFh 	:=0
Local cFilFh	:=""
Local lRet		:= .F.
Local nLinVH
 
Private oXML 

Procregua(3)
	
AADD(cEstrut,{"FILIAL"  ,"C",002,0})
AADD(cEstrut,{"NOMFIL"  ,"C",15,0})
AADD(cEstrut,{"CATEG"   ,"C",TamSX3("PE9_CODIGO")[1],0})
AADD(cEstrut,{"QUANT"   ,"N",012,0})
AADD(cEstrut,{"VLRLIQ"  ,"N",012,2})
AADD(cEstrut,{"ITENS"   ,"N",012,0})
AADD(cEstrut,{"CUSTO"   ,"N",012,2})
AADD(cEstrut,{"CODCAT"  ,"C",006,0})
AADD(cEstrut,{"TOTAL"   ,"C",001,0})
//Contempla Faturamento por Horแrio
AADD(cFathor,{"FILIAL"  	,"C",002,0})
AADD(cFathor,{"NOMFIL"  	,"C",15,0})
AADD(cFathor,{"HORA"   		,"C",005,0})
AADD(cFathor,{"VLFAIXA" 	,"N",012,2})
		                         
IncProc()
cArqProd := CriaTrab(cEstrut,.t.)
dbUseArea(.t.,,cArqProd,"PROD",.T.)

cArqProd := CriaTrab(cFathor,.t.)
dbUseArea(.t.,"FILIAL",cArqProd,"PRODFATHOR",.T.)

If !File(Alltrim(mv_par01))
	ApMsgInfo(STR0018,STR0017)  //"Arquivo inexistente"###"Aten็ใo"
Else
	Create oXML XMLFILE mv_par01   
	errStr := ""
	warnStr := ""    
	cXML := MEMOREAD( mv_par01 )
	oXml := XmlParser ( cXML, "_", @errStr, @warnStr )
	 	
	if (len( errStr ) > 0) .or. (len( warnStr ) >  0)
		ApMsgInfo(STR0019,STR0017)	//"Problemas no arquivo XML"
  	Else
  		cFilFh := DEVFILIAL()
  		If  cFilFh # ""
  				
  			DbSelectArea("PE9")
			DbSetOrder(1)

			nNunLV := Len(oXML:_DADOS:_DADOSVENDAS:_LINHA)
			nNumLh := Len(oXML:_DADOS:_FATURAMENTOHORARIO:_LINHA)
			nlinhaFh :=1 
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta Array para DADOSVENDAS e FATURAMENTOHORARIO             ณ
			//ณCriado por Luiz Enrique - Em: 11/2004                         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

			IncProc() 
			For nLinVH:=1 to nNunLV+nNumLh	
	
	 			If nLinVH <= nNunLV // INTERVALO DO Nำ DADOS VENDAS
					DbSelectArea( "PROD" )
					RecLock( "PROD",.T. )
					PROD->FILIAL   := Trim(cFilFh)
					PROD->NOMFIL   := NomFilial(PROD->FILIAL) //Posicione("SM0",1,Substr(cNumEmp,1,2)+PROD->FILIAL,"M0_FILIAL")
					PROD->CATEG    := oXML:_DADOS:_DADOSVENDAS:_LINHA[nLinVH]:_SUBCATEGORIAID:TEXT
 					PROD->QUANT    := Val(oXML:_DADOS:_DADOSVENDAS:_LINHA[nLinVH]:_VOLVENDAS:TEXT)
					PROD->VLRLIQ   := Val(oXML:_DADOS:_DADOSVENDAS:_LINHA[nLinVH]:_FATTOTAL:TEXT)
					PROD->ITENS    := Val(oXML:_DADOS:_DADOSVENDAS:_LINHA[nLinVH]:_MIXLOJA:TEXT)
					PROD->CUSTO    := Val(oXML:_DADOS:_DADOSVENDAS:_LINHA[nLinVH]:_MARGEM:TEXT)
					If (PE9->(dbSeek(xFilial("PE9")+PROD->CATEG)))
						PROD->CODCAT := PE9->PE9_CODCAT
						PROD->TOTAL  := PE9->PE9_TOTAL
   	   				Endif	   		
   					MsUnlock("PROD")
   		   		Else  // nNumLh: INTERVALO DO Nำ FATURAMENTO HORมRIO
   				   	DbSelectArea( "PRODFATHOR" )
					RecLock( "PRODFATHOR",.T. )
					PRODFATHOR->FILIAL  	:= DEVFILIAL() 
	   				PRODFATHOR->NOMFIL  	:= NomFilial(PRODFATHOR->FILIAL)
					PRODFATHOR->HORA    	:= oXML:_DADOS:_FATURAMENTOHORARIO:_LINHA[nlinhaFh]:_HORA:TEXT
	   				PRODFATHOR->VLFAIXA 	:= Val(oXML:_DADOS:_FATURAMENTOHORARIO:_LINHA[nlinhaFh]:_VALOR:TEXT)
	   				nlinhaFh++						
        			MsUnlock("PRODFATHOR")
   				Endif
   				
			Next

			IncProc()
			KXIMPDADOS()
  		
  		Endif 	
	Endif 
Endif
 
DbSelectArea("PROD")		
DbCloseArea("PROD")
DbSelectArea("PRODFATHOR")		
DbCloseArea("PRODFATHOR")   

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKxImpDadosบ Autor ณ Vendas e CRM	     บ Data ณ  20/08/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Este programa imprime os dados gerados no arquivo XML.     บฑฑ
ฑฑบ          ณ						                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPHOTO	                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KxImpDados()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local   cString 	:= "PE9"
Local   aOrd 		:= {}
Local   cDesc1      := STR0003 //"Este programa tem como objetivo imprimir relatorio"
Local   cDesc2      := STR0004 //"de acordo com os dados gerados no arquivo XML."
Local   cDesc3      := ""
Local   cPict       := ""
Local   titulo      := STR0005 //"Relatorio do arquivo XML"
Local   nLin        := 80
Local   Cabec1      := ""
Local   Cabec2      := ""
Local   imprime     := .T.

Private CbTxt   	  := ""
Private lEnd        := .F.
Private lAbortPrint := .F.
Private tamanho     := "M"
Private nomeprog    := "KEXR830" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { STR0006, 1, STR0007, 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey    := 0
Private m_pag       := 1
Private wnrel       := "KEXR830" // Coloque aqui o nome do arquivo usado para impressao em disco

dbSelectArea("PROD")
dbGotop()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel := SetPrint(cString,NomeProg,,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.F.)

If nLastKey # 27
	
	SetDefault(aReturn,cString)

	If nLastKey # 27

		nTipo := If(aReturn[4]==1,15,18)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
		
	EndIf
	
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP5 IDE            บ Data ณ  18/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nTFQuant := 0
Local nTGQuant := 0
Local nTFTotal := 0
Local nTGTotal := 0
Local nLinFim  := 0
Local cKFilial := ""
Local cCateg   := ""

dbSelectArea("PROD")
DbGoTop()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SetRegua(PROD->(RecCount()))

While !PROD->(EOF())
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o cancelamento pelo usuario...                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lAbortPrint
		@nLin,00 PSAY STR0008 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Impressao do cabecalho do relatorio. . .                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nLin > 50 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 6
	Endif
	cKFilial := PROD->FILIAL
	
	@ nLin,055 PSAY STR0020 // DADOS DA VENDAS	
	nLin+=2
	
	@ nLin,000 PSAY STR0009 + PROD->FILIAL + " - " + PROD->NOMFIL  //"Filial "
	@ nLin,060 PSAY STR0011 + DevPeriodo() //"Perํodo: "
	nLin+=2
	@ nLin,000 PSAY STR0012 //"    SubCategoriaID                       Vol. Vendas     Fat. Total    Margem.   MixLoja  Exposi็ใo"	
	nLin++		
	
	//           1         2         3         4         5         6         7         8         9        10        110
	// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	//"    SubCategoriaID                       Vol. Vendas     Fat. Total    Custo Unit.   MixLoja  Exposi็ใo"	
	// 333 - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX    9,999,999.99   9,999,999.99  9,999,999.99   99,999
	
	While PROD->(!Eof()) .And. cKFilial == PROD->FILIAL
		
		If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
			@ nLin,055 PSAY STR0020 // DADOS DA VENDAS	
			nLin++
			@ nLin,000 PSAY STR0012
			nLin+=2
		Endif
		cCateg := PROD->CODCAT
		While PROD->(!Eof()) .And. cCateg == PROD->CODCAT   //Por SubCategoria
			
			If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 8
				@ nLin,055 PSAY STR0020 // DADOS DA VENDAS	
				nLin++
				@ nLin,000 PSAY STR0012
				nLin+=2
			Endif  
						
			DbSelectArea("PE9")
			DbSetOrder(1)
			DbSeek(xFilial("PE9") + PROD->CATEG)
			If PROD->TOTAL == '2' //NรO
				nLin++
				@ nLin,000 PSAY PROD->CATEG + " - " + PE9->PE9_DESCRI
				@ nLin,040 PSAY PROD->QUANT  Picture "@E 9,999,999.99"
				@ nLin,055 PSAY PROD->VLRLIQ Picture "@E 9,999,999.99"
				@ nLin,067 PSAY PROD->CUSTO  Picture "@E 9,999,999.99"
				@ nLin,084 PSAY PROD->ITENS  Picture "@E 99,999"
			Else
				nLin+=2			
				@ nLin,000 PSAY STR0013 + " - " + SubStr(Posicione("SX5",1,xFilial("SX5")+"K6"+PE9->PE9_CODCAT,"X5_DESCRI"),1,30) //"Total"
				@ nLin,040 PSAY PROD->QUANT  Picture "@E 9,999,999.99"
				@ nLin,055 PSAY PROD->VLRLIQ  Picture "@E 9,999,999.99"
				nTFQuant += PROD->QUANT
				nTFTotal += PROD->VLRLIQ
			Endif
			PROD->(dbSkip()) // Avanca o ponteiro do registro no arquivo
			IncRegua()			
		Enddo
		nLin+=2
	Enddo
	nLin+=2
	@ nLin,000 PSAY STR0014 //"Total Filial "
	@ nLin,040 PSAY nTFQuant  Picture "@E 9,999,999.99"
	@ nLin,055 PSAY nTFTotal  Picture "@E 9,999,999.99"
	nTGQuant += nTFQuant
	nTGTotal += nTFTotal
	nTFQuant := 0
	nTFTotal := 0
	nLin := 51
Enddo

If nTGQuant > 0
	nLin+=2
	@ nLin,000 PSAY STR0015 //"Total Geral"
	@ nLin,040 PSAY nTGQuant  Picture "@E 9,999,999.99"
	@ nLin,055 PSAY nTGTotal  Picture "@E 9,999,999.99"
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ`ฟ
//ณIMPRESSAO DO NO  FATURAMENTO POR HORARIOณ
//ณCriado por Luiz Enrique - Em: 11/2004   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ`ู

dbSelectArea("PRODFATHOR")
DbGoTop()

//SETREGUA -> Indica quantos registros serao processados para a regua ณ

SetRegua(PRODFATHOR->(RecCount()))

nLin     := 80
cKFilial := PRODFATHOR->FILIAL
nTFTotal := 0
nTGTotal := 0
  
While !PRODFATHOR->(EOF())

	// Verifica o cancelamento pelo usuario...                             
	If lAbortPrint
		@nLin,00 PSAY STR0008 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	//Impressao do cabecalho do relatorio. . .                            
	If nLin > 50 // Salto de Pแgina. Neste caso o formulario tem 50 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
	   
	@ nLin,055 PSAY STR0021 // FATURAMENTO POR HORมRIO	
	nLin+=2
		 		 	
	@ nLin,000 PSAY STR0009 + PRODFATHOR->FILIAL + " - " + PRODFATHOR->NOMFIL  //"Filial "
	@ nLin,058 PSAY STR0011 + DevPeriodo()  //"Perํodo: "
	nLin+=2

	@ nLin,010 PSAY STR0022 // "Hora                                          Valor"
	nLin+=2		
		
	While PRODFATHOR->(!Eof()) .And. cKFilial == PRODFATHOR->FILIAL
		
		If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
			@ nLin,055 PSAY STR0021 // FATURAMENTO POR HORมRIO	
			nLin+=2
			@ nLin,000 PSAY STR0009 + PRODFATHOR->FILIAL + " - " + PRODFATHOR->NOMFIL  //"Filial "
			@ nLin,058 PSAY STR0011 + DevPeriodo()  //"Perํodo: "
			nLin+=2
			@ nLin,010 PSAY STR0022 // "Hora                                          Valor"
			nLin+=2		
		Endif   
		
		@ nLin,010 PSAY PRODFATHOR->HORA 
		@ nLin,049 PSAY PRODFATHOR->VLFAIXA  Picture "@E 9,999,999.99"
		
		nTFTotal += PRODFATHOR->VLFAIXA		
		nLin++ 
		nLinFim = nLin
		
		PRODFATHOR->(dbSkip()) // Avanca o ponteiro do registro no arquivo
		
		If cKFilial # PRODFATHOR->FILIAL
			@ nLin+=1,010 PSAY STR0013 // Total
		 	@ nLin,049 PSAY nTFTotal Picture "@E 9,999,999.99"	
		    cKFilial := PRODFATHOR->FILIAL
		    nTGTotal += nTFTotal
		    nTFTotal := 0 
		    nLin := 80
		Endif
		
		IncRegua()			
	
	Enddo
	 		 
Enddo

nLin := nLinFim +=3

@ nLin,005 PSAY STR0015 //"Total Filial "
@ nLin,049 PSAY nTGTotal  Picture "@E 9,999,999.99"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDevPeriodoบ Autor ณ Vendas e CRM       บ Data ณ  17/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna o periodo do movimento com base no DADOS KEXNUMBER.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function DevPeriodo()
      
	Local cMesAno
	Local cMes
	Local cAno
	
	If "KEXR830" $ FunName()    
		cMes := oXML:_DADOS:_MES:Text
   		cAno := oXML:_DADOS:_ANO:Text
    	cMesAno := IIF (len(cMes)==1,strzero(cMes,1),cMes) + "/" + cAno
    Else
    	cMesAno := Subs(mv_par03,1,2)+"/"+Subs(mv_par03,4,4)
    Endif

Return(cMesAno)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDevFilial บ Autor ณ Vendas e CRM       บ Data ณ  20/08/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna o codigo da filial no KRMS com base no KEXNUMBER.  บฑฑ
ฑฑบ          ณ						                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/


Function DevFilial()

Local cKex := oXML:_DADOS:_KEXNUMBER:Text
Local cKex1 := Substr(cKex,1,(at ("-", cKex))-1)
Local cKex2 := ""
Local _cKexNumb := ""

DbSelectArea("SX6")
SX6->(dbSeek(xFilial("SX6")+"MV_KNUMK"))
While SX6->(!Eof()) .And. SubStr(SX6->X6_VAR,1,8) == "MV_KNUMK"
	aAreaSX6 := SX6->(GetArea())
	_cKexNumb := GetMV(SX6->X6_VAR)
	If _cKexNumb == cKex1
		cKex2 := SubStr(SX6->X6_VAR,9,2)
	EndIf
	RestArea(aAreaSX6)
	SX6->(DbSkip())
Enddo

If Empty(cKex2)
	ApMsgInfo(STR0016,STR0017) //"O parโmetro 'MV_KNUMK' nใo estแ cadastrado"###"Aten็ใo"
	cKex2 := ""
Endif

Return(cKex2)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNomFilial บ Autor ณ Vendas e CRM       บ Data ณ  20/08/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna o nome da filial com base no codigo da filial.     บฑฑ
ฑฑบ          ณ						                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
//Devolve o nome da Filial
Function NomFilial(cKFilial)

Local cNome := ""

DbSelectArea("SM0")   
DbSetOrder(1)
If SM0->(dbSeek(Substr(cNumEmp,1,2)+PROD->FILIAL))
	cNome := SM0->M0_FILIAL
Endif

Return(cNome) 

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
//ฑฑณFun…o    ณVALIDPERG ณ Autor ณ  Marcos Farineli      ณ Data ณ 18/07/00 ณฑฑ 
//ฑฑณ          Implementado neste programa por: Luiz Enrique - em 02/12/2004ณฑฑ
//ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
//ฑฑณDescri…o ณ Verifica as perguntas incluindo-as caso nao existam        ณฑฑ
//ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
//ฑฑณUso       ณ Especifico - KLOJ02                                        ณฑฑ
//ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
Static Function ValidPerg()

Local cPerg	:= "KEXR83"
Local aHelp1 := {}
Local j
Local i

sAlias := Alias()
DbSelectArea("SX1")
DbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05/f3/../../X1_Help
AAdd(aRegs,{cPerg,"01",STR0023,STR0023,STR0023,"mv_ch1","C",50,0,0,"G","naovazio()","","","c:\Xml","","","","","","","","","","","","","","","","","","","","","","","","","",".KEXR8301."})  // "Diret๓rio  ?"

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
         If j <= Len(aRegs[i])		
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
		dbCommit()
	Endif
Next  

AADD(aHelp1,STR0024)	// "Informe o diret๓rio e"     
AADD(aHelp1,STR0025)	// "O nome do arquivo XML."
AADD(aHelp1,STR0026)	// "Ex: C:\PASTA\ARQUIVO.XML"
    
PutSX1Help("P.KEXR8301.",aHelp1)