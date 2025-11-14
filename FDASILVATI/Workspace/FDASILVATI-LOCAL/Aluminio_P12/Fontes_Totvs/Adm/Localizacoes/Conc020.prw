#INCLUDE "PROTHEUS.CH"
#INCLUDE "CONC020.CH"
#INCLUDE "DBTREE.CH"

// 17/08/2009 -- Filial com mais de 2 caracteres

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CONC020   ³ Autor ³ Jose Aurelio           ³Data	   ³01/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz consulta de lancamentos contabeis pelo numero correlativo  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³CONC020( )												     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³AP5    											   		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DATA 	 ³ BOPS ³Program.³ALTERACAO									     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			 ³		³		 ³									        	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CONC020()

LOCAL   nOpca := 0
Local aSays := {}, aButtons := {}

PRIVATE cCadastro := OemToAnsi(STR0003)  

AADD(aSays,OemToAnsi( STR0045 ) )
AADD(aSays,OemToAnsi( STR0046 ) )

AADD(aButtons, { 1,.T.,{|| nOpca:= 1, FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )
	
If	nOpca ==1
	Co020Cons()
Endif
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CO020Cons    ³Autor ³  Jose Aurelio        ³Data³ 02/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela inicial da consulta                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Co020Cons()

Local aFixz := {{STR0043,"I2_SEGOFIC"}}

PRIVATE aRotina := { {STR0001,"CO020Pesq", 0 , 1},;		 //"Pesquisar"
{ STR0002,"Co020DbTree", 0 , 2} }	 //"Consulta"
PRIVATE cCadastro:= STR0003
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SI2")
nInd := PutIndex("SI2","I2_FILIAL+I2_SEGOFIC+I2_ARQORIG",;
				  "CORRELATIVO + ARQUIVO ORIGINAL","CORRELATIVO + ARCHIVO ORIGINAL",;
				  "CORRELATIVO + ORIGINAL FILE")
SI2->(DBSetOrder(nInd))			
mBrowse( 6, 1,22,75,"SI2",aFixz)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CO020Con     ³Autor ³  Jose Aurelio        ³Data³ 02/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta tela de consultas                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CO020Con(cAlias,nReg,nOpc)

Local nUsado := 0
Local nCnt 	 := 0
Local cDoc := Subs(SI2->I2_NUM,5)
Local oDeb
Local oCred
Local oSeqOfic
Local oDlg
Local oInf
Local oGetxyz
Local oFont
Local oMainWnd
Local oDescCta
Local nTotInf  := 0 
Local nTotDig  := 0 
Local nValDeb  := 0 
Local nValCred := 0 
Local cTipoSeq := "0"
Local cSeqOfic := SI2->I2_SEGOFIC
Local aTotais

//Registra posicao do registro corrente
dbSelectArea("SI2")
nPosReg := Recno()

//aHeader
Private aHeader := {}
Private dDataLanc  := SI2->I2_DATA
Private cLoteCont  := Subs(SI2->I2_NUM,1,4)
dbSelectArea("SX3")
dbSetOrder(1)
dbGotop()
If dbSeek("SI2")
	While !EOF() .And. (x3_arquivo == "SI2")
		IF X3USO(x3_usado) .and. cNivel >= x3_nivel .and. x3_context # "V"
			IF !Trim(x3_campo) $ "I2_NUM/I2_DATA/I2_SEGOFIC"
				AADD(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal, x3_valid,;
				x3_usado, x3_tipo, x3_arquivo, x3_context } )
				nUsado++
			EndIF
		EndIF
		dbSkip()
	EndDo
Endif

//aCols
aCols := {}
dbSelectArea("SI2")
dbSetOrder(7)
dbGotop()
If dbSeek(xFilial("SI2")+cSeqOfic)
	While !Eof() .And. SI2->I2_FILIAL == xFilial("SI2") .and. SI2->I2_SEGOFIC == cSeqOfic
		nCnt++
		AAdd(aCols,Array(Len(aHeader)+1))
		For nUsado:=1 to len(aHeader)
			aCOLS[nCnt][nUsado] := FieldGet(FieldPos(aHeader[nUsado,2]))
		Next
		
		nUsado:=len(aHeader)+1
		aCols[nCnt][nUsado]:=.F.
		dbSkip()
	Enddo
Endif

aTotais 	:= A020ValSI6()
nTotInf 	:= aTotais[4]
nTotDig 	:= aTotais[3]
nValDeb     := aTotais[1]
nValCred    := aTotais[2]

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0003) From 9,0 To 28,80 OF oMainWnd
@122,7   SAY OemToAnsi(STR0004) PIXEL //"Descri‡„o Conta"
@122,80  SAY oDescCta PROMPT space(50) FONT oDlg:oFont PIXEL
@130,7	Say OemToAnsi(STR0005) SIZE 70,11 PIXEL  //"Total Informado"
@137,7	SAY OemToAnsi(STR0006) SIZE 70,11 PIXEL  //"Total Digitado "
@130,185	Say OemToAnsi(STR0007) SIZE 70,11 PIXEL  //"Total D‚bito  :"
@137,185	SAY OemToAnsi(STR0008) SIZE 70,11 PIXEL  //"Total Cr‚dito :"
@130,56	Say oInf VAR nTotInf Picture TM(nTotiNF,18,MsDecimais(1)) FONT oDlg:oFont SIZE 70,11 PIXEL
@137,56	Say oDig VAR nTotDig Picture TM(nTotDig,18,MsDecimais(1)) FONT oDlg:oFont SIZE 70,11 PIXEL
@130,240	Say oDeb VAR nValDeb Picture TM(NValDeb,18,MsDecimais(1)) FONT oDlg:oFont SIZE 70,11 PIXEL
@138,240	Say oCred VAR nValCred Picture TM(nvALcRED,18,MsDecimais(1)) FONT oDlg:oFont SIZE 70,11 PIXEL

@18,  7  SAY OemToAnsi(STR0009)  	PIXEL  //"&Data : "
@18, 35	 MSGET dDataLanc When .f. SIZE 50,11 Of oDlg PIXEL
@18,094  Say OemToAnsi(STR0010)  	PIXEL  //"&Lote : "
@18,120  MSGET cLoteCont When .f. PIXEL
@18,165  Say OemToAnsi(STR0011)  	PIXEL  //"&Docto : "
@18,192  MSGET cDoc When .f.    	PIXEL

@18,235  Say OemToAnsi(STR0012)		PIXEL	 //"&Correlativo"
@18,270  MSGET oSeqOfic	VAR cSeqOfic Picture PesqPict("SI2","I2_SEGOFIC") SIZE 40,11 Of oDlg PIXEL

oGetxyz := MSGetDados():New(34,5,120,315,nOpc,"cO020linOk","cO020TudOk","+I2_LINHA",.T., , , , , , , , )
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,;
{||nOpca:=1,oDlg:End(),nOpca:=0 },{||nOpca:=9,oDlg:End()})

//Restaura posicao do registro corrente
dbSelectArea("SI2")
dbGoto(nPosReg)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ cO020LinOk   ³Autor ³  Jose Aurelio        ³Data³ 01/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida linha digitada                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function cO020LinOk()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ cO020TudOk   ³Autor ³  Jose Aurelio        ³Data³ 01/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida linha digitada                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function cO020TudOk()

Return .T.
/*

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CO020Pesq ³ Autor ³Jose Aurelio           ³ Data ³03/04/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pesquisa lancamentos com base no numero correlativo         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CO020Pesq                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CONC020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CO020Pesq(nOpc,cALias)

If !Pergunte( "COC020",.T. )
	Return
Endif
dbSelectArea("SI2")
dbSetOrder(7)
If !dbSeek(xFilial("SI2")+mv_par01)
    Help( " ",1,"NAOGRAVADO",,STR0020,1,0) //"Lancamento nao encontrado"
Endif
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A020ValSI6³ Autor ³ Jose Aurelio          ³ Data ³04/04/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega matriz com totais de lote                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A020ValSI6()

Local cAlias := Alias(), aTotais
Local cPeriodo := Periodo(dDataLanc,1)

dbSelectArea("SI6")
If GetMv("MV_CTRLSI6") == "M"
	dbSetOrder(1)
	dbSeek(cFilial+cLoteCont+cPeriodo)
Else	
	dbSetOrder(2)
	dbSeek(cFilial+cLoteCont+DTOS(dDataLanc))
EndIf	
If Found()
	aTotais 		:= {SI6->I6_DEB, SI6->I6_CRD, SI6->I6_DIG, SI6->I6_INF}
	lExisteSi6 	:= .T.
Else
	lExistSI6 	:= .F.
	aTotais		:= {0,0,0,0}
End		
dbSelectArea(cAlias)
Return aTotais

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Co020DbTree  ³ Autor ³ Jose Aurelio          ³ Data ³05/04/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta Estrutura Tree View 						         	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := Co020DbTree( ExpC1 )                               	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> Indica se existe visualizador para a entidade     	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Alias da entidade                                 	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Co020DbTree()
Local oDlg

Local aSize       := MsAdvSize( .F. ) 
Local aObjects    := {}
Local aUsButtons  := {} 
Local aPosObj1    := {}

Local cGet1       := Space( 3 )
Local cGet2       := Space( 3 )

Local nTpRastUp   := 1
Local nTpRastDown := 1
Local nLoop       := 0 

Local oMenuTree                           
Local oPanel 
Local oBmp1 
Local oBmp2 
Local oBmp3 
Local oBmp4 
Local oRast
Local oSair 
Local oGet1 
Local oGet2 
Local lCargo := .T.
Local cAnterior := " "
Local aArea := GetArea()
Local nX := 0
Private aAlias := {}
Private oTree            
Private cCargo := " "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para a criacao de botoes de usuario                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "MATRKBUT" ) 
	aUsButtons := ExecBlock( "MATRKBUT", .F., .F. ) 
EndIf

dbSelectArea("SI2")
dbSetOrder(7)
cCorrel	:= SI2->I2_SEGOFIC
dbSeek(xFilial("SI2")+cCorrel)
nPos := Recno()
While !Eof() .And. SI2->I2_SEGOFIC == cCorrel				
	Aadd(aAlias,{SI2->I2_ARQORIG,SI2->(Recno()),SI2->I2_DOCORIG}) //Alias / Recno() / Docto. Original
	DbSkip()	
Enddo
dbGoto(nPos)  
aObjects := {} 
AAdd( aObjects, { 100, 100, .T., .T. } )
AAdd( aObjects, { 130, 100, .F., .T., .T. } )  

aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 } 
aPosObj1 := MsObjSize( aInfo, aObjects, .T., .T. )

DEFINE MSDIALOG oDlg FROM	aSize[7],0 TO aSize[6],aSize[5] TITLE STR0013 OF oMainWnd PIXEL ///"Consulta Correlativos"
DEFINE DBTREE oTree FROM aPosObj1[1,1],aPosObj1[1,2] TO aPosObj1[1,3],aPosObj1[1,4] ON RIGHT CLICK Co020CtrlTree() CARGO  

MENU oMenuTree POPUP 
	MENUITEM STR0039 Action Co020CtrlTree() //"Visualizar"
ENDMENU

oTree:bRClicked   := { |oObject,nx,ny| oMenuTree:Activate( nX, nY, oObject ) }
oTree:blDblClick := { ||Co020CtrlTree()}
DBADDTREE oTree PROMPT Padr(STR0014,70) RESOURCE "PMSEDT3","PMSEDT3" CARGO "ASIENTOS"+Space(35) //Asientos Contables

For nX:=1 To Len(aAlias)
	If !Empty(aAlias[nX][1]) .and. !Empty(aAlias[nX][3])
		SX2->(MsSeek(aAlias[nX][1],.F.)) 		
		DBADDTREE oTree PROMPT AllTrim(X2NOME()) RESOURCE "PMSEDT3","PMSEDT3" CARGO " "
        nJ:=nX	
   	    cAnterior := " " 					
       	While Len(aAlias)>= nJ .And. aAlias[nX][1] == aAlias[nJ][1]        	
	        SI2->(MsGoto(aAlias[nJ][2]))	                           	        	        	        
	        If cAnterior != SI2->I2_DOCORIG
       	        cCargo := SI2->I2_ARQORIG+SI2->I2_TIPORIG+SI2->I2_PREFORI+SI2->I2_DOCORIG+SI2->I2_SERIORI+SI2->I2_PARCORI
				DBADDITEM oTree PROMPT Co020DGalho() RESOURCE "PMSEDT3" CARGO cCargo
				cAnterior := SI2->I2_DOCORIG
		    Endif	                                                                  
		    nJ++
       	EndDo
		nX:=nJ-1
		DBENDTREE oTree		
	Endif	   
Next nX
dbGoto(nPos)
DBENDTREE oTree

@ aPosObj1[2,1], aPosObj1[2,2] MSPANEL oPanel PROMPT "" SIZE aPosObj1[2,3],aPosObj1[2,4] OF oDlg CENTERED LOWERED

@ 5, 5 TO 45, 125 of oPanel PROMPT STR0016  PIXEL //"Niveis para cima"
@ 50,5 TO 90, 125 of oPanel PROMPT STR0017  PIXEL  //"Niveis para baixo"

nTpRastUp   := 1 
nTpRastDown := 1 

//@ 018, 010 RADIO oRad1 VAR nTpRastUp   ITEMS "Ilimitado","Limitado a " ON CLICK MaTrkChang( oGet1, nTpRastUp, oBmp1, oBmp2 )   SIZE 40,10 PIXEL OF oPanel //"Ilimitado"###"Limitado a "
//@ 063, 010 RADIO oRad2 VAR nTpRastDown ITEMS "Ilimitado","Limitado a " ON CLICK MaTrkChang( oGet2, nTpRastDown, oBmp3, oBmp4 ) SIZE 40,10 PIXEL OF oPanel //"Ilimitado"###"Limitado a "

@ 28, 52 MSGET oGet1 VAR cGet1 PICTURE "999" VALID Val(cGet1) >= 0 OF oPanel SIZE 20, 8 PIXEL 

@ 55, 148 BTNBMP oBmp1 RESNAME "VCUP"   ACTION ( cGet1 := Str( Val( cGet1 ) + 1, 3 ) )  SIZE 15, 10 OF oPanel PIXEL ADJUST 
@ 66, 148 BTNBMP oBmp2 RESNAME "VCDOWN" ACTION ( cGet1 := If( Val( cGet1 ) > 0, Str( Val( cGet1 ) - 1, 3 ), cGet1 ) )  SIZE 15, 10 OF oPanel PIXEL ADJUST 

@ 29, 86 SAY STR0018  OF oPanel SIZE 20, 8 PIXEL  //"niveis"

@ 73, 52 MSGET oGet2 VAR cGet2 PICTURE "999" VALID Val(cGet2) >= 0 OF oPanel SIZE 20, 8 PIXEL 

@ 145, 148 BTNBMP oBmp3 RESNAME "VCUP"   ACTION ( cGet2 := Str( Val( cGet2 ) + 1, 3 ) )  SIZE 15, 10 OF oPanel PIXEL  ADJUST BORDER
@ 156, 148 BTNBMP oBmp4 RESNAME "VCDOWN" ACTION ( cGet2 := If( Val( cGet2 ) > 0, Str( Val( cGet2 ) - 1, 3 ), cGet2 ) )  SIZE 15, 10 OF oPanel PIXEL  ADJUST BORDER
                  
@ 74, 86 SAY STR0018  OF oPanel SIZE 20, 8 PIXEL  //"niveis"
         
@ 95, 42 BUTTON oSair PROMPT STR0019 SIZE 040,12 ACTION oDlg:End() OF oPanel PIXEL  //"Abandonar"
@ 95, 85 BUTTON oSair PROMPT STR0039 SIZE 040,12 ACTION Co020CtrlTree() OF oPanel PIXEL  //"Visualizar"
  													
ACTIVATE MSDIALOG oDlg CENTER 
RestArea(aArea)
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Co020CtrlTree³ Autor ³ Jose Aurelio          ³ Data ³05/04/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz controle de acessos da TreeView					      	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := Co020DbTree( ExpC1 )                               	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> Indica se existe visualizador para a entidade     	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Alias da entidade                                 	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Co020CtrlTree()

Private lRet   := .T. 
Private cCalcImpV:= GETMV("MV_GERIMPV")            // Internacionaliza‡„o
Private lIntegracao := IF(GetMV("MV_EASY")=="S",.T.,.F.)              
Private aCampos := {}
Private cGalhoTree := Alltrim(Subs(oTree:GetCargo(),1,3))
Private cTipOrig  := Alltrim(Subs(oTree:GetCargo(),4,3))
Private cPrefOrig := Alltrim(Subs(oTree:GetCargo(),7,3))
Private cDocOrig  := Alltrim(Subs(oTree:GetCargo(),10,8))
Private cSeriOri  := Alltrim(Subs(oTree:GetCargo(),18,3))
Private cParcOri  := Alltrim(Subs(oTree:GetCargo(),21))

Do Case
	Case cGalhoTree == "SE1"		
	    dbSelectArea("SE1")
	    dbSetOrder(1)	    
	    If dbSeek(xFilial("SE1")+cPrefOrig+cDocOrig+cParcOri+cTipOrig)
		    FA280Visua("SE1",Recno(),2)
		Endif    			
	Case cGalhoTree == "SE2"	
	    dbSelectArea("SE2")
	    dbSetOrder(1)	    
	    If dbSeek(xFilial("SE2")+cPrefOrig+cDocOrig+cParcOri+cTipOrig)
		    FA050Visua("SE2",Recno(),2)
		Endif    			
	Case cGalhoTree == "SE5"
	    dbSelectArea("SE5")
	    dbSetOrder(2)
	    If dbSeek(xFilial("SE5")+cTipOrig+cPrefOrig+cDocOrig+cParcOri)
		    axVisual("SE5",Recno(),2,Co020Campos("SE5"))
		Endif    		
	Case cGalhoTree == "SEL"	
	    dbSelectArea("SEL")
	    dbSetOrder(8)	                   
	    If dbSeek(xFilial("SEL")+cSeriOri+cDocOrig)	    
	    	bFunAuto     :={||Co020F087()}
	    	FINA087A(.T.)
		Endif		
	Case cGalhoTree == "SEK"	
	    dbSelectArea("SEK")
	    dbSetOrder(1)	                   
	    If dbSeek(xFilial("SEK")+cDocOrig)	    
	    	Co020SEK()
		Endif
	Case cGalhoTree == "SEH"
	    dbSelectArea("SEH")
	    dbSetOrder(1)	                   
	    If dbSeek(xFilial("SEH")+cDocOrig+cSeriOri)
		    axVisual("SEH",Recno(),2,Co020Campos("SEH"))
		Endif    			
	Case cGalhoTree == "SF2"	
	    dbSelectArea("SF2")
	    dbSetOrder(1)	    
	    If dbSeek(xFilial("SF2")+cDocOrig+cSeriOri)
		    a520Visual("SF2")		
		Endif    		
	Case cGalhoTree == "SF1"
	    dbSelectArea("SF1")
	    dbSetOrder(1)	    
	    If dbSeek(xFilial("SF1")+cDocOrig+cSeriOri)
		    a101Visual("SF1",Recno(),2)
		Endif    		
	Case cGalhoTree == "SW6"	
	    dbSelectArea("SW6")
	    dbSetOrder(1)	                   
	    If dbSeek(xFilial("SW6")+cDocOrig)
		    axVisual("SW6",Recno(),2,Co020Campos("SW6"))
		Endif    			
	Case cGalhoTree == "SWD"	
	    dbSelectArea("SWD")
	    dbSetOrder(1)	                   
	    If dbSeek(xFilial("SWD")+cDocOrig)
		    axVisual("SWD",Recno(),2,Co020Campos("SWD"))
		Endif    			
Endcase	
If AllTrim(oTree:GetCargo()) == "ASIENTOS"	
    SI2->(dbSetOrder(7))
    dbGoto(nPos)
	Co020Con("SE2",Recno(),2)
Endif	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Co020Campos  ³ Autor ³ Jose Aurelio          ³ Data ³17/04/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega array com os campos que serao visualizados no Axvisual³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Co020Campos(Alias) -> Alias do arquivo      	 			 	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Co020Campos(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega matriz com campos que serao alterados neste cadastro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSeek(cAlias)
While !EOF() .And. (X3_ARQUIVO == cAlias)
	IF X3USO(X3_USADO) .and. cNivel >= X3_NIVEL
		AADD(aCampos,X3_CAMPO)
	EndIF
	dbSkip()
Enddo

Return(aCampos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Co020SEK     ³ Autor ³ Jose Aurelio          ³ Data ³21/04/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela de exibicao da ordem de pago                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Co020SEK( )                                 	 			 	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Co020SEK()

Local aAux
Local nA
Local nZ := 0
Local cFornece
Local cLoja
Local cOrdPago
Local nDecs	:= MsDecimais(Val(SEK->EK_MOEDA))
Local oDialog
Local cDscMoed := STR0026
Local cPictMoed := PesqPict("SEK","EK_VALOR",17,nDecs)
Private aHeader :={}
Private aCols := {}

DbSelectArea("SX3")
DbSetOrder(2)
DbSeek("EK_VALOR")
Aadd(aHeader,{STR0021,"DETALLE"   ,"@!",15,0,".T.",X3_usado,"C","SEK"}) ///"Tipo de Valor"
Aadd(aHeader,{STR0022,"EK_PREFIXO","@!",3 ,0,".T.",X3_usado,"C","SEK"}) //"Serie"
Aadd(aHeader,{STR0023,"EK_NUM"    ,"@!",12,0,".T.",X3_usado,"C","SEK"}) //"Numero"
Aadd(aHeader,{STR0024,"EK_PARCELA","@!",1 ,0,".T.",X3_usado,"C","SEK"}) //"Cuota"
Aadd(aHeader,{STR0025,"EK_TIPO"   ,"@!",3 ,0,".T.",X3_usado,"C","SEK"}) //"Tipo"
Aadd(aHeader,{STR0026,"EK_VALOR"  ,cPictMoed,17,nDecs,".T.",X3_usado,"N","SEK"}) //"Valor"
Aadd(aHeader,{STR0044,"EK_MOEDA"  ,"@!",1 ,0,".T.",X3_usado,"C","SEK"}) //"Moeda"
Aadd(aHeader,{STR0027,"EK_DTDIGIT",""  ,8 ,0,".T.",X3_usado,"D","SEK"}) //"Emision"
Aadd(aHeader,{STR0028,"EK_ENTRCLI","@!",6 ,0,".T.",X3_usado,"C","SEK"})   //"Cliente"
Aadd(aHeader,{STR0029,"EK_LOJCLI" ,"@!",2 ,0,".T.",X3_usado,"C","SEK"}) //"Sucursal"

cFornece	:=	SEK->EK_FORNECE
cLoja		:=	SEK->EK_LOJA
cOrdPago	:=	SEK->EK_ORDPAGO
DbSelectArea("SEK")
DbSetOrder(1)
DbSeek(xFilial("SEK")+cOrdPago)
Do While(xFilial("SEK")==EK_FILIAL.And.cOrdPago==EK_ORDPAGO)
	nZ		:=nZ+1
	aAux	:={}
	Aadd(aAux,Space(20))
	For nA:=2  to Len(aHeader)
		Aadd(aAux,Criavar(aHeader[nA,2]))
	Next

	Aadd(aAux,.F.)
	Aadd(aCols,aAux)

	Do Case
		Case SEK->EK_TIPODOC=="CP"
 			aCols[nZ][1]:= STR0030 // "Cheque Propio"
		Case SEK->EK_TIPODOC=="CT"
			aCols[nZ][1]:= STR0031 // "Cheque Terceros"
		Case SEK->EK_TIPODOC=="TB"
			If Alltrim(SEK->EK_TIPO)=="PA"
				aCols[nZ][1]:= STR0032 // "PA Aplicado"
			Elseif Alltrim(SEK->EK_TIPO)=="AB-"
				aCols[nZ][1]:= STR0033 // "Reduccion"
			Else
				aCols[nZ][1]:= STR0034 // "Titulo Pagado"
			Endif
		Case SEK->EK_TIPODOC=="PA"
			aCols[nZ][1]:= STR0035 // "Pago Anticipado"
		Case SEK->EK_TIPODOC=="RG"
			//"Ret. Ganancias","Ret. I.V.A.","Ret. Ing. Brutos"
			aCols[nZ][1]:=Iif(SEK->EK_TIPO=="GN-",STR0036,IIf(EK_TIPO=="IV-",;
			STR0037,STR0038))
	EndCase
	aCols[nZ][2]:=SEK->EK_PREFIXO
	aCols[nZ][3]:=SEK->EK_NUM
	aCols[nZ][4]:=SEK->EK_PARCELA
	aCols[nZ][5]:=SEK->EK_TIPO	
	aCols[nZ][6]:=SEK->EK_VALOR
	aCols[nZ][7]:=SEK->EK_MOEDA	
	aCols[nZ][8]:=SEK->EK_DTDIGIT
	aCols[nZ][9]:=SEK->EK_ENTRCLI
	aCols[nZ][10]:=SEK->EK_LOJCLI

	SEK->(DbSkip()	)
EndDo

DEFINE MSDIALOG oDialog TITLE STR0039 From 65,0 To 280,600 Pixel OF oMainWnd
@  1,4  To 30,297 Pixel                                                         
IW_MULTILINE(33,4,105,297,.F.,.F.) 
@  7,6  Say STR0040 + cOrdPAgo SIZE 200,10 Pixel //"Detalles de la Orden de Pago Nro  "
@ 19,6  Say STR0041 + cFornece SIZE 80,10 Pixel //"Proveedor : "
@ 19,64 Say STR0029 + cLoja SIZE 60,10 Pixel    //"Sucursal :"
Activate MsDialog oDialog CENTERED

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CO020F087    ³ Autor ³ Jose Aurelio       ³ Data ³ 23/04/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Funcao que faz carga das informacoes do recibo			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CONC020                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Co020F087()
Local nX:=0
Local nI:=1
Local nPosCli:=0

//*
oDataRef:Disable()
oCliente:Disable()
oLoja:Disable()
oRecibo:Disable()
oBtn[4]:Disable()
oBtn[5]:Disable() 
oBtn[6]:Disable()
oBtn[7]:Disable()
oBtn[8]:Disable()
oBtn[9]:Disable()          
oLBCli:bLDblClick :={ || }
oLBSE1:bLDblClick :={ || }
oLBBaixa:bLDblClick := {|| }
oLBMoed:bLDblClick := {|| }
//*

dbSelectArea("SEL")
dbSetOrder(8)
dbGotop()	                   
dbSeek(xFilial("SEL")+cSeriOri+cDocOrig)	    

dDataRef   := EL_DTDIGIT
cCliente   := EL_CLIENTE
cLoja      := EL_LOJA

lConsSaldo := .F.
cFilialSEL := EL_FILIAL
cNumRecibo := EL_RECIBO
cSerie	   := EL_SERIE	
cRecibo := cNumRecibo
cTipoDoc := EL_TIPODOC
cPrefixo := EL_PREFIXO
cNumTitulo := EL_NUMERO
oRecibo:Refresh()

aFiltros[3]:="E1_TIPO$'" + MVNOTAFIS + "|" + MV_CRNEG + "|" + MVRECANT + "'"

aFiltros[3]+=" .And. ("

While !SEL->(Eof()) .And. xFilial("SEL")+EL_SERIE+EL_RECIBO == cFilialSEL+cSerie+cNumRecibo
 	If EL_TIPODOC == "TB "
	 	aFiltros[3]+= IIF(nI>1," .Or. ","") + "(E1_PREFIXO == '" + EL_PREFIXO + "' .And. E1_NUM == '" + EL_NUMERO + "')"
		nI++
    Endif    
    dbSkip()
Enddo
aFiltros[3]+=")"

aCols:={}
dbSelectArea("SEL")
dbSetOrder(8)	                   
dbSeek(xFilial("SEL")+cSeriOri+cDocOrig)	    
While !SEL->(Eof()) .And. xFilial("SEL")+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO == cFilialSEL+cSerie+cNumRecibo+cTipoDoc+cPrefixo+cNumTitulo
	AAdd(aCols,Array(Len(aHeader)+1))
	For nX:=1 to Len(aHeader)				
		aCols[Len(aCols)][nX]:= &(aHeader[nX][2])
	Next nX
	aCols[Len(aCols)][Len(aHeader)+1]:=.F.
	DbSkip()
EndDo	

oCliente:Refresh()
oLoja:Refresh()
oDataRef:Refresh()

oBtn[6]:bWhen	:= {||.F.}
oCliente:bWhen	:= {||.F.}
oLoja:bWhen		:= {||.F.}
oDataRef:bWhen	:= {||.F.}

FA087aAtuCli()                    

oCliente:Refresh()
oLoja:Refresh()
oDataRef:Refresh()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CO020DGalho  ³ Autor ³ Jose Aurelio       ³ Data ³ 26/04/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta descricao que vai aparecer nos "galhos" do tree		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CONC020                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Co020DGalho()

Private cDescri    := " "
Private cGalhoTipo := SI2->I2_TIPORIG
Private cGalhoPref := SI2->I2_PREFORI
Private cGalhoDoc  := SI2->I2_DOCORIG
Private cGalhoSer  := SI2->I2_SERIORI
Private cGalhoParc := SI2->I2_PARCORI

If cGalhoTipo <> Space(2)
	cDescri := STR0025+": " + cGalhoTipo //"Tipo: "
Endif
If cGalhoPref <> Space(3)
	cDescri += " " + STR0042+": " + cGalhoPref //"Prefixo: "
Endif
If cGalhoDoc <> Space(8)
	cDescri += " " + STR0023+": " + cGalhoDoc //"Numero: "
Endif	
If cGalhoSer <> Space(3)
	cDescri += " " + STR0022+": " + cGalhoSer //Serie
Endif          
If cGalhoParc <> Space(1)
	cDescri += " " + STR0024+": " + cGalhoParc //Parcela
Endif          

Return(cDescri)
