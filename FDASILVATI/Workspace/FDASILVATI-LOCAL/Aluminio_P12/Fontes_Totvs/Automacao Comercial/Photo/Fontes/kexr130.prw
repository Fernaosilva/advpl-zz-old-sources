#include "rwmake.ch"
#Include "TCBROWSE.CH"
#Include "Font.ch"
#Include "KEXR130.CH"

//Pula Linha
#Define CTRL Chr(10)+Chr(13)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ KEXR130  ³ Autor ³ Almeida               ³ Data ³ 17.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao de NF de Cupom Fiscal (Decreto 4.373-N de 02/12/98)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXR130                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Kodak                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ - Marcelo Luis Hruschka - 11/07/01                         ³±±
±±³          ³   Implementacoes de acordo com a solicitacao do Mexico.    ³±±
±±³          ³   Geracao de uma nota aglutinado no final de cada dia, com ³±±
±±³          ³   todas as notas nao emitidas do dia em questao.           ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ - Marcelo Luis Hruschka - 23/07/01                         ³±±
±±³          ³   Melhoria na rotina de "Ticket c/ Cupom", pois o proces-  ³±±
±±³          ³   samento estava lento.                                    ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ - Este rdmake so funcionara para o Mexico, se caso for ne- ³±±
±±³          ³   cessario, Localizar para outros paises.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION KEXR130()

Local aFixe := {{ STR0022 ,"F2_FATURA" }}	  			//"Nf c/ Cupom"
Private cCadastro   := OemToAnsi(STR0017)		//"Cupom contra Nota Fiscal"
Private aRotina     := {}


If cPaisLoc == "MEX"        //Mexico
	aRotina     := { { STR0018 ,"AxPesqui"       , 0 , 1},;  //"Pesquisar"
	{ STR0047 ,"KEXR130B(1)" , 0 , 3},;   //"Aglut.Mes"
	{ STR0019 ,"KEXR130A(1)" , 0 , 3},;   //"Agrupa Cupons"
	{ STR0020 ,"KEXR130A(2)" , 0 , 4},;   //"Cupom Contra NF"
	{ STR0021 ,"KEXR130A(3)" , 0 , 5},;   //"Cancela"
	{ STR0053 ,"Kxr130Cons()", 0 , 1}}     //"Consulta"
	
Else		//Brasil e Chile - Nao esta funcionando... a rotina deve ser revista
	
	aRotina     := { { STR0018 ,"AxPesqui"      , 0 , 1},;	 //"Pesquisar"
	{ STR0020 ,"KEXR130A(2)" , 0 , 4},;   //"Cupom Contra NF"
	{ STR0021 ,"KEXR130A(3)" , 0 , 5} }   //"Cancela"
	
Endif


RetIndex("SF2")
dbSelectArea("SF2")
mBrowse( 6, 1,22,75,"SF2",aFixe,"F2_NFCUPOM")

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXR130	³ Autor ³ Almeida               ³ Data ³ 17.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao de NF de Cupom Fiscal (Decreto 4.373-N de 02/12/98)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXR130(void)								              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kodak    									              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³07/09/05³003000³Validacao do botao cancelar do Pergunte() ³±±
±±³            ³        ³200500³e criacao Variavel Local lRetDefCupons.   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                          

Function KEXR130A(nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local    aArea      := GetArea()
Local    lRet       := .T.
Local cCliAglut     := GetMV("MV_CLIAGLU")
Local lRetDefCupons := .T. //retorno da janela de Definicao de Cupons

Private  nOpcoes1   := nOpc
Private  CbTxt
Private  cItemNF    := "00"
Private  lOk	    := .T.
Private  titulo     := STR0001
Private  cDesc1     := STR0002
Private  cDesc2     := STR0003
Private  cDesc3     := STR0004
Private  cArqSD2    := ""
Private  cArqSF2    := ""
Private  tamanho    :=" "
Private  limite     := 132
Private  cString    :="SL1"
Private  cScript    := GetMv("MV_SCRNFCP")
Private  aHeader    := {}
Private  nUsado     :=0
Private  cVar       :=""
Private  ny         :=0
Private  aHeader1   :={}
Private  cTesNota   := GetMv("MV_TESNOTA")
Private  cIndexSF2  := ""
Private  cCond      := ""
Private  nItem      := 0
Private  aNFiscal   := {}
Private  aNFatura   := {}
Private  aNCredit   := {}
Private  cbcont
Private  cabec1
Private  cabec2
Private  wnrel
Private  cCliAglu   := IIF(Empty(cCliAglut),CriaVar("A1_COD")+CriaVar("A1_LOJA"),cCliAglut)  // Cliente e Loja utilizado para agrupar as notas Fiscais
Private  cSerie     := IIF(Empty(GetMv("MV_NFCUPOM")),CriaVar("F2_SERIE"),GetMv("MV_NFCUPOM"))	  //GetMv("MV_LOJANF") - Substituido para MV_NFCUPOM que contera a serie da Nota a ser gerada
Private  cNumNota   := CriaVar("F2_DOC")  + CriaVar("F2_SERIE")
Private  lOpcao     := .F.
Private  lNaoHelp   := .F.
Private  aLinha     := { }
Private  nLastKey   := 0
Private  aRegis     := {}
Private  nomeprog   := "KEXR130"
Private  cPergs     := "KEX130"
Private  aNota      := {}
Private  oDlg
Private  nDescD2    :=0
Private  aStruSF2   := {}
Private  aStruSD2   := {}
Private  cISD2_1    :=""
Private  cISD2_2    :=""
Private  cISD2_3    :=""
Private  nDecs      := MsDecimais(1)
Private  oDlgLoja
Private  aDelNF     := {}
Private  cPerg	    := "KEX131"
Private  aRegs      := {}
Private  cNotaIni

If Empty(cCliAglut)
	//"Favor preencher o parametro MV_CLIAGLU com o codigo+loja do cliente para Nota Fiscal aglutinada."
	//"Este cliente deve ser cadastrado com os dados da propria loja."
	MsgAlert(STR0049+CTRL+STR0050)
	lRet:= .F.
Else
	DbSelectArea("SA1")
	DbSetOrder(1)
	If !DbSeek(xFilial("SA1")+cCliAglut)
		MsgAlert(STR0051+cCliAglut+STR0052)  
		//"O codigo do parametro MV_CLIAGLU("+cCliAglut+") nao esta cadastrado no Cadastro de Clientes."
		lRet:= .F.
	EndIf
EndIf             

If lRet
	Do Case                         
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³"Cupom Contra NF"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case nOpcoes1 == 2			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Emite uma Nota Compra varios cupons de um mesmo clientes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AADD(aRegis,{cPergs,"01",OemToAnsi(STR0045),OemToAnsi(STR0045),OemToAnsi(STR0045),"MV_CH1" ,"C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
			AADD(aRegis,{cPergs,"02",OemToAnsi(STR0046),OemToAnsi(STR0046),OemToAnsi(STR0046),"MV_CH2" ,"C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
			
			ValidPerg(aRegis,cPergs)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Variaveis utilizadas para parametros					    ³
			//³ mv_par01				// Cliente   						³
			//³ mv_par02				// Loja 							³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !pergunte(cPergs,.T.)
			   lRet:= .F.
			Endif
			      
			If lRet
				aNFiscal:= DefCupons(MV_PAR01, @lRetDefCupons)
	            
	            If lRetDefCupons
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Confirma se executa a NF x Cupom³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !MsgYesNo(OemToAnsi(STR0027),OemToAnsi(STR0020))		
					//"Confirma Cupom Contra NF ?"  ###   "Cupom Contra NF"
						RestArea(aArea)
						lRet:= .F.
					Endif
				Else
					lRet:= .F.
		        Endif
			Endif				
			
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Agrupa Cupons³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case nOpcoes1 == 1			
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Alterado por Marcelo L. Hruschka em 21/06/2001.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Confirma se executa a Algutinacao das Notas Fiscais³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !MsgYesNo(OemToAnsi(STR0026),OemToAnsi(STR0019))	   
					//"Deseja Aglutinar os Cupons ?","Agrupa Cupons!"
					RestArea(aArea)
					lRet:= .F.
				Endif
				
				
		        If lRet
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Junta todos os tickets do Dia em Uma unica Nota³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

					dbSelectArea("SF2")
					dbSetOrder( 7 ) // F2_EMISSAO
					MsSeek(xFilial("SF2")+DTOS(dDataBase))
					While !SF2->(Eof()) .and.  SF2->F2_EMISSAO = dDataBase					
			           	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Consulto o SL1 apenas para ter certeza que foi gerado³
						//³da Venda Rapida e Venda Balcao                       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
						dbSelectArea("SL1")
						dbSetOrder( 2 ) // L1_SERIE + L1_DOC
						If (dbSeek(xFilial("SL1")+SF2->F2_SERIE+SF2->F2_DOC))
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Somente Valido para o Brasil³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
							If Empty( SL1->L1_PDV ) .and. cPaisLoc == "BRA"
								dbSelectArea("SL2")
								SF2->(dbSkip())
								Loop
							Endif
							AADD(aNFiscal, SF2->F2_DOC + SF2->F2_SERIE)
							If !( EMPTY(SF2->F2_FATURA) )
								AADD(aNFatura, SF2->F2_DOC + SF2->F2_SERIE)
							Endif
						Endif
						dbSelectArea("SF2")
						SF2->(DbSkip())
					Enddo
					
					
					If len(aNFiscal) = 0
						//#define STR0008 "Nenhum Cupom foi Encontrado nesta data para geracao de Nota Fiscal..."
						MsgInfo(STR0008)
						RestArea(aArea)
						lRet:= .F.
					Endif
				Endif
			
	
		//ÚÄÄÄÄÄÄÄ¿
		//³Cancela³
		//ÀÄÄÄÄÄÄÄÙ	
		Case nopcoes1 == 3			
			
			//		#define STR0034 "Numero da Nota Fiscal
			//		#define STR0023 "Serie"
			AADD(aRegs,{cPerg,"01",OemToAnsi(STR0034),OemToAnsi(STR0034),OemToAnsi(STR0034),"MV_CH1" ,"C",TamSX3("F2_DOC")[1],0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
			AADD(aRegs,{cPerg,"02",OemToAnsi(STR0023),OemToAnsi(STR0023),OemToAnsi(STR0023),"MV_CH2" ,"C",03,0,0,"G",""							   ,"mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
			
			ValidPerg(aRegs,cPerg)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Variaveis utilizadas para parametros					    ³
			//³ mv_par01				// Nota Fiscal 						³
			//³ mv_par02				// Serie 							³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			pergunte(cPerg,.T.)
			
	
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Confirma se executa o cancelamento da NF x Cupom³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !MsgYesNo(OemToAnsi(STR0031),OemToAnsi(STR0021))	   
			//"Confirma o Cancelamento da Nota Fiscal?"  ###  "Cancela"
				RestArea(aArea)
				lRet:= .F.
			Endif
			              
			If lRet
				DbSelectArea("SF2")
				DbSetOrder(1)
				If !DbSeek(xFilial("SF2")+mv_par01+mv_par02)
					MsgInfo(STR0032+CHR(13)+STR0029)	//"Esta Nota Fiscal nao existe!"	 ###   "Verifique os parametros!"
					RestArea(aArea)
					lRet:= .F.
				Endif 
			Endif
			
			If lRet
				If Empty(SF2->F2_ININOTA)
					//"Esta Nota nao pode ser cancelada, porque nao "  ###  "foi gerada por esta rotina!"	### "Atencao!"
					MsgInfo(STR0036+CHR(13)+STR0037,STR0038)
					RestArea(aArea)
					lRet:= .F.
				Endif
			Endif
			
			If lRet
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Nota Inicial do Cupom³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				cNotaIni := SF2->F2_ININOTA		
				
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posiciona na Nota inicial que foi gerada pelo Cupom³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("SF2")
				//		DbSetOrder(6)		//F2_FILIAL+F2_ININOTA
				DbOrderNickName("KEXSF21")
				If MsSeek(xFilial("SF2")+cNotaIni)
					While !SF2->(Eof()) .And. SF2->F2_ININOTA == cNotaIni
						
						DbSelectArea("SD2")
						DbSetOrder(3)
						MsSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE)
						While !SD2->(Eof()) .And. SD2->D2_DOC+SD2->D2_SERIE == SF2->F2_DOC+SF2->F2_SERIE
		
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Guarda as Notas que deverao ser apagadas³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If ASCAN(aDelNF,SD2->D2_DOC + SD2->D2_SERIE) ==  0
								AADD(aDelNF,SD2->D2_DOC + SD2->D2_SERIE)
							Endif
												
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Apaga os itens da NF x Cupom³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RecLock("SD2",.F.)
							DbDelete()
							MsUnlock()
							
							DbSelectArea("SD2")
							DbSkip()
						End
						
		
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Apaga o cabecalho da NF x Cupom³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RecLock("SF2",.F.)
						DbDelete()
						MsUnlock()
						
						DbSelectArea("SF2")
						DbSkip()
					End
					
		
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Acerta os campos D2_NOTFAT e D2_SERFAT dos Cupons³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Processa({||Cancela()},STR0024,STR0035)		
					//"Aguarde"  ###	"Cancelando NF x Cupom"
					
				Else
					MsgInfo(STR0033)			
					//"Esta nao e uma Nota Fiscal X Cupom"
				Endif
				
				
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Apos o cancelamento encerra o programa³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				RestArea(aArea)
				lRet:= .F.
			Endif	
	
	EndCase
Endif

If lRet
	If Len(aNFiscal) == 0
		MsgInfo(STR0028+CHR(13)+STR0029)	
		//"Nao existem notas para serem geradas!"  ###   "Verifique os parametros!"
		lRet:= .F.
	Endif
	
	If lRet
		Processa({||GeraArq()},STR0024,STR0025)		
		//"Aguarde" , "Gerando Notas Fiscais contra Cupom.... "
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fecha os arquivos e os indices temporarios.				    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FechaArqs()
		
		RestArea(aArea)
	Endif
Endif
	
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GeraArq	³ Autor ³ Almeida               ³ Data ³ 17.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera arquivo com os dados da NF. x Cupom					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXRR130(void)								              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kodak    									              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³01/09/05³080345³Gravação do campo F2_VALIMP5 imposto IVA  ³±±
±±³            ³        ³      ³para impressao no layout IVAMEX.          ³±±
±±³            ³        ³      ³Obs: Definicao do problema no Bops Nao    ³±±
±±³            ³        ³      ³procede.                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
Static Function GeraArq()

Local aArea
Local aNotas     := {}
Local nQtdNotas  := 0
Local nMaxItens  := GetMv("MV_SER"+cSerie,.F.,GETMV("MV_NUMITEN"))
Local nItensVenda:= 0
Local nI                                    
Local nFValImp5  := 0 //armazenara o imposto do MV_PRODFAT
Local nVValImp5  := 0 //armazenara o imposto do MV_PRODVEN
Local nY   
Local Cnt

Private cIniNota			//Guarda a Nota Fiscal Inicial
Private lCont    := .T.  	//Variavel que controla quando e a primeira Nota Fiscal

If nopcoes1 == 2
	cCliAglu := mv_par01+mv_par02		//SF2->F2_CLIENTE+SF2->F2_LOJA
Endif

DbSelectArea("SA1")          // Posiciona no cliente
If !Dbseek(xFilial("SA1")+cCliAglu)
	MsgInfo(STR0030) 		//"Cliente Nao Cadastrado"
	Return(.t.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pego a Estrutura do Arquivo SF2 e SD2                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsado   :=0
aStruSF2 :={}
dbSelectArea("Sx3")
DbSetOrder(1)
dbSeek( "SF2" )
While !Eof() .And. (x3_arquivo == "SF2")
	If !X3_CONTEXT $ ("V|v")
		nUsado++
		Aadd(aHeader,{ TRIM(x3titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo } )
		AADD(aStruSF2,{ X3_CAMPO,X3_TIPO,X3_TAMANHO, X3_DECIMAL})
	Endif
	SX3->(dbSkip())
EndDo

nUsado   :=0
aStruSD2 :={}
DbSelectArea("SX3")
DbSetOrder(1)
Dbseek("SD2")
Do While !EOF() .and. X3_ARQUIVO == "SD2"
	If !X3_CONTEXT $ ("V|v")
		
		nUsado++
		Aadd(aHeader1,{ TRIM(x3titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo } )
		
		AADD(aStruSD2,{ X3_CAMPO,X3_TIPO,X3_TAMANHO, X3_DECIMAL})
		
	EndIf
	
	SX3->(DBSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Crio arquivo temporario com base na Estr. do SF2 e SD2      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqSD2 := CriaTrab(aStruSD2,.T.)
dbUseArea(.T.,,cArqSD2,"tSD2",.T.,.F.)

cArqSF2 := CriaTrab(aStruSF2,.T.)
dbUseArea(.T.,,cArqSF2,"tSF2",.T.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indexa todos arquivos temporarios tSD2 e tSF2     			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cISD2_1:= CriaTrab(NIL,.F.)
cCond      := "D2_FILIAL+D2_COD"
IndRegua("tSD2",cISD2_1,cCond,,,STR0009)
DbClearIndex()

cISD2_2:= CriaTrab(NIL,.F.)
cCond      := "D2_FILIAL+D2_DOC"
IndRegua("tSD2",cISD2_2,cCond,,,STR0009)
DbClearIndex()

cISD2_3:= CriaTrab(NIL,.F.)
cCond      := "D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM"
IndRegua("tSD2",cISD2_3,cCond,,,STR0009)
DbClearIndex()

dbSetIndex(cISD2_1+OrdBagExt())
dbSetIndex(cISD2_2+OrdBagExt())
dbSetIndex(cISD2_3+OrdBagExt())
dbSetOrder(1)
dbGoTop()

cIndexSF2  := CriaTrab(NIL,.F.)
cCond      := "F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA"
IndRegua("tSF2",cIndexSF2,cCond,,,STR0009)
dbSetIndex(cIndexSF2+OrdBagExt())
dbSetOrder(1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a Gravacao do tSD2 com base no SD2 de todas as  	    ³
//³ as Notas ja agrotinando por Produto, observando os Precos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcoes1 == 2   // Nota contra cupom
	
	ProcRegua(Len(aNFiscal))
	For nY:= 1 to len(aNFiscal)
		IncProc()
		DbSelectArea("SD2")
		DbSetorder( 3 )       // D2_DOC+D2_SERIE  (OK)
		Dbseek(xFilial("SD2")+ aNFiscal[nY])
		while !SD2->(EOF())  .AND. (D2_DOC+D2_SERIE) == aNFiscal[nY]
			DbSelectArea("tSD2")
			DbSetorder(1)
			IF !Dbseek(SD2->D2_FILIAL+SD2->D2_COD)
				GcSD2Alias(.T.)                  // Grava Tmp (Novo Registro)
			Else
				If cPaisLoc # "BRA"
					GcSD2Alias(.F.)               // Grava Tmp (Somando Registros)
				Else
					GcSD2Alias(.T.)               // Grava Tmp (Novo Registro)
				Endif
			Endif
			DbSelectArea("SD2")
			SD2->(DBSKIP())
			nItensVenda++
		Enddo
	Next
	
Else // Nota algutinada (final do dia)
	
	ProcRegua(Len(aNFiscal)+Len(aNFatura)+Len(aNCredit))
	
	// Somando Venta Del Dia
	For nY:= 1 to len(aNFiscal)
		IncProc()
		DbSelectArea("SD2")
		DbSetorder( 3 )       // D2_DOC+D2_SERIE  (OK)
		Dbseek(xFilial("SD2")+ aNFiscal[nY])
		while !SD2->(EOF())  .AND. (D2_DOC+D2_SERIE) == aNFiscal[nY]
			DbSelectArea("tSD2")
			DbSetorder(1)
			IF !Dbseek(SD2->D2_FILIAL+Trim(GetMv("MV_PRODVEN")))
				GtSD2Mex(.T.,Trim(GetMv("MV_PRODVEN")),"SD2")               // Grava Tmp (Novo Registro)
			Else
				GtSD2Mex(.F.,Trim(GetMv("MV_PRODVEN")),"SD2")               // Grava Tmp (Somando Registros)
			Endif
			DbSelectArea("SD2")
			SD2->(DBSKIP())
			nItensVenda++
		Enddo
	Next     

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Total dos impostos do MV_PRODVEN³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	nVValImp5:= tSD2->D2_VALIMP5 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Somando Facturas del Contado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	For nY:= 1 to len(aNFatura)
		IncProc()
		DbSelectArea("SD2")
		DbSetorder( 3 )       // D2_DOC+D2_SERIE  (OK)
		Dbseek(xFilial("SD2")+ aNFatura[nY])
		while !SD2->(EOF())  .AND. (D2_DOC+D2_SERIE) == aNFatura[nY]
			DbSelectArea("tSD2")
			DbSetorder(1)
			IF !Dbseek(SD2->D2_FILIAL+Trim(GetMv("MV_PRODFAT")))
				GtSD2Mex(.T.,Trim(GetMv("MV_PRODFAT")),"SD2")               // Grava Tmp (Novo Registro)
			Else
				GtSD2Mex(.F.,Trim(GetMv("MV_PRODFAT")),"SD2")               // Grava Tmp (Somando Registros)
			Endif
			DbSelectArea("SD2")
			SD2->(DBSKIP())
		Enddo
	Next                               	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Total dos impostos do MV_PRODFAT³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
    nFValImp5:= tSD2->D2_VALIMP5 * (-1)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Agora com base no tSD2 que ja esta aglotinado gero a   		³
//³ gravacao do SF2 e SD2 valores zerados.                      ³
//³ Observado o Parametro MV_NUMITEM das notas Fiscais.         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("tSD2")
DbSetorder(1)
Dbgotop()
nItem:=99999

ProcRegua(tSD2->(Reccount()))

While !tSD2->(EOF())
	
	IncProc()
	         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a Gravacao do Cabecalho das Notas Fiscais            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nItem >= nMaxItens
		nQtdNotas := iIf( nItensVenda > nMaxItens, Int(( nItensVenda / nMaxItens )) + Iif( Mod(nItensVenda,nMaxItens) > 0, 1, 0 ), 1 )
		If !lj010Nota(GetMv("MV_NFCUPOM"),2,,nQtdNotas,@aNotas)
			Return(.T.)
		EndIf
		
		If lCont
			cSerie    := aNotas[1,1]
			cNumNota  := aNotas[1,2]
			cIniNota  := cNumNota+cSerie
			lCont     := .F.
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona o SF2 com base no tSD2                       	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SF2")
		DbSetOrder(1)
		Dbseek(xFilial("SF2")+tSD2->D2_DOC+tSD2->D2_SERIE)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gero no Arquivo temporario o tSF2 , pego este registro 	 ³
		//³ gerado e duplico para o SF2 oficial.                        ³
		//³ E saiu reposicionado no tSF2 no registro gerado o qual 	 ³
		//³ estara sendo recalculado logo abaixo durante o processo de  ³
		//³ inclusao do SD2 na BASE OFICIAL                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GtSF2()
		
		nItem   :=0
		cItemNF := "00"
		
	Endif
	nItem := nItem + 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a Gravacao dos Itens da Nota Fiscal SD2              ³
	//³ na Base Oficial                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF4")
	dbSetOrder(1)
	dbSeek(xFilial("SF4")+cTesNota)
	
	DbSelectArea("SD2")
	Reclock("SD2",.T.)
	For ny := 1 to Len(aHeader1)
		cVar := Trim(aHeader1[ny][2])
		Field->&cVar := tSD2->&(cVar)
	Next ny
	
	cItemNF := SOMAIT(cItemNF)
	Field->D2_ITEM    := cItemNF
	Field->D2_NUMSEQ  := ProxNum()
	Field->D2_PRCVEN  := 0
	Field->D2_DOC  	  := cNumNota
	Field->D2_SERIE	  := cSerie
	Field->D2_QUANT   := 0
	Field->D2_DESC    := 0
	Field->D2_DESCON  := 0
	Field->D2_TOTAL	  := 0
	Field->D2_VALICM  := 0
	Field->D2_VALIPI  := 0
	Field->D2_BASEICM := 0
	Field->D2_DESC	  := 0
	Field->D2_PICM	  := 0
	Field->D2_CUSTO1  := 0
	Field->D2_CUSTO2  := 0
	Field->D2_CUSTO3  := 0
	Field->D2_CUSTO4  := 0
	Field->D2_CUSTO5  := 0
	Field->D2_PRUNIT  := 0
	Field->D2_DESCON  := 0
	Field->D2_COMIS1  := 0
	Field->D2_COMIS2  := 0
	Field->D2_COMIS3  := 0
	Field->D2_COMIS4  := 0
	Field->D2_COMIS5  := 0
	
	If cPaisLoc <> "BRA"		//Chile e Mexico
		Field->D2_VALIMP1 := 0
		Field->D2_VALIMP2 := 0
		Field->D2_VALIMP3 := 0
		Field->D2_VALIMP4 := 0
		Field->D2_VALIMP5 := 0
		Field->D2_VALIMP6 := 0
		Field->D2_BASIMP1 := 0
		Field->D2_BASIMP2 := 0
		Field->D2_BASIMP3 := 0
		Field->D2_BASIMP4 := 0
		Field->D2_BASIMP5 := 0
		Field->D2_BASIMP6 := 0
		Field->D2_ALQIMP1 := 0
		Field->D2_ALQIMP2 := 0
		Field->D2_ALQIMP3 := 0
		Field->D2_ALQIMP4 := 0
		Field->D2_ALQIMP5 := 0
		Field->D2_ALQIMP6 := 0
	EndIf
	
	Field->D2_TES    := cTesNota
	Field->D2_CF     := SF4->F4_CF
	
	msUnlock()
	dbCommit()
	
	//Guarda area do SD2
	aArea := GetArea()
	
	If nOpcoes1 == 2		//"Cupom Contra NF"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ O Numero da Nota Fiscal sera gravado nos campos D2_NOTFAT e    ³
		//³ D2_SERFAT do CUPOM original.									³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SD2")
		DbSetOrder(3)

        For nI := 1 to Len(aNFiscal)                                                     
    		DbSeek(xFilial("SD2")+aNFiscal[nI])        
			While !SD2->(Eof()) .And. SD2->D2_DOC+SD2->D2_SERIE == aNFiscal[nI]
				Reclock("SD2",.F.)
				SD2->D2_NOTFAT := cNumNota
				SD2->D2_SERFAT := cSerie
				MsUnlock()		
				DbSkip()
    		End                         
		Next
	Endif
	
	//Restaura a area do SD2
	RestArea(aArea)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ O Numero da Nota Fiscal do SD2 Temporario e alterado para      ³
	//³ seguir o mesmo numero do SF2 Temporario. 						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("tSD2")
	Reclock( "tSD2", .F.)
	tSD2->D2_DOC    := cNumNota
	tSD2->D2_SERIE  := cSerie
	tSD2->D2_ITEM   := cItemNF
	tSD2->D2_NUMSEQ := SD2->D2_NUMSEQ
	tSD2->D2_DESC   := 0
	tSD2->D2_DESCON := 0
	MsUnlock()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ O arquivo abaixo sera recalculado sabendo se que o mesmo ja 	 ³
	//³ foi incluido funcao GtSF2() e que se encontra posicionado 	 ³
	//³ neste registro.                                             	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("tSF2")
	Reclock("tSF2", .F.)
	tSF2->F2_VALMERC  := ROUND(F2_VALMERC + tSD2->D2_TOTAL,nDecs)
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do F2_VALIMP5 a pedido da Claudia Gusmao   ³
	//³em 01/09/05 no momento da resolução do Bops 80345   |
	//|para impressão no layout IVAMEX (opcao KEXR130A(1)) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If cPaisLoc == "MEX"	
    	tSF2->F2_VALIMP5:= ROUND(nVValImp5 + nFValImp5,nDecs)
    Endif
    
    
	if cPaisLoc == "BRA"
		tSF2->F2_VALICM	 := F2_VALICM  + tSD2->D2_VALICM
		tSF2->F2_VALIPI  := F2_VALIPI + tSD2->D2_VALIPI
		tSF2->F2_BASEIPI := F2_BASEIPI + tSD2->D2_BASEIPI
		tSF2->F2_BASEICM := F2_BASEICM + tSD2->D2_BASEICM
		tSF2->F2_VALBRUT := F2_VALBRUT + tSD2->D2_VALIPI + tSD2->D2_TOTAL + tSD2->D2_DESCON + if(SA1->A1_TIPO=="S",tSD2->D2_ICMSRET,0)
		tSF2->F2_VALFAT  := F2_VALFAT  + tSD2->D2_TOTAL  + tSD2->D2_VALIPI                   + if(SA1->A1_TIPO=="S",tSD2->D2_ICMSRET,0)
		tSF2->F2_ICMSRET := F2_ICMSRET+tSD2->D2_ICMSRET
	endif
	                   
	
	tSF2->F2_TIPO	 := "N"
	tSF2->F2_TIPOCLI := SA1->A1_TIPO
	//SF2->F2_VEND1 := SL1->L1_VEND
	tSF2->F2_BASEISS := IF(Empty(tSD2->D2_CODISS),F2_BASEISS,F2_BASEISS+ tSD2->D2_TOTAL)
	tSF2->F2_VALISS  := IF(Empty(tSD2->D2_CODISS),F2_VALISS ,F2_VALISS + tSD2->D2_VALICM)
	tSF2->F2_BRICMS  := F2_BRICMS+tSD2->D2_BRICMS
	tSF2->F2_DESCONT := F2_DESCONT + tSD2->D2_DESCON
	tSF2->F2_HORA	 := SubStr(Time(),1,5)
	
	If cPaisLoc # "MEX" .and. cPaisLoc # "BRA"		//Chile
		Field->F2_VALIMP1:=F2_VALIMP1 + tSD2->D2_VALIMP1
		Field->F2_VALIMP2:=F2_VALIMP2 + tSD2->D2_VALIMP2
		Field->F2_VALIMP3:=F2_VALIMP3 + tSD2->D2_VALIMP3
		Field->F2_VALIMP4:=F2_VALIMP4 + tSD2->D2_VALIMP4
		Field->F2_VALIMP5:=F2_VALIMP5 + tSD2->D2_VALIMP5
		Field->F2_VALIMP6:=F2_VALIMP6 + tSD2->D2_VALIMP6
		Field->F2_BASIMP1:=F2_BASIMP1 + tSD2->D2_BASIMP1
		Field->F2_BASIMP2:=F2_BASIMP2 + tSD2->D2_BASIMP2
		Field->F2_BASIMP3:=F2_BASIMP3 + tSD2->D2_BASIMP3
		Field->F2_BASIMP4:=F2_BASIMP4 + tSD2->D2_BASIMP4
		Field->F2_BASIMP5:=F2_BASIMP5 + tSD2->D2_BASIMP5
		Field->F2_BASIMP6:=F2_BASIMP6 + tSD2->D2_BASIMP6
		Field->F2_VALBRUT := F2_VALBRUT + Round(tSD2->D2_TOTAL,nDecs)
		Field->F2_VALFAT   := tSF2->F2_VALBRUT
		Field->F2_MOEDA    := 1
		Field->F2_TXMOEDA	  := 0
	Else
		tSF2->F2_DESCONT:= 0
		tSF2->F2_VALBRUT:= tSF2->F2_VALMERC
		tSF2->F2_VALFAT := tSF2->F2_VALBRUT
		tSF2->F2_MOEDA  := 1
		tSF2->F2_TXMOEDA:= 0
	Endif
	
	Dbcommit()
	DbUnlock()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera uma matriz com as Notas que Serao Impressas            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Ascan(aNota, { |x| x[1] = SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA } ) = 0
		Aadd(aNota,{SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA,SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_CLIENTE,SD2->D2_LOJA})
	EndIf
	
	DbSelectArea("tSD2")
	tSD2->(DbSkip())
	
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravo Data da emissao no F2_FATURA para indicar que foi Gerada  ³
//³ Nota Fiscal                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY:= 1 to len(aNFiscal)
	If aScan(aNFatura,aNfiscal[NY]) == 0
		dbSelectArea("SF2")
		dbSetOrder( 1 )           //  F2_DOC + F2_SERIE
		dbSeek(xFilial("SF2") + aNfiscal[NY])
		Reclock("SF2",.F.)
		Field->F2_FATURA := dDatabase
		If nOpcoes1 == 1
			Field->F2_AGLUT  := "1"
		Endif
		msUnlock()
		dbCommit()
		If nOpcoes1 == 1		//Aglutinada
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ O Numero da Nota Fiscal sera gravado nos campos D2_NOTFAT e    ³
			//³ D2_SERFAT do CUPOM original.								     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SD2")
			DbSetOrder(3)
			DbSeek(xFilial("SD2")+aNFiscal[nY])
			While !SD2->(Eof()) .And. SD2->D2_DOC+SD2->D2_SERIE == aNFiscal[nY]
				RecLock("SD2",.F.)
				SD2->D2_NOTFAT := tSF2->F2_DOC
				SD2->D2_SERFAT := tSF2->F2_SERIE
				MsUnlock()
				DbSkip()
			End
		EndIf
	Endif
Next

// Gravacao do Imposto no SF2 temporario
aImpTes := {}
DbSelectArea("SFC")
DbSetOrder(1)
If DbSeek(xFilial("SFC") + cTesNota)
	While !SFC->(EOF())
		If FC_TES == cTesNota
			AADD(aImpTes,SFC->FC_IMPOSTO)
		Endif
		DbSkip()
	End
	For Cnt := 1 to Len(aImpTes)
		DbSelectArea("SFB")
		If DbSeek(xFilial("SFB") + aImpTes[cnt])
			_cCPOBASC := "F2_BASIMP"+SFB->FB_CPOLVRO
			_cCPOVRSC := "F2_VALIMP"+SFB->FB_CPOLVRO
			If RecLock("tSF2",.F.)
				tSF2->&_cCPOBASC := tSF2->F2_VALMERC / ((SFB->FB_ALIQ / 100) + 1)
				tSF2->&_cCPOVRSC := tSF2->F2_VALMERC - tSF2->&_cCPOBASC
			Endif
			DbUnlock()
			DbCommit()
		Endif
	Next Cnt
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamo a Rotina de Impressao destas Notas Fiscais            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EmiteNF()

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GcSD2Alias³ Autor ³ Almeida               ³ Data ³ 15.05.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao de Arquivo Temporario para Agrotinar Notas Fiscais³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GcSD2Alias(lOpc) 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kodak    												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GcSD2Alias(lOpc)

Local cnt     :=0

If lOpc                 // Append Novo Registro
	DbSelectArea("tSD2")
	// Grava Campo a Campo
	Reclock("tSD2",.T.)
	For cnt:= 1 to len(aStruSD2)
		// Verifico se existe o Campo na base que sera appendada
		// Nao necessario pois o tSD2 e uma copia do SD2
		//if Ascan(aHeaderOri,aStruSD2[cnt][1]) # 0
		Field->&(aStruSD2[cnt][1]):= SD2->&(aStruSD2[cnt][1])
		//Endif
	Next cnt
	Msunlock()              // Soma as Quantidades
	dbcommit()
Else
	DbselectArea("SF4")
	Dbsetorder(1)
	Dbseek(xFilial("SF4")+ SD2->D2_TES)
	DbselectArea("SB1")
	Dbsetorder(1)
	Dbseek(xFilial("SB1")+ SD2->D2_COD)
	DbSelectArea("tSD2")
	Reclock("tSD2",.F.)
	Field->D2_VALIPI:= tSD2->D2_VALIPI + SD2->D2_VALIPI
	Field->D2_VALICM:= tSD2->D2_VALICM + SD2->D2_VALICM
	Field->D2_CUSTO1:= tSD2->D2_CUSTO1 + SD2->D2_CUSTO1
	Field->D2_QUANT := tSD2->D2_QUANT + SD2->D2_QUANT
	Field->D2_TOTAL := tSD2->D2_TOTAL + SD2->D2_TOTAL
	Field->D2_BASEICM:= tSD2->D2_BASEICM + SD2->D2_BASEICM
	Field->D2_CUSTO1 := tSD2->D2_CUSTO1 + SD2->D2_CUSTO1
	Field->D2_CUSTO2 := tSD2->D2_CUSTO2 + SD2->D2_CUSTO2
	Field->D2_CUSTO3 := tSD2->D2_CUSTO3 + SD2->D2_CUSTO3
	Field->D2_CUSTO4 := tSD2->D2_CUSTO4 + SD2->D2_CUSTO4
	Field->D2_CUSTO5 := tSD2->D2_CUSTO5 + SD2->D2_CUSTO5
	Field->D2_COMIS1 := tSD2->D2_COMIS1 + SD2->D2_COMIS1
	Field->D2_COMIS2 := tSD2->D2_COMIS2 + SD2->D2_COMIS2
	Field->D2_COMIS3 := tSD2->D2_COMIS3 + SD2->D2_COMIS3
	Field->D2_COMIS4 := tSD2->D2_COMIS4 + SD2->D2_COMIS4
	Field->D2_COMIS5 := tSD2->D2_COMIS5 + SD2->D2_COMIS5
	Field->D2_DESCON := tSD2->D2_DESCON + SD2->D2_DESCON
	Field->D2_PRCVEN := tSD2->D2_TOTAL / tSD2->D2_QUANT
	Field->D2_PRUNIT := (tSD2->D2_DESCON + tSD2->D2_TOTAL) / tSD2->D2_QUANT
	nDescD2 := (D2_DESCON / D2_TOTAL) * 100

	if cPaisLoc == "BRA"
		If SF4->F4_ISS == "S"
			Field->D2_PICM	:= SB1->B1_ALIQISS
			Field->D2_CODISS := SB1->B1_CODISS
		Else
			Field->D2_PICM  := AliqIcms("N","S",SA1->A1_TIPO,"I")
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso Exista ICM Retido na Fonte e Cliente Tipo "S"olidario Grava ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPICMRET := SB1->B1_PICMRET
		cGRTRIB  := SB1->B1_GRTRIB
		If ( SA1->A1_TIPO == "S" .Or. SA1->A1_TIPO == "F" ) .And. SF4->F4_ICM = "S"
			aIcmsSol := LjIcmsSol(@adifcalc,cGRTRIB, nPICMRET, tSD2->D2_TOTAL , tSD2->D2_VALIPI , tSD2->D2_VALICM )
			Field->D2_BRICMS  := aIcmsSol[1]
			Field->D2_ICMSRET := aIcmsSol[2]
		EndIf
	Endif
	If cPaisLoc <> "BRA"		// Chile
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os valores dos impostos do  SL2 no SD2 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Field->D2_VALIMP1:=tSD2->D2_VALIMP1 + SD2->D2_VALIMP1
		Field->D2_VALIMP2:=tSD2->D2_VALIMP2 + SD2->D2_VALIMP2
		Field->D2_VALIMP3:=tSD2->D2_VALIMP3 + SD2->D2_VALIMP3
		Field->D2_VALIMP4:=tSD2->D2_VALIMP4 + SD2->D2_VALIMP4
		Field->D2_VALIMP5:=tSD2->D2_VALIMP5 + SD2->D2_VALIMP5
		Field->D2_VALIMP6:=tSD2->D2_VALIMP6 + SD2->D2_VALIMP6
		Field->D2_BASIMP1:=tSD2->D2_BASIMP1 + SD2->D2_BASIMP1
		Field->D2_BASIMP2:=tSD2->D2_BASIMP2 + SD2->D2_BASIMP2
		Field->D2_BASIMP3:=tSD2->D2_BASIMP3 + SD2->D2_BASIMP3
		Field->D2_BASIMP4:=tSD2->D2_BASIMP4 + SD2->D2_BASIMP4
		Field->D2_BASIMP5:=tSD2->D2_BASIMP5 + SD2->D2_BASIMP5
		Field->D2_BASIMP6:=tSD2->D2_BASIMP6 + SD2->D2_BASIMP6
		Field->D2_ALQIMP1:=IIf(Empty(tSD2->D2_ALQIMP1),SD2->D2_ALQIMP1,tSD2->D2_ALQIMP1)
		Field->D2_ALQIMP2:=IIf(Empty(tSD2->D2_ALQIMP2),SD2->D2_ALQIMP2,tSD2->D2_ALQIMP2)
		Field->D2_ALQIMP3:=IIf(Empty(tSD2->D2_ALQIMP3),SD2->D2_ALQIMP3,tSD2->D2_ALQIMP3)
		Field->D2_ALQIMP4:=IIf(Empty(tSD2->D2_ALQIMP4),SD2->D2_ALQIMP4,tSD2->D2_ALQIMP4)
		Field->D2_ALQIMP5:=IIf(Empty(tSD2->D2_ALQIMP5),SD2->D2_ALQIMP5,tSD2->D2_ALQIMP5)
		Field->D2_ALQIMP6:=IIf(Empty(tSD2->D2_ALQIMP6),SD2->D2_ALQIMP6,tSD2->D2_ALQIMP6)
	EndIf
	Msunlock()
	dbcommit()
Endif

Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GtSD2Mex ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 21.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao de Arquivo Temporario SD2 Mexico                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GtSD2Mex(_lNovo,_cCodPro,_cAlias)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kodak    												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GtSD2Mex(_lNovo,_cCodPro,_cAlias)

// Gerar tSD2 e SD2
Local cnt := 0
DbSelectArea("tSD2")
If _lNovo
	Reclock("tSD2",.T.)
	DbselectArea("SF4")
	Dbsetorder(1)
	Dbseek(xFilial("SF4")+ GETMV("MV_TESNOTA"))
	DbselectArea("SB1")
	Dbsetorder(1)
	Dbseek(xFilial("SB1")+ _cCodPro)
	DbSelectArea("tSD2")
	// Cadastro Padrao
	Field->D2_FILIAL  := xFilial("SD2")
	Field->D2_COD     := _cCodPro
	Field->D2_UM      := SB1->B1_UM
	Field->D2_SEGUM   := SB1->B1_SEGUM
	Field->D2_TES     := SF4->F4_CODIGO
	Field->D2_CF      := SF4->F4_CF
	Field->D2_CONTA   := SB1->B1_CONTA
	Field->D2_PEDIDO  := ""   // Vai Controlar ????
	Field->D2_ITEMPV  := ""   // Vai Controlar ????
	Field->D2_CLIENTE := GETMV("MV_CLIAGLU")
	Field->D2_LOJA    := "01"
	Field->D2_DOC     := ""   // De onde busco ????
	Field->D2_EMISSAO := dDataBase
	Field->D2_GRUPO   := SB1->B1_GRUPO
	Field->D2_TP      := SB1->B1_TIPO
	Field->D2_SERIE   := ""   // De onde busco ????
	If _cAlias == "SD2"
		// Movimento de Ventas del Dia e Facturas Del Cliente
		Field->D2_VALIPI  := SD2->D2_VALIPI
		Field->D2_VALICM  := SD2->D2_VALICM
		Field->D2_CUSTO1  := SD2->D2_CUSTO1
		Field->D2_QUANT   := SD2->D2_QUANT
		If _cCodPro $ Trim(GetMv("MV_PRODFAT")) // + "/" + Trim(GetMv("MV_PRODCRE"))
			Field->D2_TOTAL   := SD2->D2_TOTAL * (-1)
		Else
			Field->D2_TOTAL   := SD2->D2_TOTAL
		Endif
		Field->D2_BASEICM := SD2->D2_BASEICM
		Field->D2_CUSTO1  := SD2->D2_CUSTO1
		Field->D2_CUSTO2  := SD2->D2_CUSTO2
		Field->D2_CUSTO3  := SD2->D2_CUSTO3
		Field->D2_CUSTO4  := SD2->D2_CUSTO4
		Field->D2_CUSTO5  := SD2->D2_CUSTO5
		Field->D2_COMIS1  := SD2->D2_COMIS1
		Field->D2_COMIS2  := SD2->D2_COMIS2
		Field->D2_COMIS3  := SD2->D2_COMIS3
		Field->D2_COMIS4  := SD2->D2_COMIS4
		Field->D2_COMIS5  := SD2->D2_COMIS5
		Field->D2_DESCON  := SD2->D2_DESCON
		Field->D2_PRCVEN  := tSD2->D2_TOTAL / tSD2->D2_QUANT
		Field->D2_PRUNIT  := (tSD2->D2_DESCON + tSD2->D2_TOTAL) / tSD2->D2_QUANT
		//       nDescD2 := (D2_DESCON / D2_TOTAL) * 100
		//     	 If nDescD2 > 100.00
		//      	nDescD2 := 100.00
		//       Endif
		//       Field->D2_DESC := nDescD2
		Field->D2_VALIMP1 := SD2->D2_VALIMP1
		Field->D2_VALIMP2 := SD2->D2_VALIMP2
		Field->D2_VALIMP3 := SD2->D2_VALIMP3
		Field->D2_VALIMP4 := SD2->D2_VALIMP4
		Field->D2_VALIMP5 := SD2->D2_VALIMP5
		Field->D2_VALIMP6 := SD2->D2_VALIMP6
		Field->D2_BASIMP1 := SD2->D2_BASIMP1
		Field->D2_BASIMP2 := SD2->D2_BASIMP2
		Field->D2_BASIMP3 := SD2->D2_BASIMP3
		Field->D2_BASIMP4 := SD2->D2_BASIMP4
		Field->D2_BASIMP5 := SD2->D2_BASIMP5
		Field->D2_BASIMP6 := SD2->D2_BASIMP6
		Field->D2_ALQIMP1 := IIf(Empty(tSD2->D2_ALQIMP1),SD2->D2_ALQIMP1,tSD2->D2_ALQIMP1)
		Field->D2_ALQIMP2 := IIf(Empty(tSD2->D2_ALQIMP2),SD2->D2_ALQIMP2,tSD2->D2_ALQIMP2)
		Field->D2_ALQIMP3 := IIf(Empty(tSD2->D2_ALQIMP3),SD2->D2_ALQIMP3,tSD2->D2_ALQIMP3)
		Field->D2_ALQIMP4 := IIf(Empty(tSD2->D2_ALQIMP4),SD2->D2_ALQIMP4,tSD2->D2_ALQIMP4)
		Field->D2_ALQIMP5 := IIf(Empty(tSD2->D2_ALQIMP5),SD2->D2_ALQIMP5,tSD2->D2_ALQIMP5)
		Field->D2_ALQIMP6 := IIf(Empty(tSD2->D2_ALQIMP6),SD2->D2_ALQIMP6,tSD2->D2_ALQIMP6)
		
	Endif
Else
	Reclock("tSD2",.F.)
	If _cAlias == "SD2"
		Field->D2_VALIPI  := tSD2->D2_VALIPI  + SD2->D2_VALIPI
		Field->D2_VALICM  := tSD2->D2_VALICM  + SD2->D2_VALICM
		Field->D2_CUSTO1  := tSD2->D2_CUSTO1  + SD2->D2_CUSTO1
		Field->D2_QUANT   := tSD2->D2_QUANT   + SD2->D2_QUANT
		If _cCodPro $ Trim(GetMv("MV_PRODFAT")) // + "/" + Trim(GetMv("MV_PRODCRE"))
			Field->D2_TOTAL   := tSD2->D2_TOTAL   + ( SD2->D2_TOTAL * (-1))
		Else
			Field->D2_TOTAL   := tSD2->D2_TOTAL   + SD2->D2_TOTAL
		Endif
		Field->D2_BASEICM := tSD2->D2_BASEICM + SD2->D2_BASEICM
		Field->D2_CUSTO1  := tSD2->D2_CUSTO1  + SD2->D2_CUSTO1
		Field->D2_CUSTO2  := tSD2->D2_CUSTO2  + SD2->D2_CUSTO2
		Field->D2_CUSTO3  := tSD2->D2_CUSTO3  + SD2->D2_CUSTO3
		Field->D2_CUSTO4  := tSD2->D2_CUSTO4  + SD2->D2_CUSTO4
		Field->D2_CUSTO5  := tSD2->D2_CUSTO5  + SD2->D2_CUSTO5
		Field->D2_COMIS1  := tSD2->D2_COMIS1  + SD2->D2_COMIS1
		Field->D2_COMIS2  := tSD2->D2_COMIS2  + SD2->D2_COMIS2
		Field->D2_COMIS3  := tSD2->D2_COMIS3  + SD2->D2_COMIS3
		Field->D2_COMIS4  := tSD2->D2_COMIS4  + SD2->D2_COMIS4
		Field->D2_COMIS5  := tSD2->D2_COMIS5  + SD2->D2_COMIS5
		Field->D2_DESCON  := tSD2->D2_DESCON  + SD2->D2_DESCON
		Field->D2_PRCVEN  := tSD2->D2_TOTAL / tSD2->D2_QUANT
		Field->D2_PRUNIT  := (tSD2->D2_DESCON + tSD2->D2_TOTAL) / tSD2->D2_QUANT
		nDescD2 := (D2_DESCON / D2_TOTAL) * 100
		If nDescD2 > 100.00
			nDescD2 := 100.00
		Endif
		Field->D2_DESC    := nDescD2
		Field->D2_VALIMP1 := tSD2->D2_VALIMP1 + SD2->D2_VALIMP1
		Field->D2_VALIMP2 := tSD2->D2_VALIMP2 + SD2->D2_VALIMP2
		Field->D2_VALIMP3 := tSD2->D2_VALIMP3 + SD2->D2_VALIMP3
		Field->D2_VALIMP4 := tSD2->D2_VALIMP4 + SD2->D2_VALIMP4
		Field->D2_VALIMP5 := tSD2->D2_VALIMP5 + SD2->D2_VALIMP5
		Field->D2_VALIMP6 := tSD2->D2_VALIMP6 + SD2->D2_VALIMP6
		Field->D2_BASIMP1 := tSD2->D2_BASIMP1 + SD2->D2_BASIMP1
		Field->D2_BASIMP2 := tSD2->D2_BASIMP2 + SD2->D2_BASIMP2
		Field->D2_BASIMP3 := tSD2->D2_BASIMP3 + SD2->D2_BASIMP3
		Field->D2_BASIMP4 := tSD2->D2_BASIMP4 + SD2->D2_BASIMP4
		Field->D2_BASIMP5 := tSD2->D2_BASIMP5 + SD2->D2_BASIMP5
		Field->D2_BASIMP6 := tSD2->D2_BASIMP6 + SD2->D2_BASIMP6
		Field->D2_ALQIMP1 := IIf(Empty(tSD2->D2_ALQIMP1),SD2->D2_ALQIMP1,tSD2->D2_ALQIMP1)
		Field->D2_ALQIMP2 := IIf(Empty(tSD2->D2_ALQIMP2),SD2->D2_ALQIMP2,tSD2->D2_ALQIMP2)
		Field->D2_ALQIMP3 := IIf(Empty(tSD2->D2_ALQIMP3),SD2->D2_ALQIMP3,tSD2->D2_ALQIMP3)
		Field->D2_ALQIMP4 := IIf(Empty(tSD2->D2_ALQIMP4),SD2->D2_ALQIMP4,tSD2->D2_ALQIMP4)
		Field->D2_ALQIMP5 := IIf(Empty(tSD2->D2_ALQIMP5),SD2->D2_ALQIMP5,tSD2->D2_ALQIMP5)
		Field->D2_ALQIMP6 := IIf(Empty(tSD2->D2_ALQIMP6),SD2->D2_ALQIMP6,tSD2->D2_ALQIMP6)
	Endif
Endif                                          
MsUnlock()
DbCommit()
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³  GtSF2   ³ Autor ³ Almeida               ³ Data ³ 15.05.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gero um arquivo temporario do SF2 e ao mesmo tempo pego    ³±±
±±³          ³ este arquivo temporario e appendo na base                  ³±±
±±³          ³ Quando sai da funcao esta setado no arquivo Temporario     ³±±
±±³          ³ o qual sera recalculado durante a inclusao dos SD2         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GtSF2()	      						                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kodak    												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GtSF2()
Local nopcao
Local nopcao3
Local cnt

DbSelectArea("tSF2")
Reclock("tSF2",.T.)
Field->F2_FILIAL  := xFilial("SF2")
Field->F2_EMISSAO := dDataBase
Field->F2_ESPECIE := IIf(cPaisLoc=="BRA","","NF")
Field->F2_CLIENTE := SA1->A1_COD
Field->F2_LOJA	  := SA1->A1_LOJA
Field->F2_EST 	  := SA1->A1_EST
Field->F2_DUPL  	  := ""
Field->F2_ECF   	  := ""
Field->F2_DOC   	  := cNumNota
Field->F2_SERIE   := cSerie
Field->F2_VALBRUT := 0
Field->F2_VALICM  := 0
Field->F2_BASEICM := 0
Field->F2_VALIPI	  := 0
Field->F2_BASEIPI  := 0
Field->F2_VALMERC := 0
Field->F2_DESCONT := 0
Field->F2_ICMSRET := 0
Field->F2_VALFAT  := 0
Field->F2_BASEISS := 0
Field->F2_VALISS  := 0
Field->F2_MOEDA    := 0
Field->F2_TXMOEDA  := 0
Field->F2_NFCUPOM  := SF2->F2_SERIE+SF2->F2_DOC
Field->F2_FATURA    := dDatabase

msUnlock()
dbCommit()
cnt:=0
DbSelectArea("SF2")

// Grava Campo a Campo
Reclock("SF2",.T.)
For cnt:= 1 to len(aStruSF2)
	// Verifico se existe o Campo na base que sera appendada
	// Nao necessario pois o tSD2 e uma copia do SD2
	//if Ascan(aHeaderOri,aStru[cnt][1]) # 0
	Field->&(aStruSF2[cnt][1]):= tSF2->&(aStruSF2[cnt][1])
	//Endif
Next cnt
Field->F2_ININOTA  := SF2->F2_DOC + SF2->F2_SERIE  //Guarda a Nota Inicial
Field->F2_NFCUPOM  := aNFiscal[1]
MsUnlock()
dbcommit()
DbSelectArea("tSF2")

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ EmiteNF    ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Emissao de Nota Fiscal PrintColor                            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              								    ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EmiteNF()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Portanto devo estar ponteirado em SL1 para poder gerar todas as NF       ³
//³envolvidas no Processo.                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aArea     := GetArea()
Local   aAreaSL1  := SL1->(GetArea())
Local   aAreaSL2  := SL2->(GetArea())
Local   aAreaSF2  := SF2->(GetArea())
Local   aAreaSD2  := SD2->(GetArea())
Local   yn        := 0
Local   cCliNota  := SL1->L1_CLIENTE,cLojNota := SL1->L1_LOJA
Local   cSer      := SL1->L1_SERIE,cDoc := SL1->L1_DOC,cOrcamen := SL1->L1_NUM
Local   cNota     := CriaVar("F2_DOC")		//Space(6)
Local   aDadosCli := {}

Private MV_PAR01  := CriaVar("F2_DOC")       // da NF
Private MV_PAR02  := Criavar("F2_DOC")       // ate' nf
Private MV_PAR03  := Criavar("F2_SERIE")     // serie
Private MV_PAR04  := 2								// nf entrada/saida
Private MV_PAR05  := 2                 			// pergunta dados do cliente
Private MV_PAR06  := 1                 			// servico / envelopes
Private nLastKey  := 0
Private aReturn   := {}
Private aConfImp  := ConfImpres()    //aConfImp[1] - Drive da Impressora
//aConfImp[2] - Porta da Impressora
//aConfImp[3] - Arquivo configurador de Nota Fiscal

If Len(aConfImp)=0                  //Ocorreu erro
	Return
Endif

aReturn := { "", 1, "" , 2, 3, aConfImp[1,2] , "",IndexOrd() }

IF !FILE(aConfImp[1,3])
	Help(" ",1,"NOARQPAR")
	Return .F.
endIf

For yn := 1 to len(aNota)
	DbSelectArea("tSF2")
	DbSetOrder(1)
	If DbSeek(tSF2->F2_FILIAL+aNota[yn,1])
		
		SetPrint(Alias(),"","","",,,,.F.,,,,,,,aConfImp[1,1],.T.,,aConfImp[1,2])
		
		If nLastKey == 27
			Return(.F.)
		EndIf
		
		SetDefault(aReturn,Alias())
		
		aDadosCli := {}
		
		If "KEXR130" $ Alltrim(FunName())
			// Nota Fiscal soGetMV("MV_CLIPAD")GetMV("MV_CLIPAD")GetMV("MV_CLIPAD")GetMV("MV_CLIPAD")bre Cupom
			// nOpcoes1 == Notas Fiscais Agrutinadas
			//		    If tSF2->F2_CLIENTE == GetMV("MV_CLIPAD")  .or. nopcoes1 == 1  // Marcelo L. Hruschka
			If MsgYesNo(OemToAnsi(STR0048))
				aDadosCli := TelaDados()
			Endif
			//	     	Endif	// Marcelo L. Hruschka
		EndIf
		cNota := tSF2->F2_DOC
		
		MV_PAR01 := aNota[yn,2]
		MV_PAR02 := aNota[yn,2]
		MV_PAR03 := aNota[yn,3]
		
		//Esta funcao esta no KEXR670
		NFMexico(cNota,aDadosCli,aConfImp[1,3],"TSF2","TSD2")  // Numero da nota
		// Dados do Cliente
		// Modelo da NF
		// Alias do SF2 Temporario
		// Alias do SD2 Temporario
		
		//Comando para nao pular linhas apos impressao da ultima pagina
		SetPgEject(.F.)
		
		Set Device To Screen
		
		MS_FLUSH()
		
	EndIf
Next yn

Set Printer To
Set Device  To Screen

RestArea(aAreaSL1)
RestArea(aAreaSL2)
RestArea(aAreaSF2)
RestArea(aAreaSD2)
RestArea(aArea)

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ FechaArqs  ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Fecha os arquivos e os indices temporarios.					    ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              									          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FechaArqs()

// Arquivos Temporadios do SF2
tSF2->(DbCloseArea())
Ferase(cIndexSF2+OrdBagExt())  // Deleta Indice
Ferase(cArqSF2 + ".DBF")                 // Deleta Arquivo

// Arquivos Temporadios do SD2
tSD2->(DbCloseArea())
Ferase(cISD2_1+OrdBagExt()) // Deleta Indices
Ferase(cISD2_2+OrdBagExt())
Ferase(cISD2_3+OrdBagExt())
Ferase(cArqSD2 + ".DBF")                  // Deleta Arquivo

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ Cancela    ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Cancela a Nota Fiscal X Cupom.  					    				 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              									          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Cancela()

Local   aAreaSD2
Local   nH

ProcRegua(Len(aDelNF))

For nH := 1 To Len(aDelNF)
	
	IncProc()
	
	DbSelectArea("SD2")
	//	DbSetOrder(13)			//D2_FILIAL+D2_NOTFAT+D2_SERFAT
	DbOrderNickName("KEXSD25")
	DbSeek(xFilial("SD2")+aDelNF[nH])
	While !SD2->(Eof()) .And. SD2->D2_NOTFAT+SD2->D2_SERFAT == aDelNF[nH]
		
		DbSelectArea("SF2")
		DbSetOrder(1)
		DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE)
		//Libera campo F2_FATURA do Cupom
		RecLock("SF2",.F.)
		SF2->F2_FATURA := CTOD("")
		If cPaisLoc == "MEX"
			SF2->F2_AGLUT  := " "
		EndIf
		MsUnlock()
		
		//Avanco para o proximo registro
		DbSelectArea("SD2")
		DbSkip()
		
		//Guarda area do SD2
		aAreaSD2 := GetArea()
		
		//Volta para alterar o registro anterior
		DbSelectArea("SD2")
		DbSkip(-1)
		
		//Zera os campos D2_NOTFAT e D2_SERFAT
		RecLock("SD2",.F.)
		SD2->D2_NOTFAT := ""
		SD2->D2_SERFAT := ""
		MsUnlock()
		
		//Retorna area do SD2
		RestArea(aAreaSD2)
		
	End
	
Next nH

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ DefCupons  ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 25/06/01 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Abre Janela para selecao dos Tickets a serem gerados faturas ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              								    ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±³                         ATUALIZACOES SOFRIDAS                           ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao              ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Magh Moura  ³07/09/05³003000³Inclusao de Botao Cancelar.                 ³ ±±
±±³            ³        ³200500³                                            ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DefCupons(cCliente2,lRetDefCupons)

Local aCampos    := {}
Local aArqTmp    := {}
Local aReg       := {}
Local nLin       := 0
Local nPos       := 0
Local aArea      := GetArea()
                                             

Private aTemp := {}

// Monta a Extrutura do Arquivo Temporario
aTam:=TamSX3("PA1_OK")
AADD(aArqTmp,{"TRB_OK"    ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("F2_DOC")
AADD(aArqTmp,{"TRB_DOC"   ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("F2_SERIE")
AADD(aArqTmp,{"TRB_SERIE" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("F2_VALMERC")
AADD(aArqTmp,{"TRB_TOTAL" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("F2_HORA")
AADD(aArqTmp,{"TRB_HORA"  ,"C",aTam[1],aTam[2]})

// Cria Arquivo Temporario com  os Campos
cNomeArq:=CriaTrab(aArqTmp)
dbUseArea(.T.,, cNomeArq, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )

DbSelectArea("SF2")
DbOrderNickName("KEXSF22")
DbSeek(XFilial("SF2") + dtos(dDataBase))

// Monta o Arquivo Temporario
DbSelectArea("SF2")
While !SF2->(eof())
	
	If !Empty(SF2->F2_FATURA)
		SF2->(DbSkip())
		Loop
	Endif
	
	If SF2->F2_CLIENTE <> cCliente2
		SF2->(DbSkip())
		Loop
	Endif
	
	If SF2->F2_EMISSAO <> dDataBase
		Exit
	Endif
	
	AADD(areg,recno())    // GUARDA O REGISTRO CORRESPONDENTE
	RecLock("TRB",.T.)
	TRB->TRB_DOC   := SF2->F2_DOC
	TRB->TRB_SERIE := SF2->F2_SERIE
	TRB->TRB_TOTAL := SF2->F2_VALMERC
	TRB->TRB_HORA  := SF2->F2_HORA
	MsUnlock()
	
	SF2->(DBSKIP())
	
Enddo

// Matriz utilizada para Visualizar na Tela o Browse
DbSelectArea("TRB")
dbGoTop()
AADD(aCampos,{"TRB_OK"    , " "})
AADD(aCampos,{"TRB_DOC"   ,OemToAnsi(STR0039)})
AADD(aCampos,{"TRB_SERIE" ,OemToAnsi(STR0040)})
AADD(aCampos,{"TRB_TOTAL" ,OemToAnsi(STR0041),"@E 999,999,999.99","10","2"})
AADD(aCampos,{"TRB_HORA"  ,OemToAnsi(STR0042)})

lJaneCont:=.F.
@ 229,121 To 412,545 Dialog Tickdlg Title OemToAnsi(STR0043)
@ 1,3 To 71,210
@ 6,8 TO 66,205 BROWSE "TRB" FIELDS aCampos MARK "TRB_OK" Object oBrwEnv
@ 74,150 BmpButton Type 1 Action (lJaneCont:=.T.,IncluiTik())
@ 74,180 BmpButton Type 2 Action (lRetDefCupons:= .F.,Tickdlg:End())

dbSelectArea("TRB")
dbGoTop()
While !TRB->(EOF())
	RecLock("TRB",.f.)
	TRB->TRB_OK := ThisMark()
	MsUnlock()
	TRB->(dbSkip())
EndDo
dbGoTop()
Dlgrefresh(Tickdlg)

Activate Dialog Tickdlg CENTERED VALID lJaneCont

TRB->(DBCLOSEAREA())
Ferase(cNomeArq+".DBF")

RetIndex("SF2")
DbGoTop()
RestArea(aArea)

Return(aTemp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IncluiTik º Autor ³ Marcelo L.Hruschka º Data ³  25/06/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Funcao para incluir no array aNFiscal os tickets seleciona- º±±
±±º          ³dos.                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KODAK                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IncluiTik()

DbGotop()
// Rotina para incluir no Array aNFiscal, os tickets selecionados
While !Trb->(eof())
	If Marked("TRB_OK")
		If ASCAN(aTemp,TRB->TRB_DOC + TRB->TRB_SERIE) ==  0
			AADD(aTemp,TRB->TRB_DOC + TRB->TRB_SERIE)
		Endif
	Endif
	DbSkip()
Enddo
Close(Tickdlg)

Return(aTemp)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Kxr130Cons³ Autor ³ Fernando Machima      ³ Data ³ 12/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta dos tickets que geraram NF aglutinada             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Kxr130Cons()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KEXR130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Kxr130Cons()

Local _oDlg
Local oQual
Local _cDoc     := Space(TamSX3("F2_DOC")[1])
Local _cDocNF   := Space(TamSX3("F2_DOC")[1])
Local _cSerie   := Space(TamSX3("F2_SERIE")[1])
Local _cSerieNF := Space(TamSX3("F2_SERIE")[1])
Local _nList    := 1
Local oListParc
Local _aTickets := {}

Aadd(_aTickets,{"   ","      "})  // _aTickets nao pode ser vazio pq gera erro no listbox

@ 189,121 To 452,420 DIALOG _oDlg TITLE OemToAnsi(STR0054)  //"Consulta de tickets"
@ 1,3 To 110,145
@ 10,08 SAY OemToAnsi(STR0055) SIZE 25,8       // "Ticket:"
@ 10,44 GET _cSerie SIZE 15,10 PICTURE "@!"
@ 10,70 GET _cDoc   SIZE 35,10
@ 09,110 BMPBUTTON TYPE 15 ACTION (Kxr130Pesq(@_cSerieNF,@_cDocNF,_cSerie,_cDoc,@_aTickets,@oListParc))
@ 25,08 SAY OemToAnsi(STR0056) SIZE 35,8  //"Nota Fiscal:"
@ 25,44 GET _cSerieNF SIZE 15,10 PICTURE "@!" WHEN .F.
@ 25,70 GET _cDocNF   SIZE 35,10 WHEN .F.

@ 38,08 LISTBOX oListParc FIELDS HEADER OemToAnsi(STR0057),OemToAnsi(STR0058) SIZE 130,65 OF _oDlg PIXEL //Serie/Nota
oListParc:SetArray(_aTickets)
oListParc:bLine := {|| {_aTickets[oListParc:nAt,1],;
_aTickets[oListParc:nAt,2]}}

@ 116,110 BMPBUTTON TYPE 1 ACTION (Close(_oDlg))

ACTIVATE DIALOG _oDlg CENTERED

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Kxr130Pesq³ Autor ³ Fernando Machima      ³ Data ³ 12/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta dos tickets que geraram NF aglutinada             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Kxr130Cons()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KEXR130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Kxr130Pesq(_cSerieNF,_cDocNF,_cSerie,_cDoc,_aTickets,oListParc)
Local aAreaSD2
Local lAchouSD2   := .F.    //Determina se o registro do SD2 do ticket foi encontrado

_aTickets := {}

If Empty(_cDoc)
	MsgStop(OemToAnsi(STR0059))  //"Digite o numero do ticket a ser pesquisado."
	_cSerieNF  := Space(TamSX3("F2_SERIE")[1])
	_cDocNF    := Space(TamSX3("F2_DOC")[1])
Else
	//Busca o ticket
	DbSelectArea("SD2")
	DbSetOrder(3)
	DbSeek(xFilial("SD2")+_cDoc+_cSerie)
	While !Eof() .And. xFilial("SD2")+_cDoc+_cSerie == SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE .And. !lAchouSD2
		If SD2->D2_TIPODOC != "01"
			DbSkip()
			Loop
		EndIf
		
		lAchouSD2  := .T.
	End
	//Recupera a serie e numero da NF aglutinada
	If lAchouSD2
		_cSerieNF  := SD2->D2_SERFAT
		_cDocNF    := SD2->D2_NOTFAT
		If Empty(_cDocNF)
			MsgStop(OemToAnsi(STR0060))  //"Nao foi gerada nenhuma Nota Fiscal para o ticket digitado."
		Else
			aAreaSD2 := SD2->(GetArea())
			
			SD2->(DbOrderNickName("KEXSD25"))
			If SD2->(DbSeek(xFilial("SD2") + _cDocNf + _cSerieNF))
				While !SD2->(Eof()) .and. SD2->D2_NOTFAT == _cDocNF .and. SD2->D2_SERFAT == _cSerieNF
				    If aScan(_aTickets,{|x| AllTrim(x[1]) == Alltrim(SD2->D2_SERIE) .and. AllTrim(x[2]) == Alltrim(SD2->D2_DOC)}) == 0	// caso o SD2 tenha mais de um produto por fatutra/serie exibe uma vez apenas			     
    					Aadd(_aTickets,{SD2->D2_SERIE, SD2->D2_DOC})
					Endif
					SD2->(DbSkip())
				End
			Endif
			
			RestArea(aAreaSD2)
			
		EndIf
	Else
		_cSerieNF  := Space(TamSX3("F2_SERIE")[1])
		_cDocNF    := Space(TamSX3("F2_DOC")[1])
		MsgStop(OemToAnsi(STR0061))  //"Nota Fiscal nao encontrada! Verifique os dados do ticket!"
	EndIf
EndIf

If Len(_aTickets) == 0
   Aadd(_aTickets,{"   ","      "})  // _aTickets nao pode ser vazio pq gera erro no listbox
Endif

oListParc:SetArray(_aTickets)
oListParc:bLine := {|| {_aTickets[oListParc:nAt,1],;
_aTickets[oListParc:nAt,2]}}

Return .T.
