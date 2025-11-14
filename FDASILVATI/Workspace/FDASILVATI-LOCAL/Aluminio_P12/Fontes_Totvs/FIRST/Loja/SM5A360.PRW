#include "TBICONN.CH"
#INCLUDE "SM5A360.CH"
#INCLUDE "PROTHEUS.CH"

#define __F2EMISSAO	2
#define __DOC		3
#define __SERIE		4
#define __CLIENTE	5
#define __LOJA		6
#define __PDV		7
#define __MAPA		8
#define __CF		9
#define  __EST		10
#define __D2EMISSAO 11

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM5A360  ³ Autor ³ Marcos Simidu         ³ Data ³ 28/11/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera livros fiscais para Emissor de Cupom Fiscal.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRSTLOJA                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DATA     ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 19/12/01 ³012070³Edilson ³Foi implementado um parametro na funcao     ³±±
±±³          ³      ³        ³LJ300Proc(), de forma que a mesma considere ³±±
±±³          ³      ³        ³somente registro com ISS quando executada a ³±±
±±³          ³      ³        ³rotina de Mapa Resumo.                      ³±±
±±³ 04/09/02 ³xxxxxx³Edilson ³Correcao na implementacao da macro cExprB.  ³±±
±±³ 03/06/03 ³xxxxxx³Edilson ³Implementada a gravacao do campo F3_OUTRICM ³±±
±±³          ³      ³        ³para os casos em que o parametro MV_ESTADO  ³±±
±±³          ³      ³        ³encontrar-se configurado para o estado de   ³±±
±±³          ³      ³        ³Sergipe conforme regulamento de ICMS        ³±±
±±³          ³      ³        ³decreto Nr. 21400/02                        ³±±
±±³ 05/06/03 ³xxxxxx³Edilson ³Implementada a verificacao da existencia do ³±±
±±³          ³      ³        ³parametro MV_LJSTMR onde caso o conteudo    ³±±
±±³          ³      ³        ³seja .T. o mesmo gera os dados no campo     ³±±
±±³          ³      ³        ³F3_OUTRICM                                  ³±±
±±³ 26/06/03 ³xxxxxx³Edilson ³Implementada a alteracao na gravacao dos    ³±±
±±³          ³      ³        ³valores dos campos quando for registro de   ³±±
±±³          ³      ³        ³uma nota sobre cupom. Os valores devem sair ³±±
±±³          ³      ³        ³zerados pois o imposto ja foi pago na       ³±±
±±³          ³      ³        ³escrituracao do cupom.                      ³±±
±±³ 18/07/03 ³xxxxxx³Edilson ³Implementada a gravacao do campo F3_OBS.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±`
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION LOJA300(cEmp,cFilTrab)
LOCAL oDlg
Local nOpca      := 0
Local lWorkFlow := (! cEmp == NIL .and. ! cFilTrab == NIL)

Local aPerg := {;
{"LJA300","01","Data de ?","¿A Fecha ?","From Date ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","01/01/2005","","","","","","","","","","","","","","","","","","","","","","S"},;
{"LJA300","02","Data Ate ?","¿A Fecha ?","To Date ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","31/12/2005","","","","","","","","","","","","","","","","","","","","","","S"} }

CreateSX1(aPerg)

Private oMainWnd	:=GetMainWnd()

If lWorkFlow
	
	If Select("SX6") == 0
		PREPARE ENVIRONMENT EMPRESA cEmp FILIAL cFilTrab TABLES "SA1" , "SD2" , "SF2" , "SF3" , "SF4" , "SFJ"
	Else
		ChkFile("SA1")
		ChkFile("SD2")
		ChkFile("SF2")
		ChkFile("SF3")
		ChkFile("SF4")
		ChkFile("SFJ")
	EndIf
	
	mv_par01 := dDataBase
	mv_par02 := dDataBase
	
	ConOut("LOJA300 - Start - "+DTOC(dDataBase))
Else

	// Reprocessamento Fiscal
	
	DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0001) FROM  165,145 TO 315,495 PIXEL OF oMainWnd
	
	@ 10, 10 SAY Oemtoansi(STR0002) SIZE 157, 07 OF oDlg PIXEL  // Esta rotina ir  reprocessar os Livros Fiscais referente ao per¡odo
	@ 20, 10 SAY Oemtoansi(STR0003) SIZE 151, 07 OF oDlg PIXEL  // informado para Emissores de Cupom Fiscal.
	@ 30, 10 SAY Oemtoansi(STR0004) SIZE 158, 07 OF oDlg PIXEL  // Este processamento dever  ser executado em mono-usu rio.
	
	DEFINE SBUTTON FROM 50, 109 TYPE 1 ACTION (nOpca:=IIf(Pergunte("LJA300",.T.),1,0),oDlg:End())    ENABLE OF oDlg
	DEFINE SBUTTON FROM 50, 140 TYPE 2 ACTION oDlg:End()	  ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg
	
	If ! nOpca == 1
		Return (.F.)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 - Data Inicial													 ³
	//³ mv_par02 - Data Final														 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica ultima data para operacoes fiscais 					  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If ! FisChkDt(mv_par01) .or. ! FisChkDt(mv_par02)
		Return (.F.)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Modificacao da rotina de reprocessamento de livro fiscal para		   ³
	//³ nao acumular valores quando o Cupom fiscal tiver gerado nota fiscal,   ³
	//³ pois a mesma deve ser destacada na observacao. 		 	 			   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ O processamento foi dividido em dois passos:						   ³
	//³	nProc = 1 --> Processa os ECF's que podem serem acumulados.		       ³
	//³	nProc = 2 --> Processa os ECF's que nao podem serem acumulados, pois   ³
	//³ 			  gerou-se Nota Fiscal e esta deve constar na Observacao.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa o SF3 para nao duplicar informacoes      	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	// Aten‡„o, os registros de ECF desse per¡odo ser„o exclu¡dos do SF3. Continua ?
	If ! MsgYesNo(OemToAnsi(STR0006))
		Return (.F.)
	Endif
	
EndIf

dbSelectArea("SF3")
dbSetOrder(1)
dbSeek(DTOS(mv_par01),.T.)
While !SF3->(EOF()) .and. SF3->F3_ENTRADA >= mv_par01 .and. SF3->F3_ENTRADA <= mv_par02
	IF SF3->F3_SERIE == "ECF" .OR. !Empty(F3_PDV)
		SF3->(RecLOCK("SF3",.F.))
		SF3->(dbDelete())
		SF3->(MsUnlock())
	ENDIF
	SF3->(dbskip())
EndDo

If lWorkFlow
	
	If ! GetMV("MV_MAPARES") == "N"
		R930MResumo(lWorkFlow)
		LJ300Proc(.T.,lWorkFlow)
	Else
		LJ300Proc(.F.,lWorkFlow)
	EndIF
	
	ConOut("LOJA300 - End - "+DTOC(dDataBase))
	
Else
	
	If ! GetMV("MV_MAPARES") == "N"
		Processa({|lEnd| R930MResumo()})
		Processa({|lEnd| LJ300Proc(.T.)})
	Else
		Processa({|lEnd| LJ300Proc()})
	EndIF
	
EndIF

Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LJ300Proc³ Autor ³Edney Soares de Souza  ³ Data ³ 23/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera livros fiscais para Emissor de Cupom Fiscal.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ300Proc( lISS , lWorkFlow )

Local nX         := 0
Local nY         := 0
Local nO		 := 0
Local nZ		 := 0
Local i          := 0
Local nProc      := 0
Local aLivro     := {}
Local aCopiaSF3  := {}
Local aSeek 	 := {ctod("") , "" , "" , "" , "" , "" , "" , "" , "" , ctod("")}
Local cExprA     := ""
Local cExprB     := ""
Local nVlrTotal  := 0
LOCAL lTermino   := .F.
Local cDocAnt    := ""
LOCAL nAliqBus   := 0
Local nEl        := 0
Local nVlrCtb    := 0
Local aFixos     := MatxAfixos()
Local lGravaF3   := .F.
Local lZfranca   := .F.
Local lConsFinal := .F.
Local cNotaAte   := ""
Local nRecSD     := 0
Local cVariavel  := ""
Local cNFCPAnt   := ""
Local nBItemIPI  := 0
Local lIPIBruto  := (GetMV( "MV_IPIBRUT" ) == "S")
Local nDescItem  := 0
Local lProcessa  := .T.

Default lISS 	 := .F.
Default lWorkFlow:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona ordens do arquivos 					       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SD2")
dbSetOrder(7)

dbSelectArea("SF2")
dbSetOrder(3)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor da Gauge de processamento 		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If ! lWorkFlow
	ProcRegua(RecCount())
EndIf

For nProc := 1 to 2
	
	dbSeek("S"+dTos(mv_par01),.T.)
	
	While !Eof() .And. F2_ECF=="S" .and. F2_EMISSAO <= mv_par02 .and. ! lTermino
		
		If if(nProc == 1,!Empty(F2_NFCUPOM),Empty(F2_NFCUPOM))
			dbskip()
			loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa array para utilizacao do Livro Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		aLivro := Array(1,Len(aFixos))
		For i:=1 To Len(aFixos)
			aLivro[1][i] := aFixos[i][2]
		Next
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Totaliza itens SF2 de mesma Serie e Mapa 		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		cNotaAte := ""
		lGravaF3 := .F.
		
		cEspecie := SF2->F2_ESPECIE
		cDocAnt	 := SF2->F2_DOC
		cNFCPAnt := SF2->F2_NFCUPOM
		aSeek[__F2EMISSAO]:= SF2->F2_EMISSAO
		aSeek[__DOC]		:= SF2->F2_DOC
		aSeek[__SERIE]		:= SF2->F2_SERIE
		aSeek[__CLIENTE]	:= GetMV( "MV_CLIPAD" )
		aSeek[__LOJA]		:= SF2->F2_LOJA
		aSeek[__PDV]		:= SF2->F2_PDV
		aSeek[__MAPA]		:= SF2->F2_MAPA
		aSeek[__EST]		:= GetMV( "MV_ESTADO" )
		
		While !Eof() .And. dtos(aSeek[__F2EMISSAO])+aSeek[__SERIE]+aSeek[__PDV]+aSeek[__MAPA]==dTOS(F2_EMISSAO)+F2_SERIE+F2_PDV+F2_MAPA
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Movimenta a Regua de processamento  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			IncProc(OemtoAnsi(STR0005)) // Reprocessando os registros de sa¡das - ECF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega valores de itens negativos (item desconto)						 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			cDocAnt := SF2->F2_DOC
			nValNeg := 0
			dbSelectArea("SD2")
			dbSeek(SF2->F2_PDV+SF2->F2_SERIE+SF2->F2_DOC+SF2->F2_CLIENTE+SF2->F2_LOJA)
			cExprA  := D2_PDV+D2_SERIE+D2_DOC+D2_CLIENTE+D2_LOJA
			cExprB  := "SD2->D2_PDV+SD2->D2_SERIE+SD2->D2_DOC+SD2->D2_CLIENTE+SD2->D2_LOJA"
			
			nRecSD := Recno()
			While !Eof() .and. cExprA == &cExprB
				If D2_TOTAL<0
					nValNeg+=Abs(D2_TOTAL)
				EndIf
				dbSkip()
			EndDo
			dbGoto(nRecSD)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Definicao variaveis para Rotina Saida   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			aSeek[__CF] 		:= "5"+SubStr(SD2->D2_CF,2,Len(SD2->D2_CF))	// Apenas CFO dentro do estado.
			aSeek[__D2EMISSAO]	:= SD2->D2_EMISSAO
			
			While ! eof() .and. cExprA == &cExprB
				If lISS
					If Empty(SD2->D2_CODISS) .And. Empty(SF2->F2_NFCUPOM)
						lProcessa := .F.
					Else
						lProcessa := .T.
					EndIf
				Else
					lProcessa := .T.
				EndIf
				
				If lProcessa
					
					SF4->(dbSeek(SD2->D2_TES))
					cNotaAte  := Iif(Val(SD2->D2_DOC)>Val(cNotaAte),SD2->D2_DOC,cNotaAte)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posiciona Ponteiros dos Arquivos de Cliente    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					dbSelectArea("SA1")
					dbSetOrder(1)
					dbSeek(SF2->F2_CLIENTE+SF2->F2_LOJA)
					lZfranca   := (!Empty(SA1->A1_SUFRAMA).AND.!SA1->A1_CALCSUF=="N")
					lConsFinal := (SA1->A1_TIPO=='F')
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posiciona Arq. Tes para este item	    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					dbSelectArea("SF4")
					dbSetOrder(1)
					dbSeek(SD2->D2_TES)
					
					// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					// ³ Monta Array para gravacao dos Livros Fiscais     ³
					// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					If Empty(SD2->D2_CODISS)
						nAliqBus := If(SF4->F4_BASEICM > 0.00 .and. !Consumo("5"+SubStr(SD2->D2_CF,2,Len(SD2->D2_CF))), SD2->D2_PICM , IIf( SF4->F4_LFICM == "T" , SD2->D2_PICM , 0 ) )
						nAliqBus := If(lZfranca,0,nAliqBus)
						If !Empty(SF2->F2_NFCUPOM)
							nEl := Ascan(aLivro,{|x|x[1] == "5"+SubStr(SD2->D2_CF,2,Len(SD2->D2_CF)) .and. Empty(x[18]).and. x[20] == SF4->F4_NRLIVRO .and.x[24] == SF4->F4_FORMULA})						
						Else
							nEl := Ascan(aLivro,{|x|x[1] == "5"+SubStr(SD2->D2_CF,2,Len(SD2->D2_CF)).and. x[2] == nAliqBus .and. Empty(x[18]).and. x[20] == SF4->F4_NRLIVRO .and.x[24] == SF4->F4_FORMULA})
						Endif
					Else
						nAliqBus := SD2->D2_PICM
						nEl      := Ascan(aLivro,{|x|x[18] == SD2->D2_CODISS .and. x[2] == nAliqBus .and. x[20] == SF4->F4_NRLIVRO .and. x[24] == SF4->F4_FORMULA})
					EndIf
					
					IF nEl == 0 .And. Empty(aLivro[1][1])
						nEl := 1
					Elseif nEl == 0
						AADD(aLivro,Array(Len(aFixos)))
						nEl := Len(aLivro)
						For i :=1 To Len(aFixos)
							aLivro[nEl][i] := aFixos[i][2]
						Next
					EndIf
					
					aLivro[nEl][20] := SF4->F4_NRLIVRO
					aLivro[nEl][24] := SF4->F4_FORMULA
					
					//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
					//º				Atualiza as Colunas de acordo com o TES do Item.		     º
					//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
					
					If SF4->F4_LFICM $ 'ZTIO' .Or. SF4->F4_LFIPI $ 'ZTIO' .or. SF4->F4_LFISS $ 'TIO'
						aLivro[nEl][01] := "5"+SubStr(SD2->D2_CF,2,Len(SD2->D2_CF))
						nVlrCtb := SD2->D2_TOTAL + if(lConsFinal,0,SD2->D2_ICMSRET) + SD2->D2_VALIPI
						If Empty(SD2->D2_CODISS) // Nao trata notas de Servico
							aLivro[nEl][03] += nVlrCtb
						EndIf
						aLivro[nEl][13]+= SD2->D2_DESCON+SD2->D2_DESCZFR
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³				  Tratamento das Colunas do Livro Fiscal (ICM)				 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					IF ! SF4->F4_LFICM $ 'NZ'
						If SF4->F4_BASEICM == 0.00
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Sem Base Reduzida de ICMS 						 ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							
							If SF4->F4_LFICM == 'T' .and. Empty(SD2->D2_CODISS)
								aLivro[nEl][02] := nAliqBus
								If lZFranca
									aLivro[nEl][06] += SD2->D2_BASEICM
								Else
									aLivro[nEl][04] += SD2->D2_BASEICM
								EndIf
								aLivro[nEl][05] += SD2->D2_VALICM
							ElseIf SF4->F4_LFICM == 'I'
								aLivro[nEl][06] += SD2->D2_BASEICM
							ElseIf SF4->F4_LFICM == 'O'
								aLivro[nEl][07] += SD2->D2_BASEICM
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Joga a diferenca entre o V.C e B.C conf. coluna  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							
							If SF4->F4_LFICM == "I"
								aLivro[nEl][06] += SD2->D2_TOTAL - SD2->D2_BASEICM
							ElseIf SF4->F4_LFICM == "O"
								aLivro[nEl][07] += SD2->D2_TOTAL - SD2->D2_BASEICM
							EndIf
						Else
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Com Base Reduzida de ICMS 						 ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							
							If (SF4->F4_LFICM=='T'.or. SF4->F4_BASEICM > 0.00) .and. ! Consumo("5"+SubStr(SD2->D2_CF,2,Len(SD2->D2_CF)))
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Com Base Reduzida de ICM por Exclusao de Acrescimo	 ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								
								aLivro[nEl][02] := nAliqBus
								aLivro[nEl][04] += SD2->D2_BASEICM
								aLivro[nEl][05] += SD2->D2_VALICM
							ElseIf SF4->F4_LFICM == 'I' .and. !Consumo("5"+SubStr(SD2->D2_CF,2,Len(SD2->D2_CF)))
								aLivro[nEl][06] += SD2->D2_BASEICM
							ElseIf SF4->F4_LFICM == 'O' .and. !Consumo("5"+SubStr(SD2->D2_CF,2,Len(SD2->D2_CF)))
								aLivro[nEl][07] += SD2->D2_BASEICM
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Joga a diferenca entre o V.C e B.C conf. coluna  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							
							If SF4->F4_LFICM == "I"
								aLivro[nEl][06] += SD2->D2_TOTAL - SD2->D2_BASEICM
								If Consumo("5"+SubStr(SD2->D2_CF,2,Len(SD2->D2_CF)))
									aLivro[nEl][07] += SD2->D2_BASEICM
								EndIf
							ElseIf SF4->F4_LFICM == "O"
								aLivro[nEl][07] += SD2->D2_TOTAL - SD2->D2_BASEICM
							EndIf
							
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Grava ICMS Solidario no Livro Fiscal no SF3 	     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						
						If (SD2->D2_ICMSRET > 0.00 .Or. GetMV("MV_RETZERO") =="S") .and. SD2->D2_PICM > 0
							aLivro[nEl][14] += SD2->D2_ICMSRET
							aLivro[nEl][22] += SD2->D2_BRICMS
						EndIf
						
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava IPI no Livro Fiscal - SF3 	 	   			 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Calcula base de IPI do item			   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nDescItem := SD2->D2_DESCON + SD2->D2_DESCZFR
					
					If lIPIBruto .and. SF4->F4_TPIPI $ "B "
						nBItemIPI := SD2->D2_TOTAL + nDescItem
					Else
						nBItemIPI := SD2->D2_TOTAL
					EndIf
					
					If SF4->F4_BASEIPI > 0
						nBItemIPI := (nBItemIPI * (SF4->F4_BASEIPI/100))
					EndIf
					
					// Se calcula IPI
					If SF4->F4_IPI == "S"
						
						// Se na TES nao houver % reducao de Base de IPI
						If SF4->F4_BASEIPI = 0
							
							If SF4->F4_LFIPI == "T" 		// IPI Tributado
								aLivro[nEl][08] += nBItemIPI
								aLivro[nEl][09] += SD2->D2_VALIPI
								aLivro[nEl][10] += SD2->D2_TOTAL + IIf( lIPIBruto .and. SF4->F4_TPIPI $ "B ", nDescItem, 0 ) - nBItemIPI
								
							ElseIf SF4->F4_LFIPI == "I"	// Isento de IPI
								aLivro[nEl][10] += nBItemIPI
								aLivro[nEl][19] += SD2->D2_VALIPI
								
							ElseIf SF4->F4_LFIPI == "O"	// Outros de IPI
								aLivro[nEl][11] += nBItemIPI
								aLivro[nEl][19] += SD2->D2_VALIPI
								
							EndIf
							
						Else
							
							aLivro[nEl][08] += nBItemIPI
							aLivro[nEl][09] += SD2->D2_VALIPI
							
							If SF4->F4_LFIPI == "I"		// Isento de IPI
								If SF4->F4_IPI == "R"		// Comerciante nao atacadista
									aLivro[nEl][11] += SD2->D2_TOTAL + IIf( lIPIBruto .and. SF4->F4_TPIPI $ "B ", nDescItem, 0 ) - nBItemIPI
								Else
									aLivro[nEl][10] += SD2->D2_TOTAL + IIf( lIPIBruto .and. SF4->F4_TPIPI $ "B ", nDescItem, 0 ) - nBItemIPI
									aLivro[nEl][19] += SD2->D2_VALIPI
								EndIf
							Else
								aLivro[nEl][11] += SD2->D2_TOTAL + IIf( lIPIBruto .and. SF4->F4_TPIPI $ "B ", nDescItem, 0 ) - nBItemIPI
								aLivro[nEl][19] += SD2->D2_VALIPI
							EndIf
							
						EndIf
						
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava os Registros Fiscais para ISS no SF3. NF Saida Manual  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					If Val(Subs(SD2->D2_CF,1,1)) >= 5 .and. !Empty(SD2->D2_CODISS)
						aLivro[nEl][03] += SD2->D2_TOTAL
						If SD2->D2_TOTAL < 0
							aLivro[nEl][13] += Abs(SD2->D2_TOTAL)
						EndIf
						If SF4->F4_LFISS=="T"
							aLivro[nEl][02] := nAliqBus
							aLivro[nEl][04] += SD2->D2_TOTAL
							aLivro[nEl][05] += SD2->D2_VALICM
						ElseIf SF4->F4_LFISS=="I"
							aLivro[nEl][02] := nAliqBus
							aLivro[nEl][06] += SD2->D2_TOTAL
						ElseIf SF4->F4_LFISS=="O"
							aLivro[nEl][02] := nAliqBus
							aLivro[nEl][07] += SD2->D2_TOTAL
						EndIf
						aLivro[nEL][18] := SD2->D2_CODISS
						aLivro[nEl][16] := "S"
					EndIf
					
					lGravaF3 := .T.
					
				EndIf
				
				dbSelectArea("SD2")
				MsUnlockALL()
				dbSkip()
			EndDo
			
			dbSelectArea("SF2")
			dbSkip()
			
			If !((Val(cDocAnt)+1)==Val(F2_DOC)) .or. nproc == 2 .or. (nProc == 1 .and. !Empty(F2_NFCUPOM))
				Exit
			EndIf
			
		EndDo
		
		nVlrTotal   := 0
		AEval(aLivro,{ |x| nVlrTotal+=IIf(x[3]+x[4]+x[5]+x[6]+x[7]+x[9]+x[10]+x[11]>0,x[3]+x[4]+x[5]+x[6]+x[7]+x[9]+x[10]+x[11],0) })
		
		If lGravaF3 .and. nVlrTotal > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava arquivo de Livros Fiscais (SF3)  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SF3")
			dbSetOrder(1)
			
			Asort(aLivro,,,{|x,y|x[1]<y[1]})
			
			For nx:=1 To Len(aLivro)
				If !Empty(aLivro[nx][1])
					
					if ! dbSeek(dtos(aSeek[__F2EMISSAO])+aSeek[__DOC]+aSeek[__SERIE]+aSeek[__CLIENTE]+aSeek[__LOJA]+aLivro[nx][1]+Str(aLivro[nx][2],5,2))
						RecLock("SF3",.T.)
						Replace	F3_ENTRADA With aSeek[__F2EMISSAO]
						Replace	F3_NFISCAL With aSeek[__DOC]
						Replace	F3_SERIE   With aSeek[__SERIE]
						Replace	F3_CLIEFOR With aSeek[__CLIENTE]
						Replace	F3_LOJA	   With aSeek[__LOJA]
						Replace F3_CFO     With aLivro[nx][1]
						Replace F3_AliqIcm With aLivro[nx][2]
					Else
						RecLock("SF3",.F.)
					EndIf
					
					If SF3->F3_REPROC $ "S " .And. (SF3->F3_SERIE==aSeek[__SERIE].Or.Empty(SF3->F3_SERIE+SF3->F3_NFISCAL))
					
						For ny := 1 to Len(aFixos)
						                          
							cvariavel := Trim(aFixos[ny][1])
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Grava Observacoes no Livro Fiscal (Complem/Devol.)   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If cvariavel == 'F3_OBSERV'
								aLivro[nx][12]:= ""
								If ! Empty(cNFCPAnt)
									aLivro[nx][12]:= "NF/SERIE:" + SubStr(cNFCPAnt,4,Len(cNFCPAnt)) + "/" + SubStr(cNFCPAnt,1,3) +  " ECF:" + aSeek[__PDV]
								EndIf
							EndIf
							
							Replace &cvariavel. With aLivro[nx][ny]
						Next
						If !Empty(cNFCPAnt)
							Replace	F3_OBSERV  With ""
						EndIf							
										
						Replace	F3_ESTADO  With aSeek[__EST]
						Replace	F3_EMISSAO With aSeek[__D2EMISSAO]
						If ! cNotaAte == F3_NFISCAL
							Replace	F3_DOCOR   With cNotaAte
						Endif
						Replace	F3_ESPECIE With cEspecie
						Replace	F3_PDV	   With aSeek[__PDV]
						Replace F3_TIPO    With "L"
						If aLivro[nx][16] == "S"
							REPLACE F3_TIPO With "S"
							REPLACE F3_OBSERV With Padr("NOTA FISCAL DE SERVICO",TamSx3("F3_OBSERV")[1]," ")
						Endif
					EndIf
				EndIf
				MSUnLock()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso hava NF sobre Cupom, gravara um novo registro,³
				//³no entanto, esse ultimo devera ter os valores      ³
				//³zerados                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				If !Empty(cNFCPAnt)
					aCopiaSF3 := {}

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//| copia o registro do SF3 anterior	³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If GetMV("MV_MAPARES") == "N"
						For nZ := 1 to FCount()
						   aadd(aCopiaSF3,FieldGet(nZ))
						Next
						RecLock(Alias(),.t.)
						For nZ := 1 to FCount()
						   FieldPut(nZ,aCopiaSF3[nZ])
						Next  			
					Else                    
						RecLock(Alias(),.F.)
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Zera quanto for nota sobre cupom, inclusive ser for servico (ISS)  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nO := 1 To Len(aLivro[nX])
					
						If ValType(aLivro[nX][nO]) == "N"
							aLivro[nX][nO] := 0
						EndIf
						
					Next nO

					For ny := 1 to Len(aFixos)
							                          
						cvariavel := Trim(aFixos[ny][1])
								
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Grava Observacoes no Livro Fiscal (Complem/Devol.)   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If cvariavel == 'F3_OBSERV'
							aLivro[nx][12]:= ""
							If ! Empty(cNFCPAnt)
								aLivro[nx][12]:= "NF/SERIE:" + SubStr(cNFCPAnt,4,Len(cNFCPAnt)) + "/" + SubStr(cNFCPAnt,1,3) +  " ECF:" + aSeek[__PDV]
							EndIf
						EndIf
						
						Replace &cvariavel. With aLivro[nx][ny]
					Next
					
					MsUnLock()			

				EndIf
														
			Next
			
		EndIf
		
		dbSelectArea("SF2")
		
	EndDo
	
Next nProc
Return (!lTermino)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R930MResumo   ³Autor ³ Andre Alves Veiga    ³Data³ 05/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Alimenta o arquivo de trabalho com os dados do Mapa         ³±±
±±³          ³Resumo ECF.                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R930MResumo(lWorkFlow)
Local cMapaResumo   := GetMV("MV_MAPARES")
Local lMapaResumo 	:= (cMapaResumo == "O")
Local aMapaResumo 	:= {}
Local nPos 			:= 0
Local i				:= 0
Local cPdvAnt 		:= ""
Local dDataAnt 		:= Space(8)
Local nValImp		:= 0
Local nDifImp		:= 0
Local nPosPDV 		:= 0
Local lZerado 		:= .T.
Local cSerie 		:= ""
Local cCFO			:= ""
Local cAliq 		:= ""
Local nAliq			:= 0
Local cEstado 		:= GetMV("MV_ESTADO")

Default lWorkFlow	:= .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o arquivo SFJ esta em uso                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("SFJ") == 0
	ChkFile("SFJ")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa os dados do SFJ                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SFJ")
If ! lWorkFlow
	ProcRegua(Reccount())
EndIf
If lMapaResumo .or. cMapaResumo == "T"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Aqui faz o processamento para os clientes que sao obrigados a ³
	//³emitir o Mapa Resumo                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³aMapaResumo                  ³
	//³[1] - Data                   ³
	//³[2] - Aliquota               ³
	//³[3] - Tributo (TSFNI)        ³
	//³[4] - Valor Base             ³
	//³[5] - Valor Imposto          ³
	//³[6] - Numero do Mapa Resumo  ³
	//³[7] - Num. do ECF (PDV)      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aMapaResumo := {}
	dbSelectArea("SFJ")
	dbSeek(Dtos(mv_par01),.T.)
	While !Eof() .And. (SFJ->FJ_DTMOVTO <= mv_par02)
		IncProc(OemtoAnsi(STR0005)) // Reprocessando os registros de sa¡das - ECF
		lZerado := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica os campos de Impostos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For i:=1 to 9999
			cCampo := "FI_BAS"+Alltrim(Str(i))
			If FieldPos( cCampo ) > 0
				If FieldGet( FieldPos( cCampo ) ) > 0
					lZerado := .F.
					If cMapaResumo == "T"
						nPos := aScan( aMapaResumo, {|x| Dtos(x[1])+Str(x[2],5,2) == Dtos(SFJ->FJ_DTMOVTO)+Str(i,5,2)})
					Else
						nPos := aScan( aMapaResumo, {|x| Dtos(x[1])+Str(x[2],5,2)+x[7] == Dtos(SFJ->FJ_DTMOVTO)+Str(i,5,2)+SFJ->FJ_PDV })
					EndIf
					If nPos > 0
						aMapaResumo[nPos][4] += FieldGet( FieldPos(cCampo) )
						aMapaResumo[nPos][5] := Round(aMapaResumo[nPos][4]*aMapaResumo[nPos][2]/100,2)
					Else
						aAdd( aMapaResumo, {SFJ->FJ_DTMOVTO, i, "T", NoRound(FieldGet( FieldPos(cCampo) ),2), Round(FieldGet(FieldPos(cCampo))*Val(LJ300PerAliq(i))/100,2), SFJ->FJ_NUMERO, If(cMapaResumo=="T","",SFJ->FJ_PDV)  } )
					Endif
				Endif
			Endif
		Next i
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica os campos de subst.Tribut., Isentos e Nao Trib.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SFJ->FJ_SUBTRIB > 0
			lZerado := .F.
			If cMapaResumo == "T"
				nPos := aScan( aMapaResumo, {|x| Dtos(x[1])+x[3] == Dtos(SFJ->FJ_DTMOVTO)+"F" })
			Else
				nPos := aScan( aMapaResumo, {|x| Dtos(x[1])+x[3]+x[7] == Dtos(SFJ->FJ_DTMOVTO)+"F"+SFJ->FJ_PDV })
			EndIf
			If nPos > 0
				aMapaResumo[nPos][4] += SFJ->FJ_SUBTRIB
			Else
				aAdd( aMapaResumo, {SFJ->FJ_DTMOVTO, 0, "F", SFJ->FJ_SUBTRIB, 0, SFJ->FJ_NUMERO, If(cMapaResumo=="T","",SFJ->FJ_PDV) } )
			Endif
		Endif
		
		If SFJ->FJ_ISENTO > 0
			lZerado := .F.
			If cMapaResumo == "T"
				nPos := aScan( aMapaResumo, {|x| Dtos(x[1])+x[3] == Dtos(SFJ->FJ_DTMOVTO)+"I" })
			Else
				nPos := aScan( aMapaResumo, {|x| Dtos(x[1])+x[3]+x[7] == Dtos(SFJ->FJ_DTMOVTO)+"I"+SFJ->FJ_PDV })
			EndIf
			If nPos > 0
				aMapaResumo[nPos][4] += SFJ->FJ_ISENTO
			Else
				aAdd( aMapaResumo, {SFJ->FJ_DTMOVTO, 0, "I", SFJ->FJ_ISENTO, 0, SFJ->FJ_NUMERO, If(cMapaResumo=="T","",SFJ->FJ_PDV) } )
			Endif
		Endif
		
		If SFJ->FJ_NTRIB > 0
			lZerado := .F.
			If cMapaResumo == "T"
				nPos := aScan( aMapaResumo, {|x| Dtos(x[1])+x[3] == Dtos(SFJ->FJ_DTMOVTO)+"N" })
			Else
				nPos := aScan( aMapaResumo, {|x| Dtos(x[1])+x[3]+x[7] == Dtos(SFJ->FJ_DTMOVTO)+"N"+SFJ->FJ_PDV })
			EndIf
			If nPos > 0
				aMapaResumo[nPos][4] += SFJ->FJ_NTRIB
			Else
				aAdd( aMapaResumo, {SFJ->FJ_DTMOVTO, 0, "N", SFJ->FJ_NTRIB, 0, SFJ->FJ_NUMERO, If(cMapaResumo=="T","",SFJ->FJ_PDV)} )
			Endif
		Endif
		
		If lZerado
			aAdd( aMapaResumo, {SFJ->FJ_DTMOVTO, 0, "T", 0, 0, SFJ->FJ_NUMERO, If(cMapaResumo=="T","",SFJ->FJ_PDV) } )
		Endif
		
		dbSelectArea("SFJ")
		dbSkip()
	Enddo
	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Aqui faz o processamento para os clientes que nao fazem       ³
	//³a emissao do Mapa Resumo                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³aMapaResumo                  ³
	//³[1] - Data                   ³
	//³[2] - Aliquota               ³
	//³[3] - Tributo (TSFNI)        ³
	//³[4] - Valor Base             ³
	//³[5] - Valor Imposto          ³
	//³[6] - Numero COO inicial     ³
	//³[7] - Numero COO final       ³
	//³[8] - Numero do ECF (PDV)    ³
	//³[9] - GT (Totalizador Geral) ³
	//³[10] - Numero do Cont.Red. Z ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aMapaResumo := {}
	dbSelectArea("SFJ")
	dbSeek(DTos(mv_par01),.T.)
	While !Eof() .And. (SFJ->FJ_DTMOVTO <= mv_par02)
		lZerado := .T.
		IncProc(OemtoAnsi(STR0005)) // Reprocessando os registros de sa¡das - ECF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica os campos de Impostos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For i:=1 to 9999
			cCampo := "FI_BAS"+Alltrim(Str(i))
			If FieldPos( cCampo ) > 0
				If FieldGet( FieldPos( cCampo ) ) > 0
					lZerado := .F.
					If ( nPos := ASCAN( aMapaResumo, {|x| Dtos(x[1])+Str(x[2],5,2)+x[8] == Dtos(SFJ->FJ_DTMOVTO)+Str(i,5,2)+SFJ->FJ_PDV }) ) > 0
						aMapaResumo[nPos][4] += FieldGet( FieldPos(cCampo) )
						aMapaResumo[nPos][5] := Round(aMapaResumo[nPos][4]*aMapaResumo[nPos][2]/100,2)
					Else
						aAdd( aMapaResumo, {SFJ->FJ_DTMOVTO, i, "T", NoRound(FieldGet( FieldPos(cCampo) )), Round(FieldGet(FieldPos(cCampo))*Val(LJ300PerAliq(i))/100,2), SFJ->FJ_NUMINI, SFJ->FJ_NUMFIM, SFJ->FJ_PDV, SFJ->FJ_GTFINAL, SFJ->FJ_NUMREDZ, IIF(SFJ->(FieldPos("FJ_OBS"))>0,SFJ->FJ_OBS,"") } )
					Endif
				Endif
			Endif
		Next i
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica os campos de subst.Tribut., Isentos e Nao Trib.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SFJ->FJ_SUBTRIB > 0
			lZerado := .F.
			If ( nPos := ASCAN( aMapaResumo, {|x| Dtos(x[1])+x[3]+x[8] == Dtos(SFJ->FJ_DTMOVTO)+"F"+SFJ->FJ_PDV }) ) > 0
				aMapaResumo[nPos][4] += SFJ->FJ_SUBTRIB
			Else
				aAdd( aMapaResumo, {SFJ->FJ_DTMOVTO, 0, "F", SFJ->FJ_SUBTRIB, 0, SFJ->FJ_NUMINI, SFJ->FJ_NUMFIM, SFJ->FJ_PDV, SFJ->FJ_GTFINAL, SFJ->FJ_NUMREDZ,IIF(SFJ->(FieldPos("FJ_OBS"))>0,SFJ->FJ_OBS,"") } )
			Endif
		Endif
		
		If SFJ->FJ_ISENTO > 0
			lZerado := .F.
			If ( nPos := ASCAN( aMapaResumo, {|x| Dtos(x[1])+x[3]+x[8] == Dtos(SFJ->FJ_DTMOVTO)+"I"+SFJ->FJ_PDV }) ) > 0
				aMapaResumo[nPos][4] += SFJ->FJ_ISENTO
			Else
				aAdd( aMapaResumo, {SFJ->FJ_DTMOVTO, 0, "I", SFJ->FJ_ISENTO, 0, SFJ->FJ_NUMINI, SFJ->FJ_NUMFIM, SFJ->FJ_PDV, SFJ->FJ_GTFINAL, SFJ->FJ_NUMREDZ,IIF(SFJ->(FieldPos("FJ_OBS"))>0,SFJ->FJ_OBS,"")  } )
			Endif
		Endif
		
		If SFJ->FJ_NTRIB > 0
			lZerado := .F.
			If ( nPos := ASCAN( aMapaResumo, {|x| Dtos(x[1])+x[3]+x[8] == Dtos(SFJ->FJ_DTMOVTO)+"N"+SFJ->FJ_PDV }) ) > 0
				aMapaResumo[nPos][4] += SFJ->FJ_NTRIB
			Else
				aAdd( aMapaResumo, {SFJ->FJ_DTMOVTO, 0, "N", SFJ->FJ_NTRIB, 0, SFJ->FJ_NUMINI, SFJ->FJ_NUMFIM, SFJ->FJ_PDV, SFJ->FJ_GTFINAL, SFJ->FJ_NUMREDZ,IIF(SFJ->(FieldPos("FJ_OBS"))>0,SFJ->FJ_OBS,"")  } )
			Endif
		Endif
		
		If lZerado
			aAdd( aMapaResumo, {SFJ->FJ_DTMOVTO, 0, "T", 0, 0, SFJ->FJ_NUMINI, SFJ->FJ_NUMFIM, SFJ->FJ_PDV, SFJ->FJ_GTFINAL, SFJ->FJ_NUMREDZ,IIF(SFJ->(FieldPos("FJ_OBS"))>0,SFJ->FJ_OBS,"") } )
		Endif
		
		dbSelectArea("SFJ")
		dbSkip()
	Enddo
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a checagem do arredondamento dos impostos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SFJ")
dbSetOrder(1)
i := 1
nPosPDV := Iif(lMapaResumo,7,8)
While i<= Len(aMapaResumo)
	If ! cMapaResumo == "T"
		cPdvAnt 	:= aMapaResumo[i][nPosPDV]
	EndIF
	dDataAnt 	:= aMapaResumo[i][1]
	nValImp 	:= 0
	nDifImp 	:= 0
	While dDataAnt == aMapaResumo[i][1] .and. If(cMapaResumo="T",.T.,cPdvAnt == aMapaResumo[i][nPosPDV])
		nValImp += aMapaResumo[i][5]
		i ++
		If i > Len(aMapaResumo)
			Exit
		Endif
	Enddo
	if cMapaResumo == "T"
		If SFJ->(dbSeek(DTOS(dDataAnt)))
			While SFJ->FJ_DTMOVTO == dDataAnt .and. ! EOF()
				nDifImp +=	SFJ->FJ_IMPDEBT
				SFJ->(dbSkip())
			EndDo
			nDifImp := nValImp - nDifImp
			If nDifImp <> 0
				If ( nPos := ASCAN(aMapaResumo,{|x| DTOS(x[1])+x[3] == DTOS(dDataAnt)+"T" }) ) > 0
					aMapaResumo[nPos][5] -= nDifImp
				Endif
			Endif
		EndIf
	Else
		If SFJ->(dbSeek(DTOS(dDataAnt)+cPdvAnt))
			nDifImp := nValImp - SFJ->FJ_IMPDEBT
			If nDifImp <> 0
				If ( nPos := ASCAN(aMapaResumo,{|x| DTOS(x[1])+x[nPosPDV]+x[3] == DTOS(dDataAnt)+cPdvAnt+"T" }) ) > 0
					aMapaResumo[nPos][5] -= nDifImp
				Endif
			Endif
		Endif
	Endif
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a gravacao do Livro Fiscal com base na array aMapaResumo           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aMapaResumo) > 0
	dbSelectArea("SF3")
	dbSetOrder(1)	// DTOS(F3_ENTRADA)+F3_NFISCAL+F3_SERIE+F3_CLIEFOR+F3_LOJA+F3_CFO+STR(F3_ALIQICM,5,2)
	For i:=1 to Len(aMapaResumo)
		IncProc(OemtoAnsi(STR0005)) // Reprocessando os registros de sa¡das - ECF

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Definicao das variaveis para o seek no SF3              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSerie 	:= Padr( Iif(lMapaResumo .or. cMapaResumo="T","ECF",aMapaResumo[i][8]),TamSx3("F3_SERIE")[1] )
		cCFO 	:= Padr( IIf(aMapaResumo[i][3] == "F","5405","5102"), TamSx3("F3_CFO")[1] )
		If aMapaResumo[i][3] $ "NIF"
			nAliq 	:= 0
		Else
			nAliq 	:= Val(LJ300PerAliq(aMapaResumo[i][2]))
		Endif
		cAliq 	:= Str( nAliq ,TamSx3("F3_ALIQICM")[1],TamSx3("F3_ALIQICM")[2])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a checagem para gravacao e nao duplicar linhas com a mesma ³
		//³ aliquota. Neste caso os lancamentos F (Subst.Tribut.), N (nao  ³
		//³ incidencia de ICMS) e I (Isento) deverao sair no mesmo registro³
		//³ do SF3                                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			/* DTOS(F3_ENTRADA)+F3_NFISCAL+F3_SERIE+F3_CLIEFOR+F3_LOJA+F3_CFO+STR(F3_ALIQICM,5,2) */
		If dbSeek( DTOS(aMapaResumo[i][1])+PadR(aMapaResumo[i][6],TamSx3("F3_NFISCAL")[1])+cSerie+Space(TamSx3("F3_CLIEFOR")[1])+	Space(TamSx3("F3_LOJA")[1])+cCFO+cAliq )
			RecLock("SF3",.F.)
		Else
			RecLock("SF3",.T.)
			Replace F3_ESPECIE 	With "CF"
			Replace F3_SERIE 	With cSerie 
			Replace F3_NFISCAL 	With aMapaResumo[i][6]
			Replace F3_DOCOR 	With Iif(lMapaResumo,aMapaResumo[i][6],aMapaResumo[i][7])
			Replace F3_ENTRADA 	With aMapaResumo[i][1]
			Replace F3_EMISSAO 	With aMapaResumo[i][1]
			Replace F3_TIPO		With "L"
			Replace F3_CFO 		With cCFO
			Replace F3_ESTADO   With cEstado 
			If !lMapaResumo .and. cMapaResumo <> "T"
				If Empty( aMapaResumo[i][11] )
					Replace F3_OBSERV 	With "GT = " + Alltrim(Transform(aMapaResumo[i][9],"@E 999999,999.99")) + " Red.Z = "+Transform(aMapaResumo[i][10],"@E 999999")
				Else
					Replace F3_OBSERV 	With aMapaResumo[i][11]
				Endif
				Replace F3_PDV 		With aMapaResumo[i][8]
			Else
				Replace F3_PDV 		With aMapaResumo[i][7]
			Endif
		Endif

		Replace F3_VALCONT 	With F3_VALCONT + aMapaResumo[i][4]
		If aMapaResumo[i][3] $ "NI"
			Replace F3_ISENICM 	With F3_ISENICM + aMapaResumo[i][4]
		ElseIf aMapaResumo[i][3] == "F"
			If GetMV( "MV_LJSTMR", .F., .F. )
				Replace F3_OUTRICM  With F3_OUTRICM + aMapaResumo[i][4]
			Else
				Replace F3_ICMSRET  With F3_ICMSRET + aMapaResumo[i][4]
			Endif
		Else
			Replace F3_ALIQICM 	With Val(LJ300PerAliq(aMapaResumo[i][2]))
			Replace F3_BASEICM 	With F3_BASEICM + aMapaResumo[i][4]
			Replace F3_VALICM 	With F3_VALICM + aMapaResumo[i][5]
		Endif
		
		MsUnlock()
	Next i
Endif

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ300PerAlºAutor  ³Fernando Salvatori  º Data ³ 10/09/2003  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera o percentual de Aliquota em String                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA300                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJ300PerAliq(nAliq)
Local cAliq   := ""   //percentual para retorno
Default nAliq := 0

If nAliq >= 100 .And. nAliq <= 999 //Caso seja fracionaria com 3 digitos
	cAliq := AllTrim(Str( nAliq ))
	cAliq := SubStr( cAliq,1,1 )+ "." + SubStr( cAliq,2 )
ElseIf nAliq >= 1000 .And. nAliq <= 9999 //Caso seja fracionaria com 4 digitos
	cAliq := AllTrim(Str( nAliq ))
	cAliq := SubStr( cAliq,1,2 )+ "." + SubStr( cAliq,3 )
Else
	cAliq := AllTrim(Str( nAliq ))
EndIf

Return cAliq
