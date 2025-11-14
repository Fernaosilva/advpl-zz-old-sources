#INCLUDE "SM1A250.CH"
#INCLUDE "FONT.CH"
#INCLUDE "PROTHEUS.CH"

Static aMVS[6]
Static MAX_LINHA

STATIC lCTKHAGLUT  	:= CTK->(FieldPos("CTK_HAGLUT") > 0)
STATIC __cCurdir    := CurDir()
STATIC __issrvunix  := IsSrvUnix()

STATIC cDbsExt		:= GetDBExtension()
STATIC cIndExt		:= OrdBagExt()

STATIC cPictVal  	:= PesqPict("CT2","CT2_VALOR")

#DEFINE MV_ALTLCTO		1
#DEFINE MV_SUBLOTE		2
#DEFINE MV_PRELAN		3
#DEFINE MV_CONTSB		4
#DEFINE MV_CONTBAT		5
#DEFINE MV_SOMA    		6

#DEFINE D_PRELAN		"9"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CTB_Incl  ³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 21/11/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de inclus„o de Lan‡amentos Cont beis.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1:=CTB105Incl(ExpC1,ExpN1,ExpN2,ExpC2,ExpL1,ExpL2)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Nome do arquivo                                    ³±±
±±³          ³ ExpN1 = Numero do Header                                   ³±±
±±³          ³ ExpN2 = Numero da Opcao escolhida                          ³±±
±±³          ³ ExpC2 = Numero do Lote                                     ³±±
±±³          ³ ExpL1 = Se Mostra ou nao                                   ³±±
±±³          ³ ExpL2 = Se Aglutina ou nao                                 ³±±
±±³          ³ ExpC3 = Determina se sera On Line ou pelo cProva           ³±±
±±³          ³ dData = Data para geracao dos lancamentos contabeis        ³±±
±±³          ³ dReproc = Parametro que indica que lancamentos nao atualiza³±±
±±³          ³           saldos e apos gravacao executa reprocessamento   ³±±
±±³          ³ aFlagCTB    = Array com dados para utilizacao do CTB       ³±±
±±³          ³ aDadosProva = Array com dados para utilizacao multi-thread ³±±
±±³          ³ aTpSaldo = Array para armazenar os tipos de saldos gerados ³±±
±±³          ³            no lancamento contabil                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTB_Incl( 	cArquivo, nHdlPrv, nOpcx, cLoteContabil, lDigita, lAglut, cOnLine,;
					dData, dReproc, aFlagCTB, aDadosProva, aTpSaldo, cModulo, cChave )

Local aSaveArea	:= GetArea()
Local aCampos		:= {}

Local nOpca			:= 0
Local nArqAbre		:= 1

Local cArqAbre		:= "CT0"
Local CTF_LOCK		:= 0
Local cCadastro 	:= OemToAnsi(STR0001)				// Lancamentos Contabeis
Local cArq1
Local cArq2
Local cEmpOri		:= "01" //cEmpAnt DANIEL
Local cFilOri		:= cFilAnt
Local aSize

Local oDlg
Local oLote
Local oSubLote, lSubLote
Local oDoc
Local oFnt 
Local oPanel1
Local oPanel2
Local oPanel3

Local lCt105TOK		:= .F.
Local lCt105CHK		:= .F.
Local lAntCtbGrv	:= .F.
Local lDepCtbGrv	:= .F.
Local lAltDataL		:= .F.
Local lFirst		:= .T.
Local lRpc			:= Type("oMainWnd") = "U"		// Chamada via Rpc nao tem tela
Local lRpcOk		:= .T.
Local nLin  		:= 0                                          
Local nRecCTK 		:= 0
Local cAliasCTK		:= "CTK"
      
Local cPreLcto		:= ""
Local cRotina		:= FunName()
Local cProgName		:= ""
Local aButton 		:= {}
Local cLoteEXEC		:= ""
Local cExpFil		:= ""
Local cTxtfil		:= "" 

Local aCTKxCT2		:= {}
Local dCt2Data
Local lReturn     	:= .T.

Local lOrdTpSld		:= .F.//If(GetNewPar("MV_ORDLCTB","L")=="T",.T.,.F.)			/// MV_ORDLCTB : T= Tipo de Saldo daniel
Local cSrvType		:= TcSrvType()
Local lTemIDX   	:= .F.
Local nOrdTpSld 	:= 1

Local nPar := 1
Local nTipoSaldo

Local lAglByHist	:= .F.//GetNewPar("MV_AGLHIST",.F.) .or. UPPER(ALLTRIM(FUNNAME()))$(UPPER(GetNewPar("MV_AGLPROC",""))) DANIEL
Local aPswRet       := PswRet()
Local cAceLib

If FindFunction("FWPoliceLoad")
	aPswRet := aPswRet[2]
EndIf
cAceLib       := Iif(IsAdmin(cUsuario()),"S",IIf (Len(aPswRet) > 5, Substr(aPswRet[5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() == "RM",8,9),1),"N"))

Private aTELA		:= {}
Private aGETS		:= {}
Private aHeader	:= {}
Private aCols	:= Nil
Private aAltera	:= {}
//Private aRotina := MenuDef()
Private __lCusto:= .F.
Private __lItem := .F.
Private __lCLVL	:= .F.

Private dDataLanc	:= Iif(dData == Nil,dDataBase(),dData)
Private nTotInf	:= 0
Private aTotRdpe := {{0,0,0,0},{0,0,0,0}}
Private nUsado		:= 0
Private nSaida		:= 0

Private oDig
Private oDeb
Private oCred
Private oInf
Private oDescEnt

Private cLote			:= cLoteContabil, cSubLote
Private cDoc			:= Space(6)

Private cSeqCorr        := Space(10)
Private cSeqCrAnt       := Space(10)

Private aColsP		:= {}
Private oGetDb	

Private OPCAO

Private __nQuantas := 1 //daniel 1 moeda em uso
Static cFK			:= ""

DEFAULT aFlagCTB	:= {} 
DEFAULT nOpcX		:= 3
DEFAULT cChave	:= ""
//Zera array estatico com as moedas ja validadas
cFK					:= cChave
OPCAO				:= nOpcx
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Assume as informacoes do array aDadosProva, caso as mesmas   |
//| tenham sido passadas via parametro.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(aDadosProva) == "A"
	__HeadProva:=ACLONE(aDadosProva)
EndIf

// Carrego os MVS
If aMVS[MV_ALTLCTO] = Nil
	aMVS[MV_ALTLCTO] := lDigita
Endif

If aMVS[MV_SUBLOTE] = Nil
	aMVS[MV_SUBLOTE] := "001"
Endif

If aMvs[MV_PRELAN] = Nil
	aMvs[MV_PRELAN] := "N"
Endif

If MAX_LINHA = Nil
	MAX_LINHA := { GetMv("MV_TAMGETDB"), GetMv("MV_TAMGETDB") }
Endif           

cSubLote	:= aMVS[MV_SUBLOTE]
lSubLote 	:= Empty(cSubLote)
nOpc		:= 4
cLote 		:= Iif(Len(Alltrim(cLoteContabil)) < 6,;
					PADL(ALLTRIM(cLotecontabil),6,"0"),cLoteContabil)

__lCusto 	:= .F.
__lItem		:= .F.
__lCLVL		:= .F.

If nHdlPrv == 65536	.and. GetHProva() == 1024
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso houve abertura por HeadProva() ( nHdlPrv == 65536 )     ³
	//³ e houve lan‡amento cont bil (Handle Interno == 1024)         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSeqChave:= GetHFile()  // Retorna a chave dos dados gravados no CTK
Else
	RestArea(aSaveArea)
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos campos de Bancos de Dados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("CT2")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader para Lan‡amentos Cont beis                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := Ctb105Head(@aAltera)
Ctb105Cria(aCampos,@cArq1,@cArq2)

DbSelectArea( "CTK" )
DbSetOrder( 1 )

MsSeek( xFilial("CTK") + cSeqChave )
If lOrdTpSld	/// MV_ORDLCTB : T= Tipo de Saldo
	cTpSld1 := (cAliasCTK)->CTK_TPSALD		
	dbSetOrder(nOrdTpSld)
	MsSeek( xFilial("CTK") + cSeqChave + cTpSld1 )		
Endif

cProgName := (cAliasCTK)->CTK_ROTINA
If Empty(cProgName)
	cProgName := FunName()
Endif

lEndCTK := .F.

While (cAliasCTK)->(Ctb105Grv(	cSeqChave,lAglut,aCampos,dDataLanc,@cSubLote,@nLin,;
											@nRecCTK, cAliasCTK, @aFlagCTB, @aCTKxCT2 , @lEndCTK ))
	
	If TMP->(RecCount()) == 0
		RestArea(aSaveArea)			
		TMP->( dbCloseArea() )
		Return
	EndIf
	
	If lFirst .Or. nLin > MAX_LINHA[1]
	
		If CTF_LOCK > 0					/// LIBERA O REGISTRO NO CTF COM A NUMERCAO DO DOC (DEPOIS DE GRAVAR O PRIMEIRO DOC)
			dbSelectArea("CTF")
			dbGoTo(CTF_LOCK)
			CtbDestrava(dDataLanc,cLote,cSubLote,cDoc,@CTF_LOCK)			
		Endif

		Do While !ProxDoc(dDataLanc,cLote,cSubLote,@cDoc,@CTF_LOCK)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso o N§ do Doc estourou, incrementa o lote         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cLote := Soma1(cLote)
			DbSelectArea("SX5")
			MsSeek(xFilial("SX5")+"09"+cModulo)
			RecLock("SX5")
			SX5->X5_DESCRI := Substr(cLote,3,4)
			MsUnlock()
		Enddo
		lFirst := .F.  
	Endif

	__PreLan 	:= .F.		// Indica se tenta gravar como pre-lancamento
	
	If !lDigita										// Se altera lancamento -> visualiza!!
		If lRpc
			                                               
			//Validacao 
			lRpcOk	:= CTB105Rpc(lDigita)			          
					
			If !lRpcOk .Or. __Prelan == .T.
				cPreLcto	:= "S"
			Else
				cPreLcto	:= "N"
			EndIf
									
			CTBGrava(3,dDatalanc,cLote,cSubLote,cDoc,lAglut,cSeqChave,;
							__lCusto,__lItem,__lCLVL,,cProgName,cPreLcto,dReproc,cEmpOri,cFilOri,@aFlagCTB,@aCTKxCT2,@aTpSaldo,,@CTF_LOCK)

		Else					
			
			If aMvs[MV_ALTLCTO]
				lDigita := .T.
			Else	        	                                                
				//Validacao 
				lRpcOk	:= CTB105Rpc(lDigita)			          
		
				If !lRpcOk  .Or. __Prelan == .T.
					cPreLcto	:= "S"
				Else
					cPreLcto	:= "N"
				EndIf					
				                                                       		
				CTBGrava(3,dDatalanc,cLote,cSubLote,cDoc,lAglut,cSeqChave,;
						__lCusto,__lItem,__lCLVL,,cProgName,cPreLcto,dReproc,cEmpOri,cFilOri,@aFlagCTB,@aCTKxCT2,@aTpSaldo,,@CTF_LOCK)
													
				//Dar ZAP no arquivo temporario para nao trazer residuos do documento anterior							
				//dbSelectArea("TMP")
				//Zap
				If !lEndCTK						///Se não terminou a leitura de CTK carrega TMP novo
					TMP->(DbCloseArea())
					FErase( cArq1+cDBSExt )
					Ferase( cArq1+cIndExt )
					Ferase( cArq2+cIndExt )
					cArq1 := ""
					cArq2 := ""
					Ctb105Cria(aCampos,@cArq1,@cArq2)				
				EndIf
			EndIf
		EndIf
	Endif
	
	If lDigita

		nOpca 		:= 0
		__PreLan 	:= .F.		// Indica se tenta gravar como pre-lancamento
		While nOpca == 0

			If Type("oMainWnd") = "U"
						
				CTBGrava(3,dDatalanc,cLote,cSubLote,cDoc,lAglut,cSeqChave,;
				__lCusto,__lItem,__lCLVL, nTotInf,cProgName, If(__PreLan, aMvs[MV_PRELAN],),;
				dReproc,cEmpOri,cFilOri,@aFlagCTB,@aCTKxCT2,@aTpSaldo,,@CTF_LOCK)
                				
				Exit
			Endif

			DEFINE MSDIALOG oDlg TITLE cCadastro From 00,00 to 400,720 /*OF oMainWnd*/ PIXEL			
		    		
			oPanel1 := TPanel():New(0,0,'',oDlg, oDlg:oFont, .T., .T.,, ,200,35,.T.,.T. )
			oPanel1:Align := CONTROL_ALIGN_TOP
	
			oPanel2 := TPanel():New(0,0,'',oDlg, oDlg:oFont, .T., .T.,, ,200,40,.T.,.T. )
			oPanel2:Align := CONTROL_ALIGN_ALLCLIENT
	
			oPanel3 := TPanel():New(0,0,'',oDlg, oDlg:oFont, .T., .T.,, ,200,60,.T.,.T. )
			oPanel3:Align := CONTROL_ALIGN_BOTTOM			
			
			DEFINE FONT oFnt 	NAME "Arial" SIZE 0, -11 BOLD
			
				@ 012,005 Say OemToAnsi(STR0002) SIZE 30,9 PIXEl OF oPanel1 FONT oFnt					//"Data"
				@ 011,023 MSGET dDataLanc  Picture "99/99/9999" 	SIZE 45, 10 OF oPanel1 PIXEL HASBUTTON When .F. Valid !Vazio(dDataLanc) //.and. ;
										
				@ 012,083 Say OemToAnsi(STR0003) SIZE 30,9 PIXEl	OF oPanel1 FONT oFnt				//"Lote"
				@ 011,101 MSGET oLote VAR cLote Picture "@!"  PIXEl SIZE 32, 10 OF oPanel1 When .F. Valid !Vazio(cLote)
								
			  	@ 012,142 Say OemToAnsi(STR0004) SIZE 30,9 PIXEl	OF oPanel1	FONT oFnt			//"Docto"
			  	@ 011,172 MSGET cDoc Picture "999999" 	PIXEl	SIZE 34, 10 OF oPanel1 When .F. Valid !Vazio(cDoc) //.and.;

				If cPaisLoc = "CHI"
			  		@ 012,284 Say OemToAnsi(STR0014) PIXEl	OF oPanel1 SIZE 50,9 FONT oFnt	//"Correlativo"
			 		@ 011,318 MSGET oDoc VAR cSeqCorr Picture "9999999999" PIXEl	SIZE 34, 10 OF oPanel1 READONLY
				EndIf
			
				TMP->(dbSetOrder(0))
				
				If aMvs[MV_ALTLCTO]
					aAlter := {}                                                                                                                  //LDELETA
					oGetDB := MsGetDados():New( 010, 005, 090, 360,aHeader,nOpc,Iif(cAceLib=="N",aAlter,),,"CT105LINOK(,,,,nOpc,oGetDB:nAT)","CT105TOk","+CT2_LINHA",Iif(cAceLib=="N",.F.,),,,/*MAX_LINHA[2]*/TMP->(RecCount()),,,"CT102DEL(nOpc,oGetDB:nAT)",oPanel2)
				Else
					aAlter := {}
					oGetDB := MsGetDados():New( 010, 005, 090, 360,aHeader,nOpc,Iif(cAceLib=="N",aAlter,),,"AlwaysTrue","AlwaysTrue","+CT2_LINHA",Iif(cAceLib=="N",.F.,),,,TMP->(RecCount()),,,"CT102DEL(nOpc,oGetDB:nAT)",oPanel2)
				EndIf
				
				oGetDB:aCols := CriaACols("TMP",aHeader,(nOpc == 3),TMP->CT2_SEQUEN,3) //daniel
				oGetDB:Refresh()
				
				oGetDB:oBrowse:bDelOK:= {|| ""}            
		
				aTotMov		:= CtbTotMov()
				aTotais     := {}
	
				//Contem os saldos do CT6 + Conteudo da Tela
				aTotRdPe[1][2] := aTotMov[1][2]
				aTotRdPe[1][3] := aTotMov[1][3]
				aTotRdPe[1][1] := aTotMov[1][1]
				
				//Contem somente o que esta na GETDB.
				aTotRdPe[2][2] := aTotMov[1][2]
				aTotRdPe[2][3] := aTotMov[1][3]
				aTotRdPe[2][1] := aTotMov[1][1]
						
				@ 020,008 SAY OemToAnsi(STR0007) Of oPanel3 PIXEL	FONT oFnt				//"Total Digitado  :"
				@ 021,065 MSGET oDig 	VAR aTotRdpe[1][1]	Picture cPictVal Of oPanel3 READONLY SIZE 95 ,9 PIXEL
				@ 020,190 SAY OemToAnsi(STR0008) Of oPanel3 PIXEL	FONT oFnt				//"Total Debito  :"
				@ 040,190 SAY OemToAnsi(STR0009) Of oPanel3 PIXEL FONT oFnt					//"Total Credito :"
				@ 021,240 MSGET oDeb 	VAR aTotRdPe[1][2]	Picture cPictVal Of oPanel3 READONLY SIZE 95 ,9 PIXEL
				@ 041,240 MSGET oCred 	VAR aTotRdPe[1][3] Picture cPictVal Of oPanel3 READONLY SIZE 95 ,9 PIXEL
				
			ACTIVATE MSDIALOG oDlg CENTERED ON INIT (oGetDB:Refresh(),;
										        EnchoiceBar(oDlg,{||nOpca:=1,If(Ct105TOK(lCT105TOK,lCT105CHK,oGetDB:lModified,,aTotRdpe,nTotInf) ;
 											                                     ,oDlg:End(),nOpca := 2)}, {||(oDlg:End()) .and. (nOpca := 2)},,aButton))				

		EndDo
			
		IF nOpcA == 1 .Or. cAceLib == "N"
		
			//Validacao 
			lRpcOk	:= CTB105Rpc(lDigita)			          
			
			If !lRpcOk .Or. __PreLan == .T.
				cPreLcto	:= "S"
			Else
				cPreLcto	:= "N"
			EndIf					

			CTBGrava(3,dDatalanc,cLote,cSubLote,cDoc,lAglut,cSeqChave,;
			__lCusto,__lItem,__lCLVL, nTotInf,cProgName,cPreLcto,dReproc,cEmpOri,cFilOri,@aFlagCTB,@aCTKxCT2,@aTpSaldo,,@CTF_LOCK)
            
			//Dar ZAP no arquivo temporario para nao trazer residuos do documento anterior
			//dbSelectArea("TMP")
			//Zap
			If !lEndCTK			///Se não terminou a leitura de CTK carrega TMP novo
				TMP->(DbCloseArea())
				FErase( cArq1+cDBSExt )
				Ferase( cArq1+cIndExt )
				Ferase( cArq2+cIndExt )  
				cArq1 := ""
				cArq2 := ""
				Ctb105Cria(aCampos,@cArq1,@cArq2)				
			EndIf
		   lReturn := .T.
		Else
			IF nOpcA == 2 //Cancelar
			 	lReturn := .F.
			Endif
		Endif
	EndIf
EndDo

DbSelectArea( "CT2" )
TMP->(DbCloseArea())
FErase( cArq1+cDbsExt )
Ferase( cArq1+cIndExt )
Ferase( cArq2+cIndExt )


If dReproc <> Nil //.AND. GetMv( "MV_ATUSAL" )== "S" daniel
	If aTpSaldo == Nil .Or. Len( aTpSaldo ) == 0
		aTpSaldo := {"1"}	//	Reprocessar ao menos o tipo de saldo 1-Real
	EndIf
	
	CT2->(DbSetOrder(1))

	CT2->(DbSeek(Soma1(xFilial("CT2")), .T.))	// Procuro a proxima filial
	CT2->(DbSkip(-1))						// Volto para o registro anterior
	dCt2Data := CT2->CT2_DATA

	For nTipoSaldo := 1 to Len( aTpSaldo )
		If CT2->CT2_FILIAL = xFilial("CT2") .And. dCt2Data > dReproc
			CTBA190(.T.,dReproc,dCt2Data,cFilAnt,cFilAnt,aTpSaldo[nTipoSaldo],.F.,"  ")
		Else                    	
			CTBA190(.T.,dReproc,dReproc,cFilAnt,cFilAnt,aTpSaldo[nTipoSaldo],.F.,"  ")
		Endif
	Next
Endif
	
RestArea(aSaveArea)

PutHFile("")

Return lReturn
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTB105Head³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 21.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aHeader para MsGetDB                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb105Head(aAltera)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 = Matriz com campos da MSGETDB                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Expa1 = Array de alteracao                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb105Head(aAltera)

Local aSaveArea:= GetArea()
Local cFora		:= "CT2_CALEND|CT2_DATA|CT2_LOTE|CT2_SBLOTE|CT2_DOC|CT2_MOEDLC"
Local aCampos	:= {}
  
PRIVATE nUsado := 0
   
aHeader := CriaAhead("CT2",cFora)
aCampos := CriaAhead3("CT2",,,,.F.)

Aadd(aCampos,{"CT2_RECNO","N",9,0})
Aadd(aCampos,{"CT2_FLAG","L",1,0}) 

RestArea(aSaveArea)

Return aCampos


	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTB105Cria³ Autor ³ Daniel A.M. Moreira   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria arquivo temporario e indices para MSGETDB             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintxe    ³ Ctb105Cria(aCampos,cArq1,cArq2)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³uso       ³Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Matriz com campos da MSGETDB                       ³±±
±±³          ³ ExpC1 = Arquivo 1                                          ³±±
±±³          ³ ExpC2 = Arquivo 2                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb105Cria(aCampos,cArq1,cArq2)

Local aSaveArea := GetArea()
Local cChave1
Local cChave2
Local cChave3
Local lAglByHist		:= .F.//GetNewPar("MV_AGLHIST",.F.) .or. UPPER(ALLTRIM(FUNNAME()))$(UPPER(GetNewPar("MV_AGLPROC",""))) DANIEL

If Select( 'TMP') > 0
   DbSelectArea( "TMP" )
   DbCloseArea()
Endif

//cChave1 	:= "CT2_DC+CT2_DEBITO+CT2_CREDIT+CT2_CCD+CT2_CCC+CT2_ITEMD+CT2_ITEMC+CT2_CLVLDB+CT2_CLVLCR+CT2_TPSALD"	
cChave1 	:= "CT2_DC+CT2_DEBITO+CT2_CREDIT"		
#IFDEF TOP
	If Upper(TcGetDb()) == "AS/400" .and. lAglByHist
		cChave1 += "+CT2_TMPHIS"
	Endif
#ELSE
	If lAglByHist
		cChave1 += "+CT2_TMPHIS"
	Endif
#ENDIF

/// ADICIONADA VERIFICACAO PRÉVIA DE EXISTENCIA DO ARQUIVO TMP/IDX PARA LINUX/CTREE
If __issrvunix .or. __LocalDriver == "CTREE"
	cArq1		:= CriaTrab( , .F. )
	cArq2		:= CriaTrab( , .F. )
	cArq3		:= CriaTrab( , .F. )		
	While File(cArq1+cDbsExt) .or. File(__cCurdir+cArq1+cIndExt+"\"+cArq1+cIndExt)
		cArq1	:= CriaTrab( , .F. )
	EnDDo
	While File(__cCurdir+cArq2+cIndExt+"\"+cArq1+cIndExt)
		cArq2		:= CriaTrab( , .F. )		
	EndDo
	While File(__cCurdir+cArq3+cIndExt+"\"+cArq2+cIndExt+"\"+cArq1+cIndExt)
		cArq3		:= CriaTrab( , .F. )		
	EndDo
	dbCreate(cArq1, aCampos, __LocalDriver)	
Else
	cArq1 := CriaTrab(aCampos,.T.)	//Arquivo TMP + IDX 1
	cArq2 := CriaTrab(Nil,.F.)		// Arquivo IDX 2
	cArq3 := CriaTrab(Nil,.F.)		// Arquivo IDX 3		
EndIf

dbUseArea( .t., __LocalDriver, cArq1, "TMP", .f., .f. )

IndRegua( "TMP", cArq1, cChave1, , , OemToAnsi(STR0005) )
dbClearIndex()

cChave2 	:= "CT2_LINHA"
IndRegua( "TMP", cArq2, cChave2, , , OemToAnsi(STR0005) )
dbClearIndex()

cChave3 	:= "CT2_SEQUEN"
IndRegua( "TMP", cArq3, cChave3, , , OemToAnsi(STR0005) )
dbClearIndex()

dbSelectArea( "TMP" )
dbSetIndex(cArq1+OrdBagExt())
dbSetIndex(cArq2+OrdBagExt())
dbSetIndex(cArq3+OrdBagExt())
dbSetOrder(1)

RestArea(aSaveArea)

Return


	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTB105GRV ³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 21.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega arq. temporario com dados para MSGETDB             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTB105GRV( cSeqChave, lAglut, aCampos, dDataLanc, cSubLote )³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Contador / Flag do lancamento                      ³±±
±±³          ³ ExpL1 = Aglutina lancamento?                               ³±±
±±³          ³ ExpA1 = Matriz com campos do arquivo temporario            ³±±
±±³          ³ ExpD1 = Data do lancamento                                 ³±±
±±³          ³ ExpC2 = SubLote                                            ³±±
±±³          ³ ExpN1 = Linha atual sendo processada                       ³±±
±±³          ³ ExpN2 = Recno atual                                        ³±±
±±³          ³ ExpC3 = Alias sendo processado [VIA TOP UTILIZA QUERY]     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTB105GRV( cSeqChave, lAglut, aCampos, dDataLanc, cSubLote,nLin,;
					nRecCtk, cAliasCTK, aFlagCTB, aCTKxCT2 , lEndCTK  )
                                                                  
Local aSaveArea		:= GetArea()
Local cMoeda		:= ""
Local lSomaLinha	:= .t.
Local lZero			:= .T.
Local nLinha		:= 0
Local nVal	 		:= 0
Local nCont			:= 0
Local nCont1		:= 0
Local cSeqLan 		:= "001"
Local nSeqHis 		:= 0
Local lRet			:= .F.
Local cLinha		:= "999"
Local aPeriodos		:= {}
Local nOrdCTK 		:= 1
Local lOrdEnt		:= .F.//If(GetNewPar("MV_ORDLCTB","L")=="E",.T.,.F.)			/// MV_ORDLCTB : L= LP (sequen+lp)/ E = Entrada (Recno) DANIEL
Local lOrdTpSld		:= .F.//If(GetNewPar("MV_ORDLCTB","L")=="T",.T.,.F.)			/// MV_ORDLCTB : T= Tipo de Saldo DANIEL
Local lAglByHist	:= .F.//GetNewPar("MV_AGLHIST",.F.) .or. UPPER(ALLTRIM(FUNNAME()))$(UPPER(GetNewPar("MV_AGLPROC",""))) DANIEL
Local cCampoCtk	:= ""                           
Local nZ
Local cTpSald		:= ""
Local cCt2Conv		:= ""
Local cSrvType		:= TcSrvType()
Local nPosAFlag		:= 0
Local aCTKs			:= {}
Local cTmpValr    	:= ""
Local cCtkValr		:= ""
Local aPerCache		:= {}                                       
Local nPosPer		:=	0

DEFAULT aCTKxCT2	:= {}

DEFAULT lEndCTK	:= .F.

DbSelectArea( cAliasCTK )

If nRecCTK > 0

	dbGoto(nRecCTK) 
	nRecCTK := 0

Endif 

nOrdCTK := IndexOrd()
   
If cSrvType == "AS/400" .and. lOrdEnt
	dbSetOrder(0)
Endif

cTpSldAtu := (cAliasCTK)->CTK_TPSALD
                        
While !Eof() .and. (cAliasCTK)->CTK_SEQUEN == cSeqChave .And. nLinha < MAX_LINHA[1]
	
	If lOrdTpSld			/// QUANDO ORDEM POR TIPO DE SALDO - QUEBRA DOCUMENTO POR TIPO DE SALDO
		If (cAliasCTK)->CTK_TPSALD <> cTpSldAtu
			nLin := MAX_LINHA[1]+1		/// SETA LINHA PARA QUEBRAR DOCUMENTO POR TIPO DE SALDO
			Exit
		EndIf
	EndIf
	
	// Verifica se existe algum valor <> de 0
	lZero := .F.
	For nCont1 := 1 To __nQuantas
		If &(cAliasCTK + "->CTK_VLR"+StrZero(nCont1,2)) != 0
			lZero := .F.
			Exit
		Else
			lZero := .T.
		EndIf
	Next nCont1
	
	If !lZero .Or. ((cAliasCTK)->CTK_DC == "4" .And. ! lAglut)
		DbSelectArea( "TMP" )
		DbSetOrder(1)
		If lAglut                             			
			#IFDEF TOP
				If cSrvType <> "AS/400"
					lSomaLinha	:= .T.
					dbAppend()			 
					nVal := 0						
				Else
			#ENDIF     
			
				If AMVS[3] == "S"
					cTpSald	:= "9"
				Else
					cTpSald	:= (cAliasCTK)->CTK_TPSALD
				EndIf				
			                    			
				cSeekTMP := (cAliasCTK)->(CTK_DC+CTK_DEBITO+CTK_CREDIT+CTK_CCD+CTK_CCC+CTK_ITEMD+CTK_ITEMC+;
  					 		  CTK_CLVLDB+CTK_CLVLCR+cTpSald)
  					 		  
				If lAglByHist
					If lCTKHAGLUT
						cSeekTMP += (cAliasCTK)->CTK_HAGLUT					/// PROCURA COM O HISTORICO ORIGINAL DO CTK						
					Else
						cSeekTMP += (cAliasCTK)->CTK_HIST					/// PROCURA COM O HISTORICO ORIGINAL DO CTK
					EndIf
				Endif
				If MsSeek(cSeekTMP)
						If TMP->CT2_DC = "4"
							nVal := 0
							dbAppend()
							lSomaLinha := .T.
						Else
							lSomaLinha := .F.
						EndIf
				Else
					nVal := 0
					dbAppend()
					lSomaLinha := .T.
				EndIf
			#IFDEF TOP 
				Endif
			#ENDIF
		Else
			dbAppend()
			lSomaLinha := .T.
		EndIf
		
		cKeyCT5 := xFilial("CT5") + (cAliasCTK)->(CTK_LP+CTK_LPSEQ)		/// USA O LP E SEQUENCIA POSICIONADOS

		CT5->(MsSeek(cKeyCT5))						
		If Empty(TMP->CT2_MOEDAS)								
			TMP->CT2_MOEDAS := CT5->CT5_MOEDAS
		Endif			
		
		For nCont := 1 To Len(aCampos)
			cCampoCTK := "CTK_" + Substr(aCampos[nCont][1],5,Len(aCampos[nCont][1]))
			nPos := FieldPos(aCampos[nCont][1])
		
			If AllTrim(aCampos[nCont][1]) == "CT2_VALOR" // contabilização na moeda 01

				If !aMVS[MV_ALTLCTO]		// SE NÃO ALTERA LANÇAMENTO (IRA GERAR PRÉ SE INCONSISTENTE)
					If lAglut
						TMP->CT2_VALOR += (cAliasCTK)->CTK_VLR01
					Else
						TMP->CT2_VALOR := (cAliasCTK)->CTK_VLR01
					EndIf                                                                                					
				Else//If Left(TMP->CT2_MOEDAS,1) == "1"
					If lAglut
						TMP->CT2_VALOR += (cAliasCTK)->CTK_VLR01
					Else
						TMP->CT2_VALOR := (cAliasCTK)->CTK_VLR01
					EndIf                                                                                
				EndIf

			ElseIf Subs(aCampos[nCont][1],1,8) == "CT2_VALR" // contabilização das outras moedas

				//Verifica se existe calendario para a moeda na data do lancamento
				If (nPosPer := Ascan(aPerCache,{|x| x[1] == Subs(aCampos[nCont][1],9,2)})) == 0
					aPeriodos	:= {}//CtbPeriodos(Subs(aCampos[nCont][1],9,2),dDataLanc,dDataLanc,.F.,.F.) 														
					aadd(aPerCache,{Subs(aCampos[nCont][1],9,2),aClone(aPeriodos)})
				Else
					aPeriodos	:=	aClone(aPerCache[nPosPer,2])
				Endif


				// BOPS 131255 - RFC
				// tratamento dos campos do valor
				cTmpValr := "CT2_VALR" + Subs( aCampos[ nCont ][1] ,9 ,2 )
				cCtkValr := "CTK_VLR"  + Subs( aCampos[ nCont ][1] ,9 ,2 )

				// verifica se o campo existe antes de continuar a operacao
				// em agluns casos o campo existe no temporario mais não existe na query
				If ( TMP->( FieldPos( cTmpValr ) ) <= 0 .Or. ( cAliasCTK )->( FieldPos( cCtkValr ) ) <= 0 )
					Loop
				Endif

				If ! aMVS[MV_ALTLCTO]		// SE NÃO ALTERA LANÇAMENTO (IRA GERAR PRÉ SE INCONSISTENTE)   
					If lAglut
						TMP->( cTmpValr ) += ( cAliasCTK )->( cCtkValr )
					Else
						TMP->( cTmpValr ) := ( cAliasCTK )->( cCtkValr )
					EndIf

				ElseIf Len(aPeriodos) > 0 .And. ! Empty(aPeriodos[1][1]) .and. SubStr(TMP->CT2_MOEDAS,Val(Subs(aCampos[nCont][1],9,2)),1) == "1"

					If aPeriodos[1][4] $ "1"	//Se o calendario estiver aberto
						If lAglut
							TMP->( cTmpValr ) += ( cAliasCTK )->( cCtkValr )
						Else
							TMP->( cTmpValr ) := ( cAliasCTK )->( cCtkValr )
						EndIf
					Else
						Loop
					EndIf
				EndIf

			ElseIf Subs( aCampos[ nCont ][1], 1, 9 ) == "CT2_DTCV3" // atualização da data do CV3
				TMP->CT2_DTCV3 := (cAliasCTK)->CTK_DATA
			ElseIf Subs( aCampos[ nCont ][1], 1, 10 ) == "CT2_DEBITO" // Busca conta no cadastro de Pessoa
				If AllTrim((cAliasCTK)->CTK_DEBITO) == "PESSOA"
					TMP->CT2_DEBITO := Posicione("SA1",1,TMP->CT2_PESSOA,"A1_CTADEB")
				ElseIf (AllTrim((cAliasCTK)->CTK_DEBITO) == "CATFINANC")
					TMP->CT2_DEBITO := FindCta("D","CATFINANC")
				ElseIf (AllTrim((cAliasCTK)->CTK_DEBITO) == "BANCO")
					TMP->CT2_DEBITO := FindCta("D","BANCO")
				ElseIf Tmp->(FieldPos(aCampos[nCont][1])) > 0 .And. (cAliasCTK)->(FieldPos(cCampoCTK)) > 0
					FieldPut(nPos,(cAliasCTK)->(FieldGet(FieldPos(cCampoCTK))))
				EndIf
			ElseIf Subs( aCampos[ nCont ][1], 1, 10 ) == "CT2_CREDIT" // Busca conta no cadastro de Pessoa
				If AllTrim((cAliasCTK)->CTK_CREDIT) == "PESSOA"
					TMP->CT2_CREDIT := Posicione("SA1",1,TMP->CT2_PESSOA,"A1_CTACRED")
				ElseIf (AllTrim((cAliasCTK)->CTK_CREDIT) == "CATFINANC")
					TMP->CT2_CREDIT := FindCta("C","CATFINANC")
				ElseIf (AllTrim((cAliasCTK)->CTK_CREDIT) == "BANCO")
					TMP->CT2_CREDIT := FindCta("C","BANCO")
				ElseIf Tmp->(FieldPos(aCampos[nCont][1])) > 0 .And. (cAliasCTK)->(FieldPos(cCampoCTK)) > 0
					FieldPut(nPos,(cAliasCTK)->(FieldGet(FieldPos(cCampoCTK))))
				EndIf				
			ElseIf Tmp->(FieldPos(aCampos[nCont][1])) > 0 .And. (cAliasCTK)->(FieldPos(cCampoCTK)) > 0
				FieldPut(nPos,(cAliasCTK)->(FieldGet(FieldPos(cCampoCTK))))
			EndIf

		Next nCont
		
		If lSomaLinha
			If nLinha > 998
				cLinha := Soma1(cLinha)
				nLinha++
				TMP->CT2_LINHA 	:= cLinha
			Else
				nLinha++
				TMP->CT2_LINHA 	:= StrZero(nLinha,3)
			Endif
		EndIf
				
		/// CASO SEJA CONTABILIZACAO - CODEBASE OU AS/400
   			If Len(aFlagCTB) > 0					//// CASO SEJA FEITA CONTABILIZACAO COM CONTROLE DE TRANSACAO
			nPosAFlag := Ascan(aFlagCTB,{|x| x[6] == (cAliasCTK)->(Recno())  })
   		        If nPosAFlag > 0				/// SE TEM NO ARRAY DE FLAG DE CONTABILIZACAO REGISTRO CORRESPONDENTE
				nLenAFlag := Len(aFlagCTB)
				nAFlag := nPosAFlag			/// POSICAO INICIAL DO ARRAY CORRESPONDENTE AO LANCAMENTO
				While nAFlag <= nLenAFlag .and. aFlagCTB[nAFlag][6] == (cAliasCTK)->(Recno())
   				       	aFlagCTB[nAFlag][7] := TMP->(Recno())
					nAFlag++
				EndDo						
   					EndIf
   				EndIf
   				
		///////////////////////////////////////////////////////////////////////////////////
		/// CONTROLE DE RASTREAMENTO DOS LANCAMENTOS (SEM CTL) -> UTILIZADO NA CTBGRAVA()
		nPosAFlag := Ascan(aCTKxCT2,{|x| x[1] == TMP->(Recno())  })
		If nPosAFlag > 0
			aAdd(aCTKxCT2[nPosAFlag][2], { (cAliasCTK)->(Recno()) } )		/// ADICIONA RECNO CTK - POS 2
		Else
			aAdd(aCTKxCT2,{TMP->(Recno()), { (cAliasCTK)->(Recno()) } })
		EndIf
		///////////////////////////////////////////////////////////////////////////////////

		// Criterio de conversao
		If TMP->CT2_DC == "1" .Or. TMP->CT2_DC == "3"
			CarrCriter((cAliasCTK)->CTK_DEBITO,"1","TMP->CT2_CONVER",dDataLanc)
		EndIf
		If TMP->CT2_DC == "2" .Or. TMP->CT2_DC == "3"
			CarrCriter((cAliasCTK)->CTK_CREDIT,"2","TMP->CT2_CONVER",dDataLanc)
		EndIf
		
		If !lAglut			//Grava TMP->CT2_KEY
			TMP->CT2_KEY	:= (cAliasCTK)->CTK_KEY  
		Endif
		                                 
		// Valor nas outras moedas
		For  nCont := 2	To __nQuantas
			cMoeda := StrZero(nCont,2)
		
			If Substr(TMP->CT2_MOEDAS,nCont,1) == "1" .OR. Substr(TMP->CT2_MOEDAS,nCont,1) == "3"
				cMoeda := StrZero(nCont,2)           
				If (nPosPer := Ascan(aPerCache,{|x| x[1] == cMoeda})) == 0
					aPeriodos	:= {} //CtbPeriodos(cMoeda,dDataLanc,dDataLanc,.F.,.F.) daniel
					aadd(aPerCache,{cMoeda,aClone(aPeriodos)})
				Else
					aPeriodos	:=	aClone(aPerCache[nPosPer,2])
				Endif
				If !Empty(aPeriodos[1][1])                       										
					// Converte valores
					If &((cAliasCTK) + '->CTK_VLR'+StrZero(nCont,2)) == 0 .and. Empty(&("CT5->CT5_VLR"+StrZero(nCont,2)))
						&('TMP->CT2_VALR'+StrZero(nCont,2)) :=	CtbConv(Substr(TMP->CT2_CONVER,nCont,1),dDataLanc,cMoeda,TMP->CT2_VALOR)                                								
					EndIf	
				EndIf
			EndIf
			
			&("TMP->CT2_DTTX"+cMoeda)	:= dDataLanc
			
		Next nCont

		//Atualizar o criterio de conversao apos prencher os valores em outras moedas. 
		//Se o valor na moeda 01 estiver zerado, alterar o criterio de conversao para "5". 
		//Nas outras moedas, o criterio de conversao devera ser alterado para "4". 
		cCt2Conv := TMP->CT2_CONVER
		
		For nCont := 1 to __nQuantas
			If nCont == 1      
				If TMP->CT2_VALOR == 0 
					cCt2Conv := "5" + SubStr(cCt2Conv,2,__nQuantas)
			    Else 
			    	cCt2Conv := "1" + SubStr(cCt2Conv,2,__nQuantas) 
			    EndIf
			Else
				If !Empty(&("CT5->CT5_VLR"+StrZero(nCont,2)))
				    IF ALLTRIM(SubStr(cCt2Conv,2,__nQuantas)) == "A" .AND. ALLTRIM(SubStr(TMP->CT2_MOEDAS,nCont,1)) == "3" 
    	 					&("TMP->CT2_VALR"+StrZero(nCont,2)):= &( &("CT5->CT5_VLR"+StrZero(nCont,2)))
						cCt2Conv	:= Stuff(cCt2Conv,nCont,1,"A")
					ELSE
						cCt2Conv	:= Stuff(cCt2Conv,nCont,1,"4")
					ENDIF	
				ElseIf &("TMP->CT2_VALR"+Strzero(nCont,2)) == 0
					cCt2Conv	:= Stuff(cCt2Conv,nCont,1,"5")
				ElseIf Empty(Substr(cCt2Conv,nCont,1)) .and. !Empty(Substr(TMP->CT2_CONVER,nCont,1))
					cCt2Conv	:= Left(cCt2Conv,nCont-1)+Substr(TMP->CT2_CONVER,nCont,1)+SubStr(cCt2Conv,nCont+1,Len(cCt2Conv))
				EndIf
			EndIf
		Next	 
		
		If !Empty(cCt2Conv)		                
			// Pode ocorrer que neste momento a conta ainda esteja em branco (ver BOPS 89576). Se isso ocorrer, 
			// nao gravar no TMP o criterio de conversao. No momento que o usuario informar a conta, o sistema 
			// trara o criterio automaticamente do Plano de Contas.
			If !Empty(TMP->CT2_DEBITO) .Or. !Empty(TMP->CT2_CREDIT) 
				TMP->CT2_CONVER	:= cCt2Conv			
				cCt2Conv	:= ""
			EndIf
		EndIf											

		TMP->CT2_FLAG := .F.
		If TMP->CT2_LINHA == '001'
			cSeqLan	:= "001"
			nSeqHis	:= 1
			TMP->CT2_SEQLAN := cSeqLan
			TMP->CT2_SEQHIS := StrZero(nSeqHis,3)
		ElseIf TMP->CT2_DC == '4' .And. TMP->CT2_LINHA != '001'
			nSeqHis ++
			TMP->CT2_SEQLAN := cSeqLan
			TMP->CT2_SEQHIS := StrZero(nSeqHis,3)
		ElseIf TMP->CT2_DC != '4' .And. TMP->CT2_LINHA != '001'
			nSeqHis	:= 1
			cSeqLan := Soma1(cSeqLan)
			TMP->CT2_SEQLAN := cSeqLan
			TMP->CT2_SEQHIS := StrZero(nSeqHis,3)
		Endif
		If aMvs[MV_PRELAN] = "S"		// Grava como pre lancamento se for S = Sempre
			TMP->CT2_TPSALD := D_PRELAN
		Endif

		If cPaisLoc == 'CHI'
		    cSeqCrAnt := Iif( Type("cSeqOficNFE")="C", cSeqOficNFE, ;
		    				  Iif( Type("cSeqCorr")="C", cSeqCorr, Space(10) ) )
            	#IFDEF TOP
            	If lAglut .and. cSrvType <> "AS/400"
            		cSeqCorr := CTBSQCor( Left((cAliasCTK)->CTKLPLPSEQ,3) )            	
            	Else
            	#ENDIF
            	cSeqCorr := CTBSQCor( (cAliasCTK)->CTK_LP )            	
            #IFDEF TOP
            	Endif
            #ENDIF
            	If cSeqCrAnt > cSeqCorr
            	   cSeqCorr := cSeqCrAnt  // trata o caso do correlativo manual (digitado)
            	EndIf
            EndIf	

		//Grava Digito verificador das contas, caso o campo esteja em uso
		If Empty(TMP->CT2_DCD)
			dbSelectArea("CT1")                
			dbSetOrder(1)
			If MsSeek(xFilial("CT1")+TMP->CT2_DEBITO)
				TMP->CT2_DCD	:= CT1->CT1_DC
			EndIf
			dbSelectArea("TMP")
		EndIf
		If Empty(TMP->CT2_DCC)
			dbSelectArea("CT1")
			dbSetOrder(1)
			If MsSeek(xFilial("CT1")+TMP->CT2_CREDIT)
				TMP->CT2_DCC	:= CT1->CT1_DC
			EndIf
			dbSelectArea("TMP")		
		EndIf		

		If lAglut 													//// SE FOR AGLUTINADO
			#IFDEF TOP                                               
				If UPPER(TcGetDb()) == "AS/400" .and. lAglByHist
					If lCTKHAGLUT 
						TMP->CT2_TMPHIS := (cAliasCTK)->CTK_HAGLUT		/// GRAVA ANTES DO HISTORICO POIS PODE TER VARIAS LINHAS						
					Else
						TMP->CT2_TMPHIS := (cAliasCTK)->CTK_HIST		/// GRAVA ANTES DO HISTORICO POIS PODE TER VARIAS LINHAS
					EndIf
				Endif
			#ELSE
				If lAglByHist
					If lCTKHAGLUT 
						TMP->CT2_TMPHIS := (cAliasCTK)->CTK_HAGLUT		/// GRAVA ANTES DO HISTORICO POIS PODE TER VARIAS LINHAS						
					Else
						TMP->CT2_TMPHIS := (cAliasCTK)->CTK_HIST		/// GRAVA ANTES DO HISTORICO POIS PODE TER VARIAS LINHAS
					EndIf
				Endif
			#ENDIF								

			lGravaHist	 := .F.
			lGravaHAglut := .F.				

		Else															//// SE NÃO FOR AGLUTINADO
			If Empty(cSubLote) .and. CT5->(MsSeek(cKeyCT5))				//// SE O NUMERO DE SUB-LOTE ESTIVER EM BRANCO
				cSubLote	:= CT5->CT5_SBLOTE
			Endif
		Endif
	EndIf

	DbSelectArea( cAliasCTK )
	DbSkip()
	nLin ++
	lRet := .T.       
	
EndDo
                                 
If CTK->(Eof()) .or. (cAliasCTK)->CTK_SEQUEN <> cSeqChave
	lEndCTK := .T.	///Indica que terminou a leitura de registros do CTK para a contabilizacao.
EndIf
                                 
dbSelectArea(cAliasCTK)
dbSetOrder(nOrdCTK)
nRecCTK := Recno()
dbSelectArea("TMP")
dbSetOrder(2)
dbGoTop()
If lAglut				// Em caso de aglutinar a sequencia de lancamento
	cSeqLan := "001"	// pode ser gerado errada, portanto eh refeita
	nSeqHis := 0
	While ! Eof()
		If TMP->CT2_LINHA == '001'
			cSeqLan	:= "001"
			nSeqHis	:= 1
			TMP->CT2_SEQLAN := cSeqLan
			TMP->CT2_SEQHIS := StrZero(nSeqHis,3)
		ElseIf TMP->CT2_DC == '4' .And. TMP->CT2_LINHA != '001'
			nSeqHis ++
			TMP->CT2_SEQLAN := cSeqLan
			TMP->CT2_SEQHIS := StrZero(nSeqHis,3)
		ElseIf TMP->CT2_DC != '4' .And. TMP->CT2_LINHA != '001'
			nSeqHis	:= 1
			cSeqLan := Soma1(cSeqLan)
			TMP->CT2_SEQLAN := cSeqLan
			TMP->CT2_SEQHIS := StrZero(nSeqHis,3)
		Endif
		DbSkip()
	EndDo
Endif

RestArea(aSaveArea)

Return lRet
	
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtExibeCta³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega Criterio de Conversao - Validacao MSGETDB          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtExibeCta(cConta,cTipo)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                     ³±±
±±³          ³ ExpC2 = Tipo do Lancamento contabil                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtExibeCta(cConta,cTipo,dDataLanc)

// Carrega criterio de conversao
CarrCriter(cConta,cTipo,"TMP->CT2_CONVER",dDataLanc)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CarrCriter³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega Criterio de Conversao para campo arq temporario    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CarrCriter(cConta,cTipo,cCampo)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                     ³±±
±±³          ³ ExpC2 = Tipo do Lancamento contabil                        ³±±
±±³          ³ ExpC3 = Campo                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CarrCriter(cConta,cTipo,cCampo,dDataLanc)

Local cCriter	
Local nCont
Local aSaveArea := GetArea()
Local aPeriodos	:= {}
Local lCT1Eof

DEFAULT dDataLanc := CTOD("  /  /  ")

// Criterio de conversao
If cTipo == "1" .Or. cTipo == "3"

	cCriter := "1"	//Ref a moeda 01
	dbSelectArea( "CT1" )
	dbSetOrder(1)
	MsSeek( xFilial("CT1") + cConta )
	lCT1Eof := CT1->( EOF() )
	If .T.//SuperGetMv("MV_CRITPLN", .F., .T.) //DANIEL
		For nCont := 2	To __nQuantas
			If !Empty(dDataLanc)
				If !aMVS[MV_ALTLCTO]					/// SE NÃO ALTERA LANÇAMENTO (IRA GERAR PRÉ)
					If (FunName() == 'CTBA102' .Or.;
						 ( FunName() <> 'CTBA102' .And. ;
						 (!Empty(TMP->CT2_MOEDAS) .And. Subs(TMP->CT2_MOEDAS,nCont,1) == "1" .OR. ALLTRIM(SubStr(TMP->CT2_MOEDAS,nCont,1)) == "3" ) .Or.;
											  Empty(TMP->CT2_MOEDAS)))
						cCriter += &('CT1->CT1_CVD'+StrZero(nCont,2))
					Else
						cCriter += "5"
					EndIf
				Else
					aPeriodos	:= {} //CtbPeriodos(StrZero(nCont,2),dDataLanc,dDataLanc,.F.,.F.) daniel
					If !Empty(aPeriodos[1][1])                       						
						If aPeriodos[1][4] $ "1".And. (FunName() == 'CTBA102' .Or.;
							 ( FunName() <> 'CTBA102' .And. ;
							 (!Empty(TMP->CT2_MOEDAS) .And. Subs(TMP->CT2_MOEDAS,nCont,1) == "1" .OR. ALLTRIM(SubStr(TMP->CT2_MOEDAS,nCont,1)) == "3" ) .Or. Empty(TMP->CT2_MOEDAS)))							 			
							cCriter += &('CT1->CT1_CVD'+StrZero(nCont,2))
						Else
							cCriter += "5"
						EndIf						
					Else
						cCriter += "5"
					EndIf
				EndIf
			Else
				cCriter += &('CT1->CT1_CVD'+StrZero(nCont,2))
			EndIf
		Next nCont
	Else
		cCriter := &(cCampo)
		If Empty(cCriter)
			cCriter := CriaVar(StrTran(cCampo, "TMP", "CT2"))
		Endif
	Endif            
	If Upper(cCampo) == "TMP->CT2_CONVER"
		If Empty(&(cCampo)) .and. !lCT1Eof  //  Se o campo estiver vazio e encontrou a conta no CT1
			&(cCampo) := cCriter                                        
		EndIf
	Else
		&(cCampo) := cCriter                                        
	EndIf
	
EndIf

If cTipo == "2" .Or. cTipo == "3"
	cCriter := "1"	//Ref. a moeda 01
	dbSelectArea( "CT1" )
	dbSetOrder(1)
	MsSeek( xFilial("CT1") + cConta )
	lCT1Eof := CT1->( EOF() )
	If .T. //SuperGetMv("MV_CRITPLN", .F., .T.) DANIEL
		For nCont := 2	To __nQuantas
			If !Empty(dDataLanc)
				If !aMVS[MV_ALTLCTO]					/// SE NÃO ALTERA LANÇAMENTO (IRA GERAR PRÉ)
					If (FunName() == 'CTBA102' .Or.;
						 ( FunName() <> 'CTBA102' .And. ;
						 (!Empty(TMP->CT2_MOEDAS) .And. Subs(TMP->CT2_MOEDAS,nCont,1) == "1" .OR. ALLTRIM(SubStr(TMP->CT2_MOEDAS,nCont,1)) == "3" ) .Or. Empty(TMP->CT2_MOEDAS)))							 			
						cCriter += &('CT1->CT1_CVC'+StrZero(nCont,2))
					Else
						cCriter += "5"
					EndIf											
				Else
					aPeriodos	:= {} //CtbPeriodos(StrZero(nCont,2),dDataLanc,dDataLanc,.F.,.F.) daniel
					If !Empty(aPeriodos[1][1])                                     
						If aPeriodos[1][4] $ "1" .And. (FunName() == 'CTBA102' .Or.;
							 ( FunName() <> 'CTBA102' .And. ;
							 (!Empty(TMP->CT2_MOEDAS) .And. Subs(TMP->CT2_MOEDAS,nCont,1) == "1" .OR. ALLTRIM(SubStr(TMP->CT2_MOEDAS,nCont,1)) == "3") .Or. Empty(TMP->CT2_MOEDAS)))							 			
							cCriter += &('CT1->CT1_CVC'+StrZero(nCont,2))
						Else
							cCriter += "5"
						EndIf						
					Else
						cCriter += "5"
					EndIf
				EndIf
			Else			
				cCriter += &('CT1->CT1_CVC'+StrZero(nCont,2))
			EndIf
		Next nCont
	Else
		cCriter := &(cCampo)
		If Empty(cCriter)
			cCriter := CriaVar(StrTran(cCampo, "TMP", "CT2"))
		Endif
	Endif
	If Upper(cCampo) == "TMP->CT2_CONVER"
		If Empty(&(cCampo)) .and. !lCt1Eof  //  Se o campo estiver vazio e encontrou a conta no CT1
			&(cCampo) := cCriter                                        
		EndIf
	Else
		&(cCampo) := cCriter
	EndIf
EndIf

RestArea(aSaveArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb105Conv³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega Valores de  Conversao - Validacao MSGETDB          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb105Conv(nValor,cCriter,cMoedas)						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Valor do Lancamento Contabil                       ³±±
±±³          ³ ExpC1 = Criterio de Conversao                              ³±±
±±³          ³ ExpC2 = Moedas do Lancamento Contabil                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb105Conv(nValor,cCriter)

Local cMoeda
Local nValorConv
Local nCont
Local cCritAlt	:= ""

cCriter := Iif(Empty(cCriter),TMP->CT2_CONVER,cCriter)
nValor	:= Iif(nValor==Nil,TMP->CT2_VALOR,nValor)

// Zera valor na moeda 1 -> quando CT2_CONVER,1,1 = "2"
If Substr(cCriter,1,1) == "5" //Nao utiliza criterio de conversao
	TMP->CT2_VALOR := 0
EndIf  

//Se alterar o valor, atualiza o criterio de conversao.			
If nValor == 0
	cCritAlt	:= "5"+Subs(cCriter,2,Len(cCriter))
	TMP->CT2_CONVER	:= cCritAlt		
EndIf

For nCont := 1 To Len(cCriter)
	cMoeda := StrZero(nCont,2)
	
	If cMoeda ='01'
		Loop
	EndIf
	        
	//Se alterar a taxa de conversao, atualiza os valores		
	If Substr(cCriter,nCont,1) <> "5"	//Se utiliza taxa de conversao
		If Substr(cCriter,nCont,1) <> "4" .AND. Substr(cCriter,nCont,1) <> "A"	//Se for taxa informada, nao altero o valor na outra moeda
			If /*CtbUso("CT2_DTTX"+cMoeda) .And.*/ Substr(cCriter,nCont,1) == "9"
				nValorConv 	:= CtbConv("9",&("TMP->CT2_DTTX"+cMoeda),cMoeda,nValor)									
			Else			
				nValorConv 	:= CtbConv(Substr(cCriter,nCont,1),dDataLanc,cMoeda,nValor)
			EndIf
			&('TMP->CT2_VALR'+cMoeda) := nValorConv
		Endif
	Else
		&('TMP->CT2_VALR'+cMoeda) := 0
	EndIf
Next nCont
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb105Cta ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida conta da GetDB                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb105Cta(cConta,cTipo)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Expc1 = Conta                                              ³±±
±±³          ³ Expc2 = Tipo da conta                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTB105CTA(cConta,cTipo,nLin)

Local aSaveArea := GetArea()
Local lRet		:= .T., lCtaNil
Local lRateio	:= .F.
Local nValRat	:= 0                        
Local nTotalDeb	:= 0
Local nTotalCrd	:= 0              
Local nRecTmp	:= 0
Local cProg		:= FunName()                                               	
Local cRateio	:= ""                                                      
Local cCampo	:= ReadVar()
	
If nLin > 0
	dbSelectArea("TMP")	
	dbSetOrder(2)
	dbSeek(StrZero(nLin,3))
EndIf	

If (lCtaNil := cConta = Nil)
	cConta := &(ReadVar())
Endif

If cTipo = Nil			// Chamada externa lancamentos contabeis nao passar tipo
	dDataLanc := dDataBase()
Endif
	  
//Se nao eh rateio de conta
If !lRateio
	If cTipo == '1'
		TMP->CT2_DEBITO := cConta
	ElseIf cTipo <> Nil
		TMP->CT2_CREDIT := cConta
	Endif	
EndIf	

lRET := ValidaConta(cConta,cTipo,,,.T.)
If lRet
	If cTipo <> Nil		// Chamada externa lancamentos contabeis nao passar tipo
		If ( TMP->CT2_DC $ '1/3' .And. cTipo == "1" ) .Or. ( TMP->CT2_DC $ '2/3' .And. cTipo == "2" )		
			CTExibeCta(cConta,cTipo,dDataLanc)
			C102ExbCta(cConta)
		EndIf
		If lRet 
			If !Empty(cConta) .And. TMP->CT2_DC == '4'
				Help(" ",1,"NOCTAHIS")
				lRet := .F.				
			EndIf
		EndIf				
	Endif       
	If lRet
		lRet :=	ValidaBloq(cConta,dDataLanc,"CT1")
	EndIf		
EndIf

If lRet .And. cTipo = Nil .And. lCtaNil	// Chamada externa lancamentos contabeis nao passar tipo
	&(ReadVar()) := cConta
Endif

RestArea(aSaveArea)

Return lRET
	
	
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programaa ³C102ExbCta³Autor  ³ Simone Mie Sato		³ Data ³ 12.04.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe descricao da conta contabil na MSGETDB				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ C102ExbCta(cConta)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Conta Contabil		                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function C102ExbCta(cConta)                                                                      
                    
Local cDesc := ""       

dbSelectArea("CT1")
dbSetOrder(1)
If MsSeek(xFilial("CT1")+cConta)
	If CT1->CT1_CLASSE == "1"  .or. cDesc == Nil
		cDesc := Space(25)
	ElseIf CT1->CT1_CLASSE == "2" 
		If cConta == Nil .Or. Empty(cConta)
			cDesc := Space(25)
		Else    
			cDesc := CT1->CT1_DESC01
		EndIf   
	EndIf   
EndIf

IF Type("oDescEnt")="O"
	oDescEnt:SetText(OemToAnsi(cDesc))
	oDescEnt:Refresh()
Endif                                   

Return(.T.)	


	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CT105LINOK³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 22.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida linha do lancamento na MSGETDB                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct105LinOk()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCampo  :                                                  ³±±
±±³          ³ lEfetiva: Se .T., indica que esta executando a rotina de   ³±±
±±³          ³           Efetivacao de Lanctos.				                 ³±±
±±³          ³ aErro   : Array que recebera codigos para identificar as   ³±±
±±³          ³           inconsistencias. Sera utilizada na Efetivacao.   ³±±
±±³          ³ lTodas  : Se .T., indica que deve verificar todas as incon-³±±
±±³          ³           sistencias. Se .F., retornara na primeira incon- ³±±
±±³          ³           encontrada.                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CT105LINOK(cCampo,lEfetiva,aErro,lTodas,nOpc,nLin)
	
Local aSaveArea	:= GetArea()
Local nPosDC    := Ascan(oGetDB:aHeader,{ |x| Alltrim(x[2])=="CT2_DC"})	
Local nPosCDeb  := Ascan(oGetDB:aHeader,{ |x| Alltrim(x[2])=="CT2_DEBITO"})	
Local nPosCCre  := Ascan(oGetDB:aHeader,{ |x| Alltrim(x[2])=="CT2_CREDIT"})		
Local nPosValo  := Ascan(oGetDB:aHeader,{ |x| Alltrim(x[2])=="CT2_VALOR"})
Local nPosHist  := Ascan(oGetDB:aHeader,{ |x| Alltrim(x[2])=="CT2_HIST"})	
Local cDCD		:= " "
Local cDCC		:= " "
Local cContCCD
Local cContCCC
Local cItemD
Local cItemC
Local cCLVLD
Local cCLVLC
Local cHist		:= ""
Local cDebito  	:= ""
Local cCredito 	:= ""
Local cDC      	:= ""
Local cCriter
Local cLinha	:= ""
Local cTpSald	:= ""
Local lRet		:= .T.
Local lDigito	:= .F.
Local lOutMoed	:= .T.
Local lVlrConv	:= .F.
Local lConverte	:= .F.
//Local lCt105LOK		:= Iif(ExistBlock("CT105LOK"),.T.,.F.)

Local nOutVlr 	:= 0
Local cConver	:= ""

Local nCont
Local nValor   	:= 0
Local lRpc		:= Type("oMainWnd") <> "U"

Local nQtdMoeda

Local lCallEfet	:= FunName() == "CTBA350"

Default cCampo	:= ""
Default lEfetiva:= .F.		// Chamada a partir da Efetivacao de Lancamentos. Se .T., irá até o fim da rotina para encontrar todos os erros; por isso lRet recebera lEfetiva.
Default aErro	:= {}		// Retorna os codigos de erro para a Efetivacao, que gravará como inconsistencia
Default lTodas	:= .F.		// Se .F., indica que pode retornar na primeira inconsistencia encontrada; se .T.,
							//	devera verificar TODAS as inconsistencias 
Default nLin := 0

If nLin > 0
	dbSelectArea("TMP")	
	dbSetOrder(2)
	dbSeek(StrZero(nLin,3))
	
	TMP->CT2_DC     := oGetDB:aCols[nLin][nPosDC]					
	TMP->CT2_DEBITO := oGetDB:aCols[nLin][nPosCDeb]
	TMP->CT2_CREDIT := oGetDB:aCols[nLin][nPosCCre]
	TMP->CT2_VALOR  := oGetDB:aCols[nLin][nPosValo]
	TMP->CT2_HIST   := oGetDB:aCols[nLin][nPosHist]

EndIf	   							

cHist	:= TMP->CT2_HIST
cDebito := TMP->CT2_DEBITO
cCredito:= TMP->CT2_CREDIT
cDC     := TMP->CT2_DC
cLinha	:= TMP->CT2_LINHA
cTpSald	:= TMP->CT2_TPSALD
nValor 	:= TMP->CT2_CONVER
	
If Empty(nOpc)
	If TYPE("OPCAO") <> "U" .and. ValType(OPCAO) == "N"
		Default nOpc		:= OPCAO
	Else
		Default nOpc		:= 3
	EndIf
EndIf

If lEfetiva
	lRpc		:= .F.
	cCriter		:= Replicate( TMP->CT2_CRCONV,__nQuantas )
	nQtdMoeda	:= 1
Else
	If TMP->CT2_FLAG //.and. GetNewPar( "MV_CT105LD" , 1 ) == 1							//  Linha Deletada DANIEL
		Return .t.
	EndIf

	//	Se estiver no remote, não for CTBA101 e CTBA102, e nao permite alteração do lançamento
    If lRpc .And. !( FunName() $ "CTBA101#CTBA102" ) .And. !aMVS[MV_ALTLCTO]
    	lRpc := .T.//GetNewPar("MV_CT105MS","S") == "S"			//	S-Mostra msg; N-Não mostra msg DANIEL
	EndIf
   		cCriter		:= TMP->CT2_CONVER
	nQtdMoeda	:= __nQuantas
EndIf

If nOpc <> 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se Tipo nao foi preenchido                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( cDC )
		If lRpc
			Help(2,"FALTATPLAN",STR0073,STR0074) //"O Tipo de Lançamento está em Branco"#"Preencha o tipo de Lançamento."
		EndIf	
		cCampo := "CT2_DC"
		lRet   := lTodas
		Aadd(aErro,1)
	Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ///MSL - 16/10/06
//³VALIDACAO DE BLOQUEIOS E AMARRAÇÕES (CTG, CTO, CTP).³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ///MSL - 16/10/06	
If lRet .and. cDC <> "4"	 
	If nOpc == 3 .or. nOpc == 6 .or. nOpc == 7	/// Se for inclusão (estorno ou copia inclusive)
		For nCont := 1 to nQtdMoeda	/// Roda todas as moedas
			If lEfetiva
				cCoin4		:= TMP->CT2_MOEDLC
				nVlrLan		:= TMP->CT2_VALOR
			Else
				cCoin4 		:= alltrim(strzero(int(nCont),2))
				iF nCont == 1 	
					nVlrLan := TMP->CT2_VALOR
				EndIf								
			EndIf
                			
			If lEfetiva
				Exit
			EndIf				
		Next
		
	ElseIf nOpc == 4	/// Se for alteração

		cKeyLin 	:= ""
		For nCont := 1 to nQtdMoeda	/// Roda todas as moedas
			cCoin4 		:= alltrim(strzero(int(nCont),2))
			lValidCoin	:= .F.
			/// SE TIVER VALOR NA MOEDA VALIDA
			If nCont == 1 
				If TMP->CT2_VALOR <> 0
					lValidCoin	:= .T.
				EndIf
			Else
				If &("TMP->CT2_VALR"+cCoin4) <> 0
					lValidCoin  := .T.
				EndIf
			EndIf
						
			If lCallEfet				/// Se for chamada, pela tela de lancto na efetivação.
				lValidCoin	:= .T.
			Else
				lValidCoin	:= .F.			
				If nCont == 1	// Na moeda 01			
					If TMP->CT2_RECNO > 0
						CT2->(MsGoTo(TMP->CT2_RECNO))
						If TMP->CT2_RECNO == CT2->(Recno())
							/// Se o lançamento da moeda 01 já existe
							cKeyLin := CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_TPSALD+CT2_EMPORI+CT2_FILORI)
							If TMP->CT2_VALOR <> CT2->CT2_VALOR // e mudou o valor do lançamento
								lValidCoin := .T.
							EndIf
							
							If !lValidCoin
								If Len(CtbMudouL(,,CT2->(Recno()) )) > 0
									lValidCoin := .T.
								EndIf
							EndIf							
						Else
							// Se o lançamento da moeda 01 não existe
							If TMP->CT2_VALOR <> 0
								lValidCoin := .T.
							EndIf
						EndIf
					Else	// Se o lançamento da moeda 01 não existe
						If TMP->CT2_VALOR <> 0
							lValidCoin := .T.
						EndIf
					EndIf
				Else		// Nas moedas de conversão 0X
					nVlrLan := &("TMP->CT2_VALR"+cCoin4)
					dbSelectArea("CT2")
					dbSetOrder(1)
					If Empty(cKeyLin)
					   cKeyLin := xFilial("CT2")+DTOS(dDataLanc)+cLote+cSubLote+cDoc+cLinha+TMP->(CT2_TPSALD+CT2_EMPORI+CT2_FILORI)
					EndIf
					If dbSeek(cKeyLin+cCoin4,.F.)
					   If nVlrLan <> CT2->CT2_VALOR	
							lValidCoin := .T.
					   EndIf
					   
						If !lValidCoin
							If Len(CtbMudouL(,,CT2->(Recno()) )) > 0
								lValidCoin := .T.
							EndIf
						EndIf
					   
					Else
						If nVlrLan <> 0
							lValidCoin	:= .T.
						EnDif
					EndIf					
				EndIf 
			EndIf
		Next			
        
	ElseIf nOpc == 5	/// Se for Exclusão
		For nCont := 1 to nQtdMoeda	/// Roda todas as moedas
			cCoin4 		:= alltrim(strzero(int(nCont),2))
			If nCont == 1 	
				nVlrLan := TMP->CT2_VALOR
			EndIf				                
		Next			
	EndIf
EndIf	

If nOpc <> 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se Historico nao preenchido                         								³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If Empty( cHist )
			If lRpc
				Help(2,"CTB105HIST",STR0059,STR0060) // "O Histórico Não foi preenchido"###"Preencha o Histórico"
			EndIf
			cCampo := "CT2_HIST"
			lRet   := lTodas
			Aadd(aErro,3)
		EndIf
	EndIf                            	
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Bloco de Valida‡oes Lancamentos a Debito                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc <> 5
	If lRet
		If cDC $ "13"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CONTA CONTABIL A DEBITO                                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a conta foi preenchida                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty( cDebito )
				If lRpc
					Help(2,"FALTA DEB",STR0061,STR0062) // "A Conta de Débito não foi preenchida"###"Para esse tipo de Lançamento, é necessário preencher a Conta de Débito"
				EndIf
				cCampo := "CT2_DEBITO" 
				lRet   := lTodas
				Aadd(aErro,6)
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a conta existe e nao e sintetica                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet
				lRet:= IIF(	!lEfetiva,	ValidaConta(cDebito,"1",,,.T.,lRpc),	.T.)
				If lRet
					If FunName() <> "CTBA102"								
						lRet := ValidaBloq(cDebito,dDataLanc,"CT1",lRpc)
						If !lRet
							Aadd(aErro,7)
							lRet := lTodas
						EndIf
					EndIf
				EndIf
				If !lRet
					cCampo := "CT2_DEBITO"
				Endif
			Endif			
		Endif
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bloco de Valida‡oes Lancamentos a Credito                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If cDC $ "23"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CONTA CONTABIL A CREDITO                                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a conta foi preenchida                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty( cCredito )
				If lRpc
					Help(2,"FALTA CRD",STR0063,STR0064) // "A Conta de Crédito não foi preenchida"###"Para esse tipo de Lançamento, é necessário preencher a Conta de Crédito"
				EndIf
				cCampo := "CT2_CREDIT"
				lRet   := lTodas
				Aadd(aErro,12)
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a conta existe e nao e sintetica                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet     
				lRet := IIF(	!lEfetiva,	ValidaConta(cCredito,"2",,,.T.,lRpc),	.T.)
				If lRet          
					If FunName() <> "CTBA102"								
						lRet := ValidaBloq(cCredito,dDataLanc,"CT1",lRpc)
						If !lRet
							Aadd(aErro,7)
							lRet := lTodas
						EndIf
					EndIf
				EndIf
				If !lRet
					cCampo := "CT2_CREDIT"
				Endif
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ DIGITO DE CONTROLE - CONTA CREDITO                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet
				If lDigito
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se lan‡amento ‚ credor e digito da conta nao preenchido                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Empty( cDCC )
						If lRpc
							Help( " ", 1, "DIG-CREDIT" )
						EndIf
						lRet  := lTodas
						Aadd(aErro,13)
					ElseIf cDCC != CT1->CT1_DC
						If lRpc
							Help( " ", 1, "DIGITO" )
						EndIf
						lRet  := lTodas
						Aadd(aErro,9)
					Endif
					If !lRet
						cCampo := "CT2_DCC"
					Endif
				Endif
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CENTRO DE CUSTO - CREDITO                                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet
				If __lCusto
					If lRet
						lRet:= IIF(	!lEfetiva,	ValidaCusto(cContCCC,"2",,,.T.,lRpc),	.T.)
						If lRet
							If FunName() <> "CTBA102"										
								lRet := ValidaBloq(cContCCC,dDataLanc,"CTT",lRpc)
								If !lRet
									Aadd(aErro,7)
									lRet := lTodas
								EndIf
							EndIf
						EndIf
					Endif
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ITEM - CREDITO		                                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet
				If __lItem
					If lRet        
						lRet:= IIF(	!lEfetiva,	ValidItem(cItemC,"2",,,.T.,lRpc),	.T.)
						If lRet               
							If FunName() <> "CTBA102"							   				
								lRet := ValidaBloq(cItemC,dDataLanc,"CTD",lRpc)
								If !lRet
									Aadd(aErro,7)
									lRet := lTodas
								EndIf
							EndIf
						EndIf
					Endif
				EndIf
			EndIf
		Endif
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se as moedas foram informados corretamente ( 1=S ou 2=N )                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If lRet
		If SubStr( cCriter, 1, 1 ) = "5"
			For nCont := 2 To nQtdMoeda
				cSuf := StrZero(nCont,2)
				If SubStr( cCriter, nCont, 1 ) == "1" .and. cDC != "4" .and. &( 'TMP->CT2_VALOR'+cSuf ) > 0
					If &( 'TMP->CT2_VALOR'+cSuf ) == 0
						If lRpc
							Help(2,"SEMVALUS$",STR0067,STR0068) // "O Lançamento está sem valor"###"Preencha o valor do Lançamento"
						EndIf
						lRet  := lTodas
						Aadd(aErro,14)
					Endif
				Endif
			Next
		Endif
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validar Lancamentos com Contas Credito/Debito Iguais                                ³
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If (cDebito == cCredito) .And. cDC == "3"
			If __lCusto .And. __lItem .And. __lCLVL
				If (cContCCD == cContCCC) .And. (cItemD == cItemC) .And. ;
					(cCLVLD == cCLVLC)
					If lRpc
						Help(2,"CTAEQUA123",STR0065,STR0066) // "As Contas de Crédito e Débito são iguais"###"Preencha os campos com contas diferentes"
					EndIf
					lRet  := .F.
				EndIf
			ElseIf (__lCusto .And. __lItem)
				If (cContCCD == cContCCC) .And. (cItemD == cItemC)
					If lRpc
						Help(2,"CTAEQUA123",STR0065,STR0066) // "As Contas de Crédito e Débito são iguais"###"Preencha os campos com contas diferentes"
					EndIf
					lRet  := .F.
				EndIf
			ElseIf (__lCusto .And. __lCLVL)
				If (cContCCD == cContCCC) .And. (cCLVLD == cCLVLC)
					If lRpc
						Help(2,"CTAEQUA123",STR0065,STR0066) // "As Contas de Crédito e Débito são iguais"###"Preencha os campos com contas diferentes"
					EndIf
					lRet := .F.
				EndIf
			ElseIf ( __lItem .And. __lCLVL)
				If (cItemD == cItemC) .And. (cCLVLD == cCLVLC)
					If lRpc
						Help(2,"CTAEQUA123",STR0065,STR0066) // "As Contas de Crédito e Débito são iguais"###"Preencha os campos com contas diferentes"
					EndIf
					lRet := .F.
				EndIf
			ElseIf __lCusto
				If (cContCCD == cContCCC)
					If lRpc
						Help(2,"CTAEQUA123",STR0065,STR0066) // "As Contas de Crédito e Débito são iguais"###"Preencha os campos com contas diferentes"
					EndIf
					lRet := .F.					
				EndIf
			ElseIf __lItem
				If (cItemD == cItemC)
					If lRpc
						Help(2,"CTAEQUA123",STR0065,STR0066) // "As Contas de Crédito e Débito são iguais"###"Preencha os campos com contas diferentes"
					Endif
					lRet := .F.					
				EndIf
			ElseIf __lCLVL
				If (cCLVLD == cCLVLC)
					If lRpc
				 		Help(2,"CTAEQUA123",STR0065,STR0066) // "As Contas de Crédito e Débito são iguais"###"Preencha os campos com contas diferentes"
					EndIf
					lRet := .F.					
				EndIf
			EndIf
			If !lRet .And. lEfetiva
				Aadd(aErro,15)
				lRet := lTodas
			EndIf
		EndIf
	Endif
	
	If lRet
		
		// Valida Debito
		If cDC == "1"
			If !Empty(cDebito) .And. (Empty(cContCCD) .And. !Empty(cContCCC))
				If lRpc
					Help(" ",1,"NOCTADEB")
				EndIf
				lRet  := .F.
			EndIf
			If lRet
				If !Empty(cDebito) .And. (Empty(cItemD) .And. !Empty(cItemC))
					If lRpc
						Help(" ",1,"NOCTADEB")
					EndIf
					lRet := .F.					
				EndIf
			EndIf
			If lRet
				If !Empty(cDebito) .And. (Empty(cClVlD) .And. !Empty(cClVlC))
					If lRpc
						Help(" ",1,"NOCTADEB")
					EndIf
					lRet := .F.
				EndIf
			EndIf
			If !lRet
				cCampo := "CT2_DEBITO"
				If lEfetiva
					Aadd(aErro,16)
					lRet := lTodas
				EndIf
			Endif
		EndIf
		
		// Valida credito
		If cDC == "2" .And. lRet
			If !Empty(cCredito) .And. (Empty(cContCCC) .And. !Empty(cContCCD))
				If lRpc
					Help(" ",1,"NOCTACRD")
				EndIf
				lRet := .F.
			EndIf
			If lRet
				If !Empty(cCredito) .And. (Empty(cItemC) .And. !Empty(cItemD))
					If lRpc
						Help(" ",1,"NOCTACRD")
					Endif
					lRet := .F.
				EndIf
			EndIf
			If lRet
				If !Empty(cCredito) .And. (Empty(cClVlC) .And. !Empty(cClVlD))
					If lRpc
						Help(" ",1,"NOCTACRD")
					EndIf
					lRet := .F.
				EndIf
			EndIf
			If !lRet
				cCampo := "CT2_CREDIT"
				If lEfetiva
					Aadd(aErro,17)
					lRet := lTodas
				EndIf
			Endif
		EndIf
	EndIf
	
	If lEfetiva .And. Len( aErro ) > 0
		lRet := .F.
	EndIf
EndIf
	                       
RestArea(aSaveArea)

Return lRet


	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTB105TOK ³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 22.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida toda MSGETDB                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CT105TOk(lCT105TOK,lCT105CHK,lModified,lDigitacao)   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1    =                                                  ³±±
±±³          ³ExpL2    =                                                  ³±±
±±³          ³ExpL3    = Se alterou                                       ³±±
±±³          ³ExpL4    = Se apresenta mensagem de confirmacao             ³±±
±±³          ³aTotRdpe = Array com os totais de rodape                    ³±±
±±³          ³nTotInf  = Valor informado no total do documento            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CT105TOk(lCT105TOK,lCT105CHK,lModified,lConfirma,aTotRdpe,nTotInf,nOpc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis.                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSaveArea		:= GetArea()
Local lRet			:= .T.
Local uTot 			:= {}
Local nValDeb		:= 0
Local nValCrd		:= 0
Local aDebCrd		:= {}
Local nPosTPSLD		:= 1
Local nxI           := 0
DEFAULT lConfirma 	:= .T.

dbSelectArea("TMP")
dbGoTop()
While ( !EoF() )
	If !CT105LINOK(,,,,nOpc,Val(TMP->CT2_LINHA))	// Valida a Linha do Lan‡amento 
		lRet	:= .F.
		Exit
	EndIf
	TMP->(dbSkip())
EndDo

If lRet
	uTot := CtbTotMov(.T.)
EndIf

If Empty(nOpc)
	If Type("OPCAO") <> "U" .and. ValType(OPCAO) == "N"
		DEFAULT nOpc		:= OPCAO
	Else
		DEFAULT nOpc		:= 3		
	EnDiF
EndIf

If lRet .And. nOpc <> 5				///Se exclusão não entra
	If ValType(uTot) = "L"
		lRet := uTot
	Else
		nValDeb := uTot[1][2]
		nValCrd := uTot[1][3]
	Endif
	
	If lRet
		If Empty(cSubLote)
			MsgAlert(STR0018)	//"O Sublote nao pode ficar em branco. Favor preenche-lo."
			lRet	:= .F.
		EndIf
	Endif
EndIf

If lRet .And. nOpc == 5			///Se for exclusão
	If !CtbVldLP(dDataLanc,cLote,cSubLote,cDoc,nOpc) .or. !CtbTmpBloq(dDataLanc,cLote,cSubLote,cDoc,nOpc) .or. !Ctb102Alert()
		lRet := .F.
	EndIf
EnDif

If nOpc <> 5				///Se exclusão não entra
	If lRet
		IF NoRound(Round(nValDeb,3)) != NoRound(Round(nValCrd,3))
			If aMvs[MV_CONTSB] = Nil
				aMvs[MV_CONTSB] 	:= .T.
				aMvs[MV_CONTBAT] 	:= .F.
			Endif
			If aMvs[MV_CONTSB]
				If aMvs[MV_CONTBAT]		// So grava quando DOC batido
					If lConfirma
						Help(" ",1,"DOCNOBAT")
					Endif
					lRet := .F.
				Else
					If !lCT105TOK
						If lConfirma
							lRet := MsgYesNo(OemToAnsi(STR0010),OemToAnsi(STR0011))   //"D‚bito e Cr‚dito n„o conferem !, Aceita Lan‡amento "###"Aten‡„o"
						Else
							lRet := .F.
						Endif
					Else
					Endif
					If lRet .And. aMvs[MV_PRELAN] = "D"
						__PreLan := .T.	// Caso MV_PRELAN estiver indicado para
					Endif					// Documentos inconsistentes
				EndIf
			EndIf
		EndIf
	EndIf
	
	If lRet //.and. GetNewPar("MV_CONTSLD","S") == "S" DANIEL
		dbSelectArea("TMP")
		nRecTMP := TMP->(Recno())
		dbGoTop()
		While TMP->(!Eof())
			If !TMP->CT2_FLAG .and. TMP->CT2_DC <> "4"	/// SE NÃO ESTIVER DELETADO E NAO FOR HIST.
				If TMP->CT2_DC$"13"
					nVLRDEB	:= TMP->CT2_VALOR
				Else
					nVLRDEB	:= 0				
				Endif
				If TMP->CT2_DC$"23"
					nVLRCRD	:= TMP->CT2_VALOR
				Else
					nVLRCRD	:= 0
				Endif
				nPosTPSLD := Ascan(aDebCrd,{|x| x[1] == TMP->CT2_TPSALD})
				If nPosTpSLD > 0
					aDebCrd[nPosTpSLD][2] := aDebCrd[nPosTpSLD][2] + nVLRDEB
					aDebCrd[nPosTpSLD][3] := aDebCrd[nPosTpSLD][3] + nVLRCRD
				Else
					aAdd(aDebCrd,{TMP->CT2_TPSALD,nVLRDEB,nVLRCRD})
				Endif
			Endif
			TMP->(dbSkip())
		EndDo
		TMP->(MsGoTo(nRecTMP))

		If !lRet
			If aMvs[MV_CONTSB] = Nil
				aMvs[MV_CONTSB] 	:= .T.
				aMvs[MV_CONTBAT] 	:= .F.
			Endif
			If aMvs[MV_CONTSB]
				If aMvs[MV_CONTBAT]		// So grava quando DOC batido
					If lConfirma
						Help(" ",1,"DOCNOBAT")
					Endif
					lRet := .F.
				Else   

					If lRet .And. aMvs[MV_PRELAN] = "D"
						__PreLan := .T.	// Caso MV_PRELAN estiver indicado para
					Endif					// Documentos inconsistentes
				EndIf
			Else
				lRet := .T.
			EndIf
		EndIf
	Endif
			
	If FunName() == "CTBA102" // No caso de lancamento manual, DEVE sempre manipular a getdados
		aMVS[MV_ALTLCTO] := .T.
	EndIf	            
	
	If ! lRet .And. ! aMVS[MV_ALTLCTO]		// Caso lancamento invalido mas nao poder
		__PreLan := .T.						// alterar, retorno verdadeiro para gravar
		Return .T.							// como pre-lancamento
	Endif									
EndIf

RestArea(aSaveArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTBTotMov ³ Autor ³ Simone Mie Sato       ³ Data ³ 06.04.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Soma o valor do temporario de digitacao (Baseado no CTK)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbTotMov()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³aTotMov                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBTotMov(lTudoOk)

Local aSaveArea	:= GetArea()
Local aTotMov 	:= {{0,0,0}}
Local lPartDob 	:= .T.
Local nRecTmp	:= 0

DEFAULT lTudoOk := .F.

If aMvs[MV_SOMA] = Nil	 //Determina se o lancam. tipo 3 ira ser somado 1 ou 2 vezes
	aMvs[MV_SOMA] := 1 //GetMv("MV_SOMA") DANIEL
Endif

dbSelectArea("TMP")
nRecTmp	:= Recno()	
DbGoTop()
While ! Eof()
	If CT2_FLAG		// Nao le lancamentos deletados
		DbSkip()
		Loop
	Endif

	If CT2_DC == '3' .OR. CT2_DC == '1'
		aTotMov[1][2] += CT2_VALOR		 		// Valor a Debito
	Endif
	If CT2_DC == '3' .OR. CT2_DC == '2'
		aTotMov[1][3] += CT2_VALOR				// Valor a Credito
	Endif

	//Se o tipo do lancamento e 3, verifica o parametro MV_SOMA:caso seja 1, soma 1 vez
	//Se for igual a 2, soma 2 vezes no valor digitado.
	If CT2_DC == '3'
		lPartDob := .T.
	Endif
	If lPartDob
		If aMvs[MV_SOMA] == 1
			aTotMov[1][1]+= CT2_VALOR
		Elseif aMvs[MV_SOMA] == 2
			aTotMov[1][1]+= (CT2_VALOR * 2)
		EndIf
	Else
		aTotMov[1][1]+= CT2_VALOR
	Endif
	dbSkip()
EndDo

dbSelectArea("TMP")
dbGoto(nRecTmp)	
RestArea(aSaveArea)

Return aTotMov

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CT105ATRDP³ Autor ³ Simone Mie Sato       ³ Data ³ 28.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualizacao do Rodape, quando altera lote, data ou doc.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct105AtRdp(dDataLanc,cLote,cSubLote,cDoc,aTotais,aTotRdPe)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.		                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = data do lancamento                                 ³±±
±±³          ³ ExpC1 = Lote                                               ³±±
±±³          ³ ExpC2 = SubLote                                            ³±±
±±³          ³ ExpC3 = Documento                                          ³±±
±±³          ³ ExpA1 = Array com os totais                                ³±±
±±³          ³ ExpA2 = Array com os totais do rodape                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct105AtRdp(dDataLanc,cLote,cSubLote,cDoc,aTotais,aTotRdPe)

Local aSaveArea := GetArea()
Local lRet 		:= .T.

aTotais         := Ctb050Tot(dDataLanc,cLote,cSubLote,cDoc)
aTotRdPe[2]		:= CTBTotMov()[1]

aTotRdPe[1][2] := aTotRdPe[2][2]
aTotRdPe[1][3] := aTotRdPe[2][3]
aTotRdPe[1][1] := aTotRdPe[2][1]

//Atualiza o rodape (refresh)
ctb050ImpT()

RestArea(aSaveArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTB105Rpc ³ Autor ³ Simone Mie Sato       ³ Data ³ 22.08.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida toda MSGETDB                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTB105RPC(lCT105TOK,lCT105CHK,lModified,lDigitacao)   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1    =                                                  ³±±
±±³          ³ExpL2    =                                                  ³±±
±±³          ³ExpL3    = Se alterou                                       ³±±
±±³          ³ExpL4    = Se apresenta mensagem de confirmacao             ³±±
±±³          ³aTotRdpe = Array com os totais de rodape                    ³±±
±±³          ³nTotInf  = Valor informado no total do documento            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTB105Rpc(lDigita)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis.                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSaveArea		:= GetArea()
Local lRet			:= .T.
Local lCusto		:= .F. //CtbMovSaldo("CTT") DANIEL
Local lItem 		:= .F. //CtbMovSaldo("CTD") DANIEL
Local lClVl 		:= .F. //CtbMovSaldo("CTH") DANIEL
Local lHelp			:= lDigita	
	
//Verificar se as contas existem
dbSelectArea("TMP")
dbGotop()	

While TMP->(!Eof())
	If TMP->CT2_FLAG		// Nao le lancamentos deletados
		TMP->(DbSkip())
		Loop
	Endif
		
	If TMP->CT2_DC $ "13"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CONTA CONTABIL A DEBITO                                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a conta foi preenchida                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty( TMP->CT2_DEBITO )
			lRet := .F.
		Endif           
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a conta existe e nao e sintetica                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			lRet:= ValidaConta(TMP->CT2_DEBITO,"1",,,.T.,.F.,lHelp)
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CENTRO DE CUSTO - DEBITO                                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			If lCusto
				lRet:= ValidaCusto(TMP->CT2_CCD,"1",,,.T.,.F.,lHelp)
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ITEM - DEBITO 		                                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			If lItem
				lRet:= ValidItem(TMP->CT2_ITEMD,"1",,,.T.,.F.,lHelp)
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CLASSE VALOR - DEBITO 		                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			If lCLVL
				lRet:= ValidaCLVL(TMP->CT2_CLVLDB,"1",,,.T.,.F.,lHelp)
			EndIf
		EndIf
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bloco de Valida‡oes Lancamentos a Credito                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If TMP->CT2_DC $ "23"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CONTA CONTABIL A CREDITO                                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a conta foi preenchida                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty( TMP->CT2_CREDIT )
				lRet := .F.
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a conta existe e nao e sintetica                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet
				lRet := ValidaConta(TMP->CT2_CREDIT,"2",,,.T.,.F.,lHelp)
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CENTRO DE CUSTO - CREDITO                                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet
				If lCusto
					lRet:= ValidaCusto(TMP->CT2_CCC,"2",,,.T.,.F.,lHelp)
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ITEM - CREDITO		                                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet
				If lItem
					lRet:= ValidItem(TMP->CT2_ITEMC,"2",,,.T.,.F.,lHelp)
				EndIf
			EndIf                    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CLASSE VALOR - CREDITO		                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet
				If lCLVL
					lRet:= ValidaCLVL(TMP->CT2_CLVLCR,"2",,,.T.,.F.,lHelp)
				EndIf
			EndIf
	
		EndIf	
	EndIf
	If !lRet 
		__PreLan := .T.						
		Return .F.							
	Endif												
	TMP->(dbSkip())
EndDo
	
	
RestArea(aSaveArea)
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT105SDEL ºAutor  ³Marcos S. Lobo      º Data ³  04/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa a deleção de todas as linhas da tela de lancamentos º±±
±±º          ³contabeis (lancamento automatico).                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT105SDEL(nOpc)
Local lRet := .F.

If ValType(nOpc) <> "N" .or. nOpc == 2
	Return(lRet)
Endif

If MsgYesNo(STR0017)///"Deseja realmente deletar todas as linhas ?"
	dbSelectArea("TMP")
	dbGoTop()
	While !Eof()
		CT102DEL(nOpc)
		TMP->CT2_FLAG := .T.
		TMP->(dbSkip())
	EndDo
	dbSelectArea("TMP")
	dbGoTop()
	lRet := .T.
Endif
	
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTB105Flt ³ Autor ³ Cristiano Denardi     ³ Data ³ 28.02.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca inconsistencias na GetDB e posiciona cursor          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CTBA105                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTB105Flt(oGetDb,lAvan)

Local nColPos 	:= oGetDb:oBrowse:nColPos
Local nRowPos	:= oGetDb:oBrowse:nAt
Local nMaxPos	:= oGetDb:oBrowse:nLen   
Local cCampo 	:=	""                                       
Local nLimite	:= 0
Local nSkip		:= 0
Local cMsg		:= ""

Default lAvan	:= .T.

nSkip	:= If(lAvan,1      ,-1)
nLimite := If(lAvan,nMaxPos, 1)

While ( lOk := CT105LINOK(@cCampo) )
	If ( oGetDb:oBrowse:nAt == nLimite )
		Exit
	Endif
	oGetDb:oBrowse:SKIP( nSkip )     
	oGetDb:oBrowse:Refresh()
Enddo

If lOk
	oGetDb:GoTo(nRowPos)	
	cMsg := STR0022 + If( lAvan, STR0023, STR0024 ) //"Nenhuma inconsistencia "###"abaixo"###"acima"
	MsgInfo( cMsg )
Else
	nColPos	:=	Ascan(aHeader,{|x| alltrim(x[2])==cCampo})
	If nColPos > 0
		oGetDb:oBrowse:nColPos := nColPos
	Endif
Endif
oGetDb:oBrowse:Refresh()

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbMudouL ºAutor  ³Marcos S. Lobo      º Data ³  10/17/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se houve alteracao nas caracteristicas do lancto.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP - Validacoes CTBA101, CTBA102, CTBA105 e CTBA350       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbMudouL(aNewCont,aOldCont,nRecOld)

/// SE HOUVEREM VARIAS MOEDAS CHAMAR UMA VEZ PARA CADA MOEDA (nRecOld muda)

Local aAreaOri		:= GetArea()
Local aAreaCT2		:= CT2->(GetArea())

Local aMudou		:= {}		///Retorno: Array com os campos alterados (se houver)

Local nField		:= 1
Local nCoin			:= 2

DEFAULT aNewCont	:= {}		///Conteudos Novos/Alterados
DEFAULT aOldCont	:= {}		///Conteudos Antigos/Originais
DEFAULT nRecOld		:= 0		///Numero do Registro Original no CT2 (presume-se TMP posicionado)

aCampos := {"CT2_DC",;
			"CT2_DEBITO","CT2_CREDIT",;
			"CT2_CCD","CT2_CCC",;
			"CT2_ITEMD","CT2_ITEMC",;
			"CT2_CLVLDB","CT2_CLVLCR",;
			"CT2_TPSALD"}

/// TENTA OBTER CONTEUDOS NOVOS PELO TMP POSICIONADO.
If Len(aNewCont) <= 0
	If Select("TMP") > 0
		For nField := 1 to Len(aCampos)
			aAdd( aNewCont, &("TMP->"+aCampos[nField]) )
		Next	
	EndIf
EndIf

/// TENTA OBTER CONTEUDOS ANTIGOS PELO CT2 POSICIONADO.
If Len(aOldCont) <= 0			/// SE NAO VIEREM POR PARAMETRO DA FUNCAO
	If nRecOld > 0				/// VERIFICA SE PASSOU O RECNO() DO CT2 DE ORIGEM/ANTIGO
		CT2->(MsGoTo(nRecOld))
		If CT2->(Recno()) == nRecOld
			For nField := 1 to Len(aCampos)
				aAdd( aOldCont, &("CT2->"+aCampos[nField]) )
			Next
		EndIf
	ElseIf CT2->(!Eof())		/// SE NAO PASSOU ASSUME CT2 POSICIONADO.
		For nField := 1 to Len(aCampos)
			aAdd( aOldCont, &("CT2->"+aCampos[nField]) )
		Next	
	EndIf
EndIf
    
/// VERIFICA SE EXISTEM DIFERENÇAS ENTRE OS CONTEUDOS NOVOS E OS ANTIGOS
For nField := 1 to Len(aCampos)
	If Len(aNewCont) < nField .or. Len(aOldCont) < nField
		Exit
	EndIf

	///VERIFICA SE HOUVE MUDANCA
	If ValType(aNewCont[nField]) <> ValType(aOldCont[nField])
		aAdd(aMudou,aCampos[nField])
	Else
		If aNewCont[nField] <> aOldCont[nField]
			aAdd(aMudou,aCampos[nField])
		EndIf
	EndIf
Next

RestArea(aAreaCT2)
RestArea(aAreaOri)

Return aMudou

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³01/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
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
/*
Static Function MenuDef()
Local aRotina :=	{	{ "aRotina Falso", "AxPesq",		0, 1 },;
{ "aRotina Falso", "AxVisual",	0, 2 },;
{ "aRotina Falso", "AxInclui",	0, 3 },;
{ "aRotina Falso", "AxAltera",	0, 4 }}
Return(aRotina)
*/




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ValidaCont³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Conta Contabil no Lcto Contabil                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta contabil                                     ³±±
±±³          ³ ExpC2 = Tipo do Lancamento                                 ³±±
±±³          ³ ExpO1 = Objeto Descricao da conta debito                   ³±±
±±³          ³ ExpO2 = Objeto Descricao da conta credito                  ³±±
±±³          ³ ExpL1 = Indicador se esta validacao partira da Getdados    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValidaConta(cConta,cTipo,oDescDeb,oDescCrd,lGetDados,lHelp)

Local aSaveArea:= GetArea()
Local lRet		:= .T.

DEFAULT	lHelp	:= .T.

lGetDados 		:= Iif(Empty(lGetdados),.f.,lGetDados)

dbSelectArea("CT1")
dbSetOrder(1)

If !Empty(cConta)
	dbSelectArea("CT1")
	dbSetOrder(1)
	If !dbSeek(xFilial("CT1")+cConta)
		If lHelp
			Help(2,"NOCONTAC",STR0071,STR0072) // "A Conta inserida não foi localizada"### Insira um conta existente"
		EndIf
		lRet := .F.
	EndIf
	If lRet 
		If CT1->CT1_CLASSE != "2"				// Analitica
			If lHelp
				Help(2,"NOCLASSE",STR0069,STR0070) // "A Conta inserida é sintética"### Insira um conta analítica"
			EndIf
			lRet := .F.
		EndIf
	EndIf
EndIf

If !lGetDados
	If cTipo == "1"
		CtbExibe(cConta,"1",@oDescDeb,,lRet)
	ElseIf cTipo == "2"
		CtbExibe(cConta,"2",,@oDescCrd,lRet)
	EndIf
EndIf

RestArea(aSaveArea)

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtbExibe  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe descricao da Conta no Lcto Contabil                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbExibe(cConta,cTipo,oDescDeb,oDescCrd,lRet)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. 		                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico 	                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta contabil                                     ³±±
±±³          ³ ExpC2 = Tipo do Lancamento                                 ³±±
±±³          ³ ExpO1 = Objeto Descricao Conta Debito                      ³±±
±±³          ³ ExpO2 = Objeto Descricao Conta Credito                     ³±±
±±³          ³ ExpL1 = .T. -> Descricao da Conta / .F.-> Space(nTamConta) ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBExibe(cConta,cTipo,oDescDeb,oDescCrd,lRet)

Local cDesc := CriaVar("CT1_DESC01")
Local nTam	:= Len(cDesc)

If !Empty(cConta) .And. lRet
	cDesc := CT1->CT1_DESC01
Else
	cDesc := Space(nTam)
EndIf

If cTipo == "1"
	oDescDeb:SetText(OemToAnsi(cDesc))
ElseIf cTipo == "2"
	oDescCrd:SetText(OemToAnsi(cDesc))
EndIf	

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ValidaBloq³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 07.03.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se Entidade Contabil esta bloqueada pela data       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidaBloq(cEntidade,dDAta,cAlias)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Entidade                                           ³±±
±±³          ³ ExpD1 = Data                                               ³±±
±±³          ³ ExpC2 = Alias                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValidaBloq(cEntidade,dData,cAlias,lHelp)

Local aSaveArea:= GetArea()
Local lRet		:= .T.
DEFAULT lHelp := .T.

If !Empty(cEntidade)
	dbSelectArea(cAlias)
	dbSetOrder(1)
	If MsSeek(xFilial(cAlias)+cEntidade)
		If &(cAlias+"_BLOQ") == "1"
			If (!Empty(&(cAlias+"_DTBLINI")) .And. !Empty(&(cAlias+"_DTBLINI")))
				If DTOS(dData) >= DTOS(&(cAlias+"_DTBLINI")) .And.;
					DTOS(dData) <= DTOS(&(cAlias+"_DTBLFIM"))
					// Data do lancamento entre os limites da data de bloqueio
					If lHelp
						Help( " " , 1 , "CTA_DTBLOQ" ,, cAlias + " :" + cEntidade ,3,0)
					EndIf
					lRet := .F.
				EndIf	
			Else
				If lHelp
					Help( " " , 1 , "CTA_BLOQ" ,, cAlias + " :" + cEntidade ,3,0)
				EndIf
				lRet := .F.				
			EndIf
		EndIf

		If lRet 
			If DTOS(dData) < DTOS(&(cAlias+"_DTEXIS"))
				// Data do lancamento menor do que a data de existencia da conta
				If lHelp
					Help("  ", 1, "CTA_DTEXIS")
				EndIf
				lRet := .F.
			EndIf							
					
		EndIf	
	EndIf
EndIf

RestArea(aSaveArea)

Return lRet            



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTBGrava  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava dados da MSGETDB para CT2 - CTBA102 / CTBA105        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTBGrava(nOpc,dDataLanc,cLote,cSubLote,cDoc,lAglut,cSequenc,³±±
±±³          ³lCusto,lItem,lCLVL,nTotInf,cProg)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao do Menu (Inclusao)                           ³±±
±±³          ³ ExpD1 = Data do Lancamento                                 ³±±
±±³          ³ ExpC1 = Numero do Lote                                     ³±±
±±³          ³ ExpC2 = Numero do documento                                ³±±
±±³          ³ ExpL1 = Aglutina?                                          ³±±
±±³          ³ ExpC3 = Sequenciador                                       ³±±
±±³          ³ ExpL2 = Grava C.custo?                                     ³±±
±±³          ³ ExpL3 = Grava Item?                                        ³±±
±±³          ³ ExpL4 = Grava Classe de valor?                             ³±±
±±³          ³ ExpN2 = Valor Tota Informado                               ³±±
±±³          ³ ExpC4 = Nome do programa que chamou a funcao               ³±±
±±³          ³ ExpC5 = Indica o tipo de gravacao do pre-lancamento        ³±±
±±³          ³ dReproc = Parametro que indica que lancamentos nao atualiza³±±
±±³          ³           saldos e apos gravacao executa reprocessamento   ³±±
±±³          ³ cEmpOri                                                    ³±±
±±³          ³ cFilOri                                                    ³±±
±±³          ³ aFlagCTB                                                   ³±±
±±³          ³ cCTKxCT2                                                   ³±±
±±³          ³ aTpSaldo = Array para armazenar os tipos de saldos gerados ³±±
±±³          ³            no lancamento contabil                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Manutenção³ Renato - 06/12/2007                                        ³±±
±±³          ³        Foi movido o controle de semaforo para a ctbgrava p/³±±
±±³          ³        garantir que a rotina passe pelo desbloqueio do     ³±±
±±³          ³        semaforo                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBGrava(nOpc,dDatalanc,cLote,cSubLote,cDoc,lAglut,cSequenc,lCusto,lItem,lCLVL,nTotInf,cProg,cPreLcto,dReproc,cEmpOri,cFilOri,aFlagCTB,aCTKxCT2,aTpSaldo,cModoClr,CTF_LOCK)
Local lRet 		:= .T.
Local cSemaforo	:= 'ON' // controle do semaforo - OFF(bloqueia os outros processos

DEFAULT cProg 		:= Alltrim( FunName() )
DEFAULT cModoClr	:= "1" //Alltrim( GetNewPar( "MV_CTBAPLA" , "1" ))	//"1"=Inativo,"2"=Pergunta,"3"=Automatico c/Alertas,"4"=Automático sem alertas

// executa o processamento de gravação do registro do CTB
lRet := Processa({||AuxCtbGrava(nOpc,dDatalanc,cLote,cSubLote,cDoc,lAglut,cSequenc,lCusto,lItem,lCLVL,nTotInf,cProg,cPreLcto,dReproc,cEmpOri,cFilOri,@aFlagCTB,@aCTKxCT2,@aTpSaldo,cModoClr,@CTF_LOCK) } )

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb105CC  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Centro de Custo da GetDB                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTB105CC(cCusto,cTipo)									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Centro de Custo                                    ³±±
±±³          ³ ExpC2 = Tipo do centro do custo                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTB105CC(cCusto,cTipo)

Local aSaveArea := GetArea()
Local lRet	:= .T., lCusNil

If (lCusNil := cCusto = Nil)
	cCusto := &(ReadVar())
Endif

If ! CtbInUse()				// Compatilizacao para usar tambem com SigaCon
	Return ExistCpo("SI3",cCusto)	// Nao utilizo ValidaCusto por ser recursiva
Endif

If cTipo = Nil			// Chamada externa lancamentos contabeis nao passar tipo
	dDataLanc := dDataBase()
Endif

ConvCusto(@cCusto)

If cTipo == '1'
	TMP->CT2_CCD := cCusto
ElseIf cTipo <> Nil		// Chamada externa lancamentos contabeis nao passar tipo
	TMP->CT2_CCC := cCusto	
Endif

 	lRET := ValidaCusto(cCusto,cTipo,,,.T.)
If lRet
	lRet := ValidaBloq(cCusto,dDataLanc,"CTT")
	If cTipo <> Nil // Chamada externa lancamentos contabeis nao passar tipo
		C102ExbCC(cCusto)
	Endif
EndIf

If lRet .And. cTipo = Nil .And. lCusNil		// Chamada externa lancamentos contabeis nao passar tipo
	&(ReadVar()) := cCusto
Endif

RestArea(aSaveArea)

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb105ITEM³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Item Contabil da GetDB                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb105item(cItem,ctipo)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Item Contabil                                      ³±±
±±³          ³ ExpC2 = Tipo do Item contabil                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTB105Item(cItem,cTipo)

Local aSaveArea := GetArea()
Local lRet	:= .T., lItNil

If (lItNil := cItem = Nil)
	cItem := &(ReadVar())
Endif
	
If ! CtbInUse()				// Compatilizacao para usar tambem com SigaCon
	Return ExistCpo("SID",cItem)	// Nao utilizo ValidaCusto por ser recursiva
Endif

If cTipo = Nil			// Chamada externa lancamentos contabeis nao passar tipo
	dDataLanc := dDataBase()
Endif

ConvItem(@cItem)

If cTipo == '1'
	TMP->CT2_ITEMD := cItem
ElseIf cTipo <> Nil		// Chamada externa lancamentos contabeis nao passar tipo
	TMP->CT2_ITEMC := cItem
Endif

lRet := ValidItem(cItem,cTipo,,,.T.)
If lRet
	lRet := ValidaBloq(cItem,dDataLanc,"CTD")
	If cTipo <> Nil			// Chamada externa lancamentos contabeis nao passar tipo
		C102ExbIt(cItem)
	Endif
EndIf

If lRet .And. cTipo = Nil .And. lItNil	// Chamada externa lancamentos contabeis nao passar tipo
	&(ReadVar()) := cItem
Endif

RestArea(aSaveArea)

Return lRET



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb105CLVL³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Classe de Valor da GetDB                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb105Clvl(cClVl,cTipo)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = classe de valor                                    ³±±
±±³          ³ ExpC2 = Tipo da classe de valor                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTB105CLVL(cClvl,cTipo)

Local aSaveArea := GetArea()
Local lRet	:= .T., lClNil

If (lClNil := cClVl = Nil)
	cClVl := &(ReadVar())
Endif

If cTipo = Nil			// Chamada externa lancamentos contabeis nao passar tipo
	dDataLanc := dDataBase()
Endif

ConvCLVL(@cClvl)

If cTipo == '1'
	TMP->CT2_CLVLDB := cClvl
ElseIf cTipo <> Nil		// Chamada externa lancamentos contabeis nao passar tipo
	TMP->CT2_CLVLCR := cClvl
Endif

lRET := ValidaCLVL(cCLVL,cTipo,,,.T.)

If lRet
	lRet :=	ValidaBloq(cCLVL,dDataLanc,"CTH")
	If cTipo <> Nil			// Chamada externa lancamentos contabeis nao passar tipo
		C102ExbCV(cClvl)
	Endif
EndIf

If lRet .And. cTipo = Nil .And. lClNil	// Chamada externa lancamentos contabeis nao passar tipo
	&(ReadVar()) := cClVl
Endif

RestArea(aSaveArea)

Return lRET



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³AuxCTBGrava ³ Autor ³ Daniel A.M.Moreira  ³ Data ³ 22.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função de gravação disparado do CTBGRAVA                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AuxCtbGrava(nOpc,dDatalanc,cLote,cSubLote,cDoc,lAglut,cSequenc,lCusto,lItem,lCLVL,nTotInf,cProg,cPreLcto,dReproc,cEmpOri,cFilOri,aFlagCTB,aCTKxCT2,aTpSaldo,cModoClr,CTF_LOCK)

Local nCont
Local cSeqLan		:= "000"
Local nSeqHis		:= 1
Local nValor		:= 0
Local nValorAnt 	:= 0
Local nOpcAlt		:= nOpc   
Local nContMoeda	:= 0
//Verifica se os saldos basicos serao atualizados no momento da gravacao do lancamento
//contabil ou se sera gravado via rotina de atualizacao de saldos compostos(CTBA360).
Local lAtSldBase	:= .F. //Iif(GetMv("MV_ATUSAL")== "S",.T.,.F.) //DANIEL
//A variavel lReproc, sera utilizada na gravacao de saldos. Caso nao seja para atualizar
//os saldos no momento da grav. dos lanc. contab., ira atualizar o saldo somente da DATA. 
//Analogo ao Reprocessamento.
Local lReproc		:= Iif(lAtSldBase,.F.,.T.)
Local nMoedas		:= __nQuantas
Local cSeqLan01		:= ""													//// _SEQLAN (Sequencia de Lanc) do registro deletado
Local cSeqHis01		:= ""													//// _SEQHIS (Sequencia de Hist) do registro deletado
Local cTpLan01		:= ""													//// _DC (Tipo do Lancamento) do registro deletado
Local cMoedaDel		:= Replicate("2",nMoedas)								//// PARA CONTROLAR SE TODAS AS MOEDAS FORAM DELETADOS
Local __Ct105Sld	// Ponto de entrada que indica se atualiza saldos
Local cAliasAnt		:= ""
Local nRecnoAnt		:= 0
Local nRecnoTMP		:= 0       
Local nOrderAnt		:= 0
Local nOrderTMP		:= 0
Local lInclui		:= .T.
Local lOutrMoeda       
Local aAtuSaldos	:= {}
Local aTravas		:= {}  
Local lFirstLn 		:= .T.
Local lAtuSldCT7	:= .T.
Local lAtuSldCT3	:= .T.
Local lAtuSldCT4	:= .T.
Local lAtuSldCTI	:= .T.
Local lAltTpSld		:= .F.
Local lPodeGrv		:= .F.			/// INDICA SE PODE PROCEDER COM A GRAVAÇÃO / NÃO (TRATAMENTO NA MULTLOCK)
Local lPartDob		:= .F.
Local cTpSldAnt		:= ""
Local cChave		:= ""
Local cCTFLINHA		:= ""
Local lPriVez		:=.T.
Local aResult 		:= {}
Local nSoma  		:= 1
Local lTRBProc		:= .T.
Local lCTB150		:= .F.
Local lCTB153		:= .F.
Local aRecTmp       := {}
Local nPosAFlag
Local nx, ny

Local nXRecCT2 		:= 0
Local cXMoedLC 		:= ""
Local cXTPSald 		:= ""
Local dXDtCT2  		:= ctod("")

Local nLenAFlag		:= 0
Local nRecTMP		:= 0

Local lTemACTK		:= .F.
Local nPosATMP		:= 0
Local nPosACTK		:= 0
Local lCTKRECDES 	:= .F.
Local nOpcProc   	:= nOpc
Local lPodeExc		:= .T.

Local lIntegraPre	:= .F.
Local lAgruSld		:= .f.//__lAgruSld daniel
Local cOldAlias
Local cQuery   		:= ""
Local nFKinUse

DEFAULT aFlagCTB 	:= {}
DEFAULT aCTKxCT2	:= {} 

lIntegraPre	:= !cProg$'CTBA101,CTBA102,CTBA350' //.and. GetMv("MV_PRELAN") == "S"	/// Indica lançamento de integração com Pré-lançamentos daniel

lTemACTK 			:= Len(aCTKxCT2) > 0

///////////////////////////////////////////////////////////////////////////////////
nIndCT2 := CT2->(IndexOrd())
nRecCT2 := CT2->(Recno())
				           
If nOpc == 3 .or. nOpc == 6	.or. nOpc == 7		//// inclusao ou estorno ou copia
	dbSelectArea("CT2")
	dbSetOrder(1)
	cFilCT2 := xFilial("CT2")
	If MsSeek(cFilCT2+DtoS(dDataLanc)+cLote+cSubLote+cDoc)
		CtbDestrava(dDataLanc,cLote,cSubLote,cDoc,@CTF_LOCK)			
		Do While !ProxDoc(dDataLanc,cLote,cSubLote,@cDoc,@CTF_LOCK)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso o N§ do Doc estourou, incrementa o lote         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cLote := SOMA1(cLote)
			DbSelectArea("SX5")
			MsSeek(xFilial("SX5")+"09"+cModulo)
			RecLock("SX5")
			SX5->X5_DESCRI := Substr(cLote,3,4)
			MsUnlock()
		Enddo
	Endif				
	CT2->(dbSetOrder(nIndCT2))
	CT2->(dbGoTo(nRecCT2))
Endif
///////////////////////////////////////////////////////////////////////////////////

/*
#IFDEF TOP
// grava no bco o registro a alterar/excluir
	If nOpc = 4 .or. nOpc = 5
		If !lAs400 .and. lCTB153 .and. lCTB150
			aResult := TCSPEXEC( xProcedures('CTB153'), cFilAnt, Dtos(dDatalanc),cLote, cSubLote, cDoc)
			If Empty(aResult)
	  			MsgAlert(STR0190)//'Erro na chamada do processo - Gravacao de Saldos - CTB153'
   	   			lTRBProc := .F.
			Endif
		EndIf
	EndIf   
#ENDIF DANIEL
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Determina o uso da funcao de aglutinacao dos saldos no doc atual    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
dbSelectArea("TMP") 
If lAgruSld				/// Se tem a funcao da aglutinação
	If __cCTGrupF == Nil
		__cCTGRUPF	:= UPPER(ALLTRIM(GetNewPar("MV_CTGRUPF","*")))
	EndIf
	If __cCTGRUPF == "*"			/// Se MV_CTGRUPF igual * 
		lAgruSld := .T.						//Todos programas aglutinam
	ElseIf Empty(__cCTGrupF)		/// Se MV_CTGRUPF estiver vazio
		lAgruSld := .F.						// Nenhum programa aglutina
	ElseIf cProg$__cCtGrupF			/// Caso contrario, se o programa atual estiver no parâmetro 
		lAgruSld := .F.						// Se estiver indicado aglutina.
	EnDIf
	If lAgruSld 		/// Se aglutina em memoria antes de atualizar os saldos.
		If __nCTGRUPN == Nil
			__nCTGRUPN := GetNewPar("MV_CTGRUPN",2)
		EndIf
		lAgruSld := TMP->(RecCount()) >= __nCTGRUPN 	/// Se a quantidade de linhas do DOC for maior que o parametro.
	EndIf
EndIf
*/
BEGIN TRANSACTION
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a gravacao dos lancamentos no CT2                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMP->( dbGotop() )
ProcRegua(LastRec()-1+Len(aFlagCTB))


// Força a exclusão das linhas deletadas no temporario no CT2
// Quando utiliza-se a rotina automatica, o mesmo exclui os registros com recno e recria sem os mesmo
SET DELETE OFF

TMP->( dbGotop() )
While ! TMP->( Eof() )

	IF TMP->CT2_RECNO > 0 .and. TMP->( deleted() )
		CT2->( DbGoTo( TMP->CT2_RECNO ) )
		
		IF CT2->( Recno() ) > 0
   			RecLock( "CT2", .F., .T. )								//// E DA MESMA EMPRESA/FILIAL (CASO CONSOLIDADA)
			CT2->( DbDelete() )
			MsUnlock()	 
		Endif
	ENDIF
	
	TMP->( dbSkip() )
ENDDO
SET DELETE ON

// Efetua a gravação dos lançamentos
TMP->( dbGotop() )
While ! TMP->( Eof() )

	lPodeExc := .T.

	//Se a linha estiver deletada e nao foi incluido nada.
	If (TMP->CT2_RECNO = 0 .And. TMP->CT2_FLAG) 
		TMP->( DbDelete() )							/// apaga a linha do temporario
		
		dbSelectArea("TMP")
		TMP->( dbSkip() )
		Loop
	EndIf
	
	aAdd(aRecTmp, aClone({}))
	
	LanceiCtb	:= .F.							// Inicializado com Falso
	If cPreLcto # Nil .And. cPreLcto # "N"
		TMP->CT2_TPSALD := "9"
	Endif

	If TMP->CT2_FLAG
		nOpcAlt := 5
		If nOpc != 3					// Alteracao / Exclusao
			dbSelectArea("CT2")
			dbSetOrder(1)
			MsGoto(TMP->CT2_RECNO)		// Posiciono no RECNO ja gravado 
		EndIf	
	Else	
		dbSelectArea("CT2")
		dbSetOrder(1)

		If TMP->CT2_RECNO = 0 			// Se o recno estiver zerado eh uma nova linha
			nOpcAlt := 3 
		Else	
			MsGoto(TMP->CT2_RECNO)		// Posiciono no RECNO ja gravado 
			nOpcAlt := nOpc
		EndIf	
	EndIf	
  
	nRecnoTMP	:= TMP->(Recno())

	//Se for alteracao, verificar se o tipo de saldo da linha de lancamento foi alterado.
	If nOpc == 4 .And. TMP->CT2_TPSALD <> CT2->CT2_TPSALD
		lAltTpSld	:= .T.
		cTpSldAnt	:= CT2->CT2_TPSALD
	Else
		cTpSldAnt	:= TMP->CT2_TPSALD
	EndIf			

	///////////////////////////////////
	/// ZERA VARIAVEIS DA DELECAO DC=4
	///////////////////////////////////
	cSeqLan01		:= TMP->CT2_SEQLAN										//// _SEQLAN (Sequencia de Lanc) do registro deletado
	cSeqHis01		:= TMP->CT2_SEQHIS										//// _SEQHIS (Sequencia de Hist) do registro deletado
	cTpLan01		:= TMP->CT2_DC											//// _DC (Tipo do Lancamento) do registro deletado
	cMoedaDel		:= Replicate("2",nMoedas)								//// PARA CONTROLAR SE TODAS AS MOEDAS FORAM DELETADOS

	If lTemACTK .and. lCTKRECDES
		nPosATMP := Ascan(aCTKxCT2,{|x| x[1] == TMP->(Recno()) })			
	EndIf
   
	For nContMoeda := 1 To nMoedas
		cMoeda 	:= StrZero(nContMoeda,2)

		If !TMP->CT2_FLAG						////// SE NAO ESTIVER DELETADO NO TMP
			If cMoeda == '01'
				nValor	:= TMP->CT2_VALOR
				//Se estiver na empresa consolidadora, ira considerar os campos CT2_EMPORI e CT2_FILORI
				//da moeda 01. Caso inclua algum registro novo em outra moeda, ira gravar com o mesmo
				//conteudo da moeda 01. 			
				If !Empty(TMP->CT2_EMPORI) .And. !Empty(TMP->CT2_FILORI)							
					cEmpOri	:= TMP->CT2_EMPORI                            	
					cFilOri	:= TMP->CT2_FILORI
				EndIf
			Else
				nValor	:= &("TMP->CT2_VALR"+cMoeda)   								
			EndIf
		Else								// Quando a linha for deletada -> garantir valor 0!!
			nValor 	:= 0
		EndIf				
		
		If cMoeda = '01'
			nValorAnt:= CT2->CT2_VALOR
		Else                   
			//Se for historico complementar, so gravar na moeda 01
			If TMP->CT2_DC == '4' 			//// SE O REGISTRO NO TMP FOR CONTINUACAO DE HISTORICO
				dbSelectArea( "TMP" )
				dbSkip()
				Exit						//// SAI DO FOR DE MOEDAS POIS NAO HA VALOR PARA GRAVAR
			EndIf			             

			cAliasAnt	:= Alias()
			nOrderTMP	:= IndexOrd()
			nRecnoAnt	:= Recno() 	
			
			dbSelectArea("CT2")
			dbSetOrder(1)           
			If lAltTpSld
				cChave	:= xFilial("CT2")+dtos(dDataLanc)+cLote+cSubLote+cDoc+TMP->CT2_LINHA+cTpSldAnt+cEmpOri+cFilOri+cMoeda	
			Else
				cChave	:= xFilial("CT2")+dtos(dDataLanc)+cLote+cSubLote+cDoc+TMP->CT2_LINHA+TMP->CT2_TPSALD+cEmpOri+cFilOri+cMoeda	
			EndIf    
			
			If MsSeek(cChave)						//// LOCALIZA O REGISTRO DO VALOR NA MOEDA CORRESPONDENTE (02,03,04,ETC)
				nValorAnt := CT2->CT2_VALOR
			Else
				nValorAnt := 0
			EndIf                    

			dbSelectArea(cAliasAnt)
			dbSetOrder(nOrderTMP)
			dbGoto(nRecnoAnt)
		EndIf
		
		If (nOpc == 4 .Or. nOpc == 5) .And. dReproc = Nil .AND. TMP->CT2_RECNO <> 0 
					
			If (nOpc == 4 .and. !TMP->CT2_FLAG)	/// SE ALTERACAO E NAO DELETADO
			//// SE FOR ALTERACAO/EXCLUSAO E NAO FOR REPROCESSAMENTO E O REGISTRO JA EXISTIA NO CT2
			//// RETIRA O VALOR DAS TABELAS DE SALDOS

				//If !lAgruSld
					aAdd(aAtuSaldos,{	"-",,,,,TMP->CT2_DC,;
										cMoeda,TMP->CT2_DEBITO,TMP->CT2_CREDIT,;
										TMP->CT2_CCD,TMP->CT2_CCC,TMP->CT2_ITEMD,TMP->CT2_ITEMC,;
										TMP->CT2_CLVLDB,TMP->CT2_CLVLCR,NVALOR,TMP->CT2_TPSALD,;
										nOpcAlt,CT2->CT2_DEBITO,CT2->CT2_CREDIT,CT2->CT2_CCD,CT2->CT2_CCC,;
										CT2->CT2_ITEMD,CT2->CT2_ITEMC,CT2->CT2_CLVLDB,CT2->CT2_CLVLCR,;
										nValorAnt,CT2->CT2_DC,CT2->CT2_TPSALD,cMoeda,;
										,,,,,,CT2->CT2_DTLP })
				/*						
				Else
					CtAgrupSld(@aAtuSaldos,{ {	"-",,,,,TMP->CT2_DC,;
										cMoeda,TMP->CT2_DEBITO,TMP->CT2_CREDIT,;
										TMP->CT2_CCD,CT2->CT2_CCC,TMP->CT2_ITEMD,TMP->CT2_ITEMC,;
										TMP->CT2_CLVLDB,TMP->CT2_CLVLCR,NVALOR,TMP->CT2_TPSALD,;
										nOpcAlt,CT2->CT2_DEBITO,CT2->CT2_CREDIT,CT2->CT2_CCD,CT2->CT2_CCC,;
										CT2->CT2_ITEMD,CT2->CT2_ITEMC,CT2->CT2_CLVLDB,CT2->CT2_CLVLCR,;
										nValorAnt,CT2->CT2_DC,CT2->CT2_TPSALD,cMoeda,;
										,,,,,,CT2->CT2_DTLP } } )
				EndIf
				*/
			Else
				nContMoeda := nMoedas+1
				Exit					
			EndIf
		EndIf	

		// Gravacao dos Saldos de Entidades
		If (nOpc == 3 .Or. nOpc == 4 .Or. nOpc == 6 .Or. nOpc == 7) .And. dReproc = Nil     
			/// SE FOR INCLUSAO/ALTERACAO E NAO FOR REPROCESSAMENTO
			/// GRAVA O VALOR NAS TABELAS DE SALDOS
			//If !lAgruSld
				aAdd(aAtuSaldos,{	"+",,,,,TMP->CT2_DC,;
										cMoeda,TMP->CT2_DEBITO,TMP->CT2_CREDIT,;
										TMP->CT2_CCD,TMP->CT2_CCC,TMP->CT2_ITEMD,TMP->CT2_ITEMC,;
										TMP->CT2_CLVLDB,TMP->CT2_CLVLCR,nValor,TMP->CT2_TPSALD,;
										nOpcAlt,CT2->CT2_DEBITO,CT2->CT2_CREDIT,CT2->CT2_CCD,CT2->CT2_CCC,;
										CT2->CT2_ITEMD,CT2->CT2_ITEMC,CT2->CT2_CLVLDB,CT2->CT2_CLVLCR,;
										nValorAnt,CT2->CT2_DC,CT2->CT2_TPSALD,cMoeda,;
										,,,,,,TMP->CT2_DTLP })
			/*Else
				CtAgrupSld(@aAtuSaldos,{ {	"+",,,,,TMP->CT2_DC,;
										cMoeda,TMP->CT2_DEBITO,TMP->CT2_CREDIT,;
										TMP->CT2_CCD,TMP->CT2_CCC,TMP->CT2_ITEMD,TMP->CT2_ITEMC,;
										TMP->CT2_CLVLDB,TMP->CT2_CLVLCR,nValor,TMP->CT2_TPSALD,;
										nOpcAlt,CT2->CT2_DEBITO,CT2->CT2_CREDIT,CT2->CT2_CCD,CT2->CT2_CCC,;
										CT2->CT2_ITEMD,CT2->CT2_ITEMC,CT2->CT2_CLVLDB,CT2->CT2_CLVLCR,;
										nValorAnt,CT2->CT2_DC,CT2->CT2_TPSALD,cMoeda,;
										,,,,,,TMP->CT2_DTLP } })
			EndIf*/
		EndIf

		//	Se receber o array para os tipos de saldo e for uma Inclusao, armazenar os tipos de saldo a 
		//	serem reprocessados
		If ( aTpSaldo <> Nil ) .And. ( nOpc == 3 ) .And. ( !Empty(TMP->CT2_TPSALD) )
			If Ascan( aTpSaldo,TMP->CT2_TPSALD ) == 0
				Aadd( aTpSaldo,TMP->CT2_TPSALD )
			EndIf
		EndIf

		//Se for alteracao, e estiver zerando o valor nas outras moedas, deleta o registro do lancamento existente.		
		If nOpc	== 4 .and. nValor = 0 .And. nValorAnt	<> 0 .and. !TMP->CT2_FLAG
			dbSelectArea("CT2")
			dbSetOrder(1)       
			If lAltTpSld
				cChave	:= xFilial("CT2")+dtos(dDataLanc)+cLote+cSubLote+cDoc+TMP->CT2_LINHA+cTpSldAnt+TMP->CT2_EMPORI+TMP->CT2_FILORI+cMoeda
			Else
				cChave	:= xFilial("CT2")+dtos(dDataLanc)+cLote+cSubLote+cDoc+TMP->CT2_LINHA+TMP->CT2_TPSALD+TMP->CT2_EMPORI+TMP->CT2_FILORI+cMoeda
			EndIf    
				
			cMoedaDel	:= Left(cMoedaDel,nContMoeda-1)+"1"+Right(cMoedaDel,ABS(Len(cMoedaDel)-(nContMoeda)))
				
			If MsSeek(cChave)								//// SE ENCONTROU O REGISTRO NA MOEDA INDICADA (FOR)
				cEmpOri		:= TMP->CT2_EMPORI
				cFilOri		:= TMP->CT2_FILORI
				cSeqLan01	:= CT2->CT2_SEQLAN				
				cSeqHis01	:= CT2->CT2_SEQHIS
				cTpLan01	:= CT2->CT2_DC				

				Reclock("CT2", .f., .t. )
				aAdd(aRecTmp[Len(aRecTmp)], {TMP->(RECNO()), CT2->(RECNO()), 5, NIL})
				dbDelete()
				MsUnlock()
			Endif
				      	         
			If cTpLan01 <> "4" .and. cMoeda = StrZero(nMoedas,2) //Se esta for a a ultima moeda. //// SO DELETA AS CONTINUACOES SE ERA REGISTRO DE LANCAMENTO (123)
				If At("2",cMoedaDel) <= 0
					dbSelectArea("CT2")
					nOrderAnt	:= IndexOrd()
					nRecnoAnt	:= Recno()
					dbSetOrder(10)
					If MsSeek(xFilial("CT2")+DTOS(dDatalanc)+cLote+cSubLote+cDoc+cSeqLan01,.F.)
						While !Eof() .And. xFilial("CT2") == CT2->CT2_FILIAL .And. cLote == CT2->CT2_LOTE ;
								.And. cSubLote == CT2->CT2_SBLOTE .And. cDoc == CT2->CT2_DOC .And. cSeqLan01 == CT2->CT2_SEQLAN 
   	 	       	
   	    	   					If cEmpOri == CT2->CT2_EMPORI .And. cFilOri == CT2->CT2_FILORI	.and. ;	
									CT2->CT2_DC == "4" .AND. CT2->CT2_SEQHIS > cSeqHis01 	//// DELETA SOMENTE AS CONT.HIST. MAIORES 
	               	
	   							RecLock( "CT2", .f., .t. )								//// E DA MESMA EMPRESA/FILIAL (CASO CONSOLIDADA)
								aAdd(aRecTmp[Len(aRecTmp)], {TMP->(RECNO()), CT2->(RECNO()), 5, NIL})
								CT2->( DbDelete() )
								MsUnlock()	 
							Endif
							
							dbSelectarea("TMP")
							dbSetOrder(2)
							If MsSeek(CT2->CT2_LINHA)
								TMP->CT2_FLAG	:= .T.						
							EndIf
							dbSetOrder(0)
									
							dbSelectArea("CT2")                                          
							dbSkip()
						EndDo			
					Endif
		 			dbSetOrder(nOrderAnt)		//// RESTAURA ORDEM DO CT2
					dbGoto(nRecnoAnt)			//// E POSICAO DO CT2
					dbSelectArea("TMP")				
				Endif
			EndIf
		EndIf
            
		// Se nao for moeda 01 grava somente se for lancamento (123) ou 
		// Se for Moeda 01 com valor zerado e tiver valores em outras moedas 
		// e se for inclusao ou alteracao (e a linha nao estiver deletada).	
		If TMP->CT2_DC <> '4' .And. nValor <= 0 ;
			.And. ( (nOpc == 4 .And. !TMP->CT2_FLAG) .Or. nOpc = 3 .Or. nOpc == 6 .Or. nOpc == 7 ) ;
			.And. ( cMoeda <> "01" .Or. (cMoeda = "01" .And. ! lOutrMoeda))
			Loop
		EndIf				
	
		If ! TMP->CT2_FLAG								/// SE NAO ESTIVER DELETADO
			If nOpc <> 5								// Inclusao / Alteracao (diferente de exclusao)
				If cPaisLoc == 'CHI' .OR. cPaisLoc="ARG" .and. lFirstLn   
					lFirstLn := .F.
					If ! Empty( TMP->CT2_LP)
						cLanP := TMP->CT2_LP
					EndIf               
				EndIf

				dbSelectArea("CT2")
				dbSetOrder(1)					
				If lAltTpSld
					cChave	:= xFilial("CT2")+dtos(dDataLanc)+cLote+cSubLote+cDoc+TMP->CT2_LINHA+cTpSldAnt//+TMP->CT2_EMPORI+TMP->CT2_FILORI+cMoeda
				Else
					cChave	:= xFilial("CT2")+dtos(dDataLanc)+cLote+cSubLote+cDoc+TMP->CT2_LINHA+TMP->CT2_TPSALD//+TMP->CT2_EMPORI+TMP->CT2_FILORI+cMoeda
				EndIf    
				
				If 	!MsSeek(cChave)  
					lInclui := .T.
				Else
					lInclui := .F.				                
				EndIf									 
				If lInclui					
					RecLock( "CT2", lInclui )
					CT2->CT2_FILIAL		:= xFilial("CT2")
					CT2->CT2_DATA		:= dDataLanc	
					CT2->CT2_LOTE		:= cLote
					CT2->CT2_SBLOTE		:= cSubLote
					CT2->CT2_DOC		:= cDoc
					CT2->CT2_FILORI		:= cFilOri
					CT2->CT2_EMPORI		:= cEmpOri
					CT2->CT2_LP			:= TMP->CT2_LP
					CT2->CT2_SEQUEN		:= cSequenc
					CT2->CT2_ROTINA		:= cProg
					CT2->CT2_ORIGEM		:= TMP->CT2_ORIGEM
					CT2->CT2_AGLUT		:= Iif(lAglut,"1","2")
					CT2->CT2_MOEDLC		:= cMoeda
					CT2->CT2_DTCV3		:= TMP->CT2_DTCV3	
					CT2->CT2_MANUAL      := "2"			
				Else
					RecLock( "CT2", lInclui )
				Endif

				For nCont := 1 To Len(aHeader)
					If (aHeader[nCont][10] != "V" )      
						// Verifica se o campo existe na estrutura do CT2
						If FieldPos(aHeader[nCont][2]) != 0
							FieldPut(FieldPos(aHeader[nCont][2]),;
							TMP->(FieldGet(FieldPos(aHeader[nCont][2]))))
						EndIf	
					EndIf
				Next nCont
				
				If nOpc == 4 .And. !lInclui .And. lAltTpSld					
					CT2->CT2_TPSALD	:= TMP->CT2_TPSALD					
				EndIf                                       
				
				// Gravacao dados complementares
				If Empty(CT2->CT2_SEQUEN)				// Lancamento manual
					CT2->CT2_MANUAL	:= "1" 
					// Agora grava a sequencia para tornar possivel a verificacao do
					// drill down.
					CT2->CT2_SEQUEN	:= cSequenc
				Else
					CT2->CT2_MANUAL	:= "2"
					CT2->CT2_KEY	:= TMP->CT2_KEY
				Endif				      

				//Tratamento somente para a moeda 01
   	        	If cMoeda = '01'
					If cProg == 'CTBA101'
						If CT2->CT2_DC <> "4"
							cSeqLan := Soma1(cSeqLan)
							CT2->CT2_SEQHIS	:= "001"
							CT2->CT2_SEQLAN	:= cSeqLan
							nSeqHis	:= 1
						ElseIf CT2->CT2_DC == "4"
							nSeqHis++
							CT2->CT2_SEQLAN	:= cSeqLan
	   						CT2->CT2_SEQHIS	:= StrZero(nSeqHis,3)
						EndIf
					Else         //Se for CTBA105/CTBA102          
						//Os campos TMP->CT2_SEQLAN e TMP->CT2_SEQHIS estarao em branco qdo for incluido
						//linhas na GETDB do CTBA105.  						                               
						If CT2->CT2_LINHA == '001'
							cSeqLan	:= "001"
							nSeqHis	:= 1
							CT2->CT2_SEQLAN := cSeqLan
							CT2->CT2_SEQHIS := StrZero(nSeqHis,3)
						ElseIf CT2->CT2_DC <> "4" .And. CT2->CT2_LINHA != '001'
							CT2->CT2_SEQHIS	:= "001"
							nSeqHis := 1
							If !Empty(TMP->CT2_SEQLAN)
								CT2->CT2_SEQLAN	:= TMP->CT2_SEQLAN
								cSeqLan 		:= CT2->CT2_SEQLAN
							Else 
								cSeqLan := Soma1(cSeqLan)
								CT2->CT2_SEQLAN := cSeqLan
							Endif
						ElseIf CT2->CT2_DC == "4" .And. CT2->CT2_LINHA != '001'
							If Empty(TMP->CT2_SEQLAN)             
								CT2->CT2_SEQLAN	:= cSeqLan
							Else
								CT2->CT2_SEQLAN	:= TMP->CT2_SEQLAN    
								cSeqLan 		:= CT2->CT2_SEQLAN
							Endif
							If Empty(TMP->CT2_SEQHIS)  
								nSeqHis++
								CT2->CT2_SEQHIS	:= StrZero(nSeqHis,3) 
							Else                   
								CT2->CT2_SEQHIS	:= TMP->CT2_SEQHIS
								nSeqHis 		:= Val(CT2->CT2_SEQHIS)
							Endif
						Endif				
					EndIf
					CT2->CT2_CRCONV	:= Subs(TMP->CT2_CONVER,1,1)						
				Else
					CT2->CT2_CRCONV	:= Subs(TMP->CT2_CONVER,nContMoeda,1)											
    	   	       	CT2->CT2_SEQLAN	:= cSeqLan01
        	       	CT2->CT2_SEQHIS	:= cSeqHis01
					CT2->CT2_VALOR	:= &("TMP->CT2_VALR"+cMoeda)               	   	
				Endif
    	
				If cPaisLoc == 'CHI' .OR. cPaisLoc="ARG"   // grava variavel cSeqCorr
					If ! Empty( TMP->CT2_LP)
						cLanP := TMP->CT2_LP
					EndIf

					If lPriVez
						lPriVez:=.F.
					EndIf	

				EndIf
				CT2->CT2_CHAVE       := cFK
				MsUnlock()                     				
				
				cAliasAnt	:= Alias()					
				nRecnoAnt	:= Recno() 	
				
				If lInclui					
					aAdd(aRecTmp[Len(aRecTmp)], {TMP->(RECNO()), CT2->(RECNO()), 3, NIL})
			
					///////////////////////////////////////////////////////////////////////////////////
					/// CONTROLE DE RASTREAMENTO DOS LANCAMENTOS (SEM CTL) -> ARRAY ALIMENTADO NA CTB105GRV()
					If lTemACTK .and. lCTKRECDES .and. nPosATMP > 0 
						For nPosACTK	:= 1 TO Len(aCTKxCT2[nPosATMP][2])
							dbSelectArea("CTK")
							dbGoTo(aCTKxCT2[nPosATMP][2][nPosACTK])
							If CTK->(Recno()) == aCTKxCT2[nPosATMP][2][nPosACTK] .and. Empty(CTK->CTK_RECDES)
								RecLock("CTK",.F.)
								CTK->CTK_RECDES := ALLTRIM(STR(INT(CT2->(Recno()))))
								CTK->(MsUnlock())								
							Endif								
						Next
					EndIf											
					///////////////////////////////////////////////////////////////////////////////////
				Else
					aAdd(aRecTmp[Len(aRecTmp)], {TMP->(RECNO()), CT2->(RECNO()), 4, NIL})
				EndIf
				
				If cMoeda ='01'
					cSeqLan01	:= CT2->CT2_SEQLAN
					cSeqHis01	:= CT2->CT2_SEQHIS
				EndIf      
				                       
				dbSelectArea(cAliasAnt)	 
				dbGoto(nRecnoAnt)			


			ElseIf TMP->CT2_RECNO > 0 			// Se for Exclusao de lancamento e o registro existe no CT2
				/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//// BLOCO PARA TRATAMENTO DA OPERAÇÃO EXLUIR (DOCUMENTO) TMP->CT2_FLAG É MANTIDO COMO REGISTRO VALIDO NO TMP (.F.)
				/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				If nOpc == 5			// Exclusao de lancamento                     			
					dbSelectArea("CT2")             
					dbSetOrder(1)
					If MsSeek(xFilial("CT2")+dtos(dDataLanc)+cLote+cSubLote+cDoc+TMP->CT2_LINHA+TMP->CT2_TPSALD+TMP->CT2_EMPORI+TMP->CT2_FILORI+cMoeda)

						lPodeExc := .t.
						If lPodeExc		                            
							RecLock( "CT2", .f., .t. )		 							
							aAdd(aRecTmp[Len(aRecTmp)], {TMP->(RECNO()), CT2->(RECNO()), 5, NIL})
							CT2->( DbDelete() )
							MsUnlock()													
						Else
							nContMoeda := nMoedas+1
							Exit								
						EndIf							
					EndIf
				Endif                  			
	   		EndIf  

  			dbSelectArea( "TMP" )
			/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
			//// BLOCO PARA TRATAMENTO DOS REGISTROS DELETADOS NO TMP->CT2_FLAG == .T.
			/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		ElseIf TMP->CT2_RECNO > 0			//// SE A LINHA ESTIVER MARCADA COMO DELETADA E O REGISTRO JA EXISTIA NO CT2
				
			cMoedaDel	:= Left(cMoedaDel,nContMoeda-1)+"1"+Right(cMoedaDel,ABS(Len(cMoedaDel)-(nContMoeda)))
			
			dbSelectArea("CT2")             
			dbSetOrder(1)
			nOrderAnt	:= IndexOrd()
			nRecnoAnt	:= Recno()
			If MsSeek(xFilial("CT2")+dtos(dDataLanc)+cLote+cSubLote+cDoc+TMP->CT2_LINHA+TMP->CT2_TPSALD+TMP->CT2_EMPORI+TMP->CT2_FILORI+cMoeda)

				lPodeExc := .t.//CanDelCt2(nOpc,,cModoClr) daniel
				If lPodeExc		                            
			
					cSeqLan01	:= CT2->CT2_SEQLAN				
					cSeqHis01	:= CT2->CT2_SEQHIS
					cTpLan01	:= CT2->CT2_DC													
					
					RecLock( "CT2", .f., .t. )				//// DELETA A LINHA INDICADA NO TMP
					aAdd(aRecTmp[Len(aRecTmp)], {TMP->(RECNO()), CT2->(RECNO()), 5, NIL})
					CT2->( DbDelete() )
					MsUnlock()												
				Else
					nContMoeda := nMoedas+1
					Exit								
				EndIf
					
			Else
				dbSetOrder(nOrderAnt)
				dbGoto(nRecnoAnt)				
			EndIf                 
                    
			If cTpLan01 <> "4" .and. cMoeda = StrZero(nMoedas,2) //Se esta for a a ultima moeda. //// SO DELETA AS CONTINUACOES SE ERA REGISTRO DE LANCAMENTO (123)
				If At("2",cMoedaDel) <= 0
					dbSelectArea("CT2")
					nOrderAnt	:= IndexOrd()
					nRecnoAnt	:= Recno()
					dbSetOrder(10)
					If MsSeek(xFilial("CT2")+DTOS(dDatalanc)+cLote+cSubLote+cDoc+cSeqLan01,.F.)
						While !Eof() .And. xFilial("CT2") == CT2->CT2_FILIAL .And. cLote == CT2->CT2_LOTE ;	
							.And. cSubLote == CT2->CT2_SBLOTE .And. cDoc == CT2->CT2_DOC .And. cSeqLan01 == CT2->CT2_SEQLAN 

							If cEmpOri == CT2->CT2_EMPORI .And. cFilOri == CT2->CT2_FILORI	.and. ;	
								CT2->CT2_DC == "4" .AND. CT2->CT2_SEQHIS > cSeqHis01 	//// DELETA SOMENTE AS CONT.HIST. MAIORES 

								RecLock( "CT2", .f., .t. )								//// E DA MESMA EMPRESA/FILIAL (CASO CONSOLIDADA)
								aAdd(aRecTmp[Len(aRecTmp)], {TMP->(RECNO()), CT2->(RECNO()), 5, NIL})
								CT2->( DbDelete() )
								MsUnlock()	 
							Endif
						
							dbSelectarea("TMP")
							dbSetOrder(2)
							If MsSeek(CT2->CT2_LINHA)
								TMP->CT2_FLAG	:= .T.						
							EndIf
							dbSetOrder(0)
								
							dbSelectArea("CT2")
							dbSkip()
						EndDo			
					Endif

 					dbSetOrder(nOrderAnt)		//// RESTAURA ORDEM DO CT2
					dbGoto(nRecnoAnt)			//// E POSICAO DO CT2
					dbSelectArea("TMP")				
				Endif
			Endif
		EndIf

		LanceiCtb := .T. 				// Flag indicativo de que contabilizou
		nOpcAlt	:= nOpc
		nOpcProc := Iif( nOpc == 6 .or. nOpc == 7 , 3, nOpc)
        
	Next

	dbSelectArea("TMP")      
	dbGoto(nRecnoTMP)
	dbSkip()
	lAltTpSld	:= .F.
	//Alimenta as variaveis cEmpori e cFilori com a empresa/filial corrente. Se o proximo lancamento
	//for historico complementar, devera manter o empori/filori da empresa/filial origem. 
	If TMP->CT2_DC <> '4'
		cEmpOri	:= "01"
		cFilOri	:= cFilAnt
	EndIf
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a atualização dos flags de contabilização                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nPosAFlag := 1 to Len(aFlagCTB)
	If aFlagCTB[nPosAFlag][4] <> 0
		dbSelectArea(aFlagCTB[nPosAFlag][3])
		MsGoTo(aFlagCTB[nPosAFlag][4])
		RecLock(aFlagCTB[nPosAFlag][3],.F.)
		&(aFlagCTB[nPosAFlag][1]) := aFlagCTB[nPosAFlag][2]
		MsUnlock()
	EndIF
Next

aFlagCTB := {}
aCTKxCT2 := {}

END TRANSACTION

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a atualização dos flags de contabilização                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(Len(aAtuSaldos))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a atualização dos saldos fora da transacao dos lancamentos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSldJaOk 	:= {}
lUltCj		:= .F.

//Temporario, enquanto a GETDB nao verifica se o registro estah deletado ou nao. 
dbSelectArea( "TMP" )
dbSelectArea( "CT2" )
dbSetOrder(1)

__cCleanLA := Nil
__cRetClean	:= "1"

dbSelectArea("TMP")

Return



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CT102DEL  ³ Autor ³ Simone Mie Sato       ³ Data ³ 16.04.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza totais no rodape, quando deleta linha da MSGETDB.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct102Del(nOpc)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA102                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Numero da Opcao                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct102Del(nOpc,nLin)
LOCAL nValLcto            
Local cCondicao		:= ""
Local cSeqLan	:= "001"
Local cSeqHis	:= "001"
Local nRecTMP	:= TMP->(Recno())
Local lRet		:= .T.
Local nRegisDel := 0

Default nLin := 0

If nLin > 0
	AtuTemp(nLin)
EndIf	

If	TMP->CT2_FLAG .AND. TMP->CT2_DC == "4"
	
	cSeqHis := TMP->CT2_SEQHIS

	TMP->(DBSKIP())	     
	
	IF TMP->(EOF())
		TMP->(DBSKIP(-1))
	ENDIF
	
	WHILE TMP->(!EOF())
		TMP->(DBSKIP(-1))
		nRegisDel++
		
		IF TMP->CT2_DC $ "1/2/3/ "
			IF ! TMP->CT2_FLAG
				lRet := .T.
				TMP->(DBSKIP(nRegisDel))
				IF TMP->CT2_DC $ "4" 
					WHILE TMP->(! EOF())
						IF ! TMP->CT2_FLAG
						   IF cSeqHis == TMP->CT2_SEQHIS
								MSGALERT("Continuacao de historico ja existe, nao e possivel voltar o registro")
								lRet := .F.     
								TMP->(DBSKIP(nRegisDel))                                                                 
								EXIT
						   ENDIF	
						Else
							EXIT
						Endif	
						TMP->(DBSKIP())
					ENDDO	
				ENDIF 
		    ELSE  
				MSGALERT("Para restaurar esta continuacao de historico e necessario estar restaurando o registro de Debito ou Credito deletado.")	
				lRet := .F.
				TMP->(DBSKIP(nRegisDel))
				EXIT				
			ENDIF	
		ENDIF
		nRegisDel := 0
		IF TMP->CT2_FLAG
		   CTB102Exibe(TMP->CT2_VALOR,TMP->CT2_VALOR,TMP->CT2_DC,"")
		   Exit
		ENDIF
	ENDDO
ELSEIf lRet
	//// TRATAMENTO NUMERACAO DO SEQLAN/SEQHIS CASO O CT2_DC NÃO SEJA PREENCHIDO E A LINHA SEJA DELETADA
	If Empty(TMP->CT2_DC)
		TMP->CT2_DC := "4"								//// PREENCHE POR DEFAULT COM TIPO 4 (CONT. HISTORICO)
		//Gravacao do TMP->CT2_SEQLAN
		dbSelectArea("TMP")                                                                		
		nRecTMP	:= Recno()
		dbSkip(-1) 			//Procuro pela sequencia, para poder calcular a proxima. 
		If !Bof()
			cSeqLan	:= TMP->CT2_SEQLAN
			cSeqHis	:= StrZero((Val(TMP->CT2_SEQHIS)+1),3)				
		Else 
			cSeqLan 			:= '001'
			cSeqHis 			:= '001'
		Endif			            
	
		dbGoto(nRecTMP)
			
		TMP->CT2_SEQLAN		:= cSeqLan
		TMP->CT2_SEQHIS		:= cSeqHis
	EndIf
	
	//Se chamar do CTBA105, tem alguns programas que nao inicializam a variavel 
	//INCLUI ou ALTERA. 
	
	If Empty(nOpc) .Or. nOpc == Nil 
		cCondicao := INCLUI .Or. ALTERA
	Else
		cCondicao := (nOpc == 4 .Or. nOpc == 3)
	Endif
	
	If cCondicao
		nValLcto:=TMP->CT2_VALOR
		
		If TMP->CT2_FLAG		
			CTB102Exibe(TMP->CT2_VALOR,0,TMP->CT2_DC,"")
		Else					
			CTB102Exibe(0,TMP->CT2_VALOR,"",TMP->CT2_DC)
		EndIf

	EndIf
EndIf

If lRet
	// Refresh da tela de rodape
	Ct102ImpT()	
	TMP->CT2_FLAG := Iif(TMP->CT2_FLAG,.F.,.T.)
EndIf

Return(lRet)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTB102Exibe³ Autor ³ Simone Mie Sato       ³ Data ³ 09.02.01³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua calculos dos totalizadores                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTB102Exibe(nvalLcto,nValorAnt,cTipo,cTipAnt,nMvSoma)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. 				                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA102/CTBA105                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Valor do lancamento                                ³±±
±±³          ³ ExpN2 = Valor anterior do lancamento                       ³±±
±±³          ³ ExpC1 = Tipo do lancamento                                 ³±±
±±³          ³ ExpC2 = Tipo anterior do lancamento                        ³±±
±±³          ³ ExpN3 = Conteudo do parametro MV_SOMA                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTB102Exibe(nValLcto,nValorAnt,cTipo,cTipoAnt,nMvSoma)

Local aSaveArea := GetArea()

DEFAULT nMvSoma := 1

If nValLcto == nValorAnt .and. cTipo == cTipoAnt 
	Return .T.
EndIf

/// Elimina saldos anteriores
If !Empty(cTipoAnt)
	If cTipoAnt $ "13"				// Tipo Anterior tinha Débito
		aTotRdPe[1][2] -= nValorAnt
		aTotRdPe[2][2] -= nValorAnt
	EndIf
	If cTipoAnt $ "23"   		// Tipo Anterior tinha Crédito 
		aTotRdPe[1][3] -= nValorAnt
		aTotRdPe[2][3] -= nValorAnt
	EndIf
	If cTipoAnt == "3"				// Tipo anterior partida dobrada avalia mv_soma para o total do DOC.
		aTotRdPe[1][1] -= (nValorAnt*nMvSoma)
	ElseIf cTipoAnt $ "12"
		aTotRdPe[1][1] -= nValorAnt	
	ElseIf cTipoAnt == "4"
		aTotRdPe[1][1] -= nValorAnt
	EndIf	
		
EndIf

/// Soma saldo atual
If !Empty(cTipo)
	If cTipo $ "13"					//Tipo Atual tem Débito
		aTotRdPe[1][2]	+= nValLcto                     
		aTotRdPe[2][2]	+= nValLcto
	EndIf
	If cTipo $ "23"				//Tipo Atual tem Crédito
		aTotRdPe[1][3] += nValLcto
		aTotRdPe[2][3] += nValLcto	
	Endif
	
	If cTipo == "3"				// Tipo atual partida dobrada avalia mv_soma para o total do DOC.
		aTotRdPe[1][1] += (nValLcto*nMvSoma)
	ElseIf cTipo $ "12"
		aTotRdPe[1][1] += nValLcto	
	ElseIf cTipo == "4"
		aTotRdPe[1][1] += nValLcto
	EndIf	
EndIf
	
// Refresh da tela de rodape
Ct102ImpT()

RestArea(aSaveArea)


Return Nil




Function Ct102ImpT()

If Type("oDig") # "U" 
	oDig:Refresh()
Endif
If Type("oDeb") # "U" 
	oDeb:Refresh()
Endif
If Type("oCred") # "U" 
	oCred:Refresh()
EndIf	

Return Nil



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ValidaValo³ Autor ³ Daniel A.M. Moreira   ³ Data ³ 27.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Valor digitado                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidaValor(nValor)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Valor do Lancamento                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValidaValor(nValor,nLin)

Local nValorAnt	:= 0
Local lRet		:= .T. 
Local aSaveArea:= GetArea()
Local nValLcto	:= 0
Local nCont		:= 0
Local cCriter	:= ""

If(FunName()<>"SM1M310")
	If nLin > 0
		AtuTemp(nLin)
	EndIf	
	
	If "CT2_VALOR" $ ReadVar()
		nValLcto    := M->CT2_VALOR
		nValorAnt	:= TMP->CT2_VALOR
	ElseIf "CT2_VALR" $ ReadVar()
		nValLcto    := &("M->CT2_VALR" + Right(ReadVar(), 2))
		nValorAnt	:= &("TMP->CT2_VALR" + Right(ReadVar(), 2))
	Endif    
	
	If TMP->CT2_DC $ "123"
		If nValLcto <> nValorAnt 
			If nValorAnt = 0 .And. nValLcto > 0	//Se o valor anterior era zero e alterei para outro valor
				TMP->CT2_CONVER	:= "1" + SUBS(TMP->CT2_CONVER,2,LEN(TMP->CT2_CONVER))
			ElseIf nValorAnt > 0 .And. nValLcto = 0		
				For nCont := 2 to __nQuantas 
					If Subs(TMP->CT2_CONVER,nCont,1) = "4"
						cCriter += "4"
					Else
						cCriter	+= "5" 
					EndIf
				Next	                           
				TMP->CT2_CONVER	:= "5" + cCriter
		    EndIf
		Endif
	EndIf
	
	If lRet
		If nValor < 0 
			Help(" ",1,"POSIT")	
			lRet := .F.
			nSaida++
		EndIf		
	EndIf
	If lRet 
		IF nValor != 0 .and. TMP->CT2_DC == "4"
			Help(" ",1,"CONTHIST")
			lRet := .F.
			nSaida++
		End
	EndIf
	
	// Atualiza rodape -> MSGETDB => SOMENTE SE A LINHA NAO ESTIVER DELETADA!!!
	If lRet .And. ! TMP->CT2_FLAG
		CTB102Exibe(nValor,nValorAnt,TMP->CT2_DC,TMP->CT2_DC,1)
	EndIf
	//Atualiza temporário
	TMP->CT2_VALOR := nValor
Else
	If(nValor<=0)
		lRet := .F.
		Help(2,"ZERADO",STR0075,STR0076)//"O Valor está Zerado ou negativo."#"Preencha o Valor corretamente"
	EndIf
EndIf
	
RestArea(aSaveArea)

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtbDestrav³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 28.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Destrava e retorna nro. do documento                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbDestrava(dData,cLote,cSubLote,cDoc,CTF_LOCK)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhuma	                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC1 = Lote                                               ³±±
±±³          ³ ExpC2 = Sub-Lote                                           ³±±
±±³          ³ ExpC3 = Documento                                          ³±±
±±³          ³ ExpN1 = Semaforo                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbDestrava(dData,cLote,cSubLote,cDoc,CTF_LOCK)

Local aSaveArea := GetArea()
Local nIndCT2 	:= CT2->(IndexOrd())
Local nRecCT2 	:= CT2->(Recno())
                            
If CTF_LOCK > 0
	dbSelectArea("CT2")
	dbSetOrder(1)
	If !MsSeek(xFilial("CT2")+Dtos(dData)+cLote+cSubLote+cDoc)
		UnlockDoc(@CTF_LOCK)
	Else
		CTF->(MsUnlock())
	EndIf
EndIf

CT2->(dbSetOrder(nIndCT2))
CT2->(dbGoTo(nRecCT2))
RestArea(aSaveArea)

Return



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³UnLockDoc  ³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 28/11/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o Numero do Documento (apaga registro no CTF)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UnLockDoc(Ctf_Lock)				                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ctba050                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Semaforo para proximo documento                     ³±±                    								   
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function UnLockDoc(Ctf_Lock)

If CTF_Lock > 0
	DbSelectArea("CTF")
	dbGoto(CTF_Lock)                   
	If CTF->(RLock())
		CTF->(MsUnlock())
		Reclock("CTF",.F.)
		CTF->(dbDelete())
		MsUnlock()
	Endif
	CTF_Lock := 0          
EndIf

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LockDoc   ³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 28/11/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Trava o Documento a ser utilizado no Lan‡amento Cont bil    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LockDoc( dDataLanc , cLote , cDoc )                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA050 / CTBA105                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data do Lan‡amento 							       ³±±
±±³          ³ ExpC1 = Lote Cont bil 									   ³±±
±±³          ³ ExpC2 = SubLote                     						   ³±±
±±³          ³ ExpC3 = N£mero do Documento 								   ³±±
±±³          ³ ExpN1 = Semaforo para proximo documento                     ³±±                    								   
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LockDoc(dDataLanc,cLote,cSubLote,cDoc,CTF_LOCK )

Local aSaveArea := GetArea()

RecLock("CTF",.T.)
CTF->CTF_FILIAL		:= xFilial("CTF")
CTF->CTF_DATA		:= dDataLanc
CTF->CTF_LOTE		:= cLote
CTF->CTF_SBLOTE		:= cSubLote
CTF->CTF_DOC		:= cDoc
CTF->(MsUnlock())
CTF->(dbCommit())
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄå
//³Não efetuar o MsUnlock() - O Registro deve ficar reservado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄå
RecLock("CTF",.F.)
CTF_LOCK := CTF->(Recno())

RestArea(aSaveArea)

Return .T.



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ProxDoc   ³ Autor ³ Daniel A.M.Moreira    ³ Data ³28.11.08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera pr¢ximo n£mero de Documento baseado na Data / Lote     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ProxDoc ( dDataLan, cLote ,cSublote, @cDoc )	               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. /.F. (Se retornou .F. ‚ por que estourou o doc no Lote) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA105 , CTBA050                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data do lan‡amento								   ³±±
±±³          ³ ExpC1 = Lote Cont bil 									   ³±±
±±³          ³ ExpC2 = Sub-Lote Cont bil								   ³±±
±±³          ³ Expc3 = N§ do Doc (X Referˆncia)							   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                 
Function ProxDoc(dDataLanc,cLote,cSubLote,cDoc,CTF_LOCK)

Local aArea     := GetArea()
Local aAreaCTF  := CTF->(GetArea())
Local aAreaCT2  := CT2->(GetArea())
Local lRet		:= .T.
Local cKeyCTF	:= ""

#IFNDEF TOP
	Local nNumDoc	:= 0                                           	
#ENDIF

DEFAULT CTF_LOCK := 0

dbSelectArea( "CTF" )
dbSetOrder( 1 )   
cKeyCTF := xFilial("CTF")+dtos(dDataLanc)+cLote+cSubLote

MsSeek(cKeyCTF+"999999",.T.)        //// SEEK .T. + DBSkip(-1)
dbSkip(-1)
If cKeyCTF == CTF->(CTF_FILIAL+DtoS(CTF_DATA)+CTF_LOTE+CTF_SBLOTE)
	nNumDoc := Val(CTF->CTF_DOC)
	If nNumDoc == 999999
		lRet := .F.
	Else
		cDoc := StrZero(nNumDoc+1,6)		
	EndIf	
Else
	cDoc := "000001"                                
EndIf

If lRet
	dbSelectArea("CT2")
	dbSetOrder(1)
	While CTF->(MsSeek(cKeyCTF+cDoc,.F.)) .Or. CT2->(MsSeek(cKeyCTF+cDoc,.F.))
		If cDoc == "999999"
			lRet := .F.
			Exit
		Else
			cDoc := StrZero(Val(cDoc)+1,6)
		EndIf	
	EndDo
    If lRet
		LockDoc(dDataLanc,cLote,cSubLote,cDoc,@CTF_LOCK)
	EndIF
EndIf

RestArea(aAreaCT2)
RestArea(aAreaCTF)
RestArea(aArea)

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtTipoLan  ³ Autor ³ Pilar S Albaladejo    ³ Data ³ 15.12.99 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³validacao do tipo do lancamento                             			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtTipoLan()                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T./.F.                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                    	                 		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtTipoLan()
Return .T.



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CTB_Del   ³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 01.12.08 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Deleta Lançamentos Contábeis                                			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTB_Del()                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                    	                 		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTB_Del(cAlias)

//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄå
//³Esta função deverá ser chamada com o arquivo da rotina    ³
//³que está sendo excluído posicionado                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄå

Local aArea   := CT2->(GetArea())
Local cCodSeq := ""

If cAlias == NIL
	cAlias  := Alias()
	cCodSeq := &(cAlias+"->"+SubStr(cAlias,2,2)+"_SEQUEN")
Else
	cCodSeq := &(cAlias+"->"+Right(cAlias,2)+"_SEQUEN")
EndIf	

CT2->(dbSetOrder(14))
CT2->(dbSeek(xFilial("CT2")+cCodSeq))

While ( CT2->(!EoF())	.And. CT2->CT2_Filial == xFilial("CT2") ;
						.And. CT2->CT2_SEQUEN == cCodSeq )

	Reclock("CT2",.F.,.T.)
	CT2->(dbDelete())
	MsUnlock()

	CT2->(dbSkip())
EndDo

RestArea(aArea)

Return Nil


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FValCtbLP  ³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 01.12.08 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Conta Contábil no lancamento padrão                   			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FValCtbLP                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                    	                 		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FValCtbLP

Local cVar := &(ReadVar())
Local lRet := .T.

CT1->(dbSetOrder(1))
CT1->(dbSeek(xFilial("CT1")+cVar))

If ( EoF() .And. cVar <> "PESSOA" .And. cVar <> "CATFINANC" .And. cVar <> "BANCO") 
	Help("CONTAINV",2,"Conta Contábil inválida","Informe uma Conta Contábil válida")
	lRet := .F.	
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} VldTipoLan
Efetua o recálculo campos do rodapé quando altera o tipo do LP.

@param cTipo Novo Tipo da linha do LP
@param nAt Número da Linha

@author Felipe Leno
@since 13/11/2012

*/
//-------------------------------------------------------------------
Function VldTipoLan(cTipo,nAt)

Local cTipoAnt   := ""
Local nValor     := 0
Local aSaveArea  := GetArea()

If nAt > 0
	AtuTemp(nAt)
EndIf	

cTipoAnt := TMP->CT2_DC
nValor   := M->CT2_VALOR

// Atualiza rodape -> MSGETDB => SOMENTE SE A LINHA NAO ESTIVER DELETADA!!!
If ! TMP->CT2_FLAG
	CTB102Exibe(nValor,nValor,cTipo,cTipoAnt,1)
EndIf
//Atualiza tipo de Lanç. no arquivo temporário.
TMP->CT2_DC := cTipo

RestArea(aSaveArea)
Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} AtuTemp
Posiciona no arquivo temporário

param nAt Número da Linha

@author Felipe Leno
@since 20/11/2012

*/
//-------------------------------------------------------------------
Static Function AtuTemp(nAt)
Local cSeqLan    := ""
Local cSeqHis    := ""

dbSelectArea("TMP")	
dbSetOrder(2)

dbSeek(StrZero(nAt,3))


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FValLPCAT
Valida se o LP é do tipo certo para a categoria selecionada

@author Felipe Leno
@since 30/11/2012

*/
//-------------------------------------------------------------------
Function FValLPCAT(cLP,cTPCart)
Local lRet       := .T.
Local cTipo      := ""

If (cTPCart == "1") //Receitas
	cTipo := "4" //Contas a Receber
ElseIf (cTpCart == "2") //Despesas
	cTipo := "3" //Contas a Pagar
Else
	cTipo := "A" //Tipo inválido, não permite inserir LP se nao for tipo 1 ou 2
EndIf

lRet := FValLPAtiv(cLP,cTipo)

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} FindCta
Localiza a conta

@author Felipe Leno
@since 30/11/2012

*/
//-------------------------------------------------------------------
Static Function FindCta(cTipo,cField)
Local cCta      := ""
Local cCat      := ""
Local cBanco    := ""
Local cCampo    := Iif(cTipo=="D","CTADEB","CTACRED") //Campo com a conta
Local cTipoLP   := "" //Tipo do LP

Local aArea     := GetArea()
Local aAreaCVA  := CVA->(GetArea())

//1=Nota Fiscal de Entrada;2=Nota Fiscal de Saída;3=Contas a Pagar;4=Contas a Receber;5=Baixas de Títulos;6=Movimentação Bancária
cTipoLP :=Posicione("CVA",1,CT5->CT5_LANPAD,"CVA_TIPO")


//Identifica a rotina e pega qual é a categoria/banco a ser recuperado
If(cTipoLP == "4") //Se é contas a Receber
	If (cField=="CATFINANC") //Busca por categoria Financeira
		cCat := SE1->E1_CODCAT
	ElseIf (cField=="BANCO")
		cBanco := SE1->E1_BANCO
	EndIf
ElseIf(cTipoLP == "3") //Contas a Pagar
	If (cField=="CATFINANC") //Busca por categoria Financeira
		cCat := SE2->E2_CODCAT
	ElseIf (cField=="BANCO")
		cBanco := SE2->E2_BANCO
	EndIf	
ElseIf(cTipoLP == "2") //Documento de Saída
	If (cField=="CATFINANC") //Busca por categoria Financeira
		cCat := SD2->D2_CODCAT
	EndIf
ElseIf(cTipoLP == "1") //Documento de Entrada
	If (cField=="CATFINANC") //Busca por categoria Financeira
		cCat := SD1->D1_CODCAT
	EndIf
ElseIf(cTipoLP $ "5|6") //Movimentação Bancária ou baixa
	If (cField=="CATFINANC") //Busca por categoria Financeira
		cCat := SE5->E5_CODCAT
	ElseIf (cField=="BANCO")
		cBanco := SE5->E5_BANCO
	EndIf
ENdIf

//Recupera valor
If(!Empty(cBanco))
	cCta := Posicione("SA6",1,cBanco,"A6_"+cCampo)
EndIf

If(!Empty(cCat))
	cCta := Posicione("SED",1,cCat,"ED_"+cCampo)
EndIf

RestArea(aAreaCVA)
RestArea(aArea)

Return cCta