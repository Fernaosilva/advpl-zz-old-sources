#include "rwmake.ch"
#include "protheus.ch"
#include "RhUpdNew.ch"

#define CMP_LAST_UPDATED "19/05/2008"
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RHUPDGPE ³ Autor ³ Kelly Soares          ³ Data ³ 06/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina padrao do GPE de Atualizacao dos SXs                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RHUPDGPE - Para execucao a partir do Remote                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaGPE - Fase 4                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo     ³08/07/08³148052³Ajuste na funcao CMPAtuSIX para limitar o ³±±
±±³            ³        ³      ³item 3 apenas p/o Mexico e corrigir demais³±±
±±³            ³        ³      ³paises onde o path foi aplicado. E buscar ³±±
±±³            ³        ³      ³corretamente a chave SIX a ser alteradada.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Main Function RHUPDNEW()

Local cMsg := ""

Private cTitTop := OemToAnsi(STR0001)	//"Atualização de Dados"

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
Aadd(aLista, { .F., "01",OemToAnsi(STR0051) })	//"Ajusta indices SRD - Historico de Movimento."
Aadd(aLista, { .F., "02",OemToAnsi(STR0052) })	//"Ajusta indices RCO - Registro Patronal."
Aadd(aLista, { .F., "03",OemToAnsi(STR0053) })	//"Ajusta indices Relatorio Folha de Pagto."
Aadd(aLista, { .F., "04",OemToAnsi(STR0054) })	//"Ajusta indices Relatorio Program. Ferias"
Aadd(aLista, { .F., "05",OemToAnsi(STR0055) })	//"Ajusta Campos SR8 - Cadastro Ausencias"
Aadd(aLista, { .F., "06",OemToAnsi(STR0056) })	//"Criacao Grupo de Perguntas-GPEM03"
Aadd(aLista, { .F., "07",OemToAnsi(STR0057) })	//"Ajusta indices RCP - Trayectoria Laboral"
Aadd(aLista, { .F., "08",OemToAnsi(STR0058) })	//"Ajusta Campos SRG - Cabecalho Rescisao"
Aadd(aLista, { .F., "09",OemToAnsi(STR0059) })	//"Ajusta Indices SRG - Cabecalho Rescisao"

//-Monta o Markbrowse
Setapilha()

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario"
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
Local cReserv		:= ""
Local nRecno   		:= 0
Local cCOdEmp		:= "!!"
Local nX			:= 0
Local nMyAt			:= 0

Private lAjustaSIX  := .F. 
Private cTexto		:= ""
Private aEmpresas	:= {}
Private aMsgErr	 	:= {}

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
			aAdd(aEmpresas,{SM0->M0_CODIGO,SM0->M0_CODFIL})
			
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			RpcClearEnv()
			OpenSm0Excl()
		Endif
		
		//--Verifica a Abertura dos dicionarios exclusivo
		aAdd(aEmpresas,{SM0->M0_CODIGO,SM0->M0_CODFIL,SM0->(Recno())})
		
	Endif
	SM0->(dbSkip())
Enddo

GPProcRegua(SM0->(RecCount())*8)

FOR nX := 1 TO Len(aEmpresas)
	
	GPIncProc(OemToAnsi(STR0024)+"["+StrZero(nX,3)+"]")	//"Atualizando estruturas. Aguarde..."
	
	dbSelectArea("SM0")
	dbGoTo(aEmpresas[nX,3])
	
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
			
			If aLista[nMyAt,02] == "01"	//"Ajusta indices SRD - Historico de Movimento."
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Preencha o array SiX com os campos a serem criados                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAdd(aSiXCpos,{"SRD","1","RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC","Matricula + Dt.Arq. + Codigo Verba + Nro. Pagto + Seq. Verba + Centro","Matricula + Fch Archivo + Cod. Recurso + N¦ Pago + Sec. Fondos + Centr","Registration + File Date + Allow.Code + Week + Allowan.Seq. + Cost Cen","S","XXX+XXX+SRV","","S"})  
				aAdd(aSiXCpos,{"SRD","2","RD_FILIAL+RD_CC+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ","Centro Custo + Matricula + Dt.Arq. + Codigo Verba + Nro. Pagto + Seq.","Centro Costo + Matricula + Fch Archivo + Cod. Recurso + N¦ Pago + Sec.","Cost Center + Registration + File Date + Allow.Code + Week + Allowan.S","S","","","S"})
				aAdd(aSiXCpos,{"SRD","3","RD_FILIAL+RD_MAT+RD_PERIODO+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC","Matricula + Cod. Periodo + Dt.Arq. + Codigo Verba + Nro. Pagto + Seq.","Matricula + Cod. Periodo + Fch Archivo + Cod. Recurso + N¦ Pago + Sec.","Registration + Period code + File Date + Allow.Code + Week + Allowan.S","S","","","S"})
				aAdd(aSiXCpos,{"SRD","4","RD_FILIAL+RD_MAT+DTOS(RD_DATPGT)+RD_PD+RD_SEMANA+RD_SEQ+RD_CC","Matricula + Dt.Pagamento + Codigo Verba + Nro. Pagto + Seq. Verba + Ce","Matricula + Fecha Pago + Cod. Recurso + N¦ Pago + Sec. Fondos + Centro","Registration + Payment Date + Allow.Code + Week + Allowan.Seq. + Cost","S","","","S"})
				aAdd(aSiXCpos,{"SRD","5","RD_FILIAL+RD_MAT+RD_PROCES+RD_ROTEIR+RD_PERIODO+RD_SEMANA","Matricula + Cod Processo + Roteiro + Cod. Periodo + Nro. Pagto","Matricula + Cod Proceso + Procedimient + Cod. Periodo + N¦ Pago","Registration + Process code + Route + Period code + Week","S","","","S"})
				aAdd(aSiXCpos,{"SRD","6","RD_FILIAL+RD_MAT+RD_PD+RD_ROTEIR+DTOS(RD_DATPGT)","Matricula + Codigo Verba + Roteiro + Dt.Pagamento","Matricula + Cod. Recurso + Procedimient + Fecha Pago","Registration + Allow.Code + Route + Payment Date","S","","","S"})
				aAdd(aSiXCpos,{"SRD","7","RD_FILIAL+RD_MAT+RD_CC+RD_DATARQ+RD_PD+RD_SEQ+RD_PERIODO+RD_SEMANA+RD_ROTEIR+DTOS(RD_DTREF)","Fil+Matr.+CC+DataArq+PD+Seq+Periodo+Semana+Roteiro+Ref.","Fil+Matr.+CC+DataArq+PD+Seq+Periodo+Semana+Roteiro+Ref.","Fil+Matr.+CC+DataArq+PD+Seq+Periodo+Semana+Roteiro+Ref.","S","","","S"})
				//-- Apenas Alias cujos indices tiveram a chave modificada
				aAdd(aIndices, "" )
			ElseIf aLista[nMyAt,02] == "02"	//"Ajusta indices RCO - Registro Patronal."
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Preencha o array SiX com os campos a serem criados                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAdd(aSiXCpos,{"RCO","3","RCO_FILIAL+RCO_NOME+RCO_CODIGO","Nome+Codigo","Nombre+Codigo","Name+Code","S","","","S"})
				//-- Apenas Alias cujos indices tiveram a chave modificada
				aAdd(aIndices, "" )
			ElseIf aLista[nMyAt,02] == "03"	//"Ajusta indices Relatorio Folha de Pagto. - APENAS PARA MEXICO"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Preencha o array SiX com os campos a serem criados                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (cPaisLoc == "MEX")
					aAdd(aSiXCpos,{"SRA","M","RA_FILIAL+RA_KEYLOC+RA_NOME","Cod.Loc.Pag+Nome","Cod.Loc.Pag+Nombre","Paym.Loc.Cod+Name","S","","","S"})
					//-- Apenas Alias cujos indices tiveram a chave modificada
					aAdd(aIndices, "SRA" )
				Else
					lAjustaSIX := .T. 
				EndIf  
			ElseIf aLista[nMyAt,02] == "04"	//"Ajusta indices Relatorio Program. Ferias"
				aAdd(aSiXCpos,{"SRF","3","RF_FILIAL+DTOS(RF_DATABAS)","Data de Inicio do Periodo","Fecha de Ini. Periodo","Vac.Bas. Date","S","","","S"})
				//-- Apenas Alias cujos indices tiveram a chave modificada
				aAdd(aIndices, "" )
			ElseIf aLista[nMyAt,02] == "05"	//"Cria Campos no tabela de Ausencias SR8"
				aAdd(aSX3Cpos,{"SR8","46","R8_CONTINC","C",1,0,"Contr Incap","Contr Incap","Incap Con"  ,"Controle de Incapacidade","Controle de Incapacidad","Incapacity Control"  ,"@!","fValidInc('2',GetMemVar('R8_CONTINC'))" ,"€€€€€€€€€€€€€€ ","","",1,"ÉÇ","","","","S","","R","","","#ContIncBox()","#ContIncBox()","#ContIncBox()","","gp240VerEdit() .And. gp240IncapVerif()","","","","S","",""})
				aAdd(aSX3Cpos,{"SR8","47","R8_PORINCA","N",3,0,"Porc Incapac","Porc Incapac","Porc Incap","Porcentagem Incapacidade","Porcentaje de Incapacidad","Incapacity Percent","999"," "												  ,"€€€€€€€€€€€€€€ ","","",1,"ÉÇ","","","","S","","R","","","","","","","","","","","S","",""})
			ElseIf aLista[nMyAt,02] == "06"	//"Criacao de Grupo de Perguntas"
				aAdd(aSX1Cpos,{"GPEM03","01","Cliente de ?"       ,"¿De Cliente ?"        ,"From Customer ?"       ,"MV_CH1","C", 6,0,0,"G", ""                       ,"mv_par01",""			  ,""				, ""			 , ""			, ""			,""		  ,""			   ,""			 ,""			,""		  ,""			 , ""			  , ""         ,""			,""		  ,""			 ,""			  ,""				,""		  , ""		 , ""			 ,""			  ,""				,""		  ,"SA1"  ,"S"})
				aAdd(aSX1Cpos,{"GPEM03","02","Loja de ?"          ,"¿De Tienda ?"         ,"From Unit?"            ,"MV_CH2","C", 2,0,0,"G", ""                       ,"mv_par02",""			  ,""				, ""			 , ""			, ""			,""		  ,""			   ,""			 ,""			,""		  ,""			 , ""			  , ""         ,""			,""		  ,""			 ,""			  ,""				,""		  , ""		 , ""			 ,""			  ,""				,""		  ,""  ,"S"})                                                           
				aAdd(aSX1Cpos,{"GPEM03","03","Cliente ate ?"      ,"¿A Cliente ?"         ,"To Customer?"          ,"MV_CH3","C", 6,0,0,"G", ""                       ,"mv_par03",""			  ,""				, ""			 , ""			, ""			,""		  ,""			   ,""			 ,""			,""		  ,""			 , ""			  , ""         ,""			,""		  ,""			 ,""			  ,""				,""		  , ""		 , ""			 ,""			  ,""				,""		  ,"SA1"  ,"S"})
				aAdd(aSX1Cpos,{"GPEM03","04","Loja ate ?"         ,"¿A Tienda ? "         ,"To Unit?"              ,"MV_CH6","C", 2,0,0,"G", ""                       ,"mv_par04",""			  ,""				, ""			 , ""			, ""			,""		  ,""			   ,""			 ,""			,""		  ,""			 , ""			  , ""         ,""			,""		  ,""			 ,""			  ,""				,""		  , ""		 , ""			 ,""			  ,""				,""		  ,"SA1"  ,"S"})
				aAdd(aSX1Cpos,{"GPEM03","05","Filial de ?"        ,"¿De Sucursal ?"       ,"From Branch?"          ,"MV_CH1","C", 2,0,0,"G","NaoVazio"                ,"mv_par05",""			  ,""				, ""			 , ""			, ""			,""		  ,""			   ,""			 ,""			,""		  ,""			 , ""			  , ""         ,""			,""		  ,""			 ,""			  ,""				,""		  , ""		 , ""			 ,""			  ,""				,""		  ,"XM0"  ,"S"      , ""		  ,".RHFILDE."})
				aAdd(aSX1Cpos,{"GPEM03","06","Filial ate ?"       ,"¿A Sucursal ?"        ,"To Branch?"            ,"MV_CH2","C", 2,0,0,"G", ""                       ,"mv_par06",""			  ,""				, ""			 , ""			, ""			,""		  ,""			   ,""			 ,""			,""		  ,""			 , ""			  , ""         ,""			,""		  ,""			 ,""			  ,""				,""		  , ""		 , ""			 ,""			  ,""				,""		  ,"XM0"  ,"S"      , ""		  ,".RHFILAT."})
				aAdd(aSX1Cpos,{"GPEM03","07","Empregados de ?"    ,"¿De Empleados ?"      ,"From Employees?"       ,"MV_CH7","C", 6,0,0,"G", ""                       ,"mv_par07",""			  ,""				, ""			 , ""			, ""			,""		  ,""			   ,""			 ,""			,""		  ,""			 , ""			  , ""         ,""			,""		  ,""			 ,""			  ,""				,""		  , ""		 , ""			 ,""			  ,""				,""		  ,"SRA"  ,"S"      , ""		  ,".RHMATDE."})
				aAdd(aSX1Cpos,{"GPEM03","08","Empregados ate ?"   ,"¿A Empleados ? "      ,"To Employees?"         ,"MV_CH8","C", 6,0,0,"G", ""                       ,"mv_par08",""			  ,""				, ""			 , ""			, ""			,""		  ,""			   ,""			 ,""			,""		  ,""			 , ""			  , ""         ,""			,""		  ,""			 ,""			  ,""				,""		  , ""		 , ""			 ,""			  ,""				,""		  ,"SRA"  ,"S"      , ""		  ,".RHMATA."})
				aAdd(aSX1Cpos,{"GPEM03","09","Dt Movimento de ?"  ,"¿De Fch. Movimiento ?","From Transaction Date?","MV_CH9","D", 8,0,0,"G", ""                       ,"mv_par09",""			  ,""				, ""			 , ""			, ""			,""		  ,""			   ,""			 ,""			,""		  ,""			 , ""			  , ""         ,""			,""		  ,""			 ,""			  ,""				,""		  , ""		 , ""			 ,""			  ,""				,""		  ,""     ,"S"      , ""})
				aAdd(aSX1Cpos,{"GPEM03","10","t Movimento ate ?"  ,"¿A Fch. Movimiento ?" ,"To Transaction Date?"  ,"MV_CHA","D", 8,0,0,"G", ""                       ,"mv_par10",""			  ,""				, ""			 , ""			, ""			,""		  ,""			   ,""			 ,""			,""		  ,""			 , ""			  , ""         ,""			,""		  ,""			 ,""			  ,""				,""		  , ""		 , ""			 ,""			  ,""				,""		  ,""     ,"S"      , ""})                                                          
				aAdd(aSX1Cpos,{"GPEM03","11","Registro Patronal ?","¿Registro Patronal ?" ,"Employer Registration?","MV_CHB","C",40,0,0,"G","U_fRegPatronal(,,'RCO')" ,"mv_par11",""			  ,""				, ""			 , ""			, ""			,""		  ,""			   ,""			 ,""			,""		  ,""			 , ""			  , ""         ,""			,""		  ,""			 ,""			  ,""				,""		  , ""		 , ""			 ,""			  ,""				,""		  ,""     ,"S"      , ""})
			ElseIf aLista[nMyAt,02] == "07"	//"Ajusta indices RCP - Trayectoria Laboral"
				aAdd(aSiXCpos,{"RCP","4","RCP_CODRPA+RCP_FILIAL+RCP_MAT+DTOS(RCP_DTMOV)+RCP_TPMOV","Cod.Reg.Patr + Filial + Matricula + Dt.Moviment. + Tp.Mov.IMSS","Cod.Reg.Patr + Sucursal + Matricula + Fch.Movim. + Tp.Mov.IMSS","","S","","","S"})
			ElseIf aLista[nMyAt,02] == "08"	//"Ajusta Campos SRG"
				Dbselectarea("SX3")
				DbSetorder(2)
				If DbSeek("RA_FECREI")
					If DbSeek("RG_SALMES")
						cReserv := SX3->X3_RESERV
					Endif				
					aAdd(aSX3Cpos,{"SRG","24","RG_FECREI","D",8,0,"Data Readmis","Fecha Reingr","Reentry Date","Data de Readmissao","Fecha de Reingreso","Reentry Date","","" ,"€€€€€€€€€€€€€€ ","","",1,cReserv,"","","","S","V","R","","","","","","","","","","","S","",""})
				Endif
			ElseIf aLista[nMyAt,02] == "09"	//"Ajusta Indices SRG"
				Dbselectarea("SX3")
				DbSetorder(2)
				If DbSeek("RA_FECREI")
					aAdd(aSiXCpos,{"SRG","3","RG_FILIAL+RG_MAT+DTOS(RG_FECREI)","Filial + Matricula + Data Readmis","Sucursal + Matricula + Fecha Reingr","Branch + Registrat. + Reentry Date","S","","","S"})					
				Endif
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
	GPIncProc(OemToAnsi(STR0015))	//"Analisando Perguntas de Relatórios..."
	cTexto += CMPAtuSX1()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de arquivos  	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX2Cpos) > 0
	GPIncProc(OemToAnsi(STR0016))	//"Analisando Dicionário de Arquivos..."
	cTexto += CMPAtuSX2()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de dados     	                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSX3Cpos) > 0
	GPIncProc(OemToAnsi(STR0017))	//"Analisando Dicionário de Dados..."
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
	GPIncProc(OemToAnsi(STR0019))	//"Analisando Parâmetros..."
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
If Len(aSiXCpos) > 0 .Or. lAjustaSIX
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
Local lAtuSIX   := .F. 

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSiXCpos)
	If !Empty(aSiXCpos[i,1])
	
		cAtuSIX := SRD->(IndexKey(7))
		lAtuSIX := If( AllTrim(cAtuSIX) <> "RD_FILIAL+RD_MAT+RD_CC+RD_DATARQ+RD_PD+RD_SEQ+RD_PERIODO+RD_SEMANA+RD_ROTEIR+DTOS(RD_DTREF)",.T.,.F.)
		  
		If !dbSeek(aSiXCpos[i,1]+aSiXCpos[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
		
		If lNew .Or. !( UPPER(Alltrim(aSiXCpos[i,3])) == UPPER(AllTrim(CHAVE)) ) .Or. lAtuSIX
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

			If !lNew
				TcInternal(60,RetSqlName(aSiXCpos[i,1]) + "|" + RetSqlName(aSiXCpos[i,1]) + aSiXCpos[i,2]) //Exclui sem precisar baixar o TOP			
			EndIf			
		EndIf
		
		GPIncProc(OemToAnsi(STR0031))	//"Atualizando Indices..."
	EndIf
Next i

//-- Indices alterados deverao ser deletados ou dropados
For i:=1 to Len(aIndices)
	If !Empty( aIndices[ i ] )
		//Elimina Arquivo de Indice que teve a chave modificada para recriá-lo ao reentrar no sistema
		fDeleteInd( aIndices[ i ] )
	Endif
Next i

//Correcao do SIX onde o path foi aplicado - Exceto Mexico
If cPaisLoc != "MEX"		
	If SIX->( DbSeek("SRA" + "M") ) 
		If SIX->CHAVE = AllTrim( "RA_FILIAL+RA_KEYLOC+RA_NOME" )
		  	SIX->(RecLock("SIX",.F.))
			SIX->(dbDelete())
		    SIX->(MsUnlock())
		EndIf	
	EndIf	
EndIf    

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

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3Cpos)
	If !Empty(aSX3Cpos[i][1])
		If !dbSeek(aSX3Cpos[i,3])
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
		GPIncProc(OemToAnsi(STR0036))	//"Atualizando Dicionário de Dados..."
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizacoes Complementares do Dicionario de Dados !!!                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
Aadd(aLista, { .T., "01","Ajusta Campos Cabec.Rescisão " })
Aadd(aLista, { .T., "02","Assist.Médica / Odontológica " })
Aadd(aLista, { .T., "03","Bloqueio de Lançamentos GPE  " })
Aadd(aLista, { .T., "04","Contrib.Sindical / Aux.Creche" })
Aadd(aLista, { .T., "05","V.Transporte / V.Refeição    " })
*/
If aLista[02,01]	//?-"Assist.Médica / Odontológica "
	If SX3->(dbSeek( "RA_DPASSME" ))
		RecLock("SX3",.F.)
		SX3->X3_USADO  := "€€€€€€€€€€€€€€€"
		SX3->X3_RESERV := "žA"
		MsUnlock("SX3")
	EndIf
	If SX3->(dbSeek( "RA_ASMEDIC" ))
		RecLock("SX3",.F.)
		SX3->X3_VALID := ""
		MsUnlock("SX3")
	EndIf
EndIf

If lSX3
	cTexto := OemToAnsi(STR0037)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuRCB³ Autor ³ Equipe RH             ³ Data ³ 30/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do RCB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuRCB()

Local aRCB   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aRCB com os relacionamentos a serem criados. Utilize a mesma ordem indicada na  ³
//³ matriz aEstrut                                                             		                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cPaisLoc == "BRA")
	aEstrut := {"RCB_FILIAL","RCB_CODIGO","RCB_DESC","RCB_ORDEM","RCB_CAMPOS","RCB_DESCPO","RCB_TIPO","RCB_TAMAN","RCB_DECIMA","RCB_PICTUR","RCB_VALID","RCB_PADRAO"}
	
	Aadd(aRCB,{"  ","S001","ASSISTENCIA MEDICA            ","01","CODIGO    ","Codigo      ","C",002,0,"                    ","                                                                                                                        ","   "})
	Aadd(aRCB,{"  ","S001","ASSISTENCIA MEDICA            ","02","DESCRICAO ","Descricao   ","C",020,0,"                    ","NAOVAZIO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S001","ASSISTENCIA MEDICA            ","03","SALATE    ","Sal Base Ate","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S001","ASSISTENCIA MEDICA            ","04","VALTIT    ","Vlr Titular ","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S001","ASSISTENCIA MEDICA            ","05","VALDEP    ","Vlr Depend  ","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S001","ASSISTENCIA MEDICA            ","06","VALAGR    ","Vlr Agregado","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S001","ASSISTENCIA MEDICA            ","07","PERCTIT   ","% Desc Tit  ","N",007,3,"@E 999.999          ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S001","ASSISTENCIA MEDICA            ","08","PERCDEP   ","% Desc Depen","N",007,3,"@E 999.999          ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S001","ASSISTENCIA MEDICA            ","09","PERCAGR   ","% Desc Agreg","N",007,3,"@E 999.999          ","POSITIVO()                                                                                                              ","   "})
	
	Aadd(aRCB,{"  ","S002","ASSIST. MEDICA FAIXA ETARIA   ","01","CODIGO    ","Codigo      ","C",002,0,"                    ","                                                                                                                        ","   "})
	Aadd(aRCB,{"  ","S002","ASSIST. MEDICA FAIXA ETARIA   ","02","DESCRICAO ","Descricao   ","C",020,0,"                    ","NAOVAZIO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S002","ASSIST. MEDICA FAIXA ETARIA   ","03","IDADEATE  ","Idade Ate   ","N",003,0,"999                 ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S002","ASSIST. MEDICA FAIXA ETARIA   ","04","VALTIT    ","Vlr Titular ","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S002","ASSIST. MEDICA FAIXA ETARIA   ","05","VALDEP    ","Vlr Depend  ","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S002","ASSIST. MEDICA FAIXA ETARIA   ","06","VALAGR    ","Vlr Agregado","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S002","ASSIST. MEDICA FAIXA ETARIA   ","07","PERCTIT   ","% Desc Tit  ","N",007,3,"@E 999.999          ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S002","ASSIST. MEDICA FAIXA ETARIA   ","08","PERCDEP   ","% Desc Depen","N",007,3,"@E 999.999          ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S002","ASSIST. MEDICA FAIXA ETARIA   ","09","PERCAGR   ","% Desc Agreg","N",007,3,"@E 999.999          ","POSITIVO()                                                                                                              ","   "})
	
	Aadd(aRCB,{"  ","S003","ASSISTENCIA ODONTOLOGICA      ","01","CODIGO    ","Codigo      ","C",002,0,"                    ","                                                                                                                        ","   "})
	Aadd(aRCB,{"  ","S003","ASSISTENCIA ODONTOLOGICA      ","02","DESCRICAO ","Descricao   ","C",020,0,"                    ","NAOVAZIO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S003","ASSISTENCIA ODONTOLOGICA      ","03","SALATE    ","Sal Base Ate","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S003","ASSISTENCIA ODONTOLOGICA      ","04","VALTIT    ","Vlr Titular ","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S003","ASSISTENCIA ODONTOLOGICA      ","05","VALDEP    ","Vlr Depend  ","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S003","ASSISTENCIA ODONTOLOGICA      ","06","VALAGR    ","Vlr Agregado","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S003","ASSISTENCIA ODONTOLOGICA      ","07","PERCTIT   ","% Desc Tit  ","N",007,3,"@E 999.999          ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S003","ASSISTENCIA ODONTOLOGICA      ","08","PERCDEP   ","% Desc Depen","N",007,3,"@E 999.999          ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S003","ASSISTENCIA ODONTOLOGICA      ","09","PERCAGR   ","% Desc Agreg","N",007,3,"@E 999.999          ","POSITIVO()                                                                                                              ","   "})
	
	Aadd(aRCB,{"  ","S004","ASS ODONTOLOGICA FAIXA ETARIA ","01","CODIGO    ","Codigo      ","C",002,0,"                    ","                                                                                                                        ","   "})
	Aadd(aRCB,{"  ","S004","ASS ODONTOLOGICA FAIXA ETARIA ","02","DESCRICAO ","Descricao   ","C",020,0,"                    ","NAOVAZIO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S004","ASS ODONTOLOGICA FAIXA ETARIA ","03","IDADEATE  ","Idade Ate   ","N",003,0,"999                 ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S004","ASS ODONTOLOGICA FAIXA ETARIA ","04","VALTIT    ","Vlr Titular ","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S004","ASS ODONTOLOGICA FAIXA ETARIA ","05","VALDEP    ","Vlr Depend  ","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S004","ASS ODONTOLOGICA FAIXA ETARIA ","06","VALAGR    ","Vlr Agregado","N",012,2,"@E 9,999,999.99     ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S004","ASS ODONTOLOGICA FAIXA ETARIA ","07","PERCTIT   ","% Desc Tit  ","N",007,3,"@E 999.999          ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S004","ASS ODONTOLOGICA FAIXA ETARIA ","08","PERCDEP   ","% Desc Depen","N",007,3,"@E 999.999          ","POSITIVO()                                                                                                              ","   "})
	Aadd(aRCB,{"  ","S004","ASS ODONTOLOGICA FAIXA ETARIA ","09","PERCAGR   ","% Desc Agreg","N",007,3,"@E 999.999          ","POSITIVO()                                                                                                              ","   "})
Else
	aEstrut := {"RCB_FILIAL","RCB_CODIGO","RCB_DESC","RCB_ORDEM","RCB_CAMPOS","RCB_DESCPO","RCB_TIPO","RCB_TAMAN","RCB_DECIMA","RCB_PICTUR","RCB_VALID","RCB_PADRAO"}
	//Aadd(aRCB,{})
EndIf

dbSelectArea("RCB")
dbSetOrder( 2 )

For i:= 1 To Len(aRCB)
	If !Empty(aRCB[i][2])
		If !dbSeek(aRCB[i,1]+aRCB[i,2] )
			RecLock("RCB",.T.)
			
			For j:=1 To Len(aRCB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aRCB[i,j])
				EndIf
			Next j
			
			MsUnLock("RCB")
			dbCommit()
			GPIncProc(OemToAnsi(STR0048))	//"Atualizando Base de Dados..."
		EndIf
	EndIf
Next i
Return(.T.)
