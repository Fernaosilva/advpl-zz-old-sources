#INCLUDE "SMEXPNF.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SMExpNF  ³ Autor ³ Marcelo Custodio      ³ Data ³ 27/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Exp Nota Fiscal                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMExpNF                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SMEXPNF()
Local cPerg     := "EXPNFS"
Local aPerg     := {}
Local lContinua := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria perguntas do relatorio                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aPerg, {cPerg,"01","Data Inicial       ?","¿De Fecha          ?","From date          ?","mv_ch1","D",8,0,0,"G","","MV_PAR01","","","","01/01/08","","","","","","","","","","","","","","","","","","","","",""} ) 
AAdd( aPerg, {cPerg,"02","Data Final         ?","¿A Fecha           ?","To date            ?","mv_ch2","D",8,0,0,"G","","MV_PAR02","","","","31/12/08","","","","","","","","","","","","","","","","","","","","",""} ) 
Aadd( aPerg, {cPerg,"03","Layout             ?","Layout             ?","Layout             ?","mv_ch3","N",1,0,1,"C","","MV_PAR03","CONV ICMS 76/03","CONV ICMS 76/03","CONV ICMS 76/03","","","","","","","","","","","","","","","","","","","","","","",""} )
Aadd( aPerg, {cPerg,"04","Arquivo de Destino ?","Arquivo de Destino ?","Arquivo de Destino ?","mv_ch4","C",50,0,1,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","",""} )
Aadd( aPerg, {cPerg,"05","Finalidade         ?","Finalidade         ?","Finalidade         ?","mv_ch5","N",1,0,1,"C","","MV_PAR05","Normal","Normal","Normal","","","Retif. Total","Retif. Total","Retif. Total","","","Retif. Adtv","Retif. Adtv","Retif. Adtv","","","Desfazimento","Desfazimento","Desfazimento","","","","","","",""} )
AAdd( aPerg, {cPerg,"06","Gera Inventário    ?","¨Gera Inventário   ?","Gera Inventário    ?","mv_ch6","N",1,0,2,"C","","MV_PAR06","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""})
Aadd( aPerg, {cPerg,"07","Notas Fiscais      ?","Notas Fiscais      ?","Notas Fiscais      ?","mv_ch7","N",1,0,1,"C","","MV_PAR07","Ambos","Ambos","Ambos","","","Entradas","Entradas","Entradas","","","Saídas","Saídas","Saídas","","","","","","","","","","","","",""} )
Aadd( aPerg, {cPerg,"08","Natureza de Opera. ?","Natureza           ?","Natureza           ?","mv_ch8","N",1,0,1,"C","","MV_PAR08","Totalidade","Totalidade","Totalidade","","","","","","","","","","","","","","","","","","","","","",""} )
Aadd( aPerg, {cPerg,"09","NF De              ?","¨De NF             ?","From NF            ?","mv_ch9","C",9,0,0,"G"," ","MV_PAR09"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd( aPerg, {cPerg,"10","NF Ate             ?","¨A  NF             ?","To NF              ?","mv_ch10","C",9,0,0,"G"," ","MV_PAR10"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd( aPerg, {cPerg,"11","Filial De          ?","¨De Filial         ?","From Filial        ?","mv_ch11","C",4,0,0,"G"," ","MV_PAR11"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd( aPerg, {cPerg,"12","Filial Ate         ?","¨A  Filial         ?","To Filial          ?","mv_ch12","C",4,0,0,"G"," ","MV_PAR12"," "," "," ","ZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd( aPerg, {cPerg,"13","Serie De           ?","¨De Serie          ?","From Series        ?","mv_ch13","C",3,0,0,"G"," ","MV_PAR13"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd( aPerg, {cPerg,"14","Serie Ate          ?","¨A  Serie          ?","To Series          ?","mv_ch14","C",3,0,0,"G"," ","MV_PAR14"," "," "," ","ZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
AAdd( aPerg, {cPerg,"15","Data Fechamento    ?","¨Data Fechamento   ?","Data Fechamento    ?","mv_ch15","D",8,0,0,"G","","MV_PAR15","","","","","","","","","","","","","","","","","","","","","","","","",""})

CreateSX1(aPerg)

Pergunte(cPerg,.F.)

Private oMainWnd := GetMainWnd()

DEFINE MSDIALOG oDlg FROM 107,99  TO 230,520 TITLE STR0001 Of oMainWnd PIXEL //"Exportação das Notas Fiscais"
DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD

@  0,  0 BITMAP oBmp RESNAME "LOGIN" Of oDlg SIZE 100,200 NOBORDER When .F. PIXEL

@  8, 53 SAY STR0001 of oDlg SIZE 80,9 PIXEL FONT oBold //"Exportação das Notas Fiscais"
@ 15, 50 TO 17,230 Label '' Of oDlg PIXEL
@ 20, 53 SAY STR0002 SIZE 160,200 Of oDlg PIXEL //"Esta rotina tem o objetivo de exportar as notas fiscais utilizando regras adaptadas do Modelo 01 do Sintegra."

@50,099 BUTTON STR0005 SIZE 35 ,10   FONT oDlg:oFont ACTION (Pergunte(cPerg,.T.))  OF oDlg PIXEL//Parametros
@50,137 BUTTON STR0003 SIZE 35 ,10   FONT oDlg:oFont ACTION (If(Empty(MV_PAR04),Aviso(STR0006,STR0007,{"OK"}),(lContinua := .T.,oDlg:End())))  OF oDlg PIXEL//Confirma
@50,175 BUTTON STR0004 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .F.,oDlg:End())  OF oDlg PIXEL//Cancela

	
ACTIVATE MSDIALOG oDlg CENTERED

If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa exportacao           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|lEnd| ExpNFImp()},STR0008,STR0009,.F.)
EndIf

Return
 
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ExpNFImp ³ Autor ³ Marcelo Custodio       ³ Data ³28.08.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processa exportacao dos arquivos de nota no modelo SINTEGRA ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpNFImp()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ExpNFImp()
Local nFileHandle := 0
Local cHeader     := ""
Local cItem       := ""
Local cValor      := ""
Local nTotReg54   := 0
Local nTotReg74   := 0
Local nTotReg75   := 0
Local aEmpresa    := GetRMInfo()
Local cCnpj       := STRTRAN(STRTRAN(STRTRAN(aEmpresa[5], "/", ""), "-", ""), ".", "")
Local cIe         := STRTRAN(STRTRAN(STRTRAN(aEmpresa[6], "/", ""), "-", ""), ".", "")
Local cFone       := STRTRAN(aEmpresa[8], " ", "")
Local cFax        := STRTRAN(aEmpresa[9], " ", "")
Local cEnd        := aEmpresa[7]
Local cLograd     := ""
Local cNum        := ""
Local cCompl      := ""   
Local aSortArquivo:= {}
Local nI
//Local aArquivo75  := {}
Local cReg75      := ""
Local cPessoa     := "" //Guarda a pessoa do Reg 50 para a funcao GR54Outs
Local cSerie      := "" //Guarda a pessoa do Reg 50 para a funcao GR54Outs
Local cNumDoc     := "" //Guarda a pessoa do Reg 50 para a funcao GR54Outs
Local cTipoReg    := "" //Indica se o reg 54 será de Despesa ou Frete
Local cValorReg   := "" //Guarda o valor da Despesa ou Frete do Reg 50 para a funcao GR54Outs
Local cCNPJ54     := ""
Local cArqR74	  := ""
Local cKeyR74 	  := ""
Local cFilR74 	  := ""
Local cProAtu	  := ""
Local nQInR74 	  := 0
Local nVInR74 	  := 0
Local nAux		  :=0

Static aArquivo    := {}
Static nTotRegs    := 0
Static cCFOPFrDs   := "" //Guarda a CFOP do Reg 50 para o 54 de frete e despesa, funcao GR54Outs
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Extrai logradouro, numero e complemento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLograd := subStr(cEnd,1,at("|",cEnd)-1)
cEnd    := SubStr(cEnd,len(cLograd)+2,len(cEnd))
cNum    := subStr(cEnd,1,at("|",cEnd)-1)
cEnd    := SubStr(cEnd,len(cNum)+2,len(cEnd))
cCompl  := cEnd

ProcRegua(If(MV_PAR07==1,4,3))

If !Empty(MV_PAR04)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo para exportacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nFileHandle := FCreate(MV_PAR04)
	IncProc()
	
	If nFileHandle >= 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria arquivo para exportacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cHeader := "10"
		cHeader += PadR(cCnpj,14)											// Reg 10 CGC
		cHeader += PadR(cIe,14)												// Reg 10 IE
		cHeader += PadR(aEmpresa[3],35)									// Reg 10 Razao Social
		cHeader += PadR(aEmpresa[13],30)									// Reg 10 Municipio
		cHeader += PadR(aEmpresa[12],2)									// Reg 10 UF
		cHeader += PadR(cFax,10)											// Reg 10 FAX
		cHeader += DTOS(MV_PAR01)											// Reg 10 Data Inicio  yyyymmdd
		cHeader += DTOS(MV_PAR02)											// Reg 10 Data Termino yyyymmdd
		cHeader += PadR("3",1)												// Reg 10 Convenio
		cHeader += PadR("3",1)												// Reg 10 Natureza
		cHeader += str(IF(MV_PAR05>3,5,MV_PAR05),1)					// Reg Finalidade
		aAdd(aArquivo,{PadL(cHeader,2),cHeader,"","",""})// Grava a linha
		
		cHeader := "11"
		cHeader += PadR(cLograd,34)										// Reg 11 Logradouro
		cHeader += PadR(cNum,5,"0")										// Reg 11 Numero
		cHeader += PadR(cCompl,22)											// Reg 11 Complemento
		cHeader += PadR(aEmpresa[11],15)									// Reg 11 Bairro
		cHeader += PadR(STRTRAN(aEmpresa[14], "-", ""),8)			// Reg 11 CEP
		cHeader += PadR(aEmpresa[10],28)									// Reg 11 Responsavel
		cHeader += PadR(cFone,12,"0")										// Reg 11 Telefone
		aAdd(aArquivo,{PadL(cHeader,2),cHeader,"","",""})// Grava a linha
	
		IncProc()
		
		If MV_PAR07 != 3 // Verifica geracao dos Documentos de Entrada
			IncProc()
	
			dbSelectArea("SF1")
			dbSetOrder(5)
			dbSeek(xFilial("SF1")+DTOS(MV_PAR01),.T.) // Posiciona na data inicial
		
			While !SF1->(Eof()) .And. SF1->F1_EMISSAO <= MV_PAR02 //.And. SF1->F1_FILIAL == xFilial("SF1")
				
				If SF1->F1_DOC < MV_PAR09 .Or. SF1->F1_DOC > MV_PAR10
					SF1->(DbSkip())
					Loop
				EndIf

				If SF1->F1_FILIAL < MV_PAR11 .Or. SF1->F1_FILIAL > MV_PAR12
					SF1->(DbSkip())
					Loop
				EndIf
								
				If SF1->F1_SERIE < MV_PAR13 .Or. SF1->F1_SERIE > MV_PAR14
					SF1->(DbSkip())
					Loop
				EndIf
				
				AliqCFOP50("SF1","SD1",SF1->F1_DOC,SF1->F1_SERIE,SF1->F1_PESSOA,SF1->F1_TIPO)

		   	dbSelectArea("SD1")
				dbSetOrder(1)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona no item da nota  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO)
				
									
				While SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO == SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO .And. ;
						SD1->D1_FILIAL == xFilial("SF1")
					cReg := "54" 														// Reg54
					SA1->(dbSetOrder(1)) // Posiciona na pessoa
					If SA1->(dbSeek(xFilial("SA1")+SF1->F1_PESSOA))
						If !Empty(SA1->A1_CGC)
							cReg += PadL(Alltrim(PadR(STRTRAN(STRTRAN(STRTRAN(SA1->A1_CGC, "/", ""), "-", ""), ".", ""),14)),14,"0")
							cCNPJ54 := PadL(Alltrim(PadR(STRTRAN(STRTRAN(STRTRAN(SA1->A1_CGC, "/", ""), "-", ""), ".", ""),14)),14,"0")
						Else
							cReg += Space(14)
							cCNPJ54 := Space(14)
						EndIf						
					Else
						cReg += Space(14)
						cCNPJ54 := Space(14)
					EndIf               
					/*WALDIR*/	
					If (ALLTRIM(SF1->F1_ESPECIE)=="SPED")
						cReg += "55"
					Else 
						cReg += "01"
					EndIf														// Reg54 Modelo

					cReg += PadR(SF1->F1_SERIE,3)									// Reg54 Serie
					cReg += PadL(AllTrim(RetNf(SF1->F1_DOC,6)),6,"0")					// Reg54 Numero
					cReg += PadR(SD1->D1_CFOP,4)									// Reg54 CFOP
					dbSelectArea("SB1") // Posiciona no produto
					If SB1->( dbSeek(xFilial("SB1")+SD1->D1_CODPROD) )						
						If !Empty(SB1->B1_CODCST)
							cReg += PadL(SB1->B1_CODCST,3)							// Reg54 Situacao tributaria
						Else 
							cReg += PadL(SD1->D1_CLASFIS,3)							// Reg54 Situacao tributaria						
						EndIf
					EndIf
					cReg += PadL(SD1->D1_ITEM,3,"0")							// Reg54 Numero do item
					cReg += PadR(SD1->D1_CODPROD,14)								// Reg54 Cod Produto
					cReg += PadL(SD1->D1_QUANT*1000,11,"0")					// Reg54 Quantidade com 3 casas decimais
					cReg += PadL(SD1->D1_TOTAL*100,12,"0")					// Reg54 Valor do Produto com 2 casas decimais
					cReg += PadL(SD1->D1_VALDESC*100,12,"0")					// Reg54 Valor Desc/Desp
					cReg += PadL(SD1->D1_BASEICM*100,12,"0")					// Reg54 Base de calc ICMS
					cReg += PadL(SD1->D1_BRICMS*100,12,"0")					// Reg54 Base de calc ICMS P/  SUBSTITUICAO TRIBUTARIA
					cReg += PadL(SD1->D1_VALIPI*100,12,"0")					// Reg54 Valor do IPI com 2 casas decimais
					cReg += PadL(SD1->D1_PICM*100,4,"0")						// Reg54 Aliquota ICMS
					aAdd(aArquivo,{PadL(cReg,2),cReg,cCNPJ54+PadR(SF1->F1_SERIE,3)+PadL(AllTrim(RetNf(SF1->F1_DOC,6)),6,"0")+PadL(SD1->D1_ITEM,3,"0"),"",""}) // Grava a linha
					nTotReg54++
					
					cReg := "75" 														// Reg75
					cReg += DTOS(MV_PAR01)											// Reg75 Data Inicial
					cReg += DTOS(MV_PAR02)											// Reg75 Data Final
					cReg += PadR(SD1->D1_CODPROD,14)								// Reg75 Cod Produto
					dbSelectArea("SB1") // Posiciona no produto
					If SB1->( dbSeek(xFilial("SB1")+SD1->D1_CODPROD) )
					   cReg += PadR(SB1->B1_NCM,8)								// Reg75 NCM Produto					
						cReg += PadR(SB1->B1_DESCRI,53)							// Reg75 Desc Produto					
						cReg += PadR(SB1->B1_CODUM,6)								// Reg75 Unid Produto
						cReg += PadL(B1_IPI*100,5,"0")							// Reg75 Aliq IPI
						cReg += PadL(B1_PICM*100,4,"0")							// Reg75 Aliq ICMS 
						cReg += PadL(0,5,"0")										// PadL(B1_PICMENT*100,4,"0")    // Reg75 % Red ICMS
						cReg += PadL(0,13,"0")										// Reg75 Base Subst ICMS						
					EndIf
			   	If aScan(aArquivo,{|xAux| Substr(xAux[2],1,32) = Substr(cReg,1,32)}) == 0 //Adiciona o registro que não existe
						aAdd(aArquivo,{PadL(cReg,2),cReg,"","",PadR(SB1->B1_CODPROD,14)})  // Grava a linha - Adiciona o registro que não existe
						nTotReg75++
			    	EndIf
	
					SD1->(dbSkip())
				EndDo

				If SF1->F1_FRETE > 0 // Cria FRETE do Reg 54
					GR54Outs(SF1->F1_PESSOA,SF1->F1_SERIE,SF1->F1_DOC,cCFOPFrDs,"991",SF1->F1_FRETE)
					aAdd(aArquivo,{PadL(cReg,2),cReg,cCNPJ54+PadR(SF1->F1_SERIE,3)+PadL(AllTrim(RetNf(SF1->F1_DOC,6)),6,"0")+"991","",""}) // Grava a linha
					nTotReg54++					
				EndIf
				If SF1->F1_DESPESA > 0 // Cria DESPESAS ACESSORIAS do Reg 54
					GR54Outs(SF1->F1_PESSOA,SF1->F1_SERIE,SF1->F1_DOC,cCFOPFrDs,"999",SF1->F1_DESPESA)					
					aAdd(aArquivo,{PadL(cReg,2),cReg,cCNPJ54+PadR(SF1->F1_SERIE,3)+PadL(AllTrim(RetNf(SF1->F1_DOC,6)),6,"0")+"999","",""}) // Grava a linha
					nTotReg54++					
				EndIf

				SF1->(dbSkip())
			EndDo
		EndIf

		If MV_PAR07 != 2 // Verifica geracao dos Documentos de Saida
			IncProc()
		
			dbSelectArea("SF2")
			dbSetOrder(5)
			dbSeek(xFilial("SF2")+DTOS(MV_PAR01),.T.) // Posiciona na data inicial
			
			While !SF2->(Eof()) .And. SF2->F2_EMISSAO <= MV_PAR02 //.And. SF2->F2_FILIAL == xFilial("SF2")

				If SF2->F2_DOC < MV_PAR09 .Or. SF2->F2_DOC > MV_PAR10
					SF2->(DbSkip())
					Loop
				EndIf

				If SF2->F2_FILIAL < MV_PAR11 .Or. SF2->F2_FILIAL > MV_PAR12
					SF2->(DbSkip())
					Loop
				EndIf
							
				If SF2->F2_SERIE < MV_PAR13 .Or. SF2->F2_SERIE > MV_PAR14
					SF2->(DbSkip())
					Loop
				EndIf
				
				AliqCFOP50("SF2","SD2",SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,SF2->F2_TIPO)

				dbSelectArea("SD2") // Posiciona no item da nota
				dbSetOrder(1)
				dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO)
									
				While SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO == SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO ;
						.And. SD2->D2_FILIAL == xFilial("SF2")
					cReg := "54" 														// Reg54
					SA1->(dbSetOrder(1)) // Posiciona na pessoa
					If SA1->(dbSeek(xFilial("SA1")+SF2->F2_PESSOA))
						If !Empty(SA1->A1_CGC)
							cReg += PadL(Alltrim(PadR(STRTRAN(STRTRAN(STRTRAN(SA1->A1_CGC, "/", ""), "-", ""), ".", ""),14)),14,"0")
							cCNPJ54 := PadL(Alltrim(PadR(STRTRAN(STRTRAN(STRTRAN(SA1->A1_CGC, "/", ""), "-", ""), ".", ""),14)),14,"0")
						Else
							cReg += Space(14)
							cCNPJ54 := Space(14)
						EndIf											
					Else
						cReg += Space(14)
						cCNPJ54 := Space(14)
					EndIf               
					
					/*WALDIR*/	
					If (ALLTRIM(SF2->F2_ESPECIE)=="SPED")
						cReg += "55"
					Else 
						cReg += "01"
					EndIf														// Reg54 Modelo

					cReg += PadR(SF2->F2_SERIE,3)									// Reg54 04 Serie
					cReg += PadL(AllTrim(RetNf(SF2->F2_DOC,6)),6,"0")					// Reg54 05 Numero
					cReg += PadR(SD2->D2_CFOP,4)									// Reg54 06 CFOP
					dbSelectArea("SB1") // Posiciona no produto
					If SB1->( dbSeek(xFilial("SB1")+SD2->D2_CODPROD) )						
						If !Empty(SB1->B1_CODCST)
							cReg += PadL(SB1->B1_CODCST,3)							// Reg54 07 Situacao tributaria
						Else 
							cReg += PadL(SD2->D2_CLASFIS,3)							// Reg54 07 Situacao tributaria
						EndIf						
					EndIf						
					cReg += PadL(SD2->D2_ITEM,3,"0")							// Reg54 08 Numero do item
					cReg += PadR(SD2->D2_CODPROD,14)								// Reg54 09 Cod Produto
					cReg += PadL(SD2->D2_QUANT*1000,11,"0")					// Reg54 10 Quantidade com 3 casas decimais
					//WALDIR 
					nAux  = Iif(SD2->D2_VALBRUT>0, SD2->D2_VALBRUT,SD2->D2_TOTAL) //WALDIR
					cReg += PadL(nAux*100,12,"0")					// Reg54 11 Valor do Produto com 2 casas decimais
					
					cReg += PadL(SD2->D2_VALDESC*100,12,"0")					// Reg54 12 Valor Desc/Desp
					cReg += PadL(SD2->D2_BASEICM*100,12,"0")					// Reg54 13 Base de calc ICMS
					cReg += PadL(SD2->D2_BRICMS*100,12,"0")					// Reg54 14 Base de calc ICMS P/  SUBSTITUICAO TRIBUTARIA
					cReg += PadL(SD2->D2_VALIPI*100,12,"0")					// Reg54 15 Valor do IPI com 2 casas decimais
					cReg += PadL(SD2->D2_PICM*100,4,"0")						// Reg54 16 Aliquota ICMS					
					aAdd(aArquivo,{PadL(cReg,2),cReg,cCNPJ54+PadR(SF2->F2_SERIE,3)+PadL(AllTrim(RetNf(SF2->F2_DOC,6)),6,"0")+PadL(SD2->D2_ITEM,3,"0"),"",""}) // Grava a linha
					nTotReg54++
					
					cReg := "75" 														// Reg75
					cReg += DTOS(MV_PAR01) 											// Reg75 Data Inicial
					cReg += DTOS(MV_PAR02) 											// Reg75 Data Final
					cReg += PadR(SD2->D2_CODPROD,14)								// Reg75 Cod Produto
					dbSelectArea("SB1") // Posiciona no produto
					If SB1->( dbSeek(xFilial("SB1")+SD2->D2_CODPROD) )
					   cReg += PadR(SB1->B1_NCM,8)								// Reg75 NCM Produto					
						cReg += PadR(SB1->B1_DESCRI,53)							// Reg75 Desc Produto					
						cReg += PadR(SB1->B1_CODUM,6)								// Reg75 Unid Produto
						cReg += PadL(B1_IPI*100,5,"0")							// Reg75 Aliq IPI
						cReg += PadL(B1_PICM*100,4,"0")							// Reg75 Aliq ICMS 
						cReg += PadL(0,5,"0")										// PadL(B1_PICMENT*100,4,"0")    // Reg75 % Red ICMS
						cReg += PadL(0,13,"0")										// Reg75 Base Subst ICMS						
					EndIf
			   		If aScan(aArquivo,{|xAux| Substr(xAux[2],1,32) = Substr(cReg,1,32)}) == 0
						aAdd(aArquivo,{PadL(cReg,2),cReg,"","",PadR(SB1->B1_CODPROD,14)})  // Grava a linha - Adiciona o registro que não existe
						nTotReg75++
			    	EndIf
					
					SD2->(dbSkip())
				EndDo

				If SF2->F2_FRETE > 0 // Cria FRETE do Reg 54
					GR54Outs(SF2->F2_PESSOA,SF2->F2_SERIE,SF2->F2_DOC,cCFOPFrDs,"991",SF2->F2_FRETE)
					aAdd(aArquivo,{PadL(cReg,2),cReg,cCNPJ54+PadR(SF2->F2_SERIE,3)+PadL(AllTrim(RetNf(SF2->F2_DOC,6)),6,"0")+"991","",""}) // Grava a linha
					nTotReg54++
				EndIf
				If SF2->F2_DESPESA > 0 // Cria DESPESAS ACESSORIAS do Reg 54
					GR54Outs(SF2->F2_PESSOA,SF2->F2_SERIE,SF2->F2_DOC,cCFOPFrDs,"999",SF2->F2_DESPESA)
					aAdd(aArquivo,{PadL(cReg,2),cReg,cCNPJ54+PadR(SF2->F2_SERIE,3)+PadL(AllTrim(RetNf(SF2->F2_DOC,6)),6,"0")+"999","",""}) // Grava a linha
					nTotReg54++					
				EndIf
					
				dbSelectArea("SF2")
				dbSkip()
			EndDo
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ REG 74 - Gera Inventário                                     ³
		//³ por Daniel Matos - 19/09/08                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Mv_Par06 == 1 .And. !Empty(Mv_Par15)
			
			cArqR74 := CriaTrab(NIL,.F.)
			cKeyR74 := 'B9_FILIAL+B9_CODPROD'
			cFilR74 := 'B9_FILIAL >= "'+Mv_Par11+'" .And. B9_FILIAL <= "'+Mv_Par12+'" .And. (Dtos(B9_DATA) == "'+Dtos(Mv_Par15)+'")'
			 			 
			IndRegua("SB9",cArqR74,cKeyR74,,cFilR74,)
			nIndex := RetIndex("SB9")
			#IFNDEF TOP
				dbSetIndex(cArqR74+OrdBagExt())
			#ENDIF
			
			dbSelectArea("SB9")
			dbSetOrder(nIndex+1)		
			dbGotop()
			While ( !Eof() )

				cProAtu	:= SB9->B9_CODPROD
				nQInR74 := 0
				nVInR74 := 0

				//Somo quantidade e valores para mesmo produto em locais e filiais distintas
				While ( !Eof() .And. SB9->B9_CODPROD == cProAtu )

					nQInR74 += SB9->B9_QINI
					nVInR74 += SB9->B9_VINI1
					
					SB9->(dbSkip())
				EndDo

				SB9->(dbSkip(-1))
							
				cReg := "74"    										// Reg74 01 Tipo
				cReg += DTOS(SB9->B9_DATA)								// Reg74 02 Data do Inventário no formato AAAAMMDD
				cReg += PadR(SB9->B9_CODPROD,14)						// Reg74 03 Código do produto do informante
				cReg += PadL(nQInR74*1000,13,"0")	 					// Reg74 04 Quantidade do produto (com 3 decimais)
				cReg += PadL(nVInR74*100,13,"0")	 					// Reg74 05 Valor bruto do produto (valor unitário multiplicado por quantidade) - com 2 decimais
				cReg += "1"												// Reg74 06 Código de Posse das Mercadorias Inventariadas, conforme tabela: 
				cReg += "00000000000000"								// Reg74 07 CNPJ do Possuidor da Mercadoria de propriedade do Informante, ou do proprietário da Mercadoria em poder do Informante
				cReg += Space(14)										// Reg74 08 Inscrição Estadual do Possuidor da Mercadoria de propriedade do Informante, ou do proprietário da Mercadoria em poder do Informante
				cReg += PadR(aEmpresa[12],2)							// Reg74 09 Unidade da Federação do Possuidor da Mercadoria de propriedade do Informante, ou do proprietário da Mercadoria em poder do Informante
				cReg += Space(45)										// Reg74 10 Brancos
				
			   	If aScan(aArquivo,{|xAux| Substr(xAux[2],1,32) = Substr(cReg,1,32)}) == 0
					aAdd(aArquivo,{PadL(cReg,2),cReg,"","",PadR(SB1->B1_CODPROD,14)})  // Grava a linha - Adiciona o registro que não existe
					nTotReg74++
					
			    	//Ajusta o registro 75 de acordo com o 74
			    	//todos os produtos do 74 devem estar no 75
					cReg := "75"										// Reg75 01 Tipo
					cReg += DTOS(MV_PAR01)								// Reg75 02 Data inicial do período de validade das informações
					cReg += DTOS(MV_PAR02)								// Reg75 03 Data final do período de validade das informações
					cReg += PadR(SB9->B9_CODPROD,14)					// Reg75 04 Código do produto ou serviço utilizado pelo contribuinte
					dbSelectArea("SB1")
					If SB1->( dbSeek(xFilial("SB1")+SB9->B9_CODPROD) )
					   	cReg += PadR(SB1->B1_NCM,8)						// Reg75 05 Codificação da Nomenclatura Comum do Mercosul
						cReg += PadR(SB1->B1_DESCRI,53)					// Reg75 06 Descrição do produto ou serviço
						cReg += PadR(SB1->B1_CODUM,6)					// Reg75 07 Unidade de medida de comercialização do produto ( un, kg, mt, m3, sc, frd, kWh, etc..)
						cReg += PadL(B1_IPI*100,5,"0")					// Reg75 08 Alíquota do IPI do produto (com 2 decimais)
						cReg += PadL(B1_PICM*100,4,"0")					// Reg75 09 Alíquota do ICMS aplicável a mercadoria ou serviço nas operações ou prestações internas ou naquelas que se tiverem iniciado no exterior (com 2 decimais)
						cReg += PadL(0,5,"0")							// Reg75 10 % de Redução na base de cálculo do ICMS, nas operações internas (com 2 decimais)
						cReg += PadL(0,13,"0")							// Reg75 11 Base de Cálculo do ICMS de substituição tributária (com 2 decimais)
					EndIf
					
			   		If aScan(aArquivo,{|xAux| Substr(xAux[2],1,32) = Substr(cReg,1,32)}) == 0
						aAdd(aArquivo,{PadL(cReg,2),cReg,"","",PadR(SB1->B1_CODPROD,14)})  // Grava a linha - Adiciona o registro que não existe
						nTotReg75++
			    	EndIf					
					
		    	EndIf

				dbSelectArea("SB9")
				dbSkip()
			EndDo
			
			dbSelectArea("SB9")
			RetIndex("SB9")
			Set Filter To
			If !Empty(cArqR74)
				ferase(cArqR74+OrdBagExt())
			EndIf	
										 					
		EndIf
				
		cReg := "90"//Finalizacao
		cReg += PadR(cCnpj,14)//CGC
		cReg += PadR(cIE,14)//IE	
		cReg += "50"
		cReg += strzero(nTotRegs,8)
		cReg += "54"
		cReg += strzero(nTotReg54,8)
		If nTotReg74 > 0
			cReg += "74"
			cReg += strzero(nTotReg74,8)
		EndIf		
		cReg += "75"
		cReg += strzero(nTotReg75,8)
		cReg += "99"
		cReg += strzero(nTotRegs+nTotReg54+nTotReg74+nTotReg75+3,8)
		cReg += Space(125-len(cReg))+"1"

		aAdd(aArquivo,{PadL(cReg,2),cReg,"","",""}) // Grava a linha
		//A ordenacao atraves do terceiro campo do aArquivo e para ordenar o registro 54, de acordo com o CNPJ, Serie, Numero do Documento e Numero do Item no Documento. 
		//A ordenacao atraves do quarto campo do aArquivo e para ordenar o registro 50, de acordo com Data de emissão.
		//A ordenacao atraves do quarto campo do aArquivo e para ordenar o registro 75, de acordo com código do Produto/Serviço.
		aSortArquivo := ASORT(aArquivo,,, { |x, y| x[1]+x[3]+x[4]+x[5] < y[1]+y[3]+y[4]+y[5]})	 
		
		For nI:= 1 To Len(aSortArquivo)
			FWrite(nFileHandle, aSortArquivo[nI][2])
			FWrite(nFileHandle, Chr(13) + Chr(10))			
		Next nI

		FClose(nFileHandle) // finaliza o arquivo
		IncProc()
	EndIf
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GR54Outs  ºAutor  ³Fluvio              º Data ³  05/29/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera arquivo 54 para Frete e Despesas acessórias            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GR54Outs(cPessoa,cSerie,cNumDoc,cCFOPFrDs,cTipoReg,cValorReg)
	cReg := "54"
	If SA1->(dbSeek(xFilial("SA1")+cPessoa))
		cReg += PadR(STRTRAN(STRTRAN(STRTRAN(SA1->A1_CGC, "/", ""), "-", ""), ".", ""),14)
	Else
		cReg += Space(14)
	EndIf               
	cReg += "01"																		// Reg54 03 Modelo
	cReg += PadR(cSerie,3)															// Reg54 04 Serie					
	cReg += PadL(AllTrim(RetNf(cNumDoc,6)),6,"0")										// Reg54 05 Numero
	cReg += PadR(cCFOPFrDs,4)														// Reg54 06 CFOP
	cReg += Space(3)																	// Reg54 07 Situacao tributaria
	cReg += cTipoReg																	// Reg54 08 Numero do item
	cReg += Space(14)																// Reg54 09 Cod Produto
	cReg += PadL(0,11,"0")															// Reg54 10 Quantidade com 3 casas decimais					
 	cReg += PadL(0,12,"0")															// Reg54 11 Valor do Produto com 2 casas decimais
	cReg += PadL(cValorReg*100,12,"0")											// Reg54 12 Valor Frete
	cReg += PadL(0,12,"0")															// Reg54 13 Base de calc ICMS
	cReg += PadL(0,12,"0")															// Reg54 14 Base de calc ICMS P/  SUBSTITUICAO TRIBUTARIA
	cReg += PadL(0,12,"0")															// Reg54 15 Valor do IPI com 2 casas decimais
	cReg += PadL(0,4,"0")															// Reg54 16 Aliquota ICMS
Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AliqCFOP50ºAutor  ³Fluvio              º Data ³  09/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cada combinacao de "aliquota" e "CFOP" gera um registro tipoº±±
±±º          ³ 50, com os valores nos campos monetarios.                  º±±
±±º          ³Layout do Sintegra 76/03 - Registro 50 (item 11.1.4)        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SMEXPNF                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AliqCFOP50(cAliasSF,cAliasSD,cDoc,cSerie,cPessoa,cTipo) 
Local cPrefSF		:= SubStr(cAliasSF,2,2)
Local cPrefSD		:= SubStr(cAliasSD,2,2)
Local aArquivo50	:= {}
Local nX				:= 0
Local lAchou50		:= .F.

dbSelectArea(cAliasSD) // Posiciona no item da nota
dbSetOrder(1)
dbSeek(xFilial(cAliasSD)+cDoc+cSerie+cPessoa+cTipo)
								
While (cAliasSD)->&(cPrefSD+"_DOC")+(cAliasSD)->&(cPrefSD+"_SERIE")+(cAliasSD)->&(cPrefSD+"_PESSOA")+(cAliasSD)->&(cPrefSD+"_TIPO") == ;
		 (cAliasSF)->&(cPrefSF+"_DOC")+(cAliasSF)->&(cPrefSF+"_SERIE")+(cAliasSF)->&(cPrefSF+"_PESSOA")+(cAliasSF)->&(cPrefSF+"_TIPO") .And. ;
		 (cAliasSD)->&(cPrefSD+"_FILIAL") == xFilial(cAliasSF)
	
	lAchou50 := .F.
	If Empty(aArquivo50) // Chave CFOP+ALIQ
		aADD(aArquivo50,{PadR((cAliasSD)->&(cPrefSD+"_CFOP"),4)+PadL((cAliasSD)->&(cPrefSD+"_PICM")*100,4,"0"),;
								PadR((cAliasSD)->&(cPrefSD+"_CFOP"),4),;				// Reg50 09 CFOP
		                  		PadL((cAliasSD)->&(cPrefSD+"_PICM")*100,4,"0"),;	// Reg50 16 Aliquota
								Iif((cAliasSD)->&(cPrefSD+"_VALBRUT")>0, (cAliasSD)->&(cPrefSD+"_VALBRUT"),(cAliasSD)->&(cPrefSD+"_TOTAL")),; //WALDIR
								(cAliasSD)->&(cPrefSD+"_BASEICM"),;			// Reg50 12 Base de Calculo do ICMS
								(cAliasSD)->&(cPrefSD+"_VALICM")})				// Reg50 13 Valor do ICMS
	Else       
		For nX := 1 to Len(aArquivo50)
			If PadR((cAliasSD)->&(cPrefSD+"_CFOP"),4)+PadL((cAliasSD)->&(cPrefSD+"_PICM")*100,4,"0") == aArquivo50[nX][1]

				aArquivo50[nX][4] += Iif((cAliasSD)->&(cPrefSD+"_VALBRUT")>0, (cAliasSD)->&(cPrefSD+"_VALBRUT"),(cAliasSD)->&(cPrefSD+"_TOTAL")) //WALDIR
				aArquivo50[nX][5] += (cAliasSD)->&(cPrefSD+"_BASEICM")	// Reg50 12 Base de Calculo do ICMS
				aArquivo50[nX][6] += (cAliasSD)->&(cPrefSD+"_VALICM")	// Reg50 13 Valor do ICMS
				lAchou50 := .T.
				Exit
			EndIf			
		Next
		If lAchou50 == .F.
			aADD(aArquivo50,{PadR((cAliasSD)->&(cPrefSD+"_CFOP"),4)+PadL((cAliasSD)->&(cPrefSD+"_PICM")*100,4,"0"),;
									PadR((cAliasSD)->&(cPrefSD+"_CFOP"),4),;			  // Reg50 09 CFOP
			                  		PadL((cAliasSD)->&(cPrefSD+"_PICM")*100,4,"0"),;// Reg50 16 Aliquota
			                  		Iif((cAliasSD)->&(cPrefSD+"_VALBRUT")>0, (cAliasSD)->&(cPrefSD+"_VALBRUT"),(cAliasSD)->&(cPrefSD+"_TOTAL")),; //WALDIR
									(cAliasSD)->&(cPrefSD+"_BASEICM"),;		// Reg50 12 Base de Calculo do ICMS
									(cAliasSD)->&(cPrefSD+"_VALICM")})			// Reg50 13 Valor do ICMS			
		EndIf
	EndIf
	(cAliasSD)->(DbSkip())
EndDo
   
For nX := 1 to Len(aArquivo50)
	cReg := "50"																		// Reg50
	SA1->(dbSetOrder(1)) // Posiciona na pessoa
	If SA1->(dbSeek(xFilial("SA1")+cPessoa))
		Iif(!Empty(SA1->A1_CGC),cReg += PadL(Alltrim(PadR(STRTRAN(STRTRAN(STRTRAN(SA1->A1_CGC, "/", ""), "-", ""), ".", ""),14)),14,"0"),cReg += Space(14))
		cReg += PadR(STRTRAN(STRTRAN(STRTRAN(SA1->A1_INSCR, "/", ""), "-", ""), ".", ""),14)
	Else
		cReg += Space(28)
	EndIf
	cReg += DTOS((cAliasSF)->&(cPrefSF+"_EMISSAO"))					// Reg50 04 Data da emissao
	Iif(SA1->(Found()),cReg += Padr(SA1->A1_EST,2),)					// Reg50 05 Estado do cliente
	
	/*WALDIR*/	
	If ((cAliasSF)->&(cPrefSF+"_ESPECIE")=="SPED" )
		cReg += "55"
	Else 
		cReg += "01"
	EndIf
																			// Reg50 06 Modelo
	cReg += PadR(cSerie,3)															// Reg50 07 Serie
	cReg += PadL(AllTrim(RetNf(cDoc,6)),6,"0")											// Reg50 08 Numero
	cReg += aArquivo50[nX][2]														// Reg50 09 CFOP
	Iif(nX == 1, cCFOPFrDs := aArquivo50[nX][2],)							//	Grava CFOP do primeiro item para gerar ... cCFOPFrDs := PadR(SD2->D2_CFOP,4)
	cReg += "P"																			// Reg50 10 Emitente 
	cReg += PadL(aArquivo50[nX][4]*100,13,"0")								// Reg50 11 Valor Total 
	cReg += PadL(aArquivo50[nX][5]*100,13,"0")								// Reg50 12 Base de Calculo do ICMS
	cReg += PadL(aArquivo50[nX][6]*100,13,"0")								// Reg50 13 Valor do ICMS
	cReg += PadL(0,13,"0")															// Reg50 14 Isenta ou Nao Tributada
	cReg += PadL(0,13,"0")															// Reg50 15 Outras
	cReg += aArquivo50[nX][3]														// Reg50 16 Aliquota
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Situacao do documento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAliasSF) == "SF1"
		cReg += "N"																		// Reg50 Situacao da Nota quanto ao Cancelamento	
	ElseiF (cAliasSF) == "SF2"
		Iif((cAliasSF)->&(cPrefSF+"_TIPO") $ "12367" .And. (cAliasSF)->&(cPrefSF+"_STATUS") == "2",cReg += "S",cReg += "N") // Reg50 17 Situacao	
	EndIf

	aAdd(aArquivo,{PadL(cReg,2),cReg,"",DTOS(SF2->F2_EMISSAO),""}) // Grava a linha
	nTotRegs++	
Next

Return
 