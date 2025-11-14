#include "protheus.ch"
#include "fileio.ch"
#include "totvs.ch"
#INCLUDE 'RWMAKE.CH''
#Include 'Tbiconn.ch'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUFIN59  º Autor ³Eduardo Souza       º Data ³  05/10/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Baixa Automatizada de titulos do Contas a Receber.         º±±
±±º          ³ Projeto A019/16 Chamado 368626                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APx                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ Motivo da Alteracao				  		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sidnei Lima ³ 06/03/18 ³ Não considerar espaços em brancos no         ´±±
±±³                        ³ cabeçalho do arquivo CSV.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIN59()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cArq,cInd
Local cString  := "ZBA"
Local aStru    := {}
Local aCores   := {}
Local cMsg     := ""

Private cCadastro := "Cadastro de Baixas Automatizadas CR"
Private aErro     := {}
Private nTot00101 := 0
Private nTot03301 := 0
Private nTot23701 := 0
Private nTot34101 := 0
Private nTot00102 := 0
Private nTot03302 := 0
Private nTot23702 := 0
Private nTot34102 := 0
Private nTot00104 := 0
Private nTot03304 := 0
Private nTot23704 := 0
Private nTot34104 := 0
Private nTot00105 := 0
Private nTot03305 := 0
Private nTot23705 := 0
Private nTot34105 := 0
Private nTot00106 := 0
Private nTot03306 := 0
Private nTot23706 := 0
Private nTot34106 := 0
Private CMSGFIM   := ""
Private aErrStru  := {}
Private oApp_Ori  := oApp

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta um aRotina proprio                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCores,{"ZBA_STATUS == '1'" ,"BR_VERDE" })
AADD(aCores,{"ZBA_STATUS == '2'" ,"BR_VERMELHO" })

Private aRotina :={	{"Pesquisar"		,""			   , 0,1},;
					{"Legenda"          ,"U_bLegenda()", 0,3},;
					{"Importar Baixas"	,"U_fImpXLS()" , 0,3} }

Pergunte("FIN070", .T.)

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString,,,,,,aCores)

Return

User Function BLegenda()

Local aLegenda := {}

AADD(aLegenda,{"BR_VERMELHO" , "Baixado"   })
AADD(aLegenda,{"BR_VERDE"    , "Importado" })

BrwLegenda(cCadastro, "Legenda", aLegenda) 

Return Nil

User Function fImpXLS()

local oDlgLeTxt
Local oButton1
Local oButton2
Local oGroup1
Local oSay1
Local oSay2
Local oSay3
Local oSay4

Static oDlg

DEFINE MSDIALOG oDlg TITLE "Financeiro - Baixas" FROM 000, 000  TO 207, 390 COLORS 0, 16777215 PIXEL

@ 003, 003 GROUP oGroup1 TO 082, 190 PROMPT "Importacao de Arquivo Texto" OF oDlg COLOR 0, 16777215 PIXEL

@ 087, 086 BUTTON oButton1 PROMPT "Selecionar Arquivo" SIZE 054, 012 ACTION ( doIt() , oDlg:End() ) OF oDlg PIXEL
@ 087, 153 BUTTON oButton2 PROMPT "Cancelar" SIZE 037, 012 ACTION oDlg:End() OF oDlg PIXEL

@ 020, 015 SAY oSay1 PROMPT "Este programa ira ler o conteudo de um arquivo texto," SIZE 129, 010 OF oDlg COLORS 0, 16777215 PIXEL
@ 030, 015 SAY oSay2 PROMPT "conforme definidos pelo desenvolvedor ou usuario." SIZE 129, 010 OF oDlg COLORS 0, 16777215 PIXEL
@ 040, 015 SAY oSay3 PROMPT "Tabela destino:" SIZE 129, 010 OF oDlg COLORS 0, 16777215 PIXEL
@ 050, 015 SAY oSay4 PROMPT "TITULOS PRE BAIXA A RECEBER." SIZE 129, 010 OF oDlg COLORS 0, 16777215 PIXEL

ACTIVATE MSDIALOG oDlg CENTERED

return

//------------------------------------------------------------------------------------------
// doIt
//Gerencia a execucao do processo de exportacao.
//------------------------------------------------------------------------------------------
static function doIt()

local nHdl
Local cType := "Baixas (*.*) |*.*"

Private cAlias
Private cArqTxt
private cMsg := ""
Private lEstru := .F.

cArqTxt := cGetFile( cType , OemToAnsi("Selecione o arquivo.") , 0 , "C:\TEMP\" , .T. , GETF_LOCALHARD + GETF_NETWORKDRIVE , .F. )

//procedimentos
cAlias := "ZBA"
chkFile(cAlias)

dbSelectArea(cAlias)
ZBA->(dbSetOrder(1))

//abre o arquivo de entrada, deve ser em formato .CSV
nHdl := fOpen( cArqTxt )
FT_FUSE( cArqTxt )

if nHdl == -1
	msgAlert("Nao foi possivel abrir o arquivo de entrada [" + cArqTxt + "]."+chr(13)+"Favor verificar parametros.", "Atencao.")
else
	processa({|| doProcess(nHdl) }, "Processando carga do csv...") //inicializa a regua de processamento
endif

//encerramento
fClose(nHdl)

If !lEstru
	// Apresenta o log de erros
	If Len(aErro)>0
		cMsg := ""
		MsgInfo("Existem inconsistencias")
		for nX:=1 to Len(aErro)
			cMsg += aErro[nX,1]+" "+CHR(13)+CHR(10)
		Next nX
		
		U_zMsgLog(cMsg, "Erros programa de baixa automatica", 1, .F.)

	EndIf
	
	MsgInfo("Baixa automatizada realizada com sucesso!","[ALUFIN59] SUCESSO")
	
	Iif(nTot00101 <> 0,cMsgFim+="Total de BB - Manaus: "+Str(nTot00101)+CHR(13)+CHR(10),)
	Iif(nTot03301 <> 0,cMsgFim+="Total de Santander - Manaus: "+Str(nTot03301)+CHR(13)+CHR(10),)
	Iif(nTot23701 <> 0,cMsgFim+="Total de Bradesco - Manaus: "+Str(nTot23701)+CHR(13)+CHR(10),)
	Iif(nTot34101 <> 0,cMsgFim+="Total de Itau - Manaus: "+Str(nTot34101)+CHR(13)+CHR(10),)
	Iif(nTot00102 <> 0,cMsgFim+="Total de BB - Cabreuva: "+Str(nTot00102)+CHR(13)+CHR(10),)
	Iif(nTot03302 <> 0,cMsgFim+="Total de Santander - Cabreuva: "+Str(nTot03302)+CHR(13)+CHR(10),)
	Iif(nTot23702 <> 0,cMsgFim+="Total de Bradesco - Cabreuva: "+Str(nTot23702)+CHR(13)+CHR(10),)
	Iif(nTot34102 <> 0,cMsgFim+="Total de Itau - Cabreuva: "+Str(nTot34102)+CHR(13)+CHR(10),)
	Iif(nTot00104 <> 0,cMsgFim+="Total de BB - Ponta Grossa: "+Str(nTot00104)+CHR(13)+CHR(10),)
	Iif(nTot03304 <> 0,cMsgFim+="Total de Santander - Ponta Grossa: "+Str(nTot03304)+CHR(13)+CHR(10),)
	Iif(nTot23704 <> 0,cMsgFim+="Total de Bradesco - Ponta Grossa: "+Str(nTot23704)+CHR(13)+CHR(10),)
	Iif(nTot34104 <> 0,cMsgFim+="Total de Itau - Ponta Grossa: "+Str(nTot34104)+CHR(13)+CHR(10),)
	Iif(nTot00105 <> 0,cMsgFim+="Total de BB - Estancia: "+Str(nTot00105)+CHR(13)+CHR(10),)
	Iif(nTot03305 <> 0,cMsgFim+="Total de Santander - Estancia: "+Str(nTot03305)+CHR(13)+CHR(10),)
	Iif(nTot23705 <> 0,cMsgFim+="Total de Bradesco - Estancia: "+Str(nTot23705)+CHR(13)+CHR(10),)
	Iif(nTot34105 <> 0,cMsgFim+="Total de Itau - Estancia: "+Str(nTot34105)+CHR(13)+CHR(10),)
	Iif(nTot00106 <> 0,cMsgFim+="Total de BB - Teresina: "+Str(nTot00106)+CHR(13)+CHR(10),)
	Iif(nTot03306 <> 0,cMsgFim+="Total de Santander - Teresina: "+Str(nTot03306)+CHR(13)+CHR(10),)
	Iif(nTot23706 <> 0,cMsgFim+="Total de Bradesco - Teresina: "+Str(nTot23706)+CHR(13)+CHR(10),)
	Iif(nTot34106 <> 0,cMsgFim+="Total de Itau - Teresina: "+Str(nTot34106)+CHR(13)+CHR(10),)
	
	U_zMsgLog(cMsgFim, "Informacoes das baixas", 1, .F.)
	
Else
    MSGINFO("Erro na estrutura do arquivo csv, verifique se os campos estão em ordem.","Erro de Estrutura")	
Endif

FT_FUSE()

Return(.T.)

Static Function doProcess(nHdl)

Local cArq    := ""
Local cLinha  := ""
Local lPrim   := .T.
Local aCampos := {}
Local aDados  := {}
Local aRecTit := {}
Local aTemp   := Array(16)
Local cMsg    := ""
Local lRodou  := .F.
Local nCont   := 0
Local lCabec  := .F.

ProcRegua(FT_FLASTREC())
FT_FGOTOP()

While !FT_FEOF()

	IncProc("Lendo arquivo texto...")
	nCont ++
	cLinha := FT_FREADLN()

  	If nCont = 1
    	aTemp := Separa(cLinha,";",.T.)		                          
		
		//21-02-2018 - Sidnei Lima - Adicionado o comando "Alltrim", chamado 373779.
		If 	(Alltrim(aTemp[1]) == "PLANTA" .AND. Alltrim(aTemp[2]) == "PREFIXO" .AND. Alltrim(aTemp[3]) == "NUMERO" .AND.;
		     Alltrim(aTemp[4]) == "PARCELA" .AND. Alltrim(aTemp[5]) == "TIPO" .AND. Alltrim(aTemp[6]) == "CLIENTE" .AND.;
		     Alltrim(aTemp[7]) == "LOJA" .AND. Alltrim(aTemp[8]) == "GRUPO" .AND. Alltrim(aTemp[9]) == "NOME" .AND.;
		     Alltrim(aTemp[10]) == "EMISSAO" .AND.	Alltrim(aTemp[11]) == "BAIXA" .AND. Alltrim(aTemp[12]) == "SALDO" .AND.;
		     Alltrim(aTemp[13]) == "VLRBX" .AND. Alltrim(aTemp[14]) == "BANCO" .AND. Alltrim(aTemp[15]) == "AGENCIA" .AND. Alltrim(aTemp[16])== "CONTA")
		     
		    lCabec := .T.
		EndIf    
		
		If !lCabec
			MSGInfo("Estrutura do arquivo com erro, verifique","[ALUFIN59]")
			lEstru := .T.
			EXIT
		EndIf
	EndIf
	
	If Len(aTemp) = 16 .and. nCont > 1
		AADD(aDados,Separa(cLinha,";",.T.))
	EndIf

	FT_FSKIP()

EndDo

//[1]Planta	   //[4]Parcela    	//[7]Loja		//[10]EmissÆo			// 	                    //[15]Agencia   //[14] Multa
//[2]Prefixo   //[5]Tipo		//[8]Nome		//[11]Valor Original	//[13]Data Recebto		//[16]Conta     //[15] Desconto
//[3]N£mero	   //[6]CodCliente	//[9]GrupoCli	//[12]Valor Recebido	//[14]Banco

If Len(aDados)>0
	For nX := 1 to Len(aDados)
		// cFil, cPrefix, cTit, cParcela, cTp, cCliente, cLoja,cBco,cAge,cConta,nValRec
		If fValida(aDados[nX,1], aDados[nX,2], aDados[nX,3], aDados[nX,4],aDados[nX,5], aDados[nX,6],aDados[nX,7],aDados[nX,14], aDados[nX,15],aDados[nX,16],aDados[nX,13])
			//cFil, cPrefix, cTit,cParcela, cTp, cMotBx, cBco, cAge, cConta,dBaixa,dCredit,cHist,nJuros,nValRec
			BEGIN TRANSACTION
				If U_fBaixa(aDados[nX,1], aDados[nX,2], aDados[nX,3],aDados[nX,4], aDados[nX,5],"NOR",aDados[nX,14], aDados[nX,15],aDados[nX,16],aDados[nX,11],aDados[nX,11],"Titulo recebido",0,aDados[nX,13])				
		
					//cFil,cPrefix,cTit,cTp,cParcela,cBco,cAge,cConta,cCliente,cLoja,dCredit,cHist,nJuros,nValRec
					fGrava(aDados[nX,1], aDados[nX,2], aDados[nX,3], aDados[nX,5],aDados[nX,4], aDados[nX,14],aDados[nX,15], aDados[nX,16],aDados[nX,6],aDados[nX,7],aDados[nX,11],"Duplicata baixada",0,aDados[nX,13])
					
				EndIf
			END TRANSACTION
		EndIf
	Next nX

EndIf

oApp := oApp_ori // Retorna as informações da empresa/filial que o usuario estava logado

Return

/*
* Valida o titulo antes de baixar
*--------------------------------
*/
Static Function fValida(cFil, cPrefix, cTit, cParcela, cTp, cCliente, cLoja,cBco,cAge,cConta,nValRec)

Local lRet      := .T.
Local aSaveArea := GetArea()

// Verifica se existe o titulo
dbSelectArea("SE1")
dbSetOrder(1)
If !SE1->(dbSeek(Padr(cFil,TamSX3("E1_FILIAL")[1])+Padr(cPrefix,TamSX3("E1_PREFIXO")[1])+Padr(cTit,TamSX3("E1_NUM")[1])+Padr(cParcela,TamSX3("E1_PARCELA")[1])+Padr(cTp,TamSX3("E1_TIPO")[1])+Padr(cCliente,TamSX3("E1_CLIENTE")[1])+Padr(cLoja,TamSX3("E1_LOJA")[1])))
	aadd(aErro,{"Filial: "+cFil+" Cliente: "+cCliente+" Titulo: "+cTit+", Valor: "+Alltrim(nValRec)+" ==> Titulo nao encontrado"})
	lRet := .F.
ElseIf SE1->E1_SALDO < Val(nValRec)
	aadd(aErro,{"Filial: "+cFil+" Cliente: "+cCliente+" Titulo: "+cTit+", Valor: "+Alltrim(STR(Val(nValRec)))+" ==> Saldo do titulo menor que o pagamento"})
	lRet := .F.
EndIf

//dbSelectArea("ZBA")
//dbSetOrder(1)
//If ZBA->(dbSeek(cFil+"2"+cPrefix+cTit+cParcela))
//	aadd(aErro,{"Filial: "+cFil+" Cliente: "+cCliente+" Titulo: "+cTit+", Valor: "+Alltrim(nValRec)+" ==> Titulo ja importado"})
//	lRet := .F.
//EndIf

dbSelectArea("SA6")
dbSetOrder(1)
If !SA6->(dbSeek(Padr(cFil,TamSX3("A6_FILIAL")[1])+Padr(cBco,TamSX3("A6_COD")[1])+Padr(cAge,TamSX3("A6_AGENCIA")[1])+Padr(cConta,TamSX3("A6_CONTA")[1])) )
	aadd(aErro,{"Filial: "+cFil+" Cliente: "+cCliente+" Titulo: "+cTit+", Valor: "+Alltrim(nValRec)+" ==> Dados bancarios invalidos"})
	lRet := .F.
EndIf

RestArea(aSaveArea)

Return(lRet)

//aDados[nX,1], aDados[nX,2], aDados[nX,3], aDados[nX,4],aDados[nX,14],aDados[nX,15], aDados[nX,16],aDados[nX,6],aDados[nX,7],aDados[nX,13],"Titulo recebido",0,aDados[nX,12]
User Function fBaixa(cFil, cPrefix, cTit,cParcela, cTp, cMotBx, cBco, cAge, cConta,dBaixa,dCredit,cHist,nJuros,nValRec)

Local aBaixa           := {}
Local lRet             := .T.
local _cEmpAnt         := cEmpAnt
Local _cFilAnt         := cFilAnt
Local aArea            := GetArea()

Private lMsErroAuto    := .F.
Private lAutoErrNoFile := .T.

dbSelectArea("SE1")
dbSetOrder(1)
dbSeek(padr(cFil,tamsx3("E1_FILIAL")[1])+padr(cPrefix,tamsx3("E1_PREFIXO")[1])+padr(cTit,tamsx3("E1_NUM")[1])+padr(cParcela,tamsx3("E1_PARCELA")[1]))

dbSelectArea("SA6")
dbSetOrder(1)
dbSeek(padr(cFil,tamsx3("E1_FILIAL")[1])+padr(cBco,tamsx3("A6_COD")[1])+padr(cAge,tamsx3("A6_AGENCIA")[1])+padr(cConta,tamsx3("A6_CONTA")[1]))

Pergunte("FIN070", .F.)

aBaixa := {	{"E1_FILIAL"   ,PADR(cFil,TamSX3("E1_FILIAL")[1])           	,Nil    },;
			{"E1_PREFIXO"  ,PADR(cPrefix,TamSX3("E1_PREFIXO")[1])        	,Nil    },;
			{"E1_NUM"      ,PADR(cTit,TamSX3("E1_NUM")[1])            		,Nil   	},;
			{"E1_PARCELA"  ,PADR(cParcela,TamSX3("E1_PARCELA")[1])          ,Nil   	},;
			{"E1_TIPO"     ,PADR(cTp,TamSX3("E1_TIPO")[1])                  ,Nil   	},;
			{"AUTMOTBX"    ,"NOR"                  							,Nil   	},;
			{"AUTBANCO"    ,PADR(SA6->A6_COD,TamSX3("A6_COD")[1])  	    	,Nil    },;
			{"AUTAGENCIA"  ,PADR(SA6->A6_AGENCIA,TamSX3("A6_AGENCIA")[1])   ,Nil    },;
			{"AUTCONTA"    ,PADR(SA6->A6_NUMCON,TamSX3("A6_NUMCON")[1])     ,Nil    },;
			{"AUTDTBAIXA"  ,CTod(dBaixa)           							,Nil    },;
			{"AUTDTCREDITO",CTod(dBaixa)           							,Nil    },;
			{"AUTHIST"     ,"VALOR RECEBIDO S/TITULO"      					,Nil    },;
			{"AUTVALREC"   ,Val(nValRec)                     				,Nil    }}

If xFilial("SE1") <> cFil 
	RpcSetEnv(cEmpAnt,cFil) // Prepara ambiente na filial do registro
	cFilant := cFil
EndIf

MsgRun("Realizando baixa do titulo... Filial:"+ cFil+" Titulo:"+cTit +" ...",,{|| MSExecAuto({|x,y| Fina070(x,y)},aBaixa,3) })

If lMsErroAuto
	cMsgExec := "Erro(s) na efetivacao da baixa do titulo : "+ cFil+" Titulo:"+cTit+" - " + XCONVERRLOG(GetAutoGrLog())
	aadd(aErro,{cMsgExec})
	lRet := .F.
Else
	// Contadores para validar o processo
	Do Case
		Case cBco == "001" .and. cFil == "01"
			nTot00101 += Val(nValRec)
			
		Case cBco == "033" .and. cFil == "01"
			nTot03301 += Val(nValRec)
			
		Case cBco == "237" .and. cFil == "01"
			nTot23701 += Val(nValRec)
			
		Case cBco == "341" .and. cFil == "01"
			nTot34101 += Val(nValRec)
			
		Case cBco == "001" .and. cFil == "02"
			nTot00102 += Val(nValRec)
			
		Case cBco == "033" .and. cFil == "02"
			nTot03302 += Val(nValRec)
			
		Case cBco == "237" .and. cFil == "02"
			nTot23702 += Val(nValRec)
			
		Case cBco == "341" .and. cFil == "02"
			nTot34102 += Val(nValRec)
			
		Case cBco == "001" .and. cFil == "04"
			nTot00104 += Val(nValRec)
			
		Case cBco == "033" .and. cFil == "04"
			nTot03304 += Val(nValRec)
			
		Case cBco == "237" .and. cFil == "04"
			nTot23704 += Val(nValRec)
			
		Case cBco == "341" .and. cFil == "04"
			nTot34104 += Val(nValRec)
			
		Case cBco == "001" .and. cFil == "05"
			nTot00105 += Val(nValRec)
			
		Case cBco == "033" .and. cFil == "05"
			nTot03305 += Val(nValRec)
			
		Case cBco == "237" .and. cFil == "05"
			nTot23705 += Val(nValRec)
			
		Case cBco == "341" .and. cFil == "05"
			nTot34105 += Val(nValRec)
			
		Case cBco == "001" .and. cFil == "06"
			nTot00106 += Val(nValRec)
			
		Case cBco == "033" .and. cFil == "06"
			nTot03306 += Val(nValRec)
			
		Case cBco == "237" .and. cFil == "06"
			nTot23706 += Val(nValRec)
			
		Case cBco == "341" .and. cFil == "06"
			nTot34106 += Val(nValRec)
	EndCase
Endif

RestArea(aArea)

//oApp := oApp_ori

Return(lRet)

/*
* Funcao para gravacao da tabela ZBA
*------------------------------------
*/
Static Function fGrava(cFil,cPrefix,cTit,cTp,cParcela,cBco,cAge,cConta,cCliente,cLoja,dCredit,cHist,nJuros,nValRec)

Local lRet := .T.

Reclock("ZBA",.T.)
ZBA->ZBA_FILIAL := cFil
ZBA->ZBA_STATUS := "2"
ZBA->ZBA_PREFIX := cPrefix
ZBA->ZBA_NUM    := cTit
ZBA->ZBA_PARCEL := cParcela
ZBA->ZBA_TIPO   := cTp
ZBA->ZBA_PORTAD := cBco
ZBA->ZBA_AGENC  := cAge
ZBA->ZBA_CONTA  := cConta
ZBA->ZBA_CLIENT := cCliente
ZBA->ZBA_LOJA   := cLoja
ZBA->ZBA_BAIXA  := cToD(dCredit)
//ZBA->ZBA_DESCON := nValDesc
//ZBA->ZBA_MULTA  := nValMulta
ZBA->ZBA_JUROS  := 0
ZBA->ZBA_VALOR  := Val(nValRec)
ZBA->ZBA_VLRBAI := Val(nValRec)
ZBA->ZBA_OBS    := cHist
ZBA->(MsUnlock())

Return(lRet)
  

/*
* Funcao para gerar o log
*------------------------
*/
User Function zMsgLog(cMsg, cTitulo, nTipo, lEdit)

Local lRetMens   := .F.
Local oDlgMens
Local oBtnOk, cTxtConf := ""
Local oBtnCnc, cTxtCancel := ""
Local oBtnSlv
Local oFntTxt   := TFont():New("Lucida Console",,-015,,.F.,,,,,.F.,.F.)
Local oMsg
Local nIni:=1
Local nFim:=50
Default cMsg    := "..."
Default cTitulo := "zMsgLog"
Default nTipo   := 1 // 1=Ok; 2= Confirmar e Cancelar
Default lEdit   := .F.

//Definindo os textos dos botões
If(nTipo == 1)
	cTxtConf:='&Ok'
Else
	cTxtConf:='&Confirmar'
	cTxtCancel:='C&ancelar'
EndIf


//If Len(aErro)>0
	//Criando a janela centralizada com os botões
	DEFINE MSDIALOG oDlgMens TITLE cTitulo FROM 000, 000  TO 300, 400 COLORS 0, 16777215 PIXEL
	//Get com o Log
	@ 002, 004 GET oMsg VAR cMsg OF oDlgMens MULTILINE SIZE 191, 121 FONT oFntTxt COLORS 0, 16777215 HSCROLL PIXEL
	If !lEdit
		oMsg:lReadOnly := .T.
	EndIf
	
	//Se for Tipo 1, cria somente o botão OK
	If (nTipo==1)
		@ 127, 144 BUTTON oBtnOk  PROMPT cTxtConf   SIZE 051, 019 ACTION (lRetMens:=.T., oDlgMens:End()) OF oDlgMens PIXEL
		
		//Senão, cria os botões OK e Cancelar
	ElseIf(nTipo==2)
		@ 127, 144 BUTTON oBtnOk  PROMPT cTxtConf   SIZE 051, 009 ACTION (lRetMens:=.T., oDlgMens:End()) OF oDlgMens PIXEL
		@ 137, 144 BUTTON oBtnCnc PROMPT cTxtCancel SIZE 051, 009 ACTION (lRetMens:=.F., oDlgMens:End()) OF oDlgMens PIXEL
	EndIf
	
	//Botão de Salvar em Txt
	@ 127, 004 BUTTON oBtnSlv PROMPT "&Salvar em .txt" SIZE 051, 019 ACTION (fSalvArq(cMsg, cTitulo)) OF oDlgMens PIXEL
	ACTIVATE MSDIALOG oDlgMens CENTERED
//EndIf

Return lRetMens

/*-----------------------------------------------*
| Função: fSalvArq                              |
| Descr.: Função para gerar um arquivo texto    |
*-----------------------------------------------*/

Static Function fSalvArq(cMsg, cTitulo)

Local cFileNom := '\x_arq_'+dToS(Date())+StrTran(Time(),":")+".txt"
Local cQuebra  := CRLF + "+=======================================================================+" + CRLF
Local lOk      := .T.
Local cTexto   := ""

//Pegando o caminho do arquivo
cFileNom := cGetFile( "Arquivo TXT *.txt | *.txt", "Arquivo .txt...",,'',.T., GETF_LOCALHARD)

//Se o nome não estiver em branco
If !Empty(cFileNom)
	//Teste de existência do diretório
	If ! ExistDir(SubStr(cFileNom,1,RAt('\',cFileNom)))
		Alert("Diretório não existe:" + CRLF + SubStr(cFileNom, 1, RAt('\',cFileNom)) + "!")
		Return
	EndIf
	
	//Montando a mensagem
	cTexto := "Função   - "+ FunName()       + CRLF
	cTexto += "Usuário  - "+ cUserName       + CRLF
	cTexto += "Data     - "+ dToC(dDataBase) + CRLF
	cTexto += "Hora     - "+ Time()          + CRLF
	cTexto += "Mensagem - "+ cTitulo + cQuebra  + cMsg + cQuebra
	
	//Testando se o arquivo já existe
	If File(cFileNom)
		lOk := MsgYesNo("Arquivo já existe, deseja substituir?", "Atenção")
	EndIf
	
	If lOk
		MemoWrite(cFileNom, cTexto)
		MsgInfo("Arquivo Gerado com Sucesso:"+CRLF+cFileNom,"Atenção")
	EndIf
EndIf

Return    

STATIC FUNCTION XCONVERRLOG(aAutoErro)

LOCAL cRet := ""
LOCAL nX := 1

FOR nX := 1 to Len(aAutoErro)
	cRet += aAutoErro[nX]+CHR(13)+CHR(10)
NEXT nX

RETURN cRet   
