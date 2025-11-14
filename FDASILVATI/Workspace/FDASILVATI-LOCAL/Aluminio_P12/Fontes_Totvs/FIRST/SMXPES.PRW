#INCLUDE "SMXPES.CH"
#INCLUDE "Protheus.ch"
#INCLUDE "SDIC.CH"
#INCLUDE "FWMVCDEF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConPessoa บAutor  ณFluvio              บ Data ณ  06/07/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta Pessoa.                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSM2M040 - SM4M030                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function ConPessoa(oGetDados,cEntSai,cAliasPes,aPessoa) //"E" de Entrada ou "S" de Saida
Local aAreaOld:=GetArea()
Local oDlg
Local cCNPJ			:= ""	// CNPJ da Pessoa
Local cPrefPes		:= ""	// Alias corrente
Local cCampoPes		:= ""	// Nome do Campo da Pessoa
Local cLimCred		:= ""	// Consiste Limite de Credito da Pessoa
Local nLimCred		:= 0	// Valor do limite de Cr้dito da Pessoa
Local nOpcao		:= 0	// Opcao
Local aNumNFE		:= {}
Local aNumNFS		:= {}
Local nValTotal		:= 0

Private cNomePes	:= Criavar("SA1","A1_NOME")
Private cCodPes		:= Criavar("SA1","A1_PESSOA")
Private MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI
Private oMsmGet

DEFAULT aPessoa := {}

MaFisSave()

DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
DEFINE FONT oFont NAME "Arial" SIZE 0, -12

If "AB6"$cAliasPes
	cCampoPes := "_CODCLI"
ElseIf (cAliasPes <> "SC4") //COTAวรO DE COMPRAS
	cCampoPes := "_PESSOA"
Else
	cCampoPes := "_FORNECE"
EndIf

If "AB6"$cAliasPes
	cPrefPes	:= "AB6" 
Else
	cPrefPes	:= SubStr(cAliasPes,2,2)
EndIf

If cAliasPes == "SA1"
	If !EMPTY(aPessoa)
		cCodPes 	:= aPessoa[1]
		cNomePes 	:= aPessoa[2]
		cCNPJ 		:= aPessoa[3]
		cTEL 		:= aPessoa[4]
	Else
		cCodPes 	:= SA1->A1_PESSOA
		cNomePes	:= SA1->A1_NOME
		cCNPJ		:= IIF(	SA1->A1_TPCGC == "F",STR0078,STR0079)+ ; //"CPF - "###"CNPJ - "
								SA1->A1_CGC
		cTEL		:= SA1->A1_FONE
	EndIf
Else
	cCodPes		:=M->&(cPrefPes+cCampoPes)
	cNomePes	:=SubStr(Posicione("SA1",1,M->&(cPrefPes+cCampoPes),"A1_NOME"),1,53)
	cCNPJ		:= IIF(Posicione("SA1",1,M->&(cPrefPes+cCampoPes),"A1_TPCGC") == "F",STR0078,STR0079)+ ; //"CPF - "###"CNPJ - "
				Posicione("SA1",1,M->&(cPrefPes+cCampoPes),"A1_CGC")
	cTEL		:=Posicione("SA1",1,M->&(cPrefPes+cCampoPes),"A1_FONE")
EndIf

If (cEntSai == "S") //Saida
	If cAliasPes == "SA1"
		If !EMPTY(aPessoa)
			cLimCred	:= aPessoa[5]
			nLimCred	:= aPessoa[6]
			lCred		:= aPessoa[7] 
			cPessoa		:= aPessoa[8]
		Else
			cLimCred	:= IIF(SA1->A1_CREDITO == "S",STR0080,STR0081) //"SIM"###"NรO"
			nLimCred	:= IIf(Empty(SA1->A1_LIMCRED),0,SA1->A1_LIMCRED)
			lCred		:= SA1->A1_CREDITO == "S" 
			cPessoa		:= SA1->A1_PESSOA
		EndIf
	Else
		cLimCred	:= IIF(Posicione("SA1",1,M->&(cPrefPes+cCampoPes),"A1_CREDITO") == "S",STR0080,STR0081) //"SIM"###"NรO"
		nLimCred	:= IIf(Empty(Posicione("SA1",1,M->&(cPrefPes+cCampoPes),"A1_LIMCRED")),0,SA1->A1_LIMCRED)
		lCred		:= POSICIONE("SA1",1,M->&(cPrefPes+cCampoPes),"A1_CREDITO") == "S" 
		cPessoa		:= M->&(cPrefPes+cCampoPes)
	EndIf
	
	If lCred
		nValTotal := M010CalcCR(cPessoa)	//Calcula Valor Total - Contas a Receber
		nValTotal += M010CalcPV(cPessoa)	//Calcula Valor Total - PV
	EndIf

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Tela Consulta Pessoa                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlg FROM 0,0 TO 240,600 PIXEL TITLE STR0007 //"Consulta Pessoa"
	
	@ 00,005 TO 35,298 LABEL '' OF oDlg PIXEL //Borda
	@ 05,010 SAY STR0001 of oDlg SIZE 150,30 PIXEL FONT oBold //"PESSOA:"
	@ 05,045 SAY cCodPes+" - "+cNomePes of oDlg SIZE 270,30 PIXEL FONT oFont
	@ 15,045 SAY  cCNPJ of oDlg SIZE 200,30 PIXEL FONT oFont	
	@ 25,045 SAY STR0002+cTEL of oDlg SIZE 200,30 PIXEL FONT oFont //"Telefone: "
	If (cEntSai == "S") //Saida
		@ 25,207 SAY STR0003 of oDlg SIZE 200,30 PIXEL FONT oFont //"Consiste Limite de Cr้dito:"
		@ 25,283 SAY cLimCred of oDlg SIZE 200,30 PIXEL FONT oBold
	EndIf

	If (cEntSai == "E") //Entrada
		aNumNFE := NumNFE(cCodPes)
		
		@ 040 ,005 TO 55,150 LABEL '' OF oDlg PIXEL //Borda	
		@ 044 ,010 SAY STR0004 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"Maior Pedido R$: "
		@ 044 ,095 SAY aNumNFE[1] Picture "@E 999,999,999,999.99" OF oDlg PIXEL
		
		@ 054 ,005 TO 69,150 LABEL '' OF oDlg PIXEL //Borda	
		@ 058 ,010 SAY STR0005 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"Maior Compra R$: "
		@ 058 ,095 SAY aNumNFE[2] Picture "@E 999,999,999,999.99" OF oDlg PIXEL
		// 2ฐ Coluna
		@ 040 ,152 TO 55,298 LABEL '' OF oDlg PIXEL //Borda	
		@ 044 ,155 SAY STR0006 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"1ฐ Compra: "
		@ 044 ,240 SAY aNumNFE[3] OF oDlg PIXEL SIZE 70,9
	
		@ 054 ,152 TO 69,298 LABEL '' OF oDlg PIXEL //Borda	
		@ 058 ,155 SAY STR0008 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"ฺltima Compra: "
		@ 058 ,240 SAY aNumNFE[4] OF oDlg PIXEL SIZE 70,9
		
		@ 068 ,152 TO 83,298 LABEL '' OF oDlg PIXEL //Borda	
		@ 072 ,155 SAY STR0009 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"Maior Atraso (dias): "
		@ 072 ,250 SAY AtrasoCP(cCodPes) OF oDlg PIXEL SIZE 70,9		
	ElseIf (cEntSai == "S") //Saida
		aNumNFS := NumNFS(cCodPes)//SE1
		
		@ 040 ,005 TO 55,150 LABEL '' OF oDlg PIXEL //Borda	
		@ 044 ,010 SAY STR0010 Of oDlg PIXEL SIZE 65 ,9 FONT oBold //"Limite de Cr้dito R$: "
		@ 044 ,095 SAY nLimCred Picture "@E 999,999,999,999.99" OF oDlg PIXEL SIZE 70,9
		
		@ 054 ,005 TO 69,150 LABEL '' OF oDlg PIXEL //Borda	
		@ 058 ,010 SAY STR0011 Of oDlg PIXEL SIZE 65 ,9 FONT oBold //"Saldo Limite R$: "
		@ 058 ,095 SAY (nLimCred-nValTotal) Picture "@E 999,999,999,999.99" OF oDlg PIXEL SIZE 70,9		
		
		@ 068 ,005 TO 83,150 LABEL '' OF oDlg PIXEL //Borda	
		@ 072 ,010 SAY STR0012 Of oDlg PIXEL SIZE 65 ,9 FONT oBold //"Pedidos de Venda R$: "
		@ 072 ,095 SAY M010CalcPV(cPessoa) Picture "@E 999,999,999,999.99" OF oDlg PIXEL SIZE 70,9
				
		@ 082 ,005 TO 97,150 LABEL '' OF oDlg PIXEL //Borda			
		@ 086 ,010 SAY STR0013 Of oDlg PIXEL SIZE 65 ,9 FONT oBold //"Contas a Receber R$: "
		@ 086 ,095 SAY M010CalcCR(cPessoa) Picture "@E 999,999,999,999.99" OF oDlg PIXEL SIZE 70,9		
        // 2ฐ Coluna
		@ 040 ,152 TO 55,298 LABEL '' OF oDlg PIXEL //Borda	
		@ 044 ,155 SAY STR0014 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"1ฐ Parcela: "
		@ 044 ,240 SAY aNumNFS[1] OF oDlg PIXEL SIZE 70,9
		
		@ 054 ,152 TO 69,298 LABEL '' OF oDlg PIXEL //Borda	
		@ 058 ,155 SAY STR0015 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"ฺltima Parcela: "
		@ 058 ,240 SAY aNumNFS[2] OF oDlg PIXEL SIZE 70,9
		
		@ 068 ,152 TO 83,298 LABEL '' OF oDlg PIXEL //Borda	
		@ 072 ,155 SAY STR0009 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"Maior Atraso (dias): "
		@ 072 ,250 SAY AtrasoCR(cCodPes) OF oDlg PIXEL SIZE 70,9
		
	EndIf

	@ 105, 135 Button oBt01 Prompt OemToAnsi(STR0016) SIZE 37, 13 OF oDlg PIXEL Action(nOpcao:=1,oDlg:End()) Font oDlg:oFont //"Bol. Abertas"
	@ 105, 173 Button oBt02 Prompt OemToAnsi(STR0017) SIZE 32, 13 OF oDlg PIXEL Action(nOpcao:=2,oDlg:End()) Font oDlg:oFont //"Bol. Pagas"
	If (cEntSai == "E") //Entrada
		@ 105, 206 Button oBt03 Prompt OemToAnsi(STR0018) SIZE 29, 13 OF oDlg PIXEL Action(nOpcao:=3,oDlg:End()) Font oDlg:oFont //"PC"
		@ 105, 236 Button oBt04 Prompt OemToAnsi(STR0019) SIZE 29, 13 OF oDlg PIXEL Action(nOpcao:=4,oDlg:End()) Font oDlg:oFont //"NFE"
	ElseIf (cEntSai == "S") //Saida
		@ 105, 206 Button oBt03 Prompt OemToAnsi(STR0020) SIZE 29, 13 OF oDlg PIXEL Action(nOpcao:=5,oDlg:End()) Font oDlg:oFont //"PV"
		@ 105, 236 Button oBt04 Prompt OemToAnsi(STR0021) SIZE 29, 13 OF oDlg PIXEL Action(nOpcao:=6,oDlg:End()) Font oDlg:oFont //"NFS"
		@ 105, 102 Button oBt05 Prompt OemToAnsi(STR0089) SIZE 32, 13 OF oDlg PIXEL Action(nOpcao:=7,oDlg:End()) Font oDlg:oFont //"Produtos"
	EndIf
	@ 105, 266 Button oBt05 Prompt OemToAnsi(STR0022) SIZE 29, 13 OF oDlg PIXEL Action(oDlg:End()) Font oDlg:oFont //"Sair"	
	
	oBt01:cToolTip := STR0082		//"Boletas em Aberto"
	oBt02:cToolTip := STR0083		//"Boletas Pagas"
	If (cEntSai == "E") //Entrada
		oBt03:cToolTip := STR0084	//"Pedidos de Compra"
		oBt04:cToolTip := STR0085	//"Nota Fiscal de Entrada"
	Else
		oBt03:cToolTip := STR0086	//"Pedidos de Venda"
		oBt04:cToolTip := STR0087	//"Nota Fiscal de Saํda"	
	EndIf
	oBt05:cToolTip := STR0088		//"Clique para fechar a tela"
				    
ACTIVATE MSDIALOG oDlg CENTER

Do Case
   Case nOpcao == 1 //Bol. Abertas
		If (cEntSai == "E") //Entrada
			BolAberta("SE2",cCodPes,cNomePes,cEntSai,cAliasPes)
		ElseIf (cEntSai == "S") //Saida
			BolAberta("SE1",cCodPes,cNomePes,cEntSai,cAliasPes)
		EndIf   
   Case nOpcao == 2 //Bol. Pagas
		If (cEntSai == "E") //Entrada
			BolPagas("SE2",cCodPes,cNomePes,cEntSai,cAliasPes)
		ElseIf (cEntSai == "S") //Saida
			BolPagas("SE1",cCodPes,cNomePes,cEntSai,cAliasPes)
		EndIf      		
   Case nOpcao == 3 // Pedido de Compra
   		ListaPedC(cCodPes,cNomePes,cEntSai,cAliasPes)
   Case nOpcao == 4 // NF Entrada
   		ListaNFE(cCodPes,cNomePes,cEntSai,cAliasPes)
   Case nOpcao == 5 // Pedido de Venda
   		ListaPedV(cCodPes,cNomePes,cEntSai,cAliasPes)
   Case nOpcao == 6 // NF Saida
   		ListaNFS(cCodPes,cNomePes,cEntSai,cAliasPes)
   	Case nOpcao == 7
   		ListaProd(cCodPes,cNomePes,cEntSai,cAliasPes)
EndCase
                          
RestArea(aAreaOld)

MaFisRestore()

//Restaura grupo de perguntas
If (FunName() == "SM4M010")
	Pergunte("M4M010",.F.)
ElseIf (FunName() == "SM4M030")
	Pergunte("M4M030",.F.)
ElseIf (FunName() == "SM2M040")
	Pergunte("M2M040",.F.)
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBolAberta บAutor  ณFluvio              บ Data ณ  27/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra os lan็amentos financeiros em aberto                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM2M040 - SM4M030                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function BolAberta(cAliasLan,cCodPes,cNomePes,cEntSai,cAliasPes)

Local lContinua	:= .F.
Local aAreSE	:= {}
Local cPrefLan	:= SubStr(cAliasLan,2,2)
Local nContTiA	:= 0 // Contador de Tํtulos em Aberto
Local nTotalTiA	:= 0 // Valor total de Tํtulos em Aberto
Local nSldAbat	:= 0
Local aPerg 	:= {{"BolAbe","01","A partir do Numero ?","De Numero          ?","From Number        ?","mv_ch1","C",9,0,0, "G"," ","mv_par01"," "," "," ","000000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
					{"BolAbe","02","Ate o Numero       ?","A Numero           ?","To Number          ?","mv_ch2","C",9,0,0, "G"," ","mv_par02"," "," "," ","999999999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
					{"BolAbe","03","Dt Emissao Inicial ?","ฟA Fecha Emision   ?","Initial Issue Date ?","mv_ch3","D",8,0,0, "G"," ","mv_par03"," "," "," ","01/01/02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
					{"BolAbe","04","Dt Emissao Final   ?","ฟA Fecha Emision   ?","Final Issue Date   ?","mv_ch4","D",8,0,0, "G"," ","mv_par04"," "," "," ","31/12/20"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "}}
Local aPessoa
Local aArea		:= GetArea()
Private aArqLan := {}
Private oListBox
Private oDlg

DbSelectArea("SA1")
ApplyFilter("A1_FILIAL == '" + xFilial('SA1') + "' .And. A1_PESSOA == '" + cCodPes + "'")
aPessoa := {cCodPes,cNomePes,IIF(SA1->A1_TPCGC == "F",STR0078,STR0079)+SA1->A1_CGC,SA1->A1_FONE,IIF(SA1->A1_CREDITO == "S",STR0080,STR0081),IIf(Empty(SA1->A1_LIMCRED),0,SA1->A1_LIMCRED),SA1->A1_CREDITO == "S",SA1->A1_PESSOA}
DbClearFilter()
RestArea(aArea)

CreateSX1(aPerg)
If Pergunte("BolAbe",.T.)

	//Carrega variaveis com a definicao default dos tipos de titulos financeiro
	CarTpTit()
	
	dbSelectArea(cAliasLan)
	aAreSE:=GetArea()
	dbSetOrder(2)
	SMSeek(xFilial(cAliasLan)+cCodPes)
		
	While !(cAliasLan)->(Eof()) .And. (cAliasLan)->&(cPrefLan+"_FILIAL") == xFilial(cAliasLan) .And. ;
			(cAliasLan)->&(cPrefLan+"_PESSOA") == cCodPes .And. (cAliasLan)->&(cPrefLan+"_NUM") <= mv_par02
		//Valida para nao considerar tipos especiais
		If ValTpEsp((cAliasLan)->&(cPrefLan+"_TIPO"), .T.)
			dbSelectArea(cAliasLan)
			dbSkip()
			Loop
		EndIf
	
		If  (cAliasLan)->&(cPrefLan+"_STATUS")  <> "1" .And. (cAliasLan)->&(cPrefLan+"_SALDO") > 0 .And. ;//nao pega baixado
			((cAliasLan)->&(cPrefLan+"_NUM") >= mv_par01) .And. ;
			(DTOS((cAliasLan)->&(cPrefLan+"_EMISSAO")) >= DTOS(mv_par03) .And. DTOS((cAliasLan)->&(cPrefLan+"_EMISSAO")) <= DTOS(mv_par04))
			//Busca valor do titulo de abatimento de tiver
			nSldAbat:= SumAbatFin( (cAliasLan)->&(cPrefLan+"_NUM"), (cAliasLan)->&(cPrefLan+"_PARCELA"), Val((cAliasLan)->&(cPrefLan+"_MOEDA")), "S",, cAliasLan, "->"+cPrefLan)
			      
	      If (cAliasLan == "SE1")//Contas a Receber
				AADD(aArqLan,{	SE1->E1_NUM,;
								SE1->E1_PARCELA,;
								SE1->E1_TIPO,;
								SE1->E1_SERIE,;
								SE1->E1_EMISSAO,;
								SE1->E1_VENCTO,;
								SE1->E1_VALOR,;
								SE1->E1_SALDO-nSldAbat})
			ElseIf (cAliasLan == "SE2")//Contas a Pagar
				AADD(aArqLan,{	SE2->E2_NUM,;
								SE2->E2_PARCELA,;
								SE2->E2_TIPO,;
								SE2->E2_SERIE,;
								SE2->E2_EMISSAO,;
								SE2->E2_VENCTO,;
								SE2->E2_VALOR,;
								SE2->E2_SALDO-nSldAbat})
			EndIf
			nContTiA++
			nTotalTiA += (cAliasLan)->&(cPrefLan+"_VALOR")		
		EndIf    
	
		dbSelectArea(cAliasLan)
		dbSkip()
	EndDo
	
	RestArea(aAreSE)
	
	If Len(aArqLan) == 0
		Aviso(STR0023,STR0024,{STR0025}) //"ATENวรO"###"Nใo existem Lan็amentos com o C๓digo da Pessoa informado!"###"&Ok"
		ConPessoa(,cEntSai,cAliasPes,aPessoa)
	Else
	
		DEFINE MSDIALOG oDlg FROM 0,0 TO 440,600 PIXEL TITLE STR0027 //"Lan็amentos em Aberto"
	
			@ 00,005 TO 18,296 LABEL '' OF oDlg PIXEL //Borda
			@ 05,010 SAY STR0001 of oDlg SIZE 150,30 PIXEL FONT oBold //"PESSOA:"
			@ 05,050 SAY cCodPes+" - "+cNomePes of oDlg SIZE 200,30 PIXEL FONT oFont
			@ 20,005 TO 200,296 LABEL STR0027 OF oDlg PIXEL //"Lan็amentos em Aberto"
	
			oListBox := TWBrowse():New(030,010,280,165,,{STR0028,STR0029,STR0030,STR0031,STR0032,STR0033,STR0034,STR0035},{5,30,30,30},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  //"Numero"###"Parcela"###"Tipo"###"Serie"###"Emissao"###"Vencimento"###"Valor"###"Saldo"	
			
			If Len(aArqLan) > 0
				oListBox:SetArray(aArqLan)
				oListBox:bLine := { || {aArqLan[oListBox:nAT][1],aArqLan[oListBox:nAT][2],aArqLan[oListBox:nAT][3],aArqLan[oListBox:nAT][4],aArqLan[oListBox:nAT][5],aArqLan[oListBox:nAT][6],TransForm(aArqLan[oListBox:nAT][7],'@E 999,999,999,999.99'),TransForm(aArqLan[oListBox:nAT][8],'@E 999,999,999,999.99')}}	
				oListBox:blDblClick := {||VerLanca(cAliasLan,aArqLan[oListBox:nAT][1]+aArqLan[oListBox:nAT][2]+aArqLan[oListBox:nAT][3]+cCodPes+aArqLan[oListBox:nAT][4])}
				oListBox:bChange := { || { oDlg:Refresh()}}  
				oListBox:lAutoEdit := .T. 
				oListBox:Refresh()
			EndIf
	
	        // Totais
			@ 201 ,005 TO 216,80 LABEL '' OF oDlg PIXEL //Borda	
			@ 205 ,010 SAY STR0036 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"Total de Tํtulos: "
			@ 205 ,065 SAY PadR(nContTiA,4) OF oDlg PIXEL SIZE 70,9
			
			@ 201 ,083 TO 216,200 LABEL '' OF oDlg PIXEL //Borda
			@ 205 ,088 SAY STR0037 Of oDlg PIXEL SIZE 70 ,9 FONT oBold //"Valor dos Tํtulos R$: "
			@ 205 ,155 SAY nTotalTiA Picture "@E 999,999,999,999.99" OF oDlg PIXEL SIZE 70,9
			        
			DEFINE SBUTTON FROM 205,235 TYPE 1 ACTION (lContinua := .T.,oDlg:End()) ENABLE OF oDlg
			@ 205, 265 Button oBtSair Prompt OemToAnsi(STR0022) SIZE 29, 13 OF oDlg PIXEL Action(lContinua := .F.,oDlg:End()) Font oDlg:oFont //"Sair"				
			oBtSair:cToolTip := STR0088		//"Clique para fechar a tela"						
	
		ACTIVATE MSDIALOG oDlg CENTER		
	EndIf
	If lContinua
		ConPessoa(,cEntSai,cAliasPes,aPessoa)
	EndIf

Else
	ConPessoa(,cEntSai,cAliasPes)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBolPagas  บAutor  ณFluvio              บ Data ณ  27/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra os lan็amentos financeiros baixados                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM2M040 - SM4M030                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function BolPagas(cAliasLan,cCodPes,cNomePes,cEntSai,cAliasPes)

Local lContinua	:= .F.
Local aAreSE	:= {}
Local cPrefLan	:= SubStr(cAliasLan,2,2)
Local nContTiB	:= 0 // Contador de Tํtulos Baixados
Local nTotalTiB	:= 0 // Valor total de Tํtulos Baixados
Local aPerg 	:= {{"BolPag","01","A partir do Numero ?","De Numero          ?","From Number        ?","mv_ch1","C",9,0,0, "G"," ","mv_par01"," "," "," ","000000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
					{"BolPag","02","Ate o Numero       ?","A Numero           ?","To Number          ?","mv_ch2","C",9,0,0, "G"," ","mv_par02"," "," "," ","999999999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
					{"BolPag","03","Dt Emissao Inicial ?","ฟA Fecha Emision   ?","Initial Issue Date ?","mv_ch3","D",8,0,0, "G"," ","mv_par03"," "," "," ","01/01/02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
					{"BolPag","04","Dt Emissao Final   ?","ฟA Fecha Emision   ?","Final Issue Date   ?","mv_ch4","D",8,0,0, "G"," ","mv_par04"," "," "," ","31/12/20"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "}}
Local aPessoa
Local aArea		:= GetArea()
Private aArqLan := {}
Private oListBox
Private oDlg

DbSelectArea("SA1")
ApplyFilter("A1_FILIAL == '" + xFilial('SA1') + "' .And. A1_PESSOA == '" + cCodPes + "'")
aPessoa := {cCodPes,cNomePes,IIF(SA1->A1_TPCGC == "F",STR0078,STR0079)+SA1->A1_CGC,SA1->A1_FONE,IIF(SA1->A1_CREDITO == "S",STR0080,STR0081),IIf(Empty(SA1->A1_LIMCRED),0,SA1->A1_LIMCRED),SA1->A1_CREDITO == "S",SA1->A1_PESSOA}
DbClearFilter()
RestArea(aArea)

CreateSX1(aPerg)

If Pergunte("BolPag",.T.)

	//Carrega variaveis com a definicao default dos tipos de titulos financeiro
	CarTpTit()
	
	dbSelectArea(cAliasLan)
	aAreSE:=GetArea()
	dbSetOrder(2)
	SMSeek(xFilial(cAliasLan)+cCodPes)
	While !(cAliasLan)->(Eof()) .And. (cAliasLan)->&(cPrefLan+"_FILIAL") == xFilial(cAliasLan) .And. ;
					   (cAliasLan)->&(cPrefLan+"_PESSOA") == cCodPes .And. (cAliasLan)->&(cPrefLan+"_NUM") <= mv_par02
	
		//Valida para nao considerar tipos especiais
		If ValTpEsp((cAliasLan)->&(cPrefLan+"_TIPO"), .T.)
			dbSelectArea(cAliasLan)
			dbSkip()
			Loop
		EndIf
	
		If  (cAliasLan)->&(cPrefLan+"_STATUS")  == "1" .And. (cAliasLan)->&(cPrefLan+"_SALDO") = 0 .And. ;//pega baixado
			((cAliasLan)->&(cPrefLan+"_NUM") >= mv_par01) .And. ;
			(DTOS((cAliasLan)->&(cPrefLan+"_EMISSAO")) >= DTOS(mv_par03) .And. DTOS((cAliasLan)->&(cPrefLan+"_EMISSAO")) <= DTOS(mv_par04))
			      
	      If (cAliasLan == "SE1")//Contas a Receber
				AADD(aArqLan,{	SE1->E1_NUM,;
								SE1->E1_PARCELA,;
								SE1->E1_TIPO,;
								SE1->E1_SERIE,;
								SE1->E1_EMISSAO,;
								SE1->E1_VENCTO,;
								TRANSFORM(SE1->E1_VALOR,"@E 99,999,999,999.99"),;
								TRANSFORM(SE1->E1_SALDO,"@E 99,999,999,999.99"),;
								POSICIONE("SA1",1,SE1->E1_VEND1,"A1_NOME")})
			ElseIf (cAliasLan == "SE2")//Contas a Pagar
				AADD(aArqLan,{	SE2->E2_NUM,;
								SE2->E2_PARCELA,;
								SE2->E2_TIPO,;
								SE2->E2_SERIE,;
								SE2->E2_EMISSAO,;
								SE2->E2_VENCTO,;
								TRANSFORM(SE2->E2_VALOR,"@E 99,999,999,999.99"),;
								TRANSFORM(SE2->E2_SALDO,"@E 99,999,999,999.99"),;
								' '})
			EndIf
			nContTiB++
			nTotalTiB += (cAliasLan)->&(cPrefLan+"_VALOR")		
		EndIf    
		dbSelectArea(cAliasLan)
		dbSkip()
	EndDo
	
	RestArea(aAreSE)
	
	If Len(aArqLan) == 0
		Aviso(STR0023,STR0024,{STR0025}) //"ATENวรO"###"Nใo existem Lan็amentos com o C๓digo da Pessoa informado!"###"&Ok"
		ConPessoa(,cEntSai,cAliasPes,aPessoa)
	Else
	
		DEFINE MSDIALOG oDlg FROM 0,0 TO 440,600 PIXEL TITLE STR0026 //"Lan็amentos Baixados"
	
			@ 00,005 TO 18,296 LABEL '' OF oDlg PIXEL //Borda
			@ 05,010 SAY STR0001 of oDlg SIZE 150,30 PIXEL FONT oBold //"PESSOA:"
			@ 05,050 SAY cCodPes+" - "+cNomePes of oDlg SIZE 200,30 PIXEL FONT oFont
			@ 20,005 TO 200,296 LABEL STR0026 OF oDlg PIXEL //"Lan็amentos Baixados"
	        
			If (cAliasLan == "SE1")//Contas a Receber
				oListBox := TWBrowse():New(030,010,280,165,,{STR0028,STR0029,STR0030,STR0031,STR0032,STR0033,STR0034,STR0035,STR0038},{5,30,30,30},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  //"Numero"###"Parcela"###"Tipo"###"Serie"###"Emissao"###"Vencimento"###"Valor"###"Saldo"###"Vendedor"	
			ElseIf (cAliasLan == "SE2")//Contas a Pagar
				oListBox := TWBrowse():New(030,010,280,165,,{STR0028,STR0029,STR0030,STR0031,STR0032,STR0033,STR0034,STR0035},{5,30,30,30},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  //"Numero"###"Parcela"###"Tipo"###"Serie"###"Emissao"###"Vencimento"###"Valor"###"Saldo"			
			EndIf
			
			If Len(aArqLan) > 0
				oListBox:SetArray(aArqLan)
				oListBox:bLine := { || {aArqLan[oListBox:nAT][1],aArqLan[oListBox:nAT][2],aArqLan[oListBox:nAT][3],aArqLan[oListBox:nAT][4],aArqLan[oListBox:nAT][5],aArqLan[oListBox:nAT][6],aArqLan[oListBox:nAT][7],aArqLan[oListBox:nAT][8],aArqLan[oListBox:nAT][9]}}	
				oListBox:blDblClick := {||VerLanca(cAliasLan,aArqLan[oListBox:nAT][1]+aArqLan[oListBox:nAT][2]+aArqLan[oListBox:nAT][3]+cCodPes+aArqLan[oListBox:nAT][4])}
				oListBox:bChange := { || { oDlg:Refresh()}}  
				oListBox:lAutoEdit := .T. 
				oListBox:Refresh()
			EndIf
	        // Totais
			@ 201 ,005 TO 216,80 LABEL '' OF oDlg PIXEL //Borda	
			@ 205 ,010 SAY STR0036 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"Total de Tํtulos: "
			@ 205 ,065 SAY PadR(nContTiB,4) OF oDlg PIXEL SIZE 70,9
			
			@ 201 ,083 TO 216,200 LABEL '' OF oDlg PIXEL //Borda
			@ 205 ,088 SAY STR0037 Of oDlg PIXEL SIZE 70 ,9 FONT oBold	//"Valor dos Tํtulos R$: "
			@ 205 ,155 SAY nTotalTiB Picture "@E 999,999,999,999.99" OF oDlg PIXEL SIZE 70,9
			        
			DEFINE SBUTTON FROM 205,235 TYPE 1 ACTION (lContinua := .T.,oDlg:End()) ENABLE OF oDlg
			@ 205, 265 Button oBtSair Prompt OemToAnsi(STR0022) SIZE 29, 13 OF oDlg PIXEL Action(lContinua := .F.,oDlg:End()) Font oDlg:oFont //"Sair"				
			oBtSair:cToolTip := STR0088		//"Clique para fechar a tela"						
	
		ACTIVATE MSDIALOG oDlg CENTER		
	EndIf
	If lContinua
		ConPessoa(,cEntSai,cAliasPes,aPessoa)
	EndIf

Else
	ConPessoa(,cEntSai,cAliasPes)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณListaPedC บAutor  ณFluvio              บ Data ณ  27/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra os pedidos de compra                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM2M040 - SM4M030                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ListaPedC(cCodPes,cNomePes,cEntSai,cAliasPes)//SC7
Local lContinua	:= .F.
Local nContPed	:= 0
Local aPerg := {{"PedCom","01","Do Pedido          ?","De Pedido          ?","From Order         ?","mv_ch1","C",6,0,0, "G"," ","mv_par01"," "," "," ","000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
				{"PedCom","02","Ate o Pedido       ?","A Pedido           ?","To Order           ?","mv_ch2","C",6,0,0, "G"," ","mv_par02"," "," "," ","999999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
				{"PedCom","03","A partir da Data   ?","De Fecha           ?","From Date          ?","mv_ch3","D",8,0,0, "G"," ","mv_par03"," "," "," ","01/01/02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
				{"PedCom","04","Ate a Data         ?","A Fecha            ?","To Date            ?","mv_ch4","D",8,0,0, "G"," ","mv_par04"," "," "," ","31/12/20"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "}}
Private aArqPed	:= {}
Private oListBox 
Private oDlg

CreateSX1(aPerg)
If Pergunte("PedCom",.T.)

	dbSelectArea("SC7")
	dbSetOrder(3)
	SMSeek(xFilial("SC7")+cCodPes)
	While !("SC7")->(Eof()) .And. SC7->C7_FILIAL == xFilial("SC7") .And. SC7->C7_PESSOA == cCodPes .And. SC7->C7_NUMPED <= mv_par02
		If  (SC7->C7_STATUS  $ "1/2") .And. ;//"Pendente" ou "Pedido Parcialmente Atendido"
			(SC7->C7_NUMPED >= mv_par01) .And. ;
			(DTOS(SC7->C7_EMISSAO) >= DTOS(mv_par03) .And. DTOS(SC7->C7_EMISSAO) <= DTOS(mv_par04))
	
			AADD(aArqPed,{	SC7->C7_NUMPED,;
							SC7->C7_EMISSAO,;
							POSICIONE("SE6",1,SC7->C7_COND,"E6_DESCRI"),;
							IIF(    SC7->C7_STATUS=="1",STR0060,; //"PENDENTE"
								IIF(SC7->C7_STATUS=="2",STR0061,; //"PARC. ATEND"
								IIF(SC7->C7_STATUS=="3",STR0062,; //"ATENDIDO"
								IIF(SC7->C7_STATUS=="4",STR0063,"")))),; //"BLOQUEADO"
							SC7->C7_CONTATO,;
							SC7->C7_USUARIO,;
							SC7->C7_TRANSP})
			nContPed++
		EndIf    
	
		dbSelectArea("SC7")
		dbSkip()
	EndDo

	If Len(aArqPed) == 0
		Aviso(STR0023,STR0039,{STR0025}) //"ATENวรO"###"Nใo existem Pedidos de Compra com o C๓digo da Pessoa informado!"###"&Ok"
		ConPessoa(,cEntSai,cAliasPes)
	Else
		DEFINE MSDIALOG oDlg FROM 0,0 TO 440,600 PIXEL TITLE STR0040 //"Pedidos de Compra"
	
			@ 00,005 TO 18,296 LABEL '' OF oDlg PIXEL //Borda
			@ 05,010 SAY STR0001 of oDlg SIZE 150,30 PIXEL FONT oBold //"PESSOA:"
			@ 05,050 SAY cCodPes+" - "+cNomePes of oDlg SIZE 200,30 PIXEL FONT oFont
			@ 20,005 TO 200,296 LABEL STR0040 OF oDlg PIXEL //"Pedidos de Compra"
	
			oListBox := TWBrowse():New(030,010,280,165,,{STR0028,STR0032,STR0041,STR0042,STR0043,STR0044,STR0045},{5,30,30,30},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,) //"Numero"###"Emissao"###"Condicao"###"Status"###"Contato"###"Usuario"###"Transportadora"
			
			If Len(aArqPed) > 0
				oListBox:SetArray(aArqPed)
				oListBox:bLine := { || {aArqPed[oListBox:nAT][1],aArqPed[oListBox:nAT][2],aArqPed[oListBox:nAT][3],aArqPed[oListBox:nAT][4],aArqPed[oListBox:nAT][5],aArqPed[oListBox:nAT][6],aArqPed[oListBox:nAT][7]}}	
				oListBox:blDblClick := {||VerPedCo(cCodPes+aArqPed[oListBox:nAT][1])}
				oListBox:bChange := { || { oDlg:Refresh()}}  
				oListBox:lAutoEdit := .T. 
				oListBox:Refresh()
			EndIf
	        // Totais
			@ 201 ,005 TO 216,80 LABEL '' OF oDlg PIXEL //Borda	
			@ 205 ,010 SAY STR0046 Of oDlg PIXEL SIZE 62 ,9 FONT oBold	//"Total de Pedidos: "
			@ 205 ,065 SAY PadR(nContPed,4) OF oDlg PIXEL SIZE 70,9
			        
			DEFINE SBUTTON FROM 205,235 TYPE 1 ACTION (lContinua := .T.,oDlg:End()) ENABLE OF oDlg
			@ 205, 265 Button oBtSair Prompt OemToAnsi(STR0022) SIZE 29, 13 OF oDlg PIXEL Action(lContinua := .F.,oDlg:End()) Font oDlg:oFont //"Sair"				
			oBtSair:cToolTip := STR0088		//"Clique para fechar a tela"			
	
		ACTIVATE MSDIALOG oDlg CENTER		
	EndIf
	If lContinua
		ConPessoa(,cEntSai,cAliasPes)
	EndIf
	
Else
	ConPessoa(,cEntSai,cAliasPes)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณListaPedV บAutor  ณFluvio              บ Data ณ  27/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra os pedidos de venda                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM2M040 - SM4M030                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ListaPedV(cCodPes,cNomePes,cEntSai,cAliasPes)//SC5
Local aAreas     := GetAreas( { "SA1" }, .T.)
Local lContinua	:= .F.
Local nContPed	:= 0
Local nTotalPed	:= 0
Local aPerg := {{"PedVen","01","Do Pedido          ?","De Pedido          ?","From Order         ?","mv_ch1","C",6,0,0, "G"," ","mv_par01"," "," "," ","000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
				{"PedVen","02","Ate o Pedido       ?","A Pedido           ?","To Order           ?","mv_ch2","C",6,0,0, "G"," ","mv_par02"," "," "," ","999999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
				{"PedVen","03","A partir da Data   ?","De Fecha           ?","From Date          ?","mv_ch3","D",8,0,0, "G"," ","mv_par03"," "," "," ","01/01/02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
				{"PedVen","04","Ate a Data         ?","A Fecha            ?","To Date            ?","mv_ch4","D",8,0,0, "G"," ","mv_par04"," "," "," ","31/12/20"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "}}
Private aArqPed := {}
Private oListBox 
Private oDlg

CreateSX1(aPerg)
If Pergunte("PedVen",.T.)

	dbSelectArea("SC5")
	dbSetOrder(3)
	SMSeek(xFilial("SC5")+cCodPes)
	While !("SC5")->(Eof()) .And. SC5->C5_FILIAL == xFilial("SC5") .And. SC5->C5_PESSOA == cCodPes .And. SC5->C5_NUM <= mv_par02
	
		If  (SC5->C5_STATUS  $ "1/6") .And. ;//"Pendente" ou "Parcialmente Faturado"
			(SC5->C5_NUM >= mv_par01) .And. ;
			(DTOS(SC5->C5_EMISSAO) >= DTOS(mv_par03) .And. DTOS(SC5->C5_EMISSAO) <= DTOS(mv_par04))
				
			AADD(aArqPed,{	SC5->C5_NUM,;
							SC5->C5_EMISSAO,;
							SC5->C5_TIPO,;
							POSICIONE("SE6",1,SC5->C5_COND,"E6_DESCRI"),;
							IIF(    SC5->C5_STATUS=="1",STR0060,; //"PENDENTE"
								IIF(SC5->C5_STATUS=="2",STR0064,; //"ELIM. RESID."
								IIF(SC5->C5_STATUS=="3",STR0065,; //"FATURADO"
								IIF(SC5->C5_STATUS=="4",STR0063,; //"BLOQUEADO"
								IIF(SC5->C5_STATUS=="6",STR0066,; //"PARC. FATURADO"
								IIF(SC5->C5_STATUS=="7",STR0067,; //"ORว. VENDA"
								IIF(SC5->C5_STATUS=="8",STR0068,""))))))),; //"ORว. CANCELADO"
							TRANSFORM(IIF (SC5->C5_STATUS == "6", SmCalcFat(),SC5->C5_VALBRUT),"@E 99,999,999,999.99"),;
							Iif(SC5->C5_TPFRETE <> " ",Iif(SC5->C5_TPFRETE == "1",STR0076,STR0077),""),; //"CIF"###"FOB"
							POSICIONE("SA1",1,SC5->C5_VEND1,"A1_NOME")})
			nContPed++
			nTotalPed += SC5->C5_VALBRUT
		EndIf    
		dbSelectArea("SC5")
		dbSkip()
	EndDo

	If Len(aArqPed) == 0
		Aviso(STR0023,STR0047,{STR0025}) //"ATENวรO"###"Nใo existem Pedidos de Venda com o C๓digo da Pessoa informado!"###"&Ok"
		RestAreas(aAreas)
		ConPessoa(,cEntSai,cAliasPes)
	Else
		DEFINE MSDIALOG oDlg FROM 0,0 TO 440,600 PIXEL TITLE STR0048 //"Pedidos de Venda"
	
			@ 00,005 TO 18,296 LABEL '' OF oDlg PIXEL //Borda
			@ 05,010 SAY STR0001 of oDlg SIZE 150,30 PIXEL FONT oBold //"PESSOA:"
			@ 05,050 SAY cCodPes+" - "+cNomePes of oDlg SIZE 200,30 PIXEL FONT oFont
			@ 20,005 TO 200,296 LABEL STR0048 OF oDlg PIXEL //"Pedidos de Venda"
	
			oListBox := TWBrowse():New(030,010,280,165,,{STR0028,STR0032,STR0030,STR0041,STR0042,STR0034,STR0049,STR0038},{5,30,30,30},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,) //"Numero"###"Emissao"###"Tipo"###"Condicao"###"Status"###"Valor"###"Frete"###"Vendedor"
			
			If Len(aArqPed) > 0
				oListBox:SetArray(aArqPed)
				oListBox:bLine := { || {aArqPed[oListBox:nAT][1],aArqPed[oListBox:nAT][2],aArqPed[oListBox:nAT][3],aArqPed[oListBox:nAT][4],aArqPed[oListBox:nAT][5],aArqPed[oListBox:nAT][6],aArqPed[oListBox:nAT][7],aArqPed[oListBox:nAT][8]}}	
				oListBox:blDblClick := {||VerPedVe(cCodPes+aArqPed[oListBox:nAT][1])}
				oListBox:bChange := { || { oDlg:Refresh()}}  
				oListBox:lAutoEdit := .T. 
				oListBox:Refresh()
			EndIf
	        // Totais
			@ 201 ,005 TO 216,80 LABEL '' OF oDlg PIXEL //Borda	
			@ 205 ,010 SAY STR0046 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"Total de Pedidos: "
			@ 205 ,065 SAY PadR(nContPed,4) OF oDlg PIXEL SIZE 70,9
			
			@ 201 ,083 TO 216,200 LABEL '' OF oDlg PIXEL //Borda
			@ 205 ,088 SAY STR0050 Of oDlg PIXEL SIZE 70 ,9 FONT oBold //"Valor dos Pedidos R$: "
			@ 205 ,155 SAY nTotalPed Picture "@E 999,999,999,999.99" OF oDlg PIXEL SIZE 70,9
	        
			DEFINE SBUTTON FROM 205,235 TYPE 1 ACTION (lContinua := .T.,oDlg:End()) ENABLE OF oDlg
			@ 205, 265 Button oBtSair Prompt OemToAnsi(STR0022) SIZE 29, 13 OF oDlg PIXEL Action(lContinua := .F.,oDlg:End()) Font oDlg:oFont //"Sair"				
			oBtSair:cToolTip := STR0088		//"Clique para fechar a tela"
	
		ACTIVATE MSDIALOG oDlg CENTER		
	EndIf
	If lContinua
		RestAreas(aAreas)
		ConPessoa(,cEntSai,cAliasPes)
	EndIf
	
Else
	RestAreas(aAreas)
	ConPessoa(,cEntSai,cAliasPes)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณListaNFE  บAutor  ณFluvio              บ Data ณ  28/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra as Notas Fiscais de Entrada                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM2M040 - SM4M030                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ListaNFE(cCodPes,cNomePes,cEntSai,cAliasPes)//SF1
Local aAreas    := GetAreas( { "SA1" }, .T.)
Local lContinua	:= .F.
Local nContNFE	:= 0
Local nTotalNFE	:= 0
Local aPerg := {{"DocEnt","01","A partir do Numero ?","De Numero          ?","From Number        ?","mv_ch1","C",9,0,0, "G"," ","mv_par01"," "," "," ","000000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
				{"DocEnt","02","Ate o Numero       ?","A Numero           ?","To Number          ?","mv_ch2","C",9,0,0, "G"," ","mv_par02"," "," "," ","999999999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
				{"DocEnt","03","A partir da Data   ?","De Fecha           ?","From Date          ?","mv_ch3","D",8,0,0, "G"," ","mv_par03"," "," "," ","01/01/02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
				{"DocEnt","04","Ate a Data         ?","A Fecha            ?","To Date            ?","mv_ch4","D",8,0,0, "G"," ","mv_par04"," "," "," ","31/12/20"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "}}
Private aArqNFE := {}
Private oListBox 
Private oDlg

CreateSX1(aPerg)
If Pergunte("DocEnt",.T.)

	dbSelectArea("SF1")
	dbSetOrder(2)
	SMSeek(xFilial("SF1")+cCodPes)
	While !("SF1")->(Eof()) .And. SF1->F1_FILIAL == xFilial("SF1") .And. SF1->F1_PESSOA == cCodPes .And. SF1->F1_DOC <= mv_par02
	
		If  (SF1->F1_STATUS <> "2") .And. ; // Se nใo forem canceladas
			(SF1->F1_DOC >= mv_par01) .And. ;
			(DTOS(SF1->F1_EMISSAO) >= DTOS(mv_par03) .And. DTOS(SF1->F1_EMISSAO) <= DTOS(mv_par04))	
		
			AADD(aArqNFE,{	SF1->F1_DOC,;
							SF1->F1_EMISSAO,;
							SF1->F1_SERIE,;
							POSICIONE("SE6",1,SF1->F1_COND,"E6_DESCRI"),;
							SF1->F1_EST,;						
							SF1->F1_TIPO,;
							IIF(  !(SF1->F1_STATUS$"2") .And. SF1->F1_TIPO=="1",STR0069,; //"NF.NORMAL"
								IIF(SF1->F1_TIPO=="2",STR0070,; //"NF.DEVOLUCAO"
								IIF(SF1->F1_TIPO=="3",STR0071,; //"NF.COMP. PREวO"
								IIF(SF1->F1_TIPO=="6",STR0072,; //"NF.COMP. ICMS"
								IIF(SF1->F1_TIPO=="7",STR0073,; //"NF.COMP. IPI"
								IIF(SF1->F1_STATUS$"2" .And. SF1->F1_TIPO=="1",STR0074,; //"NF.CANCELADA"
								IIF(SF1->F1_TIPO=="4",STR0075,""))))))),; //"NF.BENEFICIAMENTO"
							TRANSFORM(SF1->F1_VALBRUT,"@E 99,999,999,999.99"),;
							Iif(SF1->F1_TPFRETE <> " ",Iif(SF1->F1_TPFRETE == "1",STR0076,STR0077),"")}) //"CIF"###"FOB"
			nContNFE++
			nTotalNFE += SF1->F1_VALBRUT		
		EndIf    
		dbSelectArea("SF1")
		dbSkip()
	EndDo
	
	If Len(aArqNFE) == 0
		Aviso(STR0023,STR0051,{STR0025}) //"ATENวรO"###"Nใo existem Notas Fiscais de Entrada com o C๓digo da Pessoa informado!"###"&Ok"
		RestAreas(aAreas)
		ConPessoa(,cEntSai,cAliasPes)
	Else
		DEFINE MSDIALOG oDlg FROM 0,0 TO 440,600 PIXEL TITLE STR0052 //"NF de Entrada"
	
			@ 00,005 TO 18,296 LABEL '' OF oDlg PIXEL //Borda
			@ 05,010 SAY STR0001 of oDlg SIZE 150,30 PIXEL FONT oBold //"PESSOA:"
			@ 05,050 SAY cCodPes+" - "+cNomePes of oDlg SIZE 200,30 PIXEL FONT oFont
			@ 20,005 TO 200,296 LABEL STR0052 OF oDlg PIXEL //"NF de Entrada"
	
			oListBox := TWBrowse():New(030,010,280,165,,{STR0028,STR0032,STR0031,STR0041,STR0053,STR0030,STR0042,STR0034,STR0049},{5,30,30,30},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,) //"Numero"###"Emissao"###"Serie"###"Condicao"###"Estado"###"Tipo"###"Status"###"Valor"###"Frete"
			
			If Len(aArqNFE) > 0
				oListBox:SetArray(aArqNFE)
				oListBox:bLine := { || {aArqNFE[oListBox:nAT][1],aArqNFE[oListBox:nAT][2],aArqNFE[oListBox:nAT][3],aArqNFE[oListBox:nAT][4],aArqNFE[oListBox:nAT][5],aArqNFE[oListBox:nAT][6],aArqNFE[oListBox:nAT][7],aArqNFE[oListBox:nAT][8],aArqNFE[oListBox:nAT][9]}}	
				oListBox:blDblClick := {||VerNFEnt(cCodPes+aArqNFE[oListBox:nAT][1]+aArqNFE[oListBox:nAT][3])}
				oListBox:bChange := { || { oDlg:Refresh()}}  
				oListBox:lAutoEdit := .T. 
				oListBox:Refresh()
			EndIf
	        // Totais
			@ 201 ,005 TO 216,80 LABEL '' OF oDlg PIXEL //Borda	
			@ 205 ,010 SAY STR0054 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"Total de NF Entr.: "
			@ 205 ,065 SAY PadR(nContNFE,4) OF oDlg PIXEL SIZE 70,9
			
			@ 201 ,083 TO 216,200 LABEL '' OF oDlg PIXEL //Borda
			@ 205 ,088 SAY STR0055 Of oDlg PIXEL SIZE 70 ,9 FONT oBold //"Valor das NF Entr. R$: "
			@ 205 ,155 SAY nTotalNFE Picture "@E 999,999,999,999.99" OF oDlg PIXEL SIZE 70,9
	        
			DEFINE SBUTTON FROM 205,235 TYPE 1 ACTION (lContinua := .T.,oDlg:End()) ENABLE OF oDlg
			@ 205, 265 Button oBtSair Prompt OemToAnsi(STR0022) SIZE 29, 13 OF oDlg PIXEL Action(lContinua := .F.,oDlg:End()) Font oDlg:oFont //"Sair"				
			oBtSair:cToolTip := STR0088		//"Clique para fechar a tela"						
	
		ACTIVATE MSDIALOG oDlg CENTER		
	EndIf
	If lContinua
		RestAreas(aAreas)
		ConPessoa(,cEntSai,cAliasPes)
	EndIf
	
Else
	RestAreas(aAreas)
	ConPessoa(,cEntSai,cAliasPes)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณListaNFS  บAutor  ณFluvio              บ Data ณ  28/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra as Notas Fiscais de Saida                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM2M040 - SM4M030                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ListaNFS(cCodPes,cNomePes,cEntSai,cAliasPes)//SF2
Local aAreas    := GetAreas( { "SA1" }, .T.)
Local lContinua	:= .F.
Local nContNFS	:= 0
Local nTotalNFS	:= 0
Local aPerg := {{"DocSai","01","A partir do Numero ?","De Numero          ?","From Number        ?","mv_ch1","C",9,0,0, "G"," ","mv_par01"," "," "," ","000000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
				{"DocSai","02","Ate o Numero       ?","A Numero           ?","To Number          ?","mv_ch2","C",9,0,0, "G"," ","mv_par02"," "," "," ","999999999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
				{"DocSai","03","A partir da Data   ?","De Fecha           ?","From Date          ?","mv_ch3","D",8,0,0, "G"," ","mv_par03"," "," "," ","01/01/02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
				{"DocSai","04","Ate a Data         ?","A Fecha            ?","To Date            ?","mv_ch4","D",8,0,0, "G"," ","mv_par04"," "," "," ","31/12/20"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "}}
Private aArqNFS := {}
Private oListBox 
Private oDlg

CreateSX1(aPerg)
If Pergunte("DocSai",.T.)

	dbSelectArea("SF2")
	dbSetOrder(2)
	SMSeek(xFilial("SF2")+cCodPes)
	While !("SF2")->(Eof()) .And. SF2->F2_FILIAL == xFilial("SF2") .And. SF2->F2_PESSOA == cCodPes .And. SF2->F2_DOC <= mv_par02
	
		If  (SF2->F2_STATUS <> "2") .And. ;// Se nใo forem canceladas
			(SF2->F2_DOC >= mv_par01) .And. ;
			(DTOS(SF2->F2_EMISSAO) >= DTOS(mv_par03) .And. DTOS(SF2->F2_EMISSAO) <= DTOS(mv_par04))	
				
			AADD(aArqNFS,{	SF2->F2_DOC,;
							SF2->F2_EMISSAO,;
							SF2->F2_SERIE,;
							POSICIONE("SE6",1,SF2->F2_COND,"E6_DESCRI"),;
							SF2->F2_EST,;						
							SF2->F2_TIPO,;
							IIF(    SF2->F2_STATUS=="1" .And. SF2->F2_TIPO=="1",STR0069,; //"NF.NORMAL"
								IIF(SF2->F2_STATUS=="1" .And. SF2->F2_TIPO=="2",STR0070,; //"NF.DEVOLUCAO"
								IIF(SF2->F2_STATUS=="1" .And. SF2->F2_TIPO=="3",STR0071,; //"NF.COMP. PREวO"
								IIF(SF2->F2_STATUS=="1" .And. SF2->F2_TIPO=="6",STR0072,; //"NF.COMP. ICMS"
								IIF(SF2->F2_STATUS=="1" .And. SF2->F2_TIPO=="7",STR0073,; //"NF.COMP. IPI"
								IIF(SF2->F2_STATUS=="1" .And. SF2->F2_TIPO=="4",STR0075,; //"NF.BENEFICIAMENTO"
								IIF(SF2->F2_STATUS=="2" .And. (SF2->F2_TIPO=="1".Or.SF2->F2_TIPO=="2".Or.SF2->F2_TIPO=="3".Or.SF2->F2_TIPO=="4".Or.SF2->F2_TIPO=="6".Or.SF2->F2_TIPO=="7"),STR0074,""))))))),; //"NF.CANCELADA"
							TRANSFORM(SF2->F2_VALBRUT,"@E 99,999,999,999.99"),;
							Iif(SF2->F2_TPFRETE <> " ",Iif(SF2->F2_TPFRETE == "1",STR0076,STR0077),""),; //"CIF"###"FOB"
							POSICIONE("SA1",1,SF2->F2_VEND1,"A1_NOME")})
			nContNFS++
			nTotalNFS += SF2->F2_VALBRUT
		EndIf    
		dbSelectArea("SF2")
		dbSkip()
	EndDo
	
	If Len(aArqNFS) == 0
		Aviso(STR0023,STR0056,{STR0025}) //"ATENวรO"###"Nใo existem Notas Fiscais de Saida com o C๓digo da Pessoa informado!"###"&Ok"
		RestAreas(aAreas)
		ConPessoa(,cEntSai,cAliasPes)
	Else
		DEFINE MSDIALOG oDlg FROM 0,0 TO 440,600 PIXEL TITLE STR0057 //"NF de Saํda"
	
			@ 00,005 TO 18,296 LABEL '' OF oDlg PIXEL //Borda
			@ 05,010 SAY STR0001 of oDlg SIZE 150,30 PIXEL FONT oBold //"PESSOA:"
			@ 05,050 SAY cCodPes+" - "+cNomePes of oDlg SIZE 200,30 PIXEL FONT oFont
			@ 20,005 TO 200,296 LABEL STR0057 OF oDlg PIXEL //"NF de Saํda"
	
			oListBox := TWBrowse():New(030,010,280,165,,{STR0028,STR0032,STR0031,STR0041,STR0053,STR0030,STR0042,STR0034,STR0049,STR0038},{5,30,30,30},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,) //"Numero"###"Emissao"###"Serie"###"Condicao"###"Estado"###"Tipo"###"Status"###"Valor"###"Frete"###"Vendedor"
			
			If Len(aArqNFS) > 0
				oListBox:SetArray(aArqNFS)
				oListBox:bLine := { || {aArqNFS[oListBox:nAT][1],aArqNFS[oListBox:nAT][2],aArqNFS[oListBox:nAT][3],aArqNFS[oListBox:nAT][4],aArqNFS[oListBox:nAT][5],aArqNFS[oListBox:nAT][6],aArqNFS[oListBox:nAT][7],aArqNFS[oListBox:nAT][8],aArqNFS[oListBox:nAT][9],aArqNFS[oListBox:nAT][10]}}
				oListBox:blDblClick := {||VerNFSai(cCodPes+aArqNFS[oListBox:nAT][1]+aArqNFS[oListBox:nAT][3])}
				oListBox:bChange := { || { oDlg:Refresh()}}  
				oListBox:lAutoEdit := .T. 
				oListBox:Refresh()
			EndIf
	        // Totais
			@ 201 ,005 TO 216,80 LABEL '' OF oDlg PIXEL //Borda	
			@ 205 ,010 SAY STR0058 Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"Total de NF Saํda: "
			@ 205 ,065 SAY PadR(nContNFS,4) OF oDlg PIXEL SIZE 70,9
			
			@ 201 ,083 TO 216,200 LABEL '' OF oDlg PIXEL //Borda
			@ 205 ,088 SAY STR0059 Of oDlg PIXEL SIZE 70 ,9 FONT oBold //"Valor das NF Saํda R$: "
			@ 205 ,155 SAY nTotalNFS Picture "@E 999,999,999,999.99" OF oDlg PIXEL SIZE 70,9
			
			DEFINE SBUTTON FROM 205,235 TYPE 1 ACTION (lContinua := .T.,oDlg:End()) ENABLE OF oDlg
			@ 205, 265 Button oBtSair Prompt OemToAnsi(STR0022) SIZE 29, 13 OF oDlg PIXEL Action(lContinua := .F.,oDlg:End()) Font oDlg:oFont //"Sair"				
			oBtSair:cToolTip := STR0088		//"Clique para fechar a tela"			
	
		ACTIVATE MSDIALOG oDlg CENTER		
	EndIf
	If lContinua
		RestAreas(aAreas)
		ConPessoa(,cEntSai,cAliasPes)
	EndIf

Else
	RestAreas(aAreas)
	ConPessoa(,cEntSai,cAliasPes)
EndIf
RestAreas(aAreas)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNumNFE    บAutor  ณFluvio              บ Data ณ  29/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra os totais das Notas Fiscais de Entrada da Pessoa    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM2M040 - SM4M030                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function NumNFE(cCodPes)//SF1

Local nMaiorNFE := 0
Local nMaiorPED := 0
Local dPriNFE	:= CToD( "" )
Local dUltNFE	:= CToD( "" )

dbSelectArea("SF1")
dbGotop()
dbSetOrder(2)
SMSeek(xFilial("SF1")+cCodPes)

While !("SF1")->(Eof()) .And. SF1->F1_FILIAL == xFilial("SF1") .And. SF1->F1_PESSOA == cCodPes
	If SF1->F1_STATUS <> "2" // Se nใo forem canceladas
	    // Maior Compra
		If SF1->F1_VALBRUT > nMaiorNFE
			nMaiorNFE := SF1->F1_VALBRUT
		EndIf
		// Datas
		If dPriNFE == Nil .Or. Empty(dPriNFE)
        	dPriNFE := SF1->F1_EMISSAO
        EndIf
        If SF1->F1_EMISSAO > dUltNFE
        	dUltNFE := SF1->F1_EMISSAO
        ElseIf SF1->F1_EMISSAO < dPriNFE
        	dPriNFE := SF1->F1_EMISSAO
        EndIf        
	EndIf    
	dbSelectArea("SF1")
	dbSkip()
EndDo

// Maior Pedido de Compra
dbSelectArea("SC7")
dbGotop()
dbSetOrder(3)
SMSeek(xFilial("SC7")+cCodPes)

While !("SC7")->(Eof()) .And. SC7->C7_FILIAL == xFilial("SC7") .And. SC7->C7_PESSOA == cCodPes
	If SC7->C7_ValBrut > nMaiorPED
		nMaiorPED := SC7->C7_ValBrut
	EndIf
	SC7->(dbSkip())								
EndDo

Return ({nMaiorPED,nMaiorNFE,dPriNFE,dUltNFE}) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNumNFS    บAutor  ณFluvio              บ Data ณ  01/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra os totais das Notas Fiscais de Saida da Pessoa      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM2M040 - SM4M030                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function NumNFS(cCodPes)//SE1

Local dPriParc	:= CToD( "" )
Local dUltParc	:= CToD( "" )

dbSelectArea("SE1")
dbGotop()
dbSetOrder(2)
SMSeek(xFilial("SE1")+cCodPes)

While !("SE1")->(Eof()) .And. SE1->E1_FILIAL == xFilial("SE1") .And. SE1->E1_PESSOA == cCodPes
	// Datas
	If dPriParc == Nil .Or. Empty(dPriParc)
       	dPriParc := SE1->E1_VENCREA
    EndIf
    If SE1->E1_VENCREA > dUltParc
       	dUltParc := SE1->E1_VENCREA
    ElseIf SE1->E1_VENCREA < dPriParc
       	dPriParc := SE1->E1_VENCREA
    EndIf        
	dbSelectArea("SE1")
	dbSkip()
EndDo

Return ({dPriParc,dUltParc})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtrasoCR  บAutor  ณFluvio              บ Data ณ  03/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Calcula o numero de dias do maior atraso do Contas a       บฑฑ
ฑฑบ          ณ Receber.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AtrasoCR(cCodPes)
Local nDias	:= 0

dbSelectArea("SE1")
SE1->(dbSetOrder(2))
SMSeek(xFilial("SE1")+cCodPes)
While !("SE1")->(Eof()) .And. SE1->E1_FILIAL == xFilial("SE1") .And. SE1->E1_PESSOA == cCodPes
	
	If SE1->E1_STATUS <> "1" .And. SE1->E1_SALDO > 0 //Em aberto
		If (dDataBase() > SE1->E1_VENCREA) .And. (nDias < (dDataBase() - SE1->E1_VENCREA))
			nDias := dDataBase() - SE1->E1_VENCREA
		EndIf 
	ElseIf SE1->E1_STATUS == "1" .And. SE1->E1_SALDO == 0 //Baixado
		dbSelectArea("SE5")
		SE5->(dbSetOrder(3))
		SMSeek(xFilial("SE5")+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+cCodPes)
		If !("SE5")->(Eof()) .And. (xFilial("SE1")+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+cCodPes == SE5->E5_FILIAL+SE5->E5_NUM+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_PESSOA)
			If (SE5->E5_DATA > SE1->E1_VENCREA) .And. (nDias < (SE5->E5_DATA - SE1->E1_VENCREA))
				nDias := SE5->E5_DATA - SE1->E1_VENCREA
			EndIf
		EndIf
	EndIf
	SE1->(dbSkip())
	
EndDo

Return (nDias) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtrasoCP  บAutor  ณFluvio              บ Data ณ  04/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Calcula o numero de dias do maior atraso do Contas a Pagar.บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AtrasoCP(cCodPes)
Local nDias	:= 0

dbSelectArea("SE2")
SE2->(dbSetOrder(2))
SMSeek(xFilial("SE2")+cCodPes)
While !("SE2")->(Eof()) .And. SE2->E2_FILIAL == xFilial("SE2") .And. SE2->E2_PESSOA == cCodPes
	
	If SE2->E2_STATUS <> "1" .And. SE2->E2_SALDO > 0 //Em aberto
		If (dDataBase() > SE2->E2_VENCTO) .And. (nDias < (dDataBase() - SE2->E2_VENCTO))
			nDias := dDataBase() - SE2->E2_VENCTO
		EndIf 
	ElseIf SE2->E2_STATUS == "1" .And. SE2->E2_SALDO == 0 //Baixado
		dbSelectArea("SE5")
		SE5->(dbSetOrder(3))
		SMSeek(xFilial("SE5")+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+cCodPes)
		If !("SE5")->(Eof()) .And. (xFilial("SE2")+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+cCodPes == SE5->E5_FILIAL+SE5->E5_NUM+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_PESSOA)
			If (SE5->E5_DATA > SE2->E2_VENCTO) .And. (nDias < (SE5->E5_DATA - SE2->E2_VENCTO))
				nDias := SE5->E5_DATA - SE2->E2_VENCTO
			EndIf
		EndIf
	EndIf
	SE2->(dbSkip())
	
EndDo

Return (nDias)


Static Function VerLanca(cAlias,cChave) // Ver os lan็amentos financeiros baixados

dbSelectArea(cAlias)
dbSetOrder(1)
SMSeek(xFilial(cAlias)+cChave)
AxVisual(cAlias)
Return Nil

Static Function VerPedCo(cChaveCab) // Ver os pedidos de compra

dbSelectArea("SC7")
dbSetOrder(3)
SMSeek(xFilial("SC7")+cChaveCab)
M2030Dlg("SC7",0,2)
Return Nil

Static Function VerPedVe(cChaveCab) // Ver os pedidos de venda

Local oModel   

dbSelectArea("SC5")
dbSetOrder(3)
SMSeek(xFilial("SC5")+cChaveCab)
oModel := FWLoadModel("SM4M010")
oModel:SetOperation(MODEL_OPERATION_VIEW)
oModel:Activate()		

FWExecView("Visualizar", "SM4M010", MODEL_OPERATION_VIEW, , , , , , , , ,oModel)	

Return Nil


Static Function VerNFEnt(cChaveCab) // Ver notas fiscais de entrada

dbSelectArea("SF1")
dbSetOrder(2)
SMSeek(xFilial("SF1")+cChaveCab)
M2M040Dlg("SF1",0,2)
Return Nil

Static Function VerNFSai(cChaveCab) // Ver notas fiscais de saํda

Local oModel
  
dbSelectArea("SF2")
dbSetOrder(2)
SMSeek(xFilial("SF2")+cChaveCab)
oModel := FWLoadModel("SM4M030")
oModel:SetOperation(MODEL_OPERATION_VIEW)
oModel:activate()
FWExecView("Visualizar","SM4M030",MODEL_OPERATION_VIEW, , , , , , , , , oModel)


Return Nil
//-----------------------------------------------------
/*/{Protheus.doc} SmCalcFat
Fun็ใo que retonar o valor que falta faturar em caso
de pedidos de venda parcialmente faturados.
@author janaina.jesus
@since 26/09/2016
/*/
//-----------------------------------------------------
Function SmCalcFat()
Local aArea     := GetArea()
Local nTotalPed  := 0 

dbSelectArea("SC6")
dbSetOrder(1)
If SMSeek(xFilial("SC6")+SC5->C5_NUM)						
	While !Eof() .And. SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM == SC5->C5_NUM
		If SC6->C6_QUANT == SC6->C6_QTDFAT
			dbSkip()		
			loop								    
		EndIf
		nTotalPed += Round(Round((SC6->C6_QUANT-SC6->C6_QTDFAT),4)*SC6->C6_PRCUNI,2)
		SC6->(dbSkip())	   
	EndDo
EndIf	

RestArea(aArea)
Return nTotalPed		

//-------------------------------------------------------------------
/*/{Protheus.doc} ListaProd
Lista os produtos vendidos para determinado cliente
@author Mateus Boiani
@since 08/11/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ListaProd(cCodPes,cNomePes,cEntSai,cAliasPes)
Static nTotVendas := 0
Local aPerg 	:= {{"ProdsN"	,"01","Do produto         ?","De Numero          ?","From Number        ?","mv_ch1","C",15,0,0, "G"," ","mv_par01"," "," "," ",space(15)," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"},;
					{"ProdsN"	,"02","Ate o produto      ?","A Numero           ?","To Number          ?","mv_ch2","C",15,0,0, "G"," ","mv_par02"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"},;
					{"ProdsN"	,"03","Data Inicial       ?","ฟA Fecha Emision   ?","Initial Issue Date ?","mv_ch3","D",8,0,0, "G"," ","mv_par03"," "," "," ","01/01/02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
					{"ProdsN" 	,"04","Data Final         ?","ฟA Fecha Emision   ?","Final Issue Date   ?","mv_ch4","D",8,0,0, "G"," ","mv_par04"," "," "," ","31/12/20"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "}}
Local aArea		:= GetArea()
Local aAreaSD2	:= {}
Local aProds		:= {}
Local aProds2		:= {}
Local lContinua	:= .F.
Local dUltVend  := STOD("")
Private aArqLan := {}
Private oListBox
Private oDlg

DbSelectArea("SA1")
ApplyFilter("A1_FILIAL == '" + xFilial('SA1') + "' .And. A1_PESSOA == '" + cCodPes + "'")
aPessoa := {cCodPes,cNomePes,IIF(SA1->A1_TPCGC == "F",STR0078,STR0079)+SA1->A1_CGC,SA1->A1_FONE,IIF(SA1->A1_CREDITO == "S",STR0080,STR0081),IIf(Empty(SA1->A1_LIMCRED),0,SA1->A1_LIMCRED),SA1->A1_CREDITO == "S",SA1->A1_PESSOA}
DbClearFilter()
RestArea(aArea)

CreateSX1(aPerg)
If Pergunte("ProdsN",.T.)
	dbSelectArea("SD2")
	dbSetOrder(4) //D2_FILIAL+D2_PESSOA+D2_CODPROD+D2_DOC+D2_SERIE
	DbGoTop()
	ApplyFilter("D2_FILIAL == '" + xFilial('SD2') + "' .And. D2_PESSOA == '" + cCodPes + "' .And. D2_CODPROD >= '" +;
					mv_par01 + "' .and. D2_CODPROD <= '" + mv_par02 + "' .and. D2_TIPO == '1'")
		
	While SD2->(!(Eof())) 
			
		//posiciona na SF2
		If SF2->(F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO) != SD2->(D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO)
			aAreaSD2 := SD2->(GetArea())
			DbSelectArea("SF2")
			DbSetOrder(1)
			SMSeek(xFilial("SF2") + SD2->(D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO))
			RestArea(aAreaSD2)
		EndIf
		
		//NFs Canceladas
		If SF2->F2_STATUS == "2"
			SD2->(dbSkip())
			Loop
		EndIf
		
		//Verifica a Emissใo da NF
		If SF2->F2_EMISSAO < mv_par03 .or. SF2->F2_EMISSAO > mv_par04
			SD2->(dbSkip())
			Loop
		EndIf
				
	    AADD(aProds,		{	SD2->D2_CODPROD,;
								SD2->D2_DESCRI,;
								SD2->D2_QUANT,;
								UltPreVend(SD2->D2_CODPROD, @dUltVend),;
								SD2->D2_TOTAL,;
								dUltVend})
	
		dbSelectArea("SD2")
		dbSkip()
	EndDo
	SD2->(dbClearFilter())
	
	If Len(aProds) == 0
		Aviso(STR0023,"Nenhuma venda localizada para os parโmetros informados",{STR0025}) //"ATENวรO"###"Nใo existem Lan็amentos com o C๓digo da Pessoa informado!"###"&Ok"
		ConPessoa(,cEntSai,cAliasPes,aPessoa)
	Else
		aProds2 := AgrupaProds(aProds)
		FWFreeObj(aProds)
		DEFINE MSDIALOG oDlg FROM 0,0 TO 440,600 PIXEL TITLE "Produtos Comprados"
	
			@ 00,005 TO 18,296 LABEL '' OF oDlg PIXEL //Borda
			@ 05,010 SAY STR0001 of oDlg SIZE 150,30 PIXEL FONT oBold //"PESSOA:"
			@ 05,050 SAY cCodPes+" - "+cNomePes of oDlg SIZE 200,30 PIXEL FONT oFont
			@ 20,005 TO 200,296 LABEL "Vendas" OF oDlg PIXEL //"Lan็amentos em Aberto"
	
			oListBox := TWBrowse():New(030,010,280,165,,{"C๓digo","Descri็ใo","Quantidade","Ultimo Pre็o de Venda","Valor Total","Dt. Ult. Venda"},{30,55,40,65},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)	
			
			If Len(aProds2) > 0
				oListBox:SetArray(aProds2)
				oListBox:bLine := { || {aProds2[oListBox:nAT][1],aProds2[oListBox:nAT][2],Alltrim(TransForm(aProds2[oListBox:nAT][3],'@E 999,999,999,999.99')),;
					Alltrim(TransForm(aProds2[oListBox:nAT][4],'@E 999,999,999,999.99')),Alltrim(TransForm(aProds2[oListBox:nAT][5],'@E 999,999,999,999.99')), aProds2[oListBox:nAT][6]}}	
				oListBox:bChange := { || { oDlg:Refresh()}}  
				oListBox:lAutoEdit := .T. 
				oListBox:Refresh()
			EndIf
	
	        // Totais
			@ 201 ,005 TO 216,80 LABEL '' OF oDlg PIXEL //Borda	
			@ 205 ,010 SAY "Produtos" Of oDlg PIXEL SIZE 62 ,9 FONT oBold //"Total de Tํtulos: "
			@ 205 ,065 SAY PadR(LEN(aProds2),4) OF oDlg PIXEL SIZE 70,9
			
			@ 201 ,083 TO 216,200 LABEL '' OF oDlg PIXEL //Borda
			@ 205 ,088 SAY "Total Vendas" Of oDlg PIXEL SIZE 70 ,9 FONT oBold 
			@ 205 ,155 SAY nTotVendas Picture "@E 999,999,999,999.99" OF oDlg PIXEL SIZE 70,9
			        
			DEFINE SBUTTON FROM 205,235 TYPE 1 ACTION (lContinua := .T.,oDlg:End()) ENABLE OF oDlg
			@ 205, 265 Button oBtSair Prompt OemToAnsi(STR0022) SIZE 29, 13 OF oDlg PIXEL Action(lContinua := .F.,oDlg:End()) Font oDlg:oFont //"Sair"				
			oBtSair:cToolTip := STR0088		//"Clique para fechar a tela"						
	
		ACTIVATE MSDIALOG oDlg CENTER		
	EndIf
	nTotVendas := 0
	If lContinua
		ConPessoa(,cEntSai,cAliasPes,aPessoa)
	EndIf

Else
	ConPessoa(,cEntSai,cAliasPes)
EndIf


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AgrupaProds
Faz um GROUP BY no array de produtos
SUM(qtd), SUM(prcUni), SUM(valTot)
GROUP BY CodPROD
@author Mateus Boiani
@since 08/11/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AgrupaProds(aProds)
Local cProd := ""
Local aRet := {}
Local nX := 0
Local nY := 0
Local nTotal := 0
Local nTotQuant := 0

For nX := 1 to LEN(aProds)
	If EMPTY(cProd) .OR. cProd != aProds[nX][1]
		cProd :=  aProds[nX][1]
		For nY := nX TO LEN(aProds)
			If aProds[nY][1] == cProd
				nTotal += aProds[nY][5]
				nTotQuant += aProds[nY][3]
			Else
				nX := nY - 1
				Exit
			Endif
		Next
		AADD(aRet , { aProds[nX][1] ,  aProds[nX][2], nTotQuant , aProds[nX][4], nTotal, aProds[nX][6]} )
		nTotVendas += nTotal
		nTotal := 0
		nTotQuant := 0
	EndIf
Next

Return aRet

/*/{Protheus.doc} UltPreVend
Busca o ๚ltimo pre็o de venda do produto

@author Paulo Barbosa
@since 19/05/2017
@version 1.0
/*/
Static Function UltPreVend(cCodProd, dUltVend)
Local nRet      := 0
Local aArea     := SD2->(GetArea())

DbSelectArea("SD2")
DbSetOrder(8) //D2_FILIAL+DTOS(D2_EMISSAO)+D2_NUMSEQ
DbGoBottom()

While SD2->( !BOF() ) .And. SD2->D2_CODPROD != cCodProd
	SD2->(DbSkip(-1))
EndDo

nRet := SD2->D2_PRCUNI
dUltVend := DTOC(SD2->D2_EMISSAO)

RestArea(aArea)
Return nRet