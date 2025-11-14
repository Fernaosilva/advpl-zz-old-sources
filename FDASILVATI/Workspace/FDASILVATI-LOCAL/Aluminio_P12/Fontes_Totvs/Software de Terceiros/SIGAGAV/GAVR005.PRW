#INCLUDE "PROTHEUS.CH"
#INCLUDE "GAVR005.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGAVR005   บ Autor ณ Alexandre B. Silva บ Data ณ 27/07/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Capa de Pr้-Fatura                                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGAV                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function GAVR005

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1		:= STR0001//"Este programa tem como objetivo imprimir relatorio "
Local cDesc2		:= STR0002//"de acordo com os parametros informados pelo usuario."
Local cDesc3		:= STR0003//"CAPA DE PRษ-FATURA"
Local cPict			:= ""
Local cTitulo		:= STR0003//"CAPA DE PRษ-FATURA"
Local nLin			:= 80
Local Cabec1		:= ""
Local Cabec2		:= ""
Local imprime		:= .T.
Local aOrd			:= {}
Local cArqTrb       := ""
Local cPerg         := "GVR005"

If FunName() != "GAVT001"

	Private lEnd			:= .F.
	Private lAbortPrint		:= .F.
	Private CbTxt			:= ""
	Private limite			:= 80
	Private tamanho			:= "P"
	Private nomeprog		:= "GAVR005" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo			:= 18
	Private aReturn			:= { STR0004, 1, STR0005, 2, 2, 1, "", 1}//"Zebrado"//"Administracao"
	Private nLastKey		:= 0
	Private cbcont			:= 00
	Private CONTFL			:= 01
	Private m_pag			:= 01
	Private wnrel			:= "GAVR005" // Coloque aqui o nome do arquivo usado para impressao em disco
		
	Pergunte( cPerg , .F. )
	
	dbSelectArea("FSP")
	dbSetOrder(1)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta a interface padrao com o usuario...                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	wnrel := SetPrint("FSP",NomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)
	
	If nLastKey == 27
		Return
	Endif
	
	SetDefault(aReturn,"FSP")
	
	If nLastKey == 27
		Return
	Endif
EndIf

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RptStatus({|| RunReport(Cabec1,Cabec2,cTitulo,nLin) },cTitulo)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณRUNREPORT บ Autor ณ Alexandre B. Silva บ Data ณ  29/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function RunReport(Cabec1,Cabec2,cTitulo,nLin)
                             
Local cChaveIni	:= xFilial("FSP")+If(FunName()=="GAVT001",(cAliasTmp)->NUMPFA,mv_par03)
Local cChaveFim	:= xFilial("FSP")+If(FunName()=="GAVT001",(cAliasTmp)->NUMPFA,mv_par04)
Local cMoeda	:= ""
Local nTotal	:= 0.00     
Local nTotImp	:= 0.00
Local cPictCNPJ	:= ""

SetRegua(FSP->(LastRec()))

SA1->(DbSetOrder(1))
SU5->(DbSetOrder(1))

FSP->(DbOrderNickName("FSP_NUMPFA"))
FTP->(DbOrderNickName("FTP_IDPFAT"))
FSP->(DbSeek(cChaveIni,.T.))

While !FSP->(Eof()) .and. FSP->FSP_FILIAL+FSP->FSP_NUMPFA <= cChaveFim

	If (FunName()=="GAVT001") .or. (FSP->FSP_DATA >= mv_par01 .and. FSP->FSP_DATA <= mv_par02)

		SA1->(DbSeek(xFilial("SA1")+FSP->FSP_CODCLI+FSP->FSP_LOJA))
		SU5->(DbSeek(xFilial("SU5")+FSP->FSP_CONTAT))
		FTP->(DbSeek(xFilial("FTP")+FSP->FSP_IDPFAT))
		
		cMoeda	:= SuperGetMV("MV_SIMB"+FSP->FSP_MOEDA,.F.,"R$")
		nTotal	:= 0.00
		nTotImp	:= 0.00
	
		Cabec(cTitulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8	
						
		IncRegua()
	
		nLin ++
		@nLin, 05 PSay SA1->A1_NOME
		
		nLin++
		@nLin, 05 PSay AllTrim(SU5->U5_TRATAME) + " " + AllTrim(SU5->U5_CONTAT)
		
		nLin++
		@nLin, 05 PSay AllTrim(SU5->U5_END) + " - " + AllTrim(SU5->U5_COMPLEM)
		
		nLin++
		@nLin, 05 PSay AllTrim(SU5->U5_MUN) + " - " + AllTrim(SU5->U5_EST)+ " - " + ;
							Transform(SU5->U5_CEP,PesqPict("SU5","U5_CEP"))
							
		nLin+=2                                            
		cPictCNPJ := PicPes(SA1->A1_PESSOA)
		cPictCNPJ := SubStr(cPictCNPJ,1,At("%",cPictCNPJ)-1)
		@nLin,05 PSay STR0006 + Transform(SA1->A1_CGC,cPictCNPJ) // "CNPJ: "
		
		nLin+=2
		@nLin,05 PSay STR0007 + DtoC(FSP->FSP_DATA) // "Emissao: "
		
		@nLin,30 PSay STR0008 // "Vencimento: "
		
		@nLin,50 PSay STR0009 + FSP->FSP_NUMPFA // "Pre-Fatura: "
		
		nLin+=2
		@nLin,00 PSay __PrtThinLine()
		
		nLin+=2
		
		@nLin,05 PSay STR0010 // "Pre-Fatura de honorarios por servicos profissionais prestados"
		nLin++
		@nLin,05 PSay STR0011  + DtoC(FTP->FTP_DATINI) + STR0012 + DtoC(FTP->FTP_DATFIM) // "e reembolso de despesas durante o periodo de "
		
		nLin +=2
		@nLin,00 PSay __PrtThinLine()	
		
		nLin+=2
		@nLin,05 PSay STR0013 // "Honorarios:"
		@nLin,55 PSay cMoeda
		@nLin,60 PSay Transform(FSP->FSP_VLRHON,PesqPict("FSP","FSP_VLRHON"))
			
		nTotal+=FSP->FSP_VLRHON
		
		nLin+=2
		@nLin,05 PSay STR0014 // "Despesas:"
		@nLin,55 PSay cMoeda	
		@nLin,60 PSay Transform(FSP->FSP_VLDESP,PesqPict("FSP","FSP_VLDESP"))
		
		nTotal+=FSP->FSP_VLDESP
		
		nLin+=2
		@nLin,05 PSay STR0015 // "Eventos Contratuais:"
		@nLin,55 PSay cMoeda
		@nLin,60 PSay Transform(FSP->FSP_VLEVCO,PesqPict("FSP","FSP_VLEVCO"))
			
		nTotal+=FSP->FSP_VLEVCO
						
		nLin+=2
		@nLin,05 PSay STR0016 // "Calculado por Condicao Financeira:"
		@nLin,55 PSay cMoeda
		@nLin,60 PSay Transform(FSP->FSP_VLRCFI,PesqPict("FSP","FSP_VLRCFI"))
		
		nTotal+=FSP->FSP_VLRCFI
						
		If FSP->FSP_DSCCON != 0

			nLin+=2
			@nLin,05 PSay STR0017 // "(-) Desconto Contratual:"
			@nLin,55 PSay cMoeda
			@nLin,60 PSay Transform(FSP->FSP_DSCCON,PesqPict("FSP","FSP_DSCCON"))
				
			nTotal-=FSP->FSP_DSCCON

		EndIf

		nLin+=2
		@nLin,05 PSay STR0018 // "(-) IRRF:"
		@nLin,55 PSay cMoeda
		@nLin,60 PSay Transform(FSP->FSP_IRRF,PesqPict("FSP","FSP_VLRHON"))
			
		nTotal-=FSP->FSP_IRRF
		
		nTotImp := FSP->FSP_ISS + FSP->FSP_INSS + FSP->FSP_CSLL + FSP->FSP_PIS + FSP->FSP_COFINS
		
		nLin+=2
		@nLin,05 PSay STR0019 // "(-) Outros Impostos:"
		@nLin,55 PSay cMoeda
		@nLin,60 PSay Transform(FSP->FSP_IRRF,PesqPict("FSP","FSP_VLRHON"))
		
		nTotal-=nTotImp
						
		nLin += 2
		@nLin,05 PSay STR0020 // "TOTAL:"
		@nLin,55 PSay cMoeda
		@nLin,60 PSay Transform(nTotal,PesqPict("FSP","FSP_VLRHON"))		
	
	EndIf

	FSP->(DbSkip())
	
EndDo

If FunName() != "GAVT001"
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
EndIf

Return Nil
