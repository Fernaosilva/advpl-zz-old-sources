#INCLUDE "MATA967.CH"
#INCLUDE "PROTHEUS.CH"
Static Function MenuDef()
Return StaticCall(MATXATU,MENUDEF)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MATA967   ºAutor  ³Mary C. Hergert     º Data ³  11/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cadastro dos processos referenciados a serem utilizados     º±±
±±º          ³nos documentos fiscais.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaFis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    
Function Mata967()

A967Help()

AxCadastro("CCF",STR0001,,"A967TudoOk()") // "Cadastro de processos referenciados"

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} A967TudoOk
Funcao utilizada na validacao do registro

@return lRet	->	Permite alteracao do registro
@author Luccas Curcio
@since 07/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function A967TudoOk()
Local	lRet	:=	.T.

If INCLUI
	If CCF->( dbSeek( xFilial( "CCF" ) + M->CCF_NUMERO + M->CCF_TIPO ) )
		Help( " " , 1 , "967DUPL" )
		lRet := .F.
	EndIf
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A967Help
Cria help da rotina

@author Luccas Curcio
@since 07/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function A967Help()
Local	aHelpPor	:=	{}
Local	aHelpSpa	:=	{}
Local	aHelpEng	:=	{}

//Validacao de chave duplicada
// P - Problema
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd(aHelpPor,"Registro já gravado" )
aHelpSpa:= aHelpEng:= aHelpPor                                                                                                              
PutHelp("P967DUPL",aHelpPor,aHelpEng,aHelpSpa,.T.)
// S - Solucao
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd(aHelpPor,"Já existe um registro para este" ) 
Aadd(aHelpPor,"tipo e código de processo." )  
aHelpSpa:= aHelpEng:= aHelpPor 
PutHelp("S967DUPL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} A967TIPCRD
Cria opcoes e o valid para o campo CCF_TIPCRE (X3_CBOX) 
Parametro: nOpc -> 0 retorna validacao para funcao pertence
				   1 retorna as opcoes de escolha para o usuario

@author Mauro A. Goncalves
@since 16/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function A967TIPCRD(nOpc)
Local nI	:= 1
Local cRet	:= ""
Local aOpc	:= {}

AADD(aOpc,"01=Ressarcimento do IPI")
AADD(aOpc,"02=IRPJ Saldo Negativo Per. Anteriores - Próprio")
AADD(aOpc,"03=IRPJ Saldo Negativo Per. Anteriores - Sucedida") 
AADD(aOpc,"04=CSLL Saldo Negativo Per. Anteriores - Próprio")
AADD(aOpc,"05=CSLL Saldo Negativo Per. Anteriores - Sucedida") 
AADD(aOpc,"06=IRRF Cooperativas de Trabalho")
AADD(aOpc,"07=IRRF Juros sobre o Capital Próprio")
AADD(aOpc,"11=Outros")
AADD(aOpc,"12=PIS/PASEP Não-Cumulativo - Exportação")
AADD(aOpc,"13=Cofins Não-Cumulativa - Exportação")
AADD(aOpc,"14=PIS/PASEP Não-Cumulativo - Mercado Interno")
AADD(aOpc,"15=Cofins Não-Cumulativa - Mercado Interno")
AADD(aOpc,"16=PIS/PASEP Embalagens (§4º do art. 51 da Lei nº 10.833/03)")
AADD(aOpc,"17=Cofins Embalagens (§4º do art. 51 da Lei nº 10.833/03)")
AADD(aOpc,"20=Reintegra")           
             
For nI:=1 To Len(aOpc)
	If nOpc==0 
		cRet += IIf(empty(cRet),' ',';') + StrZero(nI,2)
	Else	
		cRet += IIf(empty(cRet),'',';') + aOpc[nI]
	Endif	
Next

If nOpc==0 
	cRet := &("Pertence('"+cRet+"')")
Endif

Return (cRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} A967MOTSUS
Cria opcoes e o valid para o campo CCF_MOTSUS (X3_CBOX) 
Parametro: nOpc -> 0 retorna validacao para funcao pertence
				     1 retorna as opcoes de escolha para o usuario

@author Mauro A. Goncalves
@since 26/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function A967MOTSUS(nOpc)
Local nI	:= 1
Local cRet	:= ""
Local aOpc	:= {}

AADD(aOpc,"01=Liminar em Mandado de Segurança")
AADD(aOpc,"02=Depósito Judicial do Montante Integral")
AADD(aOpc,"03=Antecipação de Tutela") 
AADD(aOpc,"04=Liminar em Medida Cautelar")
AADD(aOpc,"05=CSLL Saldo Negativo Per. Anteriores - Sucedida") 
AADD(aOpc,"07=Medida Judicial em que o declarante não é o autor")
AADD(aOpc,"08=Sentença em Mandado de Segurança favorável ao contribuinte")
AADD(aOpc,"09=Sentença em Ação Ordin. favorável ao contr. e conf. pelo TRF")
AADD(aOpc,"10=Acórdão do TRF favorável ao contribuinte")
AADD(aOpc,"11=Acórdão do STJ em Recurso Especial favorável ao contribuinte")
AADD(aOpc,"12=Acórdão do STF em Recurso Extraor. favorável ao contribuinte")
             
For nI:=1 To Len(aOpc)
	If nOpc==0 
		cRet += IIf(empty(cRet),' ',';') + Left(aOpc[nI],2)
	Else	
		cRet += IIf(empty(cRet),'',';') + aOpc[nI]
	Endif	
Next

If nOpc==0 
	cRet := &("Pertence('"+cRet+"')")
Endif

Return (cRet)
