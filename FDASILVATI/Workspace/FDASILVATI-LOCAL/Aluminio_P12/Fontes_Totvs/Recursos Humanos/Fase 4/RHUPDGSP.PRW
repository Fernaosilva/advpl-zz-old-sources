#include "rwmake.ch"
#include "protheus.ch"
#include "RhUpdGsp.ch"

//?-Data da ultima atualizacao realizada
//?-====================================

//?define CMP_LAST_UPDATED "16/07/2008"		//-01-"Ajusta tamanho campo RG1_REFER"
//?#define CMP_LAST_UPDATED "13/10/2008"	//-02-"Cria Indice na SRK para Dissidio Retroativo" 
//#define CMP_LAST_UPDATED "24/08/2009"		//-03-"Cria Campo RV_CFEMSEG na tabela SRV" 
//?-#define CMP_LAST_UPDATED "19/04/2010"	//-04-"Ajuste de Indice - RC1 "
#define CMP_LAST_UPDATED  "19/04/2010"		//-05-"Atualizacao para o FAP" 

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RHUPDGSP ³ Autor ³ Renata Elena          ³ Data ³ 16/07/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina padrao do GSP de Atualizacao dos SXs                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RHUPDGSP - Para execucao a partir do Remote                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaGSP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Main Function RHUPDGSP()

Local cMsg := ""

Private cTitTop := OemToAnsi(STR0001)	//"Atualizando  Dados"

cArqEmp := "SigaMat.Emp"
nModulo	:= 09

__cInterNet := Nil

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

//--ABERTURA DO SIGAMAT
OpenSm0()
DbGoTop()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Rotina estah sendo executada via Menu                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF ( Type( "oMainWnd" ) == "O" )
	cMsg := OemToAnsi(STR0002) + CRLF	//"Esta rotina nao Pode ser Executada a Partir do Menu."
	cMsg += CRLF
	cMsg += OemToAnsi(STR0003)	//"Devera ser executada via IDE ou atraves do SIGAADV."
	MsgInfo( OemToAnsi(cMsg) , OemToAnsi(STR0011) )	//"Atencao !"
	Return( NIL )
EndIF

If MsgYesNo(OemToAnsi(STR0004) +CMP_LAST_UPDATED+ ;	//"Deseja efetuar a atualização do Dicionario v."
			OemToAnsi(STR0005) +;					//"?  Esta rotina deve ser utilizada em Modo Exclusivo!!!  "
			OemToAnsi(STR0006), OemToAnsi(STR0011))	//"Faça backup dos Dicionários e da Base de Dados antes do processamento para eventuais falhas de atualização!"###"Atencao !"
	Compatibiliza()
EndIf
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Compatibiliza³ Autor ³ Equipe RH             ³ Data ³ 16/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente Dicionarios de dados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Compatibiliza()

Local nOpcA
Local aButtons	:= {}
Local bOk     	:= {|| nOpcA := 1 , {ProcGpe({|| CMPProc()}, OemToAnsi(STR0008), OemToAnsi(STR0009), .F.), oDlg:End()} }	//"Processando"###"Aguarde, processando preparação dos arquivos"
Local bCancel 	:= {|| nOpcA := 0 , oDlg:End() }

Private oDlg, oDlg2, oList, cVarQ
Private oOk := 	LoadBitmap( GetResources(), "LBOK")
Private oNo := 	LoadBitmap( GetResources(), "LBNO")

Private aLista := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Lista de Atualizacoes tratadas neste UpDate                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aLista, { .F., "01",OemToAnsi(STR0051) })	//"Ajusta Campos Lancamentos Fixos "    
Aadd(aLista, { .F., "02",OemToAnsi(STR0052) })	//"Cria Indice na SRK para Dissidio Retroativo  
Aadd(aLista, { .F., "03",OemToAnsi(STR0053) })	//"Cria Campo RV_CFEMSEG na tabela SRV"
Aadd(aLista, { .T., "04",OemToAnsi(STR0055) })	//"Ajuste de Indice - RC1 "
Aadd(aLista, { .T., "05",OemToAnsi(STR0054) })	//"Ajustes para tratamento do FAP"

//-Monta o Markbrowse
Setapilha()

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario Dados"
//-Style 128 -> Desabilita o X Superior Direito da Tecla
Define MsDialog oDlg Title cTitTop From 000,000 To 050,130 Style 128
oDlg:lMaximized := .T.
oDlg:lEscClose := .F.	//-Desabilita a Tecla <ESC>

@ 013,005 ListBox oList Var cVarQ Fields ;
			Header "","Ord",OemToAnsi(STR0050) ;	//"Descrição"
			ColSizes 20,30,100 Size 300,150 Of oDlg Pixel
oList:SetArray(aLista)
oList:bLDblClick := {||(aLista[oList:nAt,01] := !aLista[oList:nAt,01]) }
oList:bLine := {|| {Iif(aLista[oList:nAt,01],oOk,oNo), aLista[oList:nAt,02], aLista[oList:nAt,03] }}

Activate MsDialog oDlg On Init fChoicBar(oDlg,bOk,bCancel,,aButtons)
Setapilha()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fChoicBar   ³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao parecida com a EnchoiceBar, porem pra rodar via Remote ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fChoicBar(oDlg,bOk,bCancel,nOpcX)
Local oBar,bSet15,bSet24,oBtOk,oBtCan,oBtAb
Local lOk := lVolta := .F.
Local dData   := Ctod('  /  /  ')
Local nHoras  := 0
Local cEvento := Space(03)

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg
DEFINE BUTTON RESOURCE 'S4WB005N'  OF oBar       ACTION NaoDisp()	TOOLTIP 'Recortar'
DEFINE BUTTON RESOURCE 'S4WB006N'  OF oBar       ACTION NaoDisp()	TOOLTIP 'Copiar'
DEFINE BUTTON RESOURCE 'S4WB007N'  OF oBar       ACTION NaoDisp() 	TOOLTIP 'Colar'
DEFINE BUTTON RESOURCE 'S4WB016N'  OF oBar GROUP ACTION HelProg()	TOOLTIP 'Help de Programa...'
oBar:nGroups += 3
DEFINE BUTTON oBtOk RESOURCE 'OK'  OF oBar GROUP ACTION ( lLoop:=lVolta,lOk:=Eval(bOk)) TOOLTIP 'Ok - <Ctrl-O>'
SetKEY(15,oBtOk:bAction)
DEFINE BUTTON oBtCan RESOURCE 'CANCEL'   OF oBar ACTION ( lLoop:=.f.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.)) TOOLTIP 'Cancelar - <Ctrl-X>'
SetKEY(24,oBtCan:bAction)
oBar:bRClicked := {|| AllwaysTrue()}
Return Nil

Static Function ButtonOff(bSet15,bSet24,lOk)
DEFAULT lOk := .t.
IF lOk
	SetKey(15,bSet15)
	SetKey(24,bSet24)
Endif
Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPProc  ³ Autor ³ Equipe RH             ³ Data ³ 16/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPProc()

Local cFile    		:= ""
Local cMask    		:= STR0010	//"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno   		:= 0
Local cCOdEmp		:= "!!"
Local nX			:= 0
Local nMyAt			:= 0
Local aAliasReg		:={}  


Private cTexto		:= ""
Private aUPDEmp		:= {}
Private aMsgErr	 	:= {}
Private lAtuSrx		:= .F.

Private aArqUpd		:= {}
Private aIndices	:= {}

Private aSiXCpos 	:= {}
Private aSiXEstr	:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
Private aSX1Cpos 	:= {}
Private aSX1Estr	:= {"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"}
Private aSX2Cpos 	:= {}
Private aSX2Estr	:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME"}
Private aSX3Cpos 	:= {}
Private aSX3Estr	:= {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}
Private aSX5Cpos 	:= {}
Private aSX5Estr	:= {"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Private aSX6Cpos 	:= {}
Private aSX6Estr	:= {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
Private aSX7Cpos 	:= {}
Private aSX7Estr	:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
Private aSX9Cpos 	:= {}
Private aSX9Estr	:= {"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
Private aSXACpos 	:= {}
Private aSXAEstr	:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
Private aSXBCpos 	:= {}
Private aSXBEstr	:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

//--Carrega array com as Empresas do SIGAMAT
dbSelectArea("SM0")
dbGoTop()
While ! Eof()
	If cCodEmp # SM0->M0_CODIGO
		cCodEmp := SM0->M0_CODIGO
		
		//--Verificacao da existencia dos dicionarios para a Empresa
		If  ! RpcChkSxs( SM0->M0_CODIGO , @aMsgErr , .F. )
			If Aviso(OemToAnsi(STR0011), ;										//"Atenção !"
					OemToAnsi(STR0046+cCodEmp+chr(13)+chr(10)+aMsgErr[1][2]), ;	//"Não foram encontrados os dicionários da Empresa : "
					{OemToAnsi(STR0047), OemToAnsi(STR0007)},3) == 2			//"Continua"###"Cancela "
				
				Return
			Else
				cTexto += Replicate("-",128) + CHR(13)+CHR(10)
				cTexto += OemToAnsi(STR0013) + SM0->M0_CODIGO	//"Empresa : "
				cTexto += OemToAnsi(STR0014) + SM0->M0_CODFIL + "-" + SM0->M0_NOME + CHR(13)+CHR(10)	//" Filial : "
				cTexto += OemToAnsi(STR0049) + CHR(13)+CHR(10)	//"Não Atualizado."
				
				SM0->(dbSkip())
				Loop
			Endif
			aMsgErr	 := {}
			aAdd(aUPDEmp,{SM0->M0_CODIGO,SM0->M0_CODFIL})
			
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			RpcClearEnv()
			OpenSm0Excl()
		Endif
		
		//--Verifica a Abertura dos dicionarios exclusivo
		aAdd(aUPDEmp,{SM0->M0_CODIGO,SM0->M0_CODFIL,SM0->(Recno())})
		
	Endif
	SM0->(dbSkip())
Enddo

GPProcRegua(SM0->(RecCount())*8)

FOR nX := 1 TO Len(aUPDEmp)
	
	GPIncProc(OemToAnsi(STR0024)+"["+StrZero(nX,3)+"]")	//"Atualizando estruturas. Aguarde..."
	
	dbSelectArea("SM0")
	dbGoTo(aUPDEmp[nX,3])
	
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	
	cTexto += 	Replicate("-",128) + CHR(13) + CHR(10)
	cTexto += 	OemToAnsi(STR0013) + SM0->M0_CODIGO + ;		//"Empresa : "
				OemToAnsi(STR0014) + SM0->M0_CODFIL + "-" + SM0->M0_NOME + CHR(13)+CHR(10)	//" Filial : "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica quais Updates serao feitos                                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nMyAt := 1 to Len(aLista)
		If aLista[nMyAt,01]
			If aLista[nMyAt,02] == "01"	//?-"Ajusta Campos Lancamentos Fixos
			    //             "ARQ","ORD","CAMPO"    ,"TIPO", "TAM","DEC","TITULO"       ,"TITSPA"      ,"TITENG"      ,"DESCRIC"   ,"DESCSPA"   ,"DESCENG"     ,"PICTURE"  ,"VALID"        ,"USADO"          ,"RELACAO","F3","NIVEL","RESERV","CHECK","TRIGGER","PROPRI","BROWSE","VISUAL","CONTEXT","OBRIGAT","VLDUSER","CBOX","CBOXSPA","CBOXENG","PICTVAR","WHEN","INIBRW","GRPSXG","FOLDER","PYME","CONDSQL","CHKSQL"}
				aAdd(aSX3Cpos,{"RG1","12","RG1_REFER" ,"N"    ,6   , 2    ,"Referencia"  ,"Referencia"  ,"Referencia"  ,"Referencia","Referencia","Referencia"  ,"@E 999.99","POSITIVO()" ,"€€€€€€€€€€€€€€ ",""         ,""   ,1    ,"öÇ"    , ""    ,""      , ""      ,"S"    ,"A"     ,"R"      ,""       ,""       ,""     ,""      ,""       ,""       ,""    ,""      ,""      ,""     ,"N"    ,""     , ""    })

			ElseIf aLista[nMyAt,02] == "02"	//?-"Cria Indice na SRK para Dissidio Retroativo" 
				//			"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"
				aAdd(aSiXCpos,{"SRK","5","RK_FILIAL+RK_MAT+RK_PD+RK_CC","Matricula + Codigo Verba + Centro Custo","Matricula + Cod.Concepto + Centro Costo","Registration + Allocat.Code + Cost Center","S","","","S"})

			ElseIf aLista[nMyAt,02] == "03"	//?-"Cria Campo RV_CFEMSEG na tabela SRV"
			    //             "ARQ",	"ORD",	"CAMPO",		"TIPO",	"TAM",	"DEC",	"TITULO",		"TITSPA",		"TITENG",		"DESCRIC",					"DESCSPA",					"DESCENG",					"PICTURE",	"VALID",	"USADO",			"RELACAO",	"F3",	"NIVEL",	"RESERV",	"CHECK",	"TRIGGER",	"PROPRI",	"BROWSE",	"VISUAL",	"CONTEXT",	"OBRIGAT",	"VLDUSER",	"CBOX",	"CBOXSPA",	"CBOXENG",	"PICTVAR",	"WHEN",	"INIBRW",	"GRPSXG",	"FOLDER",	"PYME",	"CONDSQL",	"CHKSQL"}
				aAdd(aSX3Cpos,{"SRV",	"64",	"RV_CFEMSEG",	"C",	3,		0,		"C.Fer.M.Seg.",	"C.Fer.M.Seg.",	"C.Fer.M.Seg.",	"Cod. Ferias Mes Seguinte",	"Cod. Ferias Mes Seguinte",	"Cod. Ferias Mes Seguinte",	"@!",		"",			"€€€€€€€€€€€€€€ ",	"",			"SRV",	0,			"öÇ", 		"",			"",			"",			"S",		"A",		"R",		"",			"",			"",		"",			"",			"",			"",		"",			"",			"",			"N",	"",			""    })
		
			ElseIf aLista[nMyAt,02] == "04"  //"Ajuste de indice - RC1" 
				Aadd(aSiXCpos,{"RC1","5","RC1_FILIAL+RC1_NUMTIT","Filial + Num. Titulo","Sucursal + Num. Titulo","Branch + Bill Number","S","","","N"})

			ElseIf aLista[nMyAt,02] == "05" //?-"Ajustes para tratamento do FAP
		    //                "ARQ" ,"ORD"	,"CAMPO"		,"TIPO"	,"TAM"	,"DEC"	,"TITULO"		    ,"TITSPA"      	 ,"TITENG"      	,"DESCRIC"			        ,"DESCSPA"			        ,"DESCENG"			        ,"PICTURE"	       ,"VALID"	,"USADO"			,"RELACAO"	,"F3"	,"NIVEL"	,"RESERV"	,"CHECK" ,"TRIGGER"	,"PROPRI" ,"BROWSE" ,"VISUAL"	,"CONTEXT"	,"OBRIGAT"	,"VLDUSER"	        ,"CBOX"   ,"CBOXSPA" ,"CBOXENG"	,"PICTVAR"	,"WHEN"	,"INIBRW"	,"GRPSXG"	,"FOLDER" ,"PYME","CONDSQL"	,"CHKSQL"}
				aAdd(aSX3Cpos,{"CTT","26","CTT_PERCAC"	,"N"    ,8      ,4      ,"% Acid.Trab." 	,"% Acid.Trab."	 ,"% Acid.Trab."	,"% Acid.Trab."	            ,"% Acid.Trab."	    	    ,"% Acid.Trab."	           	,"@E 999.9999"    ,""       ,"€€€€€€€€€€€€€€ "	 ,""      	,""     , 1         ,"†À"       ,""      ,""         ,""      ,"N"      ,"A"       ,"R"         ,""         ,"Positivo()"       ,""       ,""        ,""        ,""        ,""       ,""        ,""          ,""      ,"S"   ,""       ,""})
				aAdd(aSX3Cpos,{"CTT","27","CTT_PERFPA"	,"N"    ,8      ,4      ,"% Terceiros" 	    ,"% Terceros"	 ,"% 3rd Party" 	,"Percentual de Terceiros"  ,"Porcentaje de Terceros"  	,"Percentage 3rd. Parties"	,"@E 999.9999"    ,""       ,"€€€€€€€€€€€€€€ "	 ,""      	,""     , 1         ,"†À"       ,""      ,""         ,""      ,"N"      ,"A"       ,"R"         ,""         ,"Positivo()"       ,""       ,""        ,""        ,""        ,""       ,""        ,""          ,""      ,"S"   ,""       ,""})
		        aAdd(aSX3Cpos,{"SI3","41","I3_PERCACI"	,"N"    ,8      ,4      ,"% Acid.Trab." 	,"% Acid.Trab."	 ,"% Acid.Trab."	,"% Acid.Trab."	            ,"% Acid.Trab."	    	    ,"% Acid.Trab."	           	,"@E 999.9999"    ,""       ,"€€€€€€€€€€€€€€ "	 ,""      	,""     , 1         ,"€À"       ,""      ,""         ,""      ,"N"      ,"A"       ,"R"         ,""         ,"Positivo()"       ,""       ,""        ,""        ,""        ,""       ,""        ,""          ,""      ,"S"   ,""       ,""})
			    aAdd(aSX3Cpos,{"SI3","43","I3_PERFPAS"	,"N"    ,8      ,4      ,"% Terceiros"    	,"% Terceros"	 ,"% 3rd Party" 	,"Percentual de Terceiros"  ,"Porcentaje de Terceros"  	,"Percentage 3rd. Parties"	,"@E 999.9999"    ,""       ,"€€€€€€€€€€€€€€ "	 ,""      	,""     , 1         ,"€À"       ,""      ,""         ,""      ,"N"      ,"A"       ,"R"         ,""         ,"Positivo()"       ,""       ,""        ,""        ,""        ,""       ,""        ,""          ,""      ,"S"   ,""       ,""})
		        aAdd(aSX3Cpos,{"SRA","B0","RA_PERCSAT"	,"N"    ,8      ,4      ,"% Acid.Trab." 	,"%Accid.Trab."	 ,"Lab. Accd. %"	,"% Acidente do Trabalho"   ,"Porc. Accid. de Trabajo" 	,"Labour Accident %"        ,"@E 999.9999"    ,""       ,"€€€€€€€€€€€€€€ "	 ,""      	,""     , 1         ,"†À"       ,""      ,""         ,""      ,"N"      ,"A"       ,"R"         ,""         ,""                 ,""       ,""        ,""        ,""        ,""       ,""        ,""          ,"2"     ,"S"   ,""       ,""})
               
				fInsArq14(cFilial, aAliasReg)
				Convert14()
				fAltArqSR5( aAliasReg)
				fAtuHelp(cFilial)
				lAtuSrx := .T.
			EndIf
		EndIf
	Next nMyAt
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a gravacao dos SXs                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CMPGrava()
	
	RpcClearEnv()
	OpenSm0Excl()
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apresenta a tela final informando o que foi atualizado                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg2 TITLE OemToAnsi(STR0030) From 3,0 to 390,560 PIXEL	//"Atualização concluída."
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg2 PIXEL
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg2:End() ENABLE OF oDlg2 PIXEL
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg2 PIXEL

ACTIVATE MSDIALOG oDlg2 CENTER
Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CPMGrava ³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPGrava()

Local nCont := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza as perguntes de relatorios	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX1Cpos) > 0
	GPIncProc(OemToAnsi(STR0015))	//"Analisando Perguntas de Relatorios..."
	cTexto += CMPAtuSX1()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de arquivos  	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX2Cpos) > 0
	GPIncProc(OemToAnsi(STR0016))	//"Analisando Dicionario de Arquivos..."
	cTexto += CMPAtuSX2()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de dados     	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX3Cpos) > 0
	GPIncProc(OemToAnsi(STR0017))	//"Analisando Dicionario de Dados..."
	cTexto += CMPAtuSX3()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza tabelas padrao            	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX5Cpos) > 0
	GPIncProc(OemToAnsi(STR0018))	//"Analisando Tabelas..."
	CMPAtuSX5()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os parametros             	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX6Cpos) > 0
	GPIncProc(OemToAnsi(STR0019))	//"Analisando Parametros..."
	cTexto += CMPAtuSX6()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os gatilhos            	                                                       	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX7Cpos) > 0
	GPIncProc(OemToAnsi(STR0020))	//"Analisando Gatilhos..."
	CMPAtuSX7()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os relacionamentos        	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX9Cpos) > 0
	GPIncProc(OemToAnsi(STR0045))	//"Analisando Relacionamentos..."
	CMPAtuSX9()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os folders de cadastro      	                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSXACpos) > 0
	GPIncProc(OemToAnsi(STR0021))	//"Analisando Folder de Cadastro..."
	CMPAtuSXA()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza as consultas padrao         	                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSXBCpos) > 0
	GPIncProc(OemToAnsi(STR0022))	//"Analisando Consultas Padrões..."
	CMPAtuSXB()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os indices                 	                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSiXCpos) > 0
	GPIncProc(OemToAnsi(STR0023))	//"Analisando Índices..."
	cTexto += CMPAtuSIX()
EndIf

__SetX31Mode(.F.)
For nCont := 1 To Len(aArqUpd)
	
	GPIncProc(OemToAnsi(STR0024)+"["+aArqUpd[nCont]+"]")	//"Atualizando estruturas. Aguarde..."
	If Select(aArqUpd[nCont])>0
		dbSelecTArea(aArqUpd[nCont])
		dbCloseArea()
	EndIf
	
	X31UpdTable(aArqUpd[nCont])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(	OemToAnsi(STR0011), ;					//"Atenção !"
				OemToAnsi(STR0025)+ aArqUpd[nCont] + ;	//"Ocorreu um erro desconhecido durante a atualização da tabela : "
				OemToAnsi(STR0026), ;					//". Verifique a integridade do dicionário e da tabela."
				{OemToAnsi(STR0027)},2)					//"Continuar"
		
		cTexto += OemToAnsi(STR0025)+aArqUpd[nCont] +CHR(13)+CHR(10)	//"Ocorreu um erro desconhecido durante a atualização da tabela : "
	EndIf
Next nCont

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSIX³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSIX()

Local cTexto 	:= ''
Local lSIX   	:= .F.
Local lNew   	:= .F.
Local i      	:= 0
Local j      	:= 0
Local cAlias 	:= ''

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSiXCpos)
	If !Empty(aSiXCpos[i,1])
		If !dbSeek(aSiXCpos[i,1]+aSiXCpos[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
		
		If lNew.Or.UPPER(Alltrim(aSiXCpos[i,3]))!=UPPER(AllTrim(CHAVE))
			aAdd(aArqUpd,aSiXCpos[i,1])
			lSIX := .T.
			If !(aSiXCpos[i,1]$cAlias)
				cAlias += aSiXCpos[i,1]+"/"
			EndIf
			
			RecLock("SIX",lNew)
			For j:=1 To Len(aSiXCpos[i])
				If FieldPos(aSiXEstr[j])>0
					FieldPut(FieldPos(aSiXEstr[j]),aSiXCpos[i,j])
				EndIf
			Next j
			MsUnLock("SIX")
			dbCommit()
		EndIf
		
		GPIncProc(OemToAnsi(STR0031))	//"Atualizando Índices..."
	EndIf
Next i

//-- Indices alterados deverao ser deletados ou dropados
For i:=1 to Len(aIndices)
	If !Empty( aIndices[ i ] )
		//Elimina Arquivo de Indice que teve a chave modificada para recriá-lo ao reentrar no sistema
		fDeleteInd( aIndices[ i ] )
	Endif
Next i

If lSIX
	cTexto += OemToAnsi(STR0032)+cAlias+CHR(13)+CHR(10)	//"Índices atualizados  : "
EndIf

Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fDeleteInd³ Autor ³Equipe RH              ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Elimina Indices alterados do Alias passado                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fDeleteInd(cAlias)

Local cOldAlias	:= Alias()
Local lRet		:= .T.
Local cIndice	:= ''
Local cTopArq	:= ''
Local cQuery	:= ''
Local nOrdem	:= 1
Local cDriver	:= __cRDD

If ( Select(cAlias) > 0 )
	DbSelectArea(cAlias)
	DbCloseArea()
	If ( cAlias == cOldAlias )
		cOldAlias := ''
	EndIf
EndIf

DbSelectArea('SX2')
DbSetOrder(1)
If ( ! DbSeek(cAlias) )
	If ( ! Empty( cOldAlias ) )
		DbSelectArea(cOldAlias)
	EndIf
	Return(.F.)
EndIf

cIndice	 := RetArq( cDriver, AllTrim(SX2->X2_PATH) + AllTrim( SX2->X2_ARQUIVO ), .F. )

If ( cDriver == 'DBFCDX' )
	If ('CTREE' $ RealRdd() )
		If ( File( cIndice ) )
			lRet := CTDelFileIdxs( cIndice )
		EndIf
	Else
		If ( File( cIndice ) )
			lRet:= MsErase( cIndice )
		Endif
	Endif
ElseIf ( cDriver == 'DBFCDX' .And. 'CTREE' $ RealRdd() ) .Or. ( cDriver == 'CTREECDX' )
	If ( File( cIndice ) )
		lRet := CTDelFileIdxs( cIndice )
	EndIf
ElseIf ( cDriver == 'BTVCDX' )
	If ( File( cIndice ) )
		lRet := BTVDropFileIdxs( cIndice )
	EndIf
ElseIf ( cDriver == 'TOPCONN' )
	
	cTopArq	:= Upper(AllTrim(SX2->X2_ARQUIVO))
	
	DbSelectArea('SIX')
	DbSetOrder(1)
	DbSeek( cAlias )
	
	While ( ! Eof() ) .And. ( cAlias == SIX->INDICE )
		
		cIndice := cTopArq + AllTrim(Str(nOrdem))
		
		If ( TCCanOpen( cTopArq, cIndice ) )
			
			If ( TcSrvType() != 'AS/400' )
				If ( AllTrim( Upper( TcGetDb() ) ) == 'ORACLE' )
					cQuery := 'DROP INDEX ' + cIndice
				ElseIf ( AllTrim( Upper( TcGetDb() ) ) == 'POSTGRES' )
					cQuery := 'DROP INDEX ' + cIndice
				Else
					cQuery := 'DROP INDEX ' + cTopArq + '.' + cIndice
				EndIf
				TcSqlExec( cQuery )
			Else
				lRet:=MsErase( cIndice )
			Endif
			
		Else
			lRet := .F.
		EndIf
		
		nOrdem ++
		DbSkip()
	EndDo
	
	TcRefresh( cTopArq )
	
Else
	If ( File(cIndice) )
		lRet := ( FErase( cIndice ) == 0 )
	EndIf
EndIf

If (!Empty(cOldAlias))
	DbSelectArea(cOldAlias)
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX1³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX1()

Local i      := 0
Local j      := 0
Local lSX1	 := .F.
Local cTexto := ''

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1Cpos)
	If !Empty(aSX1Cpos[i][1])
		If !dbSeek(aSX1Cpos[i,1]+aSX1Cpos[i,2])
			lSX1 := .T.
			
			RecLock("SX1",.T.)
			For j:=1 To Len(aSX1Cpos[i])
				If !Empty(FieldName(FieldPos(aSX1Estr[j])))
					FieldPut(FieldPos(aSX1Estr[j]),aSX1Cpos[i,j])
				EndIf
			Next j
			MsUnLock("SX1")
			dbCommit()
			GPIncProc(OemToAnsi(STR0033))	//"Atualizando Perguntas de Relatórios..."
		EndIf
	EndIf
Next i

If lSX1
	cTexto += OemToAnsi(STR0034)+CHR(13)+CHR(10)	//"Incluídas novas perguntas no SX1."
EndIf

Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX2³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX2()

Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

dbSelectArea("SX2")
dbSetOrder(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A partir de um registro do SX2, carrega informacoes para gravacao de novo registro: path, no. ³
//³ da empresa, modo de abertura. Neste exemplo, utilizou-se AF8.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX2->(dbSeek("SRA"))
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO

For i:= 1 To Len(aSX2Cpos)
	If !Empty(aSX2Cpos[i][1])
		If !dbSeek(aSX2Cpos[i,1])
			lSX2	:= .T.
			If !(aSX2Cpos[i,1]$cAlias)
				cAlias += aSX2Cpos[i,1]+"/"
			EndIf
			
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2Cpos[i])
				If FieldPos(aSX2Estr[j]) > 0
					FieldPut(FieldPos(aSX2Estr[j]),aSX2Cpos[i,j])
				EndIf
			Next j
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2Cpos[i,1]+cNome
			SX2->X2_MODO    := cModo
			MsUnLock("SX2")
			dbCommit()
			GPIncProc(OemToAnsi(STR0035))	//"Atualizando Dicionário de Arquivos..."
		EndIf
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Utilize o trecho abaixo para alterar a chave unica do SX2                                     ³
//³ Altere "ALIAS" para o ALIAS do arquivo a ser alterado                                         ³
//³ Altere "X2_CHAVE_NOVA" para a nova chave unica do SX2                                         ³
//³ Altere "X2_CHAVE_ANTIGA" para a chave atual que se quer atualizar                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//lSX3 := CMPSXField("SX2","SR4", "X2_UNICO",;
//					 "R4_FILIAL+R4_MAT+R4_CPFCGC+R4_CODRET+R4_ANO+R4_MES+R4_TIPOREN",;
//					 "R4_FILIAL+R4_MAT+R4_CPFCGC+R4_CODRET+R4_MES+R4_TIPOREN")

Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX3³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX3()

Local i      	:= 0
Local j      	:= 0
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local lUpdate	:= .T.
Local nSpaceRest := 0

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3Cpos)
	If !Empty(aSX3Cpos[i][1])
		nSpaceRest	:= 10-Len(aSX3Cpos[i,3])
		If !dbSeek(aSX3Cpos[i,3]+Space(nSpaceRest) )
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		Endif
		For j:=1 To Len(aSX3Cpos[i])
			If FieldPos(aSX3Estr[j])>0
				FieldPut(FieldPos(aSX3Estr[j]),aSX3Cpos[i,j])
			EndIf
		Next j
		MsUnLock("SX3")
		dbCommit()
		
		lSX3 := .T.
		If !(aSX3Cpos[i,1]$cAlias)
			cAlias += aSX3Cpos[i,1]+"/"
			aAdd(aArqUpd,aSX3Cpos[i,1])
		EndIf
		GPIncProc(OemToAnsi(STR0036))	//"Atualizando Dicionario de Dados..."
	EndIf
Next i

If lSX3
	cTexto := OemToAnsi(STR0037)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
	If lAtuSrx
		cTexto += OemToAnsi(STR0037) + " SIGAGPE, SRX"			
	EndIf	

EndIf
Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX6³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX6()

Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6Cpos)
	If !Empty(aSX6Cpos[i][2])
		If !dbSeek(aSX6Cpos[i,1]+aSX6Cpos[i,2])
			lSX6	:= .T.
			If !(aSX6Cpos[i,2]$cAlias)
				cAlias += aSX6Cpos[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6Cpos[i])
				If !Empty(FieldName(FieldPos(aSX6Estr[j])))
					FieldPut(FieldPos(aSX6Estr[j]),aSX6Cpos[i,j])
				EndIf
			Next j
			MsUnLock("SX6")
			dbCommit()
			GPIncProc(OemToAnsi(STR0039))	//"Atualizando Parâmetros..."
		EndIf
	EndIf
Next i

If lSX6
	cTexto := OemToAnsi(STR0040)+cAlias+CHR(13)+CHR(10)	//"Incluídos novos parâmetros. Verifique as suas configurações e funcionalidades : "
EndIf

Return(cTexto)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPSXFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada             ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                 ³±±
±±|          ³ cField      - campo a ser atualizado                       ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                     ³±±
±±|          ³ uTestValue  - valor de teste                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                        ³±±
±±³          ³ .F., caso contrário                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CMPSXField(cAlias, cIndexKey, cField, uNewValue, uTestValue)
Return CMPUpdField(cAlias, 1, cIndexKey, cField, uNewValue, uTestValue)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPUpdFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CMPUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue)
Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0

	dbSelectArea(cAlias)
	(cAlias)->(dbSetOrder(nOrder))

	// verifica se o registro existe no alias
	If !(cAlias)->(dbSeek(cIndexKey))
		RestArea(aArea)
		Return lRet	
	EndIf
	
	// verificar se o campo existe no alias
	nFieldPos := (cAlias)->(FieldPos(cField))
	
	If nFieldPos == 0
		RestArea(aArea)
		Return lRet
	EndIf

	// teste por valor
	If uTestValue == Nil
	
		// se o teste nao existe altera o valor
		RecLock(cAlias, .F.)
		(cAlias)->(FieldPut(nFieldPos, uNewValue))
		MsUnlock()
		RestArea(aArea)							
		lRet := .T.
	Else
 
		uValueField := (cAlias)->(FieldGet(nFieldPos))
			
		aStruct := (cAlias)->(dbStruct())
		nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
		If nPosFIELD >0 
			
			// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf
			
		// se o teste existe, testa e altera o valor  		
		If uTestValue == uValueField
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()

			RestArea(aArea)							
			lRet := .T.
		EndIf
	EndIf
	RestArea(aArea)
Return lRet
