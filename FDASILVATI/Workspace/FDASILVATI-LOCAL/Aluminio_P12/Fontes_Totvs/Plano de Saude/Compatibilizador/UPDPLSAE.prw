#INCLUDE "UPDPLSAE.ch"
#INCLUDE "protheus.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE 'APWEBEX.CH' 
#DEFINE X3_NAOUSADO 	'€€€€€€€€€€€€€€€'
#DEFINE X3_USADO 	 	'€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV 	'þÀ'
#DEFINE X3_RESERV1 	'ÿÀ'
#DEFINE X3_OBRIGAT	'€'


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSAE()³ Autor ³ Microsiga             ³ Data ³ 20.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas		    				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSAE()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0   := {}
Local lOpen       := .F.
Private nModulo   := 51 // modulo SIGAHSP
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd  := NIL
Private cCadastro := STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLSAE"
Private cFnc		:= "M12_SAUDE2: SAUDE056 - 001363"
Private cRef		:= "Projeto TISS - Versão 2.2"
Set Dele On          



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0003) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0004)  //"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,STR0005 + cFnc) //"   FNC: "
aadd(aSays,STR0006 + cRef) //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0007) //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
If  Aviso(STR0008, STR0009, {STR0010,STR0011}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0012,STR0013,.F.) //"Processando"###"Aguarde , processando preparação dos arquivos"
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcATU(lEnd,aRecnoSM0,lOpen,cCodOpe)
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= STR0014 // //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""
Local oPlaOld		:=nil
Local cPlaOld:=""

ProcRegua(1)
IncProc(STR0015) //"Verificando integridade dos dicionários...."

	If Empty(cCodOpe)
				Aviso( "Atenção", "É necessario Informar Uma  Operadora para Atualização do banco de Dados", {"Ok"} ) // //"Não existe bancos a consultar"
		Return()
	Endif
If lOpen
	
	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		DbSelectArea("SM0")
		DbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))
		
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		Endif
		lSel:=.T.
		
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
		nModulo := 51 // modulo SIGAHSP
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0016 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) // //"Empresa: "
		
		ProcRegua(8)
		
		Begin Transaction
		
			IncProc(STR0017) //"Atualizando dicionário de tabelas..."
			cTexto += PlsAtuSX2()

			IncProc(STR0019) //"Atualizando dicionário de tabelas..."
			cTexto += PlsAtuSIX()
		                   
			IncProc(STR0018)  //"Atualizando dicionário de campos..."
			cTexto += PlsAtuSX3()

	        IncProc("Atualizando dicionário de consultas padrões...")
		    cTexto += PLSAtuSXB()		

			IncProc("Atualizando dicionário de gatilhos...")
			cTexto += PLSAtuSX7()
			
			IncProc("Atualizando dicionário de gatilhos...")
			cTexto += GeraSXA()
			IncProc("Atualizando BCG...")
			cTexto += PLSAtuBCG()
			IncProc("Atualizando dicionário de parametros...")			
			cTexto += CriaSX6()
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0022 +"["+aArqUpd[nx]+"]") //"Atualização concluída."
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0023,STR0024 + aArqUpd[nx] + STR0025 ,{STR0026},2)  //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cTexto += STR0027 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		cTexto += roUpd(cCodOpe)
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto 				:= STR0028 + CHR(13) + CHR(10) + cTexto // //"Log da atualizacao "
		
		If !lSel
			cTexto+= STR0029 // //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0005+" ["+cFnc+"]"+ STR0006  From 3,0 to 340,417 PIXEL // //"   FNC: "###"   Referência: "
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL




		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf


Return(Nil)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³roUpd      ³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/        
static function roUpd(cCodOpe)
LOCAL cRet := ""
cSql := " SELECT R_E_C_N_O_ REC FROM "+RetSqlName("AI8")
cSql += " WHERE AI8_FILIAL = '"+xFilial("AI8")+"' AND "
cSql += " AI8_ROTINA LIKE '%W_PPLCHAEXML.APW%' AND "
cSql += " D_E_L_E_T_ = ' '  "
PlsQuery(cSql,"TMPAI8")
                     
While !TMPAI8->(Eof()) 
	AI8->(DbGoTo(TMPAI8->(REC)))                    
    
    AI8->(Reclock("AI8",.F.))
    AI8->AI8_WEBSRV := "PLSXFUN"             
    AI8->AI8_ROTINA := "W_PPLCHAIMP.APW"             
    AI8->(MsUnlock())
	
	TMPAI8->(DbSkip())
Enddo
TMPAI8->(DbCloseArea())               


p973cest() //criando os diretorios TISS

BXX->(DbGoTop())
If BXX->(FieldPos('BXX_SEQNFS')) > 0
	While !BXX->(Eof()) 
		If Empty(BXX->BXX_CODPEG)  .and. !Empty(BXX->BXX_SEQNFS)
		   BXX->(Reclock("BXX",.F.))
		   BXX->BXX_CODPEG := strzero(val(BXX->BXX_SEQNFS),8)
		   BXX->(MsUnlock())
		Endif   
    BXX->(DbSkip())
	Enddo             
Endif              


cSql := " UPDATE "+RetSqlName("BCM")+" SET D_E_L_E_T_ = '*' "
cSql += " WHERE "
cSql += " BCM_TIPGUI IN ('06','05') AND D_E_L_E_T_ = ' ' "
TCSQLexec(cSQL)

cSql := " UPDATE "+RetSqlName("BCS")+" SET D_E_L_E_T_ = '*' "
cSql += " WHERE "
cSql += " BCS_TIPGUI IN ('06','05') AND D_E_L_E_T_ = ' ' "
TCSQLexec(cSQL)

cSql := " UPDATE "+RetSqlName("BCL")+" SET D_E_L_E_T_ = '*' "
cSql += " WHERE "
cSql += " BCL_TIPGUI IN ('06','05') AND D_E_L_E_T_ = ' ' "
TCSQLexec(cSQL)

cSql := " UPDATE "+RetSqlName("AI8")+" SET D_E_L_E_T_ = '*' "
cSql += " WHERE "
cSql += " (AI8_ROTINA LIKE '%W_PPLS018PA.APW?cR=1%' OR "
cSql += "  AI8_ROTINA LIKE '%W_PPLS018PA.APW?cR=3%' OR "
cSql += "  AI8_ROTINA LIKE '%W_PPLS673PA.APW%' OR "
cSql += "  AI8_ROTINA LIKE '%W_PPLS018PA.APW?cR=2%') AND "
cSql += "  D_E_L_E_T_ = ' ' "
TCSQLexec(cSQL)

cSql := " UPDATE "+RetSqlName("AI8")+" SET AI8_TEXTO = 'Relatorio de Atendimentos' "
cSql += " WHERE "
cSql += " (AI8_ROTINA LIKE '%W_PPLS754PA.APW%') AND "
cSql += "  D_E_L_E_T_ = ' ' "
TCSQLexec(cSQL)

cSql := " SELECT * FROM "+RetSqlName("AI8")+"	
cSql += " WHERE "
cSql += " AI8_PORTAL = '000008' AND "
cSql += " AI8_ROTINA LIKE '%W_PPLRELMOV.APW%'  AND "
cSql += " D_E_L_E_T_ = ' ' "
PlsQuery(cSql,'TrbAI8')
If TRBAI8->(Eof())
       
	 cSql2 := " SELECT AI8_CODMNU FROM "+RetSqlName("AI8")+"	
	 cSql2 += " WHERE "
	 cSql2 += " AI8_PORTAL = '000008' AND "
	 cSql2 += " AI8_TEXTO LIKE '%Relatorios%' AND "
	 cSql2 += " D_E_L_E_T_ = ' ' "
	 PlsQuery(cSql2,'TrbAXX')
     
     cSql3 := " SELECT MAX(AI8_CODMNU) MAX FROM "+RetSqlName("AI8")+"	
	 cSql3 += " WHERE "
	 cSql3 += " D_E_L_E_T_ = ' ' "
	 PlsQuery(cSql3,'TrbAX1')
	 
     If !TrbAXX->(Eof())
	     AI8->(Reclock("AI8",.T.))
	     AI8->AI8_FILIAL := xFilial("AI8")
	     AI8->AI8_PORTAL := '000008'
	     AI8->AI8_CODMNU := strzero(VAL(TrbAX1->MAX)+1,6)
	     AI8->AI8_TEXTO  := "Relatorios de Pagamento"
	     AI8->AI8_TEXTOE := "Relatorios de Pagamento"
	     AI8->AI8_CODPAI := TrbAXX->AI8_CODMNU
	     AI8->AI8_WEBSRV := "PLSXFUN"
	     AI8->AI8_ROTINA := "W_PPLRELMOV.APW"
	     AI8->AI8_ORDEM  := 6
	     AI8->AI8_MSBLQL := '2'
	     AI8->(MsUnlock())
	Endif 
	TrbAXX->(DbCloseArea())
	TrbAX1->(DbCloseArea())
Endif
TRBAI8->(DbCloseArea())
//AAdd( aMenu2, { "000008","      ","Relatorios de Pagamento","Relatorios de Pagamento","Relatorios de Pagamento","000124"	,"PLSXFUN"  ,"W_PPLRELMOV.APW"		,6 } ) 
RCarLay(cCodOpe)

return cRet

Function RCarLay(cCodOpe)          
LOCAL aBCL := {}
LOCAL aBCS := {}    
LOCAL aBCM := {}          
LOCAL aBJX := {}
    
If !BCL->(MsSeek(xFilial('BCL')+cCodOpe+'05'))
	Aadd(aBCL,{{"BCL_FILIAL","  "},{"BCL_CODOPE",cCodOpe},{"BCL_TIPGUI","05"},{"BCL_DESCRI","GUIA DE RESUMO DE INTERNACAO"},{"BCL_ALIAS","BE4"},{"BCL_RDMAKE","PLSA500                                           "},{"BCL_TIPORD","1"},{"BCL_CODCOR","08"},{"BCL_FUNINI","PLSA092INI                                        "},{"BCL_TIPINI","1"},{"BCL_FUNSAI","PLSA092SAI                                        "},{"BCL_TIPSAI","1"},{"BCL_FUNEDT","PLSA092EDT                                        "},{"BCL_TIPEDT","1"},{"BCL_FUNGRV","PLSA720GRV"},{"BCL_TIPGRV","1"},{"BCL_FUNMFS","PLSA720MF                                         "},{"BCL_TIPMFS","1"},{"BCL_GUIREL","  "},{"BCL_FUNPRO","PLSA720PRO                                        "},{"BCL_TIPPRO","1"},{"BCL_PERINC","1"},{"BCL_TIPFBT","1"},{"BCL_FUNBTO","PLSA092BT                                         "},{"BCL_QTDFOL",         2},{"BCL_FUNAJU","PLSA720AJU                                        "},{"BCL_TIPAJU","1"},{"BCL_FUNACP","PLSA720CPO                                        "},{"BCL_TIPACP","1"},{"BCL_CDORIT","2"},{"BCL_FASE","1"}})
	PlsLoadAlias('BCL',aBCL)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ BCS - RESUMO DE INTERNACAO
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Aadd(aBCS,{{"BCS_FILIAL","  "},{"BCS_CODOPE",cCodOpe},{"BCS_TIPGUI","05"},{"BCS_ALIAS","BE4"},{"BCS_TIPO","2"},{"BCS_CKEY","F8"},{"BCS_SOMLEI","0"},{"BCS_ORDMON","01"},{"BCS_ORDGRV","01"},{"BCS_GRVAUT","1"},{"BCS_OBRIG","1"},{"BCS_LININI",1},{"BCS_LINFIN",350},{"BCS_COLINI",2},{"BCS_COLFIN",167},{"BCS_ORDFOL","01"},{"BCS_EXPF",""},{"BCS_BOTITE",""},{"BCS_GEROBJ",""}})
	Aadd(aBCS,{{"BCS_FILIAL","  "},{"BCS_CODOPE",cCodOpe},{"BCS_TIPGUI","05"},{"BCS_ALIAS","BD6"},{"BCS_TIPO","1"},{"BCS_CKEY","F9"},{"BCS_SOMLEI","0"},{"BCS_ORDMON","02"},{"BCS_ORDGRV","02"},{"BCS_GRVAUT","1"},{"BCS_OBRIG","1"},{"BCS_LININI",1},{"BCS_LINFIN",100},{"BCS_COLINI",2},{"BCS_COLFIN",350},{"BCS_ORDFOL","02"},{"BCS_EXPF","PLSA720BAJ"},{"BCS_BOTITE",""},{"BCS_GEROBJ",""}})
	Aadd(aBCS,{{"BCS_FILIAL","  "},{"BCS_CODOPE",cCodOpe},{"BCS_TIPGUI","05"},{"BCS_ALIAS","BD7"},{"BCS_TIPO","1"},{"BCS_CKEY","F10"},{"BCS_SOMLEI","0"},{"BCS_ORDMON","03"},{"BCS_ORDGRV","03"},{"BCS_GRVAUT","0"},{"BCS_OBRIG","1"},{"BCS_LININI",105},{"BCS_LINFIN",167},{"BCS_COLINI",2},{"BCS_COLFIN",350},{"BCS_ORDFOL","02"},{"BCS_EXPF","PLSA720BAJ"},{"BCS_BOTITE",""},{"BCS_GEROBJ",""}})
	Aadd(aBCS,{{"BCS_FILIAL","  "},{"BCS_CODOPE",cCodOpe},{"BCS_TIPGUI","05"},{"BCS_ALIAS","B43"},{"BCS_TIPO","1"},{"BCS_CKEY",""},{"BCS_SOMLEI","0"},{"BCS_ORDMON","04"},{"BCS_ORDGRV","04"},{"BCS_GRVAUT","0"},{"BCS_OBRIG","1"},{"BCS_LININI",0},{"BCS_LINFIN",0},{"BCS_COLINI",0},{"BCS_COLFIN",0},{"BCS_ORDFOL","01"},{"BCS_EXPF","PLSA720BAJ"},{"BCS_BOTITE","1"},{"BCS_GEROBJ",""}})
	PlsLoadAlias('BCS',aBCS)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ BCM - RESUMO BE4
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","03"},{"BCM_CAMPO","BE4_TIPADM"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","04"},{"BCM_CAMPO","BE4_DESADM"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BE4_OPEUSR"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","08"},{"BCM_CAMPO","BE4_HORPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","08"},{"BCM_CAMPO","BE4_USUARI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","09"},{"BCM_CAMPO","BE4_MATANT"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","10"},{"BCM_CAMPO","BE4_NOMUSR"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","11"},{"BCM_CAMPO","BE4_CODRDA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BE4_OPERDA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BE4_NOMRDA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BE4_ATERNA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BE4_SENHA "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BE4_TIPINT"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","18"},{"BCM_CAMPO","BE4_DIASIN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","19"},{"BCM_CAMPO","BE4_CID   "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","20"},{"BCM_CAMPO","BE4_DESCID"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BE4_ESTSOL"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BE4_SIGLA "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","23"},{"BCM_CAMPO","BE4_REGSOL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","24"},{"BCM_CAMPO","BE4_NOMSOL"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BE4_CDPFSO"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","26"},{"BCM_CAMPO","BE4_CODEMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","27"},{"BCM_CAMPO","BE4_MATRIC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","28"},{"BCM_CAMPO","BE4_OPESOL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","28"},{"BCM_CAMPO","BE4_TIPREG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","29"},{"BCM_CAMPO","BE4_CPFUSR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BE4_IDUSR "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","31"},{"BCM_CAMPO","BE4_DATNAS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","32"},{"BCM_CAMPO","BE4_DIGITO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BE4_CONEMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BE4_DTFICR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BE4_DTINCR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BE4_HRFICR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BE4_HRINCR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","34"},{"BCM_CAMPO","BE4_VERCON"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","35"},{"BCM_CAMPO","BE4_SUBCON"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","36"},{"BCM_CAMPO","BE4_VERSUB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","37"},{"BCM_CAMPO","BE4_MATVID"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","38"},{"BCM_CAMPO","BE4_DTDIGI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","39"},{"BCM_CAMPO","BE4_MATUSA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","40"},{"BCM_CAMPO","BE4_CIDSEC"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","41"},{"BCM_CAMPO","BE4_DESCSE"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","42"},{"BCM_CAMPO","BE4_PADINT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","43"},{"BCM_CAMPO","BE4_DESPAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","44"},{"BCM_CAMPO","BE4_DTALTA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","45"},{"BCM_CAMPO","BE4_HRALTA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","46"},{"BCM_CAMPO","BE4_CIDREA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","47"},{"BCM_CAMPO","BE4_DESREA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","48"},{"BCM_CAMPO","BE4_TIPALT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_CID3  "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_CID4  "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_CID5  "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_DESALT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_DESCI3"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_DESCI4"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_DESCI5"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","50"},{"BCM_CAMPO","BE4_NRAOPE"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","51"},{"BCM_CAMPO","BE4_NRAEMP"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","52"},{"BCM_CAMPO","BE4_ANOINT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","53"},{"BCM_CAMPO","BE4_MESINT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","54"},{"BCM_CAMPO","BE4_NUMINT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","59"},{"BCM_CAMPO","BE4_PADCON"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","59"},{"BCM_CAMPO","BE4_STATUS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BE4_DESPDC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","63"},{"BCM_CAMPO","BE4_TIPNAS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","63"},{"BCM_CAMPO","BE4_TIPPAR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","64"},{"BCM_CAMPO","BE4_DSTNAS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","64"},{"BCM_CAMPO","BE4_DSTPAR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","64"},{"BCM_CAMPO","BE4_VLRBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","99"},{"BCM_CAMPO","BE4_SITUAC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BE4_MSG01 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","A4"},{"BCM_CAMPO","BE4_MSG02 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","A4"},{"BCM_CAMPO","BE4_VLRGLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","A6"},{"BCM_CAMPO","BE4_MSG03 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","A6"},{"BCM_CAMPO","BE4_VLRPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","A7"},{"BCM_CAMPO","BE4_VLRPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","AA"},{"BCM_CAMPO","BE4_FASE  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","B0"},{"BCM_CAMPO","BE4_DATPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","B0"},{"BCM_CAMPO","BE4_NUMIMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","B6"},{"BCM_CAMPO","BE4_VLRTAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","B7"},{"BCM_CAMPO","BE4_OPELOT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","B7"},{"BCM_CAMPO","BE4_VLRTPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","B8"},{"BCM_CAMPO","BE4_NUMLOT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C7"},{"BCM_CAMPO","BE4_CODPLA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C7"},{"BCM_CAMPO","BE4_OPEEXE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C8"},{"BCM_CAMPO","BE4_DESPLA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C8"},{"BCM_CAMPO","BE4_NOMEXE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C8"},{"BCM_CAMPO","BE4_REGEXE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C9"},{"BCM_CAMPO","BE4_CDPFRE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C9"},{"BCM_CAMPO","BE4_USUOPE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","D1"},{"BCM_CAMPO","BE4_DESUSP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","D1"},{"BCM_CAMPO","BE4_ESTEXE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","D2"},{"BCM_CAMPO","BE4_PODRFS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","D5"},{"BCM_CAMPO","BE4_HHDIGI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","D7"},{"BCM_CAMPO","BE4_DESOPE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","E5"},{"BCM_CAMPO","BE4_BLOPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","E6"},{"BCM_CAMPO","BE4_MOTBPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","E7"},{"BCM_CAMPO","BE4_DESBPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","K5"},{"BCM_CAMPO","BE4_TIPMAJ"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","XX"},{"BCM_CAMPO","BE4_QTDEVE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","Z1"},{"BCM_CAMPO","BE4_NUMTIT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","Z2"},{"BCM_CAMPO","BE4_PARCEL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","Z3"},{"BCM_CAMPO","BE4_TIPTIT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BE4_PREFIX"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BE4_VLRBPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BE4_GUIINT"},{"BCM_SOMLEI","0"}})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ BCM - RESUMO BD6
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","06"},{"BCM_CAMPO","BD6_IMGSTA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BD6_SEQUEN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","08"},{"BCM_CAMPO","BD6_CODPAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","09"},{"BCM_CAMPO","BD6_CODPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","10"},{"BCM_CAMPO","BD6_HORPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","11"},{"BCM_CAMPO","BD6_DESPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD6_QTDAPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD6_QTDPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BD6_VLRBPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD6_VLRGLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD6_YVLGAP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD6_YVLRAP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","15"},{"BCM_CAMPO","BD6_VLRACB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","16"},{"BCM_CAMPO","BD6_VLRPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","17"},{"BCM_CAMPO","BD6_VLRBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","19"},{"BCM_CAMPO","BD6_VLRPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD6_CODESP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD6_PERTAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","23"},{"BCM_CAMPO","BD6_VLRTAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD6_TPPF  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD6_VLRTPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BD6_ALIAPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BD6_DALIPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","31"},{"BCM_CAMPO","BD6_MAJORA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","47"},{"BCM_CAMPO","BD6_STATUS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","48"},{"BCM_CAMPO","BD6_DATPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","54"},{"BCM_CAMPO","BD6_DNIVAU"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD6_NIVAUT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","57"},{"BCM_CAMPO","BD6_NIVCRI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD6_NOMSOL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","62"},{"BCM_CAMPO","BD6_CDPFSO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","83"},{"BCM_CAMPO","BD6_PROCCI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","84"},{"BCM_CAMPO","BD6_VIA   "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","85"},{"BCM_CAMPO","BD6_PERVIA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","90"},{"BCM_CAMPO","BD6_SEQPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","92"},{"BCM_CAMPO","BD6_QTD1  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","93"},{"BCM_CAMPO","BD6_PERC1 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","94"},{"BCM_CAMPO","BD6_QTD2  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","95"},{"BCM_CAMPO","BD6_PERC2 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","96"},{"BCM_CAMPO","BD6_QTD3  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","97"},{"BCM_CAMPO","BD6_PERC3 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","98"},{"BCM_CAMPO","BD6_QTD4  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","99"},{"BCM_CAMPO","BD6_PERC4 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A0"},{"BCM_CAMPO","BD6_QTD5  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A1"},{"BCM_CAMPO","BD6_PERC5 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD6_QTD6  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD6_NIVEL "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD6_PERC6 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A4"},{"BCM_CAMPO","BD6_CDNV01"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A5"},{"BCM_CAMPO","BD6_CDNV02"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A5"},{"BCM_CAMPO","BD6_CODTAB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A6"},{"BCM_CAMPO","BD6_ALIATB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A6"},{"BCM_CAMPO","BD6_CDNV03"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A7"},{"BCM_CAMPO","BD6_CDNV04"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B0"},{"BCM_CAMPO","BD6_CODPLA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B0"},{"BCM_CAMPO","BD6_VLRMAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B3"},{"BCM_CAMPO","BD6_DALITB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B5"},{"BCM_CAMPO","BD6_PERCOP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C0"},{"BCM_CAMPO","BD6_VLRAPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C3"},{"BCM_CAMPO","BD6_INTERC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C4"},{"BCM_CAMPO","BD6_TIPINT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C5"},{"BCM_CAMPO","BD6_USUINT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C6"},{"BCM_CAMPO","BD6_TIPUSR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D1"},{"BCM_CAMPO","BD6_QUACOB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D3"},{"BCM_CAMPO","BD6_PERHES"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D4"},{"BCM_CAMPO","BD6_OPEORI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D6"},{"BCM_CAMPO","BD6_CDPDRC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D7"},{"BCM_CAMPO","BD6_PROREL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D8"},{"BCM_CAMPO","BD6_PRPRRL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E3"},{"BCM_CAMPO","BD6_FATMUL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E7"},{"BCM_CAMPO","BD6_CHVNIV"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_BLOCPA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_BLOPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_DESBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_DESBPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_TPTABP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E9"},{"BCM_CAMPO","BD6_MOTBPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F1"},{"BCM_CAMPO","BD6_ENVCON"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F2"},{"BCM_CAMPO","BD6_MOTBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F4"},{"BCM_CAMPO","BD6_PAGRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F5"},{"BCM_CAMPO","BD6_VRPRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G1"},{"BCM_CAMPO","BD6_CONSFR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G2"},{"BCM_CAMPO","BD6_F_VLOR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G3"},{"BCM_CAMPO","BD6_F_VFRA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G4"},{"BCM_CAMPO","BD6_F_PPER"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G5"},{"BCM_CAMPO","BD6_F_TXOR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G6"},{"BCM_CAMPO","BD6_F_TOOR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G7"},{"BCM_CAMPO","BD6_F_POTX"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G8"},{"BCM_CAMPO","BD6_CODERR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G8"},{"BCM_CAMPO","BD6_PAGAPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G9"},{"BCM_CAMPO","BD6_CDTBRC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G9"},{"BCM_CAMPO","BD6_SEQIMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","H1"},{"BCM_CAMPO","BD6_DALITC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","H3"},{"BCM_CAMPO","BD6_NOMCOB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I0"},{"BCM_CAMPO","BD6_YVLOPM"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I1"},{"BCM_CAMPO","BD6_RDAEDI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I2"},{"BCM_CAMPO","BD6_NOMEDI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I3"},{"BCM_CAMPO","BD6_TRDAED"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I4"},{"BCM_CAMPO","BD6_RPEDI "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I5"},{"BCM_CAMPO","BD6_TPRDAE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I6"},{"BCM_CAMPO","BD6_CNPJED"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD6_VLTXPG"},{"BCM_SOMLEI","0"}})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ BCM - RESUMO BD7
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","06"},{"BCM_CAMPO","BD7_CODUNM"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BD7_NLANC "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","08"},{"BCM_CAMPO","BD7_CODTPA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","11"},{"BCM_CAMPO","BD7_DESTPA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD7_CODRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BD7_REGPRE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD7_NOMPRE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","15"},{"BCM_CAMPO","BD7_NOMRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","16"},{"BCM_CAMPO","BD7_CDPFPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","17"},{"BCM_CAMPO","BD7_SIGLA "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","18"},{"BCM_CAMPO","BD7_ESTPRE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","19"},{"BCM_CAMPO","BD7_PERCEN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BD7_CODPLA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BD7_SEQUEN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD7_VLRPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","23"},{"BCM_CAMPO","BD7_TIPCOE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","24"},{"BCM_CAMPO","BD7_COEFUT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD7_ALIAUS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD7_DALIUS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","29"},{"BCM_CAMPO","BD7_OPELOT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BD7_NUMLOT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","31"},{"BCM_CAMPO","BD7_TPPRAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","32"},{"BCM_CAMPO","BD7_CODPAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BD7_CODPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","34"},{"BCM_CAMPO","BD7_VLRBPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","35"},{"BCM_CAMPO","BD7_VLRAPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","36"},{"BCM_CAMPO","BD7_VLRMAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","37"},{"BCM_CAMPO","BD7_VLRGLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","38"},{"BCM_CAMPO","BD7_PERADC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","39"},{"BCM_CAMPO","BD7_PROCAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","40"},{"BCM_CAMPO","BD7_PERAC "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","41"},{"BCM_CAMPO","BD7_CHAC  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","42"},{"BCM_CAMPO","BD7_PODDIG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","44"},{"BCM_CAMPO","BD7_CODCRI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","45"},{"BCM_CAMPO","BD7_DESCRI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","51"},{"BCM_CAMPO","BD7_MODCOB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","52"},{"BCM_CAMPO","BD7_DESERR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","54"},{"BCM_CAMPO","BD7_DSCCLI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","55"},{"BCM_CAMPO","BD7_FATMUL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD7_ACCCLI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD7_REFTDE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","57"},{"BCM_CAMPO","BD7_UNITDE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD7_BLOPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD7_MOTBLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","61"},{"BCM_CAMPO","BD7_DESBLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","62"},{"BCM_CAMPO","BD7_VLRBLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","64"},{"BCM_CAMPO","BD7_PERHES"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","66"},{"BCM_CAMPO","BD7_VLRTPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","67"},{"BCM_CAMPO","BD7_COEFPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","68"},{"BCM_CAMPO","BD7_TPCOPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","69"},{"BCM_CAMPO","BD7_PERPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","70"},{"BCM_CAMPO","BD7_ALIPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","71"},{"BCM_CAMPO","BD7_DALIPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","71"},{"BCM_CAMPO","BD7_FTMTPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","85"},{"BCM_CAMPO","BD7_PDCGAU"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","86"},{"BCM_CAMPO","BD7_VLCGAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","87"},{"BCM_CAMPO","BD7_USCGAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","98"},{"BCM_CAMPO","BD7_PROBD7"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A0"},{"BCM_CAMPO","BD7_VLRBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A1"},{"BCM_CAMPO","BD7_CODUNC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A1"},{"BCM_CAMPO","BD7_VLRTAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD7_RFTDEC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD7_SEQIMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD7_PRCHES"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A4"},{"BCM_CAMPO","BD7_VTXPCT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A5"},{"BCM_CAMPO","BD7_VTXPAP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_MAJORA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_PRTXPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_VLTXAP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_VLTXPG"},{"BCM_SOMLEI","0"}})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ BCM - RESUMO B43
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","01"},{"BCM_CAMPO","B43_IMGSTA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","02"},{"BCM_CAMPO","B43_SEQUEN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","03"},{"BCM_CAMPO","B43_CODPAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","04"},{"BCM_CAMPO","B43_CODPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","05"},{"BCM_CAMPO","B43_DESPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","06"},{"BCM_CAMPO","B43_VALCH "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","07"},{"BCM_CAMPO","B43_VALFIX"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","08"},{"BCM_CAMPO","B43_PRINCI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","09"},{"BCM_CAMPO","B43_TIPO  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","05"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","10"},{"BCM_CAMPO","B43_NIVPAC"},{"BCM_SOMLEI","0"}})
	PlsLoadAlias('BCM',aBCM)
	
	Aadd(aBJX,{{"BJX_FILIAL","  "},{"BJX_CODOPE",cCodOpe},{"BJX_CODIMG","08"},{"BJX_DESCRI","VERDE                         "},{"BJX_IMGSIG","BR_VERDE            "}})
	PlsLoadAlias('BJX',aBJX)
	
Endif

aBCL := {}
aBCS := {}    
aBCM := {}          
aBJX := {}

If BCL->(MsSeek(xFilial('BCL')+cCodOpe+'02'))
	BCL->(Reclock("BCL",.F.))
	BCL->BCL_DESCRI := "GUIA DE SP_SADT / ODONTOLOGIA"
	BCL->(MsUnlock())
Endif

If BCL->(MsSeek(xFilial('BCL')+cCodOpe+'03'))
	BCL->(Reclock("BCL",.F.))
	BCL->BCL_DESCRI := "GUIA DE SOL. INTERNACAO"
	BCL->(MsUnlock())
Endif

If !BCL->(MsSeek(xFilial('BCL')+cCodOpe+'06'))
	Aadd(aBCL,{{"BCL_FILIAL","  "},{"BCL_CODOPE",cCodOpe},{"BCL_TIPGUI","06"},{"BCL_DESCRI","GUIA DE HONORARIO INDIVIDUAL"},{"BCL_ALIAS","BD5"},{"BCL_RDMAKE","PLSA500"},{"BCL_TIPORD","1"},{"BCL_CODCOR","06"},{"BCL_FUNINI","PLSA720INI"},{"BCL_TIPINI","1"},{"BCL_FUNSAI","PLSA720SAI"},{"BCL_TIPSAI","1"},{"BCL_FUNEDT","PLSA720EDT"},{"BCL_TIPEDT","1"},{"BCL_FUNGRV","PLSA720GRV"},{"BCL_TIPGRV","1"},{"BCL_FUNMFS","PLSA720MF"},{"BCL_TIPMFS","1"},{"BCL_GUIREL","  "},{"BCL_FUNPRO","PLSA720PRO"},{"BCL_TIPPRO","1"},{"BCL_PERINC","1"},{"BCL_TIPFBT"," "},{"BCL_FUNBTO","                                                  "},{"BCL_QTDFOL",         2},{"BCL_FUNAJU","PLSA720AJU"},{"BCL_TIPAJU","1"},{"BCL_FUNACP","PLSA720CPO"},{"BCL_TIPACP","1"},{"BCL_CDORIT","1"},{"BCL_FASE","3"}})
	PlsLoadAlias('BCL',aBCL)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ BCS - HONORARIO
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Aadd(aBCS,{{"BCS_FILIAL","  "},{"BCS_CODOPE",cCodOpe},{"BCS_TIPGUI","06"},{"BCS_ALIAS","BD5"},{"BCS_TIPO","2"},{"BCS_CKEY","F8"},{"BCS_SOMLEI","0"},{"BCS_ORDMON","01"},{"BCS_ORDGRV","01"},{"BCS_GRVAUT","1"},{"BCS_OBRIG","1"},{"BCS_LININI",1},{"BCS_LINFIN",350},{"BCS_COLINI",2},{"BCS_COLFIN",167},{"BCS_ORDFOL","01"},{"BCS_EXPF",""},{"BCS_BOTITE",""},{"BCS_GEROBJ",""}})
	Aadd(aBCS,{{"BCS_FILIAL","  "},{"BCS_CODOPE",cCodOpe},{"BCS_TIPGUI","06"},{"BCS_ALIAS","BD6"},{"BCS_TIPO","1"},{"BCS_CKEY","F9"},{"BCS_SOMLEI","0"},{"BCS_ORDMON","02"},{"BCS_ORDGRV","02"},{"BCS_GRVAUT","1"},{"BCS_OBRIG","1"},{"BCS_LININI",1},{"BCS_LINFIN",100},{"BCS_COLINI",2},{"BCS_COLFIN",350},{"BCS_ORDFOL","02"},{"BCS_EXPF","PLSA720BAJ"},{"BCS_BOTITE",""},{"BCS_GEROBJ",""}})
	Aadd(aBCS,{{"BCS_FILIAL","  "},{"BCS_CODOPE",cCodOpe},{"BCS_TIPGUI","06"},{"BCS_ALIAS","BD7"},{"BCS_TIPO","1"},{"BCS_CKEY","F10"},{"BCS_SOMLEI","0"},{"BCS_ORDMON","03"},{"BCS_ORDGRV","03"},{"BCS_GRVAUT","0"},{"BCS_OBRIG","1"},{"BCS_LININI",105},{"BCS_LINFIN",167},{"BCS_COLINI",2},{"BCS_COLFIN",350},{"BCS_ORDFOL","02"},{"BCS_EXPF","PLSA720BAJ"},{"BCS_BOTITE",""},{"BCS_GEROBJ",""}})
	Aadd(aBCS,{{"BCS_FILIAL","  "},{"BCS_CODOPE",cCodOpe},{"BCS_TIPGUI","06"},{"BCS_ALIAS","B43"},{"BCS_TIPO","1"},{"BCS_CKEY","   "},{"BCS_SOMLEI","0"},{"BCS_ORDMON","04"},{"BCS_ORDGRV","04"},{"BCS_GRVAUT","0"},{"BCS_OBRIG","1"},{"BCS_LININI",0},{"BCS_LINFIN",0},{"BCS_COLINI",0},{"BCS_COLFIN",0},{"BCS_ORDFOL","01"},{"BCS_EXPF","PLSA720BAJ"},{"BCS_BOTITE","1"},{"BCS_GEROBJ",""}})
	PlsLoadAlias('BCS',aBCS)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ BCM - SADT BD5
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","09"},{"BCM_CAMPO","BD5_DATPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","10"},{"BCM_CAMPO","BD5_HORPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","11"},{"BCM_CAMPO","BD5_OPEUSR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD5_USUARI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BD5_NOMUSR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD5_OPERDA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","15"},{"BCM_CAMPO","BD5_CODRDA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","17"},{"BCM_CAMPO","BD5_NOMRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","19"},{"BCM_CAMPO","BD5_CODLOC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","20"},{"BCM_CAMPO","BD5_DESLOC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BD5_ENDLOC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD5_CODESP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","23"},{"BCM_CAMPO","BD5_DESESP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","26"},{"BCM_CAMPO","BD5_CID   "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","27"},{"BCM_CAMPO","BD5_DESCID"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","28"},{"BCM_CAMPO","BD5_ESTSOL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","29"},{"BCM_CAMPO","BD5_SIGLA "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","31"},{"BCM_CAMPO","BD5_REGSOL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","32"},{"BCM_CAMPO","BD5_NOMSOL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","34"},{"BCM_CAMPO","BD5_TIPPAC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","34"},{"BCM_CAMPO","BD5_ATEAMB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","38"},{"BCM_CAMPO","BD5_CDPFRE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","35"},{"BCM_CAMPO","BD5_CDPFSO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","36"},{"BCM_CAMPO","BD5_CODEMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","37"},{"BCM_CAMPO","BD5_MATRIC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","38"},{"BCM_CAMPO","BD5_TIPREG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","39"},{"BCM_CAMPO","BD5_CPFUSR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","40"},{"BCM_CAMPO","BD5_IDUSR "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","41"},{"BCM_CAMPO","BD5_DATNAS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","42"},{"BCM_CAMPO","BD5_CPFRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","43"},{"BCM_CAMPO","BD5_VALOR "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","45"},{"BCM_CAMPO","BD5_VLRGLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","47"},{"BCM_CAMPO","BD5_VLRPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","50"},{"BCM_CAMPO","BD5_VLRPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","51"},{"BCM_CAMPO","BD5_SEQPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","54"},{"BCM_CAMPO","BD5_FASE  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","55"},{"BCM_CAMPO","BD5_SITUAC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","57"},{"BCM_CAMPO","BD5_MESPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","59"},{"BCM_CAMPO","BD5_ANOPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","44"},{"BCM_CAMPO","BD5_VLRBPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","48"},{"BCM_CAMPO","BD5_VLRBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BD5_NUMIMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","18"},{"BCM_CAMPO","BD5_LOCATE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","46"},{"BCM_CAMPO","BD5_OPELOT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BD5_NUMLOT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","52"},{"BCM_CAMPO","BD5_NUMATE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","53"},{"BCM_CAMPO","BD5_DIGITO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD5_CONEMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","58"},{"BCM_CAMPO","BD5_VERCON"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD5_SUBCON"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","61"},{"BCM_CAMPO","BD5_VERSUB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","62"},{"BCM_CAMPO","BD5_LOCAL "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","63"},{"BCM_CAMPO","BD5_MATVID"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","64"},{"BCM_CAMPO","BD5_DTDIGI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","74"},{"BCM_CAMPO","BD5_MATUSA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BD5_MATANT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","76"},{"BCM_CAMPO","BD5_QTDEVE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","82"},{"BCM_CAMPO","BD5_VLRMAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BD5_DESCI3"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","27"},{"BCM_CAMPO","BD5_OPESOL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","88"},{"BCM_CAMPO","BD5_PACOTE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","89"},{"BCM_CAMPO","BD5_VLRPAC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","90"},{"BCM_CAMPO","BD5_SENHA "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","91"},{"BCM_CAMPO","BD5_CID3  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","92"},{"BCM_CAMPO","BD5_CID4  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","93"},{"BCM_CAMPO","BD5_DESCI4"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","94"},{"BCM_CAMPO","BD5_CID5  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","95"},{"BCM_CAMPO","BD5_DESCI5"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","96"},{"BCM_CAMPO","BD5_REGEXE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","97"},{"BCM_CAMPO","BD5_NOMEXE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","99"},{"BCM_CAMPO","BD5_ESTEXE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","A0"},{"BCM_CAMPO","BD5_SIGEXE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BD5_CIDSEC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","31"},{"BCM_CAMPO","BD5_DSCDSC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","18"},{"BCM_CAMPO","BD5_TIPRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD5_VLRTAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD5_VLRTPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","02"},{"BCM_CAMPO","BD5_DESPAC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","B4"},{"BCM_CAMPO","BD5_NRAEMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","B5"},{"BCM_CAMPO","BD5_NRAOPE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","B6"},{"BCM_CAMPO","BD5_CODPLA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","b7"},{"BCM_CAMPO","BD5_DESPLA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD5_LOCREQ"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD5_PREFIX"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","C5"},{"BCM_CAMPO","BD5_SEQIMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","D4"},{"BCM_CAMPO","BD5_BLOPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","D5"},{"BCM_CAMPO","BD5_MOTBPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","D6"},{"BCM_CAMPO","BD5_DESBPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","B9"},{"BCM_CAMPO","BD5_TPGRV "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","C1"},{"BCM_CAMPO","BD5_PODRFS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","Z1"},{"BCM_CAMPO","BD5_NUMTIT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","Z2"},{"BCM_CAMPO","BD5_PARCEL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","Z3"},{"BCM_CAMPO","BD5_TIPTIT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","Z4"},{"BCM_CAMPO","BD5_PADCON"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","Z5"},{"BCM_CAMPO","BD5_PADINT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","Z6"},{"BCM_CAMPO","BD5_DESPAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","Z7"},{"BCM_CAMPO","BD5_GUIINT"},{"BCM_SOMLEI","0"}})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ BCM - SADT BD6
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BD6_CODPAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","08"},{"BCM_CAMPO","BD6_CODPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","09"},{"BCM_CAMPO","BD6_DESPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","10"},{"BCM_CAMPO","BD6_QTDPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD6_VLRGLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BD6_VLRPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD6_VLRPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","20"},{"BCM_CAMPO","BD6_FASE  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","11"},{"BCM_CAMPO","BD6_VLRBPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BD6_VLRBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BD6_SEQUEN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","06"},{"BCM_CAMPO","BD6_IMGSTA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C0"},{"BCM_CAMPO","BD6_VLRAPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","83"},{"BCM_CAMPO","BD6_PROCCI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","84"},{"BCM_CAMPO","BD6_VIA   "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","85"},{"BCM_CAMPO","BD6_PERVIA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","92"},{"BCM_CAMPO","BD6_QTD1  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","93"},{"BCM_CAMPO","BD6_PERC1 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","94"},{"BCM_CAMPO","BD6_QTD2  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","95"},{"BCM_CAMPO","BD6_PERC2 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","96"},{"BCM_CAMPO","BD6_QTD3  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","97"},{"BCM_CAMPO","BD6_PERC3 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","98"},{"BCM_CAMPO","BD6_QTD4  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","99"},{"BCM_CAMPO","BD6_PERC4 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A0"},{"BCM_CAMPO","BD6_QTD5  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A1"},{"BCM_CAMPO","BD6_PERC5 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD6_QTD6  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD6_PERC6 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B0"},{"BCM_CAMPO","BD6_VLRMAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD6_NIVEL "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","47"},{"BCM_CAMPO","BD6_STATUS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B5"},{"BCM_CAMPO","BD6_PERCOP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD6_PERTAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","23"},{"BCM_CAMPO","BD6_VLRTAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD6_VLRTPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD6_TPPF  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A5"},{"BCM_CAMPO","BD6_CODTAB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A4"},{"BCM_CAMPO","BD6_CDNV01"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A5"},{"BCM_CAMPO","BD6_CDNV02"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A6"},{"BCM_CAMPO","BD6_CDNV03"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A7"},{"BCM_CAMPO","BD6_CDNV04"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D3"},{"BCM_CAMPO","BD6_PERHES"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C8"},{"BCM_CAMPO","BD6_QUACOB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C9"},{"BCM_CAMPO","BD6_GUIACO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D4"},{"BCM_CAMPO","BD6_PROREL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D5"},{"BCM_CAMPO","BD6_PRPRRL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E7"},{"BCM_CAMPO","BD6_BLOCPA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BD6_ALIAPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F4"},{"BCM_CAMPO","BD6_PAGRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F5"},{"BCM_CAMPO","BD6_VRPRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E7"},{"BCM_CAMPO","BD6_CHVNIV"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_DESBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD6_YVLGAP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD6_YVLRAP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_DESBPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_BLOPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G8"},{"BCM_CAMPO","BD6_CODERR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F1"},{"BCM_CAMPO","BD6_MOTBPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F4"},{"BCM_CAMPO","BD6_MOTBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G9"},{"BCM_CAMPO","BD6_VLTXPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","10"},{"BCM_CAMPO","BD6_HORPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","48"},{"BCM_CAMPO","BD6_DATPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","50"},{"BCM_CAMPO","BD6_OPEINT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD6_NIVAUT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","57"},{"BCM_CAMPO","BD6_NIVCRI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B5"},{"BCM_CAMPO","BD6_ALIATB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D4"},{"BCM_CAMPO","BD6_OPEORI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD6_QTDAPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","15"},{"BCM_CAMPO","BD6_VLRACB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B0"},{"BCM_CAMPO","BD6_CODPLA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E3"},{"BCM_CAMPO","BD6_FATMUL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F1"},{"BCM_CAMPO","BD6_ENVCON"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G1"},{"BCM_CAMPO","BD6_CONSFR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G3"},{"BCM_CAMPO","BD6_F_VFRA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G9"},{"BCM_CAMPO","BD6_CDTBRC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","H2"},{"BCM_CAMPO","BD6_MATCOB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C3"},{"BCM_CAMPO","BD6_INTERC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C4"},{"BCM_CAMPO","BD6_TIPINT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C7"},{"BCM_CAMPO","BD6_MODCOB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D6"},{"BCM_CAMPO","BD6_CDPDRC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_TPTABP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","H3"},{"BCM_CAMPO","BD6_NOMCOB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I0"},{"BCM_CAMPO","BD6_YVLOPM"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G9"},{"BCM_CAMPO","BD6_SEQIMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I1"},{"BCM_CAMPO","BD6_RDAEDI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I2"},{"BCM_CAMPO","BD6_NOMEDI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I3"},{"BCM_CAMPO","BD6_TRDAED"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I4"},{"BCM_CAMPO","BD6_RPEDI "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I5"},{"BCM_CAMPO","BD6_TPRDAE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I6"},{"BCM_CAMPO","BD6_CNPJED"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD6_CODESP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C6"},{"BCM_CAMPO","BD6_TIPUSR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","90"},{"BCM_CAMPO","BD6_SEQPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G2"},{"BCM_CAMPO","BD6_F_VLOR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G4"},{"BCM_CAMPO","BD6_F_PPER"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G5"},{"BCM_CAMPO","BD6_F_TXOR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G6"},{"BCM_CAMPO","BD6_F_TOOR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G7"},{"BCM_CAMPO","BD6_F_POTX"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G8"},{"BCM_CAMPO","BD6_PAGAPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD6_NOMSOL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","62"},{"BCM_CAMPO","BD6_CDPFSO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BD6_DALIPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","54"},{"BCM_CAMPO","BD6_DNIVAU"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B3"},{"BCM_CAMPO","BD6_DALITB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","H1"},{"BCM_CAMPO","BD6_DALITC"},{"BCM_SOMLEI","0"}})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ BCM - SADT BD7
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BD7_SEQUEN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BD7_CODUNM"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","11"},{"BCM_CAMPO","BD7_CODRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD7_NOMRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD7_REGPRE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","15"},{"BCM_CAMPO","BD7_NOMPRE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","20"},{"BCM_CAMPO","BD7_PERCEN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","09"},{"BCM_CAMPO","BD7_NLANC "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","24"},{"BCM_CAMPO","BD7_COEFUT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD7_ALIAUS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","16"},{"BCM_CAMPO","BD7_CDPFPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","18"},{"BCM_CAMPO","BD7_SIGLA "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","19"},{"BCM_CAMPO","BD7_ESTPRE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD7_VLRPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","35"},{"BCM_CAMPO","BD7_VLRBPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","36"},{"BCM_CAMPO","BD7_VLRAPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","37"},{"BCM_CAMPO","BD7_VLRMAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","38"},{"BCM_CAMPO","BD7_VLRGLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","39"},{"BCM_CAMPO","BD7_PERADC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","40"},{"BCM_CAMPO","BD7_PROCAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","42"},{"BCM_CAMPO","BD7_CHAC  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","34"},{"BCM_CAMPO","BD7_TPPRAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","41"},{"BCM_CAMPO","BD7_PERAC "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BD7_PODDIG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","31"},{"BCM_CAMPO","BD7_CODPAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","32"},{"BCM_CAMPO","BD7_CODPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","52"},{"BCM_CAMPO","BD7_DESERR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","54"},{"BCM_CAMPO","BD7_DSCCLI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","55"},{"BCM_CAMPO","BD7_FATMUL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD7_REFTDE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","57"},{"BCM_CAMPO","BD7_UNITDE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","23"},{"BCM_CAMPO","BD7_TIPCOE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD7_ACCCLI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD7_BLOPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","61"},{"BCM_CAMPO","BD7_DESBLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","64"},{"BCM_CAMPO","BD7_PERHES"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","62"},{"BCM_CAMPO","BD7_VLRBLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","66"},{"BCM_CAMPO","BD7_VLRTPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","67"},{"BCM_CAMPO","BD7_COEFPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","68"},{"BCM_CAMPO","BD7_TPCOPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","69"},{"BCM_CAMPO","BD7_PERPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","70"},{"BCM_CAMPO","BD7_ALIPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","71"},{"BCM_CAMPO","BD7_FTMTPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","85"},{"BCM_CAMPO","BD7_VLRPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","86"},{"BCM_CAMPO","BD7_VLRTAX"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","85"},{"BCM_CAMPO","BD7_PDCGAU"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","86"},{"BCM_CAMPO","BD7_VLCGAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","87"},{"BCM_CAMPO","BD7_USCGAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","98"},{"BCM_CAMPO","BD7_PROBD7"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A0"},{"BCM_CAMPO","BD7_VLRBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A1"},{"BCM_CAMPO","BD7_VLRTAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD7_MOTBLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_VLTXPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_PRTXPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_VLTXAP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","79"},{"BCM_CAMPO","BD7_CODESP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","80"},{"BCM_CAMPO","BD7_DESESP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","20"},{"BCM_CAMPO","BD7_PRTXPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BD7_CODPLA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","44"},{"BCM_CAMPO","BD7_CODCRI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","45"},{"BCM_CAMPO","BD7_DESCRI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A1"},{"BCM_CAMPO","BD7_CODUNC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD7_RFTDEC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD7_PRCHES"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A4"},{"BCM_CAMPO","BD7_VTXPCT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A5"},{"BCM_CAMPO","BD7_VTXPAP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD7_SEQIMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","51"},{"BCM_CAMPO","BD7_MODCOB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD7_DALIUS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","71"},{"BCM_CAMPO","BD7_DALIPF"},{"BCM_SOMLEI","0"}})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ BCM - SADT B43
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","01"},{"BCM_CAMPO","B43_IMGSTA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","02"},{"BCM_CAMPO","B43_SEQUEN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","03"},{"BCM_CAMPO","B43_CODPAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","04"},{"BCM_CAMPO","B43_CODPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","05"},{"BCM_CAMPO","B43_DESPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","06"},{"BCM_CAMPO","B43_VALCH "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","07"},{"BCM_CAMPO","B43_VALFIX"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","08"},{"BCM_CAMPO","B43_PRINCI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","09"},{"BCM_CAMPO","B43_TIPO  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","10"},{"BCM_CAMPO","B43_NIVPAC"},{"BCM_SOMLEI","0"}})    	
	PlsLoadAlias('BCM',aBCM)                                        
	
	Aadd(aBJX,{{"BJX_FILIAL","  "},{"BJX_CODOPE",cCodOpe},{"BJX_CODIMG","06"},{"BJX_DESCRI","PINK                          "},{"BJX_IMGSIG","BR_PINK             "}})
	PlsLoadAlias('BJX',aBJX)                                        

Endif	

return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSLoadAlias³ Autor ³ Henry Fila          ³ Data ³24.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de carga de base padrao PLS                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PlsLoad                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Static Function PlsLoadAlias(cAlias,aTrab)

Local nY
Local nX

dbSelectArea("SX2")
dbSeek(cAlias)

dbSelectArea(cAlias)    
(cAlias)->( dbSetorder(01) )                      

ProcRegua(Len(aTrab))
	
For nX := 1 to Len(aTrab)

	RecLock(cAlias,.T.)

		IncProc(Alltrim(X2Nome(cAlias))+"...")

		For nY := 1 to Len(aTrab[nX])
                                         
			If !("_FILIAL" $ aTrab[nX][nY][1])
				FieldPut(FieldPos(aTrab[nX][nY][1]),aTrab[nX][nY][2])
		    Else
				FieldPut(FieldPos(aTrab[nX][nY][1]),xFilial(cAlias))		    
		    Endif
		Next nY

	MsUnlock()

Next nX

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep( 500 )
Next nLoop

If !lOpen
	Aviso( STR0001, STR0030, { STR0031 }, 2 ) //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: Não foi possível abrir o arquivo de empresas!"###"Ok"
EndIf

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function  UpdEmp(aRecnoSM0,lOpen)

Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0032 // //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode 	 := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen,cCodOpe)},STR0033,STR0053,.F.)}  //"Atualizando estruturas. Aguarde... [" //"Atenção!"
Local nI :=0
Local aRecSM0 :={}
Local cCodOpe	:=space(4)

Private lChk     := .F.
Private oLbx := Nil


If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	
	/////////////////////////////////////////
	//| Carrega o vetor conforme a condicao |/
	//////////////////////////////////////////
	dbGotop()
	
	aRecSM0:=FWLoadSM0()
	
	
	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI
	
	///////////////////////////////////////////////////
	//| Monta a tela para usuario visualizar consulta |
	///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, STR0034, {"Ok"} ) // //"Não existe bancos a consultar"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ",STR0035,STR0036,STR0037,STR0038,STR0039,STR0040,STR0036,STR0041 ; //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"###"Recno"
	SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	
	oLbx:SetArray( aRecnoSM0)
	oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
	aRecnoSM0[oLbx:nAt,2],;
	aRecnoSM0[oLbx:nAt,3],;
	aRecnoSM0[oLbx:nAt,4],;
	aRecnoSM0[oLbx:nAt,5],;
	aRecnoSM0[oLbx:nAt,6],;
	aRecnoSM0[oLbx:nAt,7],;
	aRecnoSM0[oLbx:nAt,8],;
	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}}
	
	////////////////////////////////////////////////////////////////////
	//| Para marcar e desmarcar todos existem duas opçoes, acompanhe...
	////////////////////////////////////////////////////////////////////
	DEFINE FONT oFontAutor NAME "Currie" SIZE 000,-011
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0042 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	@ 110,85 SAY "Codigo Operadora :" SIZE 100,010 PIXEL OF oDlg FONT oFontAutor
	@ 110,155 MSGET  oPlaOld  Var cCodOpe when .t.  PICTURE "@!" SIZE 020,08  OF oDlg PIXEL 
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSXI ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSIX()
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
                                          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ BRI
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAdd(aSIX,{	'BRI',; 								// INDICE
			'1',;		   							// ORDEM
			'BRI_FILIAL + BRI_CODOPE + BRI_CODIGO + BRI_CODRDA',;// CHAVE
			"Operadora + Processo + Rda",;	   		// DESCRICAO
			"",;									// DESCSPA
			"",;									// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BRI',; 								// INDICE
			'2',;		   							// ORDEM
			'BRI_FILIAL + BRI_CODOPE + BRI_NUMNF + BRI_CODRDA + BRI_CODIGO',;// CHAVE
			"Operadora + Nota Fiscal + Rda + Processo",;	   		// DESCRICAO
			"",;									// DESCSPA
			"",;									// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ BXX
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

aAdd(aSIX,{	'BXX',; 								// INDICE
			'1',;		   							// ORDEM
			'BXX_FILIAL + BXX_CODINT + BXX_CODRDA + BXX_ARQIN',;	// CHAVE
			"Ope. de Movto + Rda + Arquivo",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BXX',; 								// INDICE
			'2',;		   							// ORDEM
			'BXX_FILIAL + BXX_CODINT + BXX_CODRDA + BXX_CODPEG + DtoS(BXX_DATMOV)',;	// CHAVE
			"Ope. de Movto + Rda + Peg + Dt. Movimento",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BXX',; 								// INDICE
			'3',;		   							// ORDEM
			'BXX_FILIAL + BXX_CODINT + BXX_CODRDA + DtoS(BXX_DATMOV)',;	// CHAVE
			"Ope. de Movto + Rda + Protocolo + Dt. Movimento",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BXX',; 								// INDICE
			'4',;		   							// ORDEM
			'BXX_FILIAL + BXX_CODINT + BXX_ARQIN ',;	// CHAVE
			"Ope. de Movto + Operadora + Arquivo",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BXX',; 								// INDICE
			'5',;		   							// ORDEM
			'BXX_FILIAL + BXX_CODINT + BXX_STATUS + DtoS(BXX_DATMOV)',;	// CHAVE
			"Ope. de Movto + Operadora + Arquivo",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BXX',; 								// INDICE
			'6',;		   							// ORDEM
			'BXX_FILIAL + BXX_CODINT + BXX_CODPEG',;	// CHAVE
			"Ope. de Movto + Protocolo",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BXX',; 								// INDICE
			'7',;		   							// ORDEM
			'BXX_FILIAL + BXX_SEQUEN',;	// CHAVE
			"Sequencial",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})
          
aAdd(aSIX,{	'BE4',; 								// INDICE
			'D',;		   							// ORDEM
			'BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_FASE + BE4_SITUAC',;	// CHAVE
			"Operadora + Cd.Local Dig + Numero PEG + Fase Guia + Situac",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})
          
aAdd(aSIX,{	'BE4',; 								// INDICE
			'E',;		   							// ORDEM
			'BE4_FILIAL + BE4_CODOPE + BE4_CODRDA + DTOS(BE4_DATPRO) + BE4_SITUAC',;	// CHAVE
			"Operadora + RDA + Data + Situacao",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})
            

aAdd(aSIX,{	'BB8',; 	// INDICE
			'5',;	// ORDEM
			'BB8_FILIAL + BB8_TIPLOG + BB8_CEP + BB8_NR_END + BB8_EST + BB8_CODIGO + BB8_CODINT',;	// CHAVE
			"Tip Log + Cep + Num + Estado",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;		// PROPRI
			'',;		// F3
			'',;		// NICKNAME
			'S'})

aAdd( aSIX, {'BCI'																, ; //INDICE
			 'C'																, ; //ORDEM
			 'BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_TIPGUI + BCI_CODRDA + BCI_ARQUIV'	, ; //CHAVE
			 'Operadora + Ldp + Tipo Guia + Cod. Rda + Arquivo'							, ; //DESCRICAO
			 ''																	, ; //DESCSPA
			 ''																	, ; //DESCENG
			 'S'																, ; //PROPRI
			 ''																	, ; //F3
			 ''																	, ; //NICKNAME
			 'S'																} ) //SHOWPESQ

aAdd( aSIX, {'BCI'																, ; //INDICE
			 'D'																, ; //ORDEM
			 'BCI_FILIAL + BCI_CODOPE + BCI_PROCES + BCI_FASE'	, ; //CHAVE
			 'Operadora + Processo + Fase'							, ; //DESCRICAO
			 ''																	, ; //DESCSPA
			 ''																	, ; //DESCENG
			 'S'																, ; //PROPRI
			 ''																	, ; //F3
			 ''																	, ; //NICKNAME
			 'N'																} ) //SHOWPESQ


aAdd( aSIX, {'BCI'																, ; //INDICE
			 'E'																, ; //ORDEM
			 'BCI_FILIAL + BCI_CODPEG'	, ; //CHAVE
			 'Protocolo'							, ; //DESCRICAO
			 ''																	, ; //DESCSPA
			 ''																	, ; //DESCENG
			 'S'																, ; //PROPRI
			 ''																	, ; //F3
			 ''																	, ; //NICKNAME
			 'S'																} ) //SHOWPESQ

aAdd( aSIX, {'BCI'																, ; //INDICE
			 'F'																, ; //ORDEM
			 'BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODRDA + BCI_TIPGUI + DTOS(BCI_DTDIGI)'	, ; //CHAVE
			 'Operadora + Ldp + Cod. Rda + Tipo Guia + Dt. Digitacao'							, ; //DESCRICAO
			 ''																	, ; //DESCSPA
			 ''																	, ; //DESCENG
			 'S'																, ; //PROPRI
			 ''																	, ; //F3
			 ''																	, ; //NICKNAME
			 'N'																} ) //SHOWPESQ
aAdd( aSIX, {'BD7'																, ; //INDICE
			 'C'																, ; //ORDEM
			 'BD7_FILIAL + BD7_OPEUSR + BD7_CODEMP + BD7_MATRIC + BD7_TIPREG'	, ; //CHAVE
			 'Matricula'							, ; //DESCRICAO
			 ''																	, ; //DESCSPA
			 ''																	, ; //DESCENG
			 'S'																, ; //PROPRI
			 ''																	, ; //F3
			 ''																	, ; //NICKNAME
			 'S'																} ) //SHOWPESQ

aAdd( aSIX, {'BD5'																, ; //INDICE
			 'F'																, ; //ORDEM
			 'BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODRDA + DTOS(BD5_DATPRO) + BD5_TIPGUI + BD5_LIBERA'	, ; //CHAVE
			 'Operadora + Local + RDA + Data'									, ; //DESCRICAO
			 ''																	, ; //DESCSPA
			 ''																	, ; //DESCENG
			 'S'																, ; //PROPRI
			 ''																	, ; //F3
			 ''																	, ; //NICKNAME
			 'N'																} ) //SHOWPESQ

aAdd( aSIX, {'BE2'																, ; //INDICE
			 'D'																, ; //ORDEM
			 'BE2_FILIAL + BE2_OPEMOV + BE2_CODLDP + BE2_CODPEG + BE2_NUMERO'	, ; //CHAVE
			 'Operadora + Local + PEG + Guia'									, ; //DESCRICAO
			 ''																	, ; //DESCSPA
			 ''																	, ; //DESCENG
			 'S'																, ; //PROPRI
			 ''																	, ; //F3
			 ''																	, ; //NICKNAME
			 'N'																} ) //SHOWPESQ

aAdd( aSIX, {'B0D','1','B0D_FILIAL+B0D_OPEMOV+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT','Operadora + Ano + Mes + Numero','Operadora + Ano + Mes + Numero','Cooperative + Year + Month + Number','S','','','S'} )
aAdd( aSIX, {'B0D','4','B0D_FILIAL+B0D_CODRDA','Contratado','Contratado','Contracted','S','','','S'} )
aAdd( aSIX, {'B0D','2','B0D_FILIAL+B0D_NUMINT','Chave Protocolo','Nº Form Int.','Int. Form Nr','S','','','S'} )

//Novo
aAdd( aSIX, {'B0D','6','B0D_FILIAL+B0D_NUMSOL','Nº Guia Sol.','Nº Form Int.','Int. Form Nr','S','','','S'} )
aAdd( aSIX, {'B0D','7','B0D_FILIAL+B0D_RDAEXE','Cód.Executan','Cod. Ejecut.','Exec. Code','S','','','S'} )


//atusx

aAdd( aSIX, {'B0D','3','B0D_FILIAL + B0D_RDACON','RDA Contrat.','RDA Contrat.','RDA Contrat.','S','','','S'} )                                                                                                                                         


aAdd( aSIX, {'B0E','3','B0E_FILIAL+B0E_CODOPE+B0E_CODLDP+B0E_CODPEG+B0E_NUMGUI+B0E_SEQUEN+B0E_CODPRO','Cód. Oper. + Nº GHI + Sequencia + Cod. Procedi','Cod. Oper. + Nº GHI + Secuencia + Cod. Proced.','Cooper.Code + GHI Nr + Sequence + Proced.Code','S','','','S'} )
//aAdd( aSIX, {'B0E','1','B0E_FILIAL+B0E_OPEMOV+B0E_ANOAUT+B0E_MESAUT+B0E_NUMAUT+B0E_SEQUEN','Operadora + Ano + Mês + Número + Sequencia','Operadora + Ano + Mes + Numero + Secuencia','Cooperative + Year + Month + Number + Sequence','S','','','S'} )

aAdd( aSIX, {'B2D','1','B2D_FILIAL + B2D_OPEMOV + B2D_ANOAUT + B2D_MESAUT + B2D_NUMAUT + B2D_SEQUEN','Operadora + Ano + Mês + Número + Sequencia','','','S','','',''} )

//aAdd( aSIX, {'BD7','B','BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_CODPAD + BD7_CODPRO + BD7_CODTPA + BD7_CODUNM','GHI','GHI','GHI','S','','','S'} )

                              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ B0Y
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAdd( aSIX, {'B0Y'																, ; //INDICE
			 '1'																, ; //ORDEM
			 'B0Y_FILIAL + B0Y_CAMPO + B0Y_CHAVE'	, ; //CHAVE
			 'Campo + Chave'							, ; //DESCRICAO
			 ''																	, ; //DESCSPA
			 ''																	, ; //DESCENG
			 'S'																, ; //PROPRI
			 ''																	, ; //F3
			 ''																	, ; //NICKNAME
			 'N'																} ) //SHOWPESQ



// Atualizando dicionário

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += STR0047+CHR(13)+CHR(10) //"Indices atualizados  : "	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If PadR(UPPER(AllTrim(CHAVE)),160) != PadR(UPPER(Alltrim(aSIX[i,3])),160)
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias := aSIX[i,1]
				cTexto += +CHR(13)+CHR(10)+( STR0072+cAlias )+CHR(13)+CHR(10) //"Alias - "
			EndIf
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			
			cTexto  += (STR0071 + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10)) //"Índice "
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc(STR0048) //"Atualizando dicionário de indices..."
	EndIf
Next i

Return(cTexto+CHR(13)+CHR(10))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSAtuBCG ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSAtuBCG()

BCG->( dbSetOrder(1) ) //BCG_FILIAL + BCG_CODLDP + BCG_CODOPE
if !BCG->( msSeek(xFilial("BCG")+'99990001') ) 
	BCG->(reclock("BCG",.t.))
		BCG->BCG_FILIAL := xFilial("BCG")
		BCG->BCG_CODOPE := '0001' 
		BCG->BCG_CODLDP := '9999'
		BCG->BCG_DESCRI := "MOVIMENTACAO GENERICA"
	BCG->(msUnlock())
endIf

cTexto := "Tabela atualizada.."+CHR(13)+CHR(10)

Return(cTexto+CHR(13)+CHR(10))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSX2 ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()
LOCAL cPath
LOCAL aSX2           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSX2	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
			"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

DbSelectarea("SX2")                                                                                    
SX2->( DbSetOrder(1) )     
SX2->( MsSeek("BAU") )
cPath := SX2->X2_PATH

aAdd( aSX2, {'B0D',;
			cPath,;
			'B0D'+Substr(RetSqlName("BA1"),4),;
			'Cabecalho Guia Honor. Individ.',;
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"",;// Unico
			"N",;								// PYME
			33})								// Modulo
			
aAdd( aSX2, {'B0E',;
			cPath,;
			'B0E'+Substr(RetSqlName("BA1"),4),;
			'Itens Guia de Honor. Individ.',;
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"B0E_FILIAL + B0E_OPEMOV + B0E_ANOAUT + B0E_MESAUT + B0E_NUMAUT + B0E_SEQUEN                                                                                                                                                                               ",;// Unico
			"N",;								// PYME
			33})								// Modulo
			
aAdd( aSX2, {'B2D',;
			cPath,;
			'B2D'+Substr(RetSqlName("BA1"),4),;
			'Criticas do Honorario Individu',;
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"BXX",;								// Chave
			cPath,;								// Path
			"BXX"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Importação XML",; 				// Nome Portugues
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"BXX_FILIAL+BXX_SEQUEN",;// Unico
			"N",;								// PYME
			33})								// Modulo
                       
aAdd(aSX2,{	"BRI",;								// Chave
			cPath,;								// Path
			"BRI"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Controle de peg por processo",; 				// Nome Portugues
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"BRI_FILIAL + BRI_CODOPE + BRI_CODIGO + BRI_CODRDA",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B0Y",;								// Chave
			cPath,;								// Path
			"B0Y"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Controle de numeracao generica",; 				// Nome Portugues
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"B0Y_FILIAL + B0Y_CAMPO + B0Y_CHAVE",;// Unico
			"N",;								// PYME
			33})								// Modulo

     
ProcRegua(Len(aSX2))

SX2->(DbSetOrder(1))
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !MsSeek(aSX2[i,1])
			RecLock("SX2",.T.)
		Else
			RecLock("SX2",.F.)
		EndIf
		lSX2	:= .T.
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc(STR0033+aSX2[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := STR0052 +CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) // "As seguintes tabelas foram criadas/alteradas no SX2 : "
EndIf

Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Alexander Santos		³ Data ³ 22/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao das consultas SXB	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 				                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''

DbSelectarea("SXB")
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

aAdd(aSXB,{ "BX9PLS",; 		// Alias
			"1",;			// Tipo
			"01",;			// Sequencia
			"DB",;			// Coluna
			"Protocolo",;	// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"BXX"})			// Contem

aAdd(aSXB,{ "BX9PLS",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"02",;		// Coluna
			"Protoc. TISS",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			''})		// Contem

aAdd(aSXB,{ "BX9PLS",; // Alias
			"2",;		// Tipo
			"02",;		// Sequencia
			"01",;		// Coluna
			"Prestador",; // Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			''})		// Contem

aAdd(aSXB,{ "BX9PLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Peg. TISS",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BXX->BXX_CODPEG"})		// Contem       

aAdd(aSXB,{ "BX9PLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"02",;		// Coluna
			"Prestador",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'Posicione("BAU",1, xFilial("BAU") + BXX->BXX_CODRDA,"BAU_NOME")' } )		// Contem

aAdd(aSXB,{ "BX9PLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"03",;		// Coluna
			"Status",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'X3COMBO("BXX_STATUS",BXX->BXX_STATUS)'})		// Contem

aAdd(aSXB,{ "BX9PLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"04",;		// Coluna
			"Dt. Movimento",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BXX->BXX_DATMOV"})		// Contem

aAdd(aSXB,{ "BX9PLS",; // Alias
			"5",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BXX->BXX_CODPEG"})	// Contem

aAdd(aSXB,{ "BX9PLS",; // Alias
			"6",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BXX->BXX_STATUS <> '3'"})	// Contem
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ BB9PLS
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAdd(aSXB,{	"BB9PLS",; 		// Alias
			"1",;			// Tipo
			"01",;			// Sequencia
			"RE",;			// Coluna
			"Usuarios Protheus",;	// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"SX1"})			// Contem			
			
aAdd(aSXB,{	"BB9PLS",; 		// Alias
			"2",;			// Tipo
			"01",;			// Sequencia
			"01",;			// Coluna
			"",;	// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"PLSPESUSRC(NIL,'MV_PAR05')"})			// Contem					

aAdd(aSXB,{	"BB9PLS",; 		// Alias
			"5",;			// Tipo
			"01",;			// Sequencia
			"01",;			// Coluna
			"",;	// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"PLSMRETUSR('MV_PAR05')"})			// Contem								
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ BCWPLS
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAdd(aSXB,{	"BCWPLS",; 		// Alias
			"1",;			// Tipo
			"01",;			// Sequencia
			"DB",;			// Coluna
			"Protocolos",;	// Desc Portugues
			"Protocolos",;			// Desc Espanhol
			"Protocolos",;			// Desc Ingles
			"BCI"})			// Contem

aAdd(aSXB,{	"BCWPLS",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"10",;		// Coluna
			"Protocolo",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			''})		// Contem

aAdd(aSXB,{	"BCWPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Protocolo",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BCI->BCI_CODPEG"})		// Contem

aAdd(aSXB,{	"BCWPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"02",;		// Coluna
			"Tipo Guia",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'posicione("BCL",1,xFilial("BCL")+BCI->(BCI_CODOPE+BCI_TIPGUI),"BCL_DESCRI")'})		// Contem

aAdd(aSXB,{	"BCWPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"03",;		// Coluna
			"Ano",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BCI->BCI_ANO"})		// Contem

aAdd(aSXB,{	"BCWPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"04",;		// Coluna
			"Mes",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BCI->BCI_MES"})		// Contem

aAdd(aSXB,{	"BCWPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"05",;		// Coluna
			"Dt. Digitacao",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BCI->BCI_DTDIGI"})		// Contem

aAdd(aSXB,{	"BCWPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"06",;		// Coluna
			"Dt. Recebimento",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BCI->BCI_DATREC"})		// Contem

aAdd(aSXB,{	"BCWPLS",; // Alias
			"5",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)"})	// Contem

aAdd(aSXB,{	"BCWPLS",; // Alias
			"6",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"@#PLS498prt()"})	// Contem
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ BCZPLS
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAdd(aSXB,{	"BCZPLS",; 		// Alias
			"1",;			// Tipo
			"01",;			// Sequencia
			"RE",;			// Coluna
			"",;			// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"BCI"})			// Contem

aAdd(aSXB,{	"BCZPLS",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'PLSDSCPEG()'})		// Contem

aAdd(aSXB,{	"BCZPLS",; // Alias
			"5",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"Sim"})	// Contem
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ B04PLS
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAdd(aSXB,{	"B04PLS",; 		// Alias
			"1",;			// Tipo
			"01",;			// Sequencia
			"RE",;			// Coluna
			"",;	// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"BAU"})			// Contem


aAdd(aSXB,{	"B04PLS",; 		// Alias
			"2",;			// Tipo
			"01",;			// Sequencia
			"01",;			// Coluna
			"",;			// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"PLSPESCRE(M->BRI_CODOPE)"})			// Contem


aAdd(aSXB,{	"B04PLS",; 		// Alias
			"5",;			// Tipo
			"01",;			// Sequencia
			"",;			// Coluna
			"",;			// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"BAU->BAU_CODIGO"})			// Contem

SXB->(DbSetOrder(1))
while SXB->(MsSeek(PADR("BCI",6)))
		SXB->(RecLock("SXB",.F.))
		SXB->(DbDelete())
		SXB->(Msunlock())
enddo	
	
//Consulta o Tabela padrao de Medicamentos
aAdd(aSXB,{	PADR("BCI",6),; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Prot. Entr de Guias ',; //XB_DESCRI
				'Prot. Entr de Guias ',; //XB_DESCSPA
				'Prot. Entr de Guias ',; //XB_DESCENG
				'BCI',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	PADR("BCI",6),; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'10',; //XB_COLUNA
				'Protocolo',; //XB_DESCRI
				'Protocolo',; //XB_DESCSPA
				'Protocolo',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	PADR("BCI",6),; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Operadora           ',; //XB_DESCRI
				'Operadora           ',; //XB_DESCSPA
				'Operadora           ',; //XB_DESCENG
				'BCI_CODOPE',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	PADR("BCI",6),; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Protocolo',; //XB_DESCRI
				'Protocolo',; //XB_DESCSPA
				'Protocolo',; //XB_DESCENG
				'BCI_CODPEG',; //XB_CONTEM
				''}) //XB_WCONTEM


aAdd(aSXB,{	PADR("BCI",6),; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'03',; //XB_COLUNA
				'Rede Atend.         ',; //XB_DESCRI
				'Rede Atend.          ',; //XB_DESCSPA
				'Rede Atend.          ',; //XB_DESCENG
				'BCI_CODRDA',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	PADR("BCI",6),; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'04',; //XB_COLUNA
				'Nome RDA             ',; //XB_DESCRI
				'Nome RDA            ',; //XB_DESCSPA
				'Nome RDA            ',; //XB_DESCENG
				'BCI_NOMRDA',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	PADR("BCI",6),; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BCI->BCI_CODPEG',; //XB_CONTEM
				''}) //XB_WCONTEM
 
aAdd(aSXB,{	PADR("BCI",6),; //XB_ALIAS
				'6',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				"@#PLS498prt()",; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSTAB",; //XB_ALIAS
				'6',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				"BF8->BF8_TPPROC = '2'",; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BBUPLS",; //XB_ALIAS
				'6',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				"If(type('M->B44_OPEUSR') <> 'U',BN5->BN5_CODINT == M->B44_OPEUSR,.T.)",; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BCIPLS",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				"BAU->BAU_CODIGO",; //XB_CONTEM
				''}) //XB_WCONTEM


aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Participacao Servico",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Operadora+Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Operadora",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODOPE",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODPAR",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"03",;//XB_COLUNA
		"Tabela Dominio",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODEDI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"04",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_DESCRI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODPAR",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"6",;//XB_TIPO
		"01",;//XB_SEQ
		"",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		".T.",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Internacoes",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BE4",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Numero da Internacao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Matricula do Usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"03",;//XB_SEQ
		"03",;//XB_COLUNA
		"Nome do Usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Numero da Internacao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'BE4->(BE4_CODOPE+"."+BE4_ANOINT+"."+BE4_MESINT+"-"+BE4_NUMINT)',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"Matricula do usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'BE4->(BE4_OPEUSR+"."+BE4_CODEMP+"."+BE4_MATRIC+"-"+BE4_TIPREG)',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"03",;//XB_COLUNA
		"Nome do usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'Posicione("BA1",2,xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG),"BA1_NOMUSR")',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"04",;//XB_COLUNA
		"Data",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BE4->BE4_DATPRO",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"01",;//XB_COLUNA
		"Matricula do usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'BE4->(BE4_OPEUSR+"."+BE4_CODEMP+"."+BE4_MATRIC+"-"+BE4_TIPREG)',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Numero da Internacao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'BE4->(BE4_CODOPE+"."+BE4_ANOINT+"."+BE4_MESINT+"-"+BE4_NUMINT)',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"03",;//XB_COLUNA
		"Nome do usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'Posicione("BA1",2,xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG),"BA1_NOMUSR")',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"04",;//XB_COLUNA
		"Data",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BE4->BE4_DATPRO",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"03",;//XB_SEQ
		"01",;//XB_COLUNA
		"Nome do usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'Posicione("BA1",2,xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG),"BA1_NOMUSR")',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"03",;//XB_SEQ
		"02",;//XB_COLUNA
		"Matricula do ususario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'BE4->(BE4_OPEUSR+"."+BE4_CODEMP+"."+BE4_MATRIC+"-"+BE4_TIPREG)',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"03",;//XB_SEQ
		"03",;//XB_COLUNA
		"Numero da internacao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'BE4->(BE4_CODOPE+"."+BE4_ANOINT+"."+BE4_MESINT+"-"+BE4_NUMINT)',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"03",;//XB_SEQ
		"04",;//XB_COLUNA
		"Data",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BE4->BE4_DATPRO",;//XB_CONTEM
		""})//XB_WCONTEM
	
	aAdd(aSXB,{	"BGCPLS",; //XB_ALIAS
					'5',; //XB_TIPO
					'01',; //XB_SEQ
					'',; //XB_COLUNA
					'',; //XB_DESCRI
					'',; //XB_DESCSPA
					'',; //XB_DESCENG
					"BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)",; //XB_CONTEM
					''}) //XB_WCONTEM

					
	aAdd(aSXB,{	"BGCPLS",; //XB_ALIAS
					'6',; //XB_TIPO
					'01',; //XB_SEQ
					'',; //XB_COLUNA
					'',; //XB_DESCRI
					'',; //XB_DESCSPA
					'',; //XB_DESCENG
					"@#PLS498fit()",; //XB_CONTEM
					''}) //XB_WCONTEM




	aAdd(aSXB,{	"BASPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"RE",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BAU",;//XB_CONTEM
		""})//XB_WCONTEM    

	aAdd(aSXB,{	"BASPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"PLSPESCRE(BCI->BCI_OPERDA)",;//XB_CONTEM
		""})//XB_WCONTEM    

	aAdd(aSXB,{	"BASPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BAU_CODIGO",;//XB_CONTEM
		""})//XB_WCONTEM    

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Grau participacao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Grau Partic",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Tp Particip",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Grau Partic",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODEDI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"Tp Particip",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODPAR",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"03",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_DESCRI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"01",;//XB_COLUNA
		"Tp Particp",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODPAR",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_DESCRI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"03",;//XB_COLUNA
		"Grau Partic",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODEDI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODPAR",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BTYPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"RE",;//XB_COLUNA
		"Profissionais Saude",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BB0",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BTYPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"PLSPESPFS()",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BTYPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BB0_NUMCR",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Tabela de doencas",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BA9",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BA9_CODDOE",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BA9_DOENCA",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BA9_CODDOE",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BA9_DOENCA",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BA9->BA9_CODDOE",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B41PLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Tipos de tabela",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR4",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B41PLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B41PLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR4->BR4_CODPAD",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B41PLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR4->BR4_DESCRI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B41PLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR4->BR4_CODPAD",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B41PLS",;//XB_ALIAS
		"6",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR4->BR4_SEGMEN == '01'",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B0EPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"RE",;//XB_COLUNA
		"Tabela padrao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR8",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B0EPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Descr. procedimento",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"PLSPESPROC(M->B0E_CODPAD,.F.)",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B0EPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR8_CODPSA",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Cod. tabela",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Cod Tab TISS",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_CODIGO",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"Cod Tab TISS",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_TABTIS",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"03",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_DESCM",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"04",;//XB_COLUNA
		"Cod Pad",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_CODPAD",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"01",;//XB_COLUNA
		"Cod Tab TISS",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_TABTIS",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_CODIGO",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"03",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_DESCM",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"04",;//XB_COLUNA
		"Cod Pad",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_CODPAD",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_CODIGO",;//XB_CONTEM
		""})//XB_WCONTEM


	aAdd(aSXB,{	"BHRPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Vias de acesso",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BGR",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BHRPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BHRPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BGR->BGR_CODVIA",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BHRPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"%",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BGR->BGR_PERC",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BHRPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BGR->BGR_CODVIA",;//XB_CONTEM
		""})//XB_WCONTEM


ProcRegua(Len(aSXB))
dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	
	If !MsSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	Endif
	cTexto += aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]+CHR(13)+CHR(10)
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc("Atualizando dicionário de consultas...")
Next i

cTexto := STR0051+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) //"Foram alteradas/criadas as seguintes consultas: "

Return(cTexto)			

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSAtuSX7 ºAutor  ³Totvs		         º Data ³  21/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()
Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}

aAdd(aSX7,{	'BRI_CODRDA' ,;		// X7_CAMPO
			'001',;				// X7_SEQUENC
			'BAU->BAU_NREDUZ',;	// X7_REGRA
			'BRI_NOMRDA',;		// X7_CDOMIN
			'P',;				// X7_TIPO
			'S',;				// X7_SEEK
			'BAU',;				// X7_ALIAS
			1,;					// X7_ORDEM
			'xFilial("BAU")+M->BRI_CODRDA',;// X7_CHAVE
			'',;				// X7_CONDIC
			'S'})				//X7_PROPRI

 
aAdd(aSX7,{	'BRI_CODRDA' ,;		// X7_CAMPO
			'001',;				// X7_SEQUENC
			'BAU->BAU_NREDUZ',;	// X7_REGRA
			'BRI_NOMRDA',;		// X7_CDOMIN
			'P',;				// X7_TIPO
			'S',;				// X7_SEEK
			'BAU',;				// X7_ALIAS
			1,;					// X7_ORDEM
			'xFilial("BAU")+M->BRI_CODRDA',;// X7_CHAVE
			'',;				// X7_CONDIC
			'S'})				//X7_PROPRI
//
// Campo B0E_CODPRO
//                     
aAdd( aSX7, {'B0E_CODPRO','001','""','B0E_DESPRO','P','N','',0,'','Empty(B0E_CODPRO)','S'} )
aAdd( aSX7, {'B0E_CODPRO','002','0','B0E_QTDPRO','P','N','',0,'','Empty(B0E_CODPRO)','S'} )
aAdd( aSX7, {'B0E_CODPRO','003','""','B0E_VIACES','P','N','',0,'','Empty(B0E_CODPRO)','S'} )
aAdd( aSX7, {'B0E_CODPRO','004','""','B0E_TECUTI','P','N','',0,'','Empty(B0E_CODPRO)','S'} )
aAdd( aSX7, {'B0E_CODPRO','005','0','B0E_REDACR','P','N','',0,'','Empty(B0E_CODPRO)','S'} )
aAdd( aSX7, {'B0E_CODPRO','006','0','B0E_VALOR','P','N','',0,'','Empty(B0E_CODPRO)','S'} )
aAdd( aSX7, {'B0E_CODPRO','007','0','B0E_VALTOT','P','N','',0,'','Empty(B0E_CODPRO)','S'} )
aAdd( aSX7, {'B0E_CODPRO','008','""','B0E_CODUNM','P','N','',0,'','Empty(B0E_CODPRO)','S'} )
aAdd( aSX7, {'B0E_CODPRO','009','""','B0E_SEQUNI','P','N','',0,'','Empty(B0E_CODPRO)','S'} )
//
// Campo B0E_CODTAB
//
aAdd( aSX7, {'B0E_CODTAB','001','BF8->BF8_TABTIS','B0E_TABTIS','P','S','BF8',1,"xFilial('BF8')+PLSINTPAD()+M->B0E_CODTAB",''} )
aAdd( aSX7, {'B0E_CODTAB','002','""','B0E_CODPRO','P','N','',0,'',''} )
aAdd( aSX7, {'B0E_CODTAB','003','""','B0E_DESPRO','P','N','',0,'',''} )
aAdd( aSX7, {'B0E_CODTAB','004','0','B0E_QTDPRO','P','N','',0,'',''} )
aAdd( aSX7, {'B0E_CODTAB','005','""','B0E_VIACES','P','N','',0,'',''} )
aAdd( aSX7, {'B0E_CODTAB','006','""','B0E_TECUTI','P','N','',0,'',''} )
aAdd( aSX7, {'B0E_CODTAB','007','0','B0E_REDACR','P','N','',0,'',''} )
aAdd( aSX7, {'B0E_CODTAB','008','0','B0E_VALOR','P','N','',0,'',''} )
aAdd( aSX7, {'B0E_CODTAB','009','0','B0E_VALTOT','P','N','',0,'',''} )
aAdd( aSX7, {'B0E_CODTAB','010','""','B0E_CODUNM','P','N','',0,'',''} )
aAdd( aSX7, {'B0E_CODTAB','011','""','B0E_SEQUNI','P','N','',0,'',''} )
//
// Campo B0E_QTDPRO
//
aAdd( aSX7, {'B0E_QTDPRO','001','Round(M->B0E_QTDPRO * M->B0E_VALOR,2)','B0E_VALTOT','P','N','',0,'',''} )
//
// Campo B0E_VALOR
//
aAdd( aSX7, {'B0E_VALOR','001','Round(M->B0E_QTDPRO * M->B0E_VALOR,2)','B0E_VALTOT','P','N','',0,'',''} )
//
// Atualizando dicionário

dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !Msseek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
		Else
			RecLock("SX7",.F.)
		Endif
		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Gatilhos...")
	EndIf
Next i

Return("")
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSX3 ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := STR0043 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)  //"SX3 - Dicionário de Campos"
Local cAlias         := "" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ BRI
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAdd(aSX3,{	'BRI',; 		// X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'BRI_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Filial',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Filial',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe a filial correspondente        ",;
			"                                       "})

aAdd(aSX3,{	'BRI',; 		// X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'BRI_CODOPE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operadora',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Oper. Moviment',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@R !.!!!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'PLSINTPAD()',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Operadora de Movimento	                ",;
			"                                       "})

aAdd(aSX3,{	'BRI',; 		// X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'BRI_CODIGO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Processo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Código do processo',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'GetSx8Num("BRI","BRI_CODIGO")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Código PROCESSO",;
			"                                       "})

aAdd(aSX3,{	'BRI',; 		// X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'BRI_CODRDA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod RDA',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Cod RDA',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'if(getNewPar("MV_PLSCZRE","1") == "1",plsZero(),.t.) .and. existCpo("BAU",M->BRI_CODRDA,1)',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'B04PLS',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV1,;	// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe a RDA         				",;
			"                                       "})
			
aAdd(aSX3,{	'BRI',; 		// X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'BRI_NOMRDA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			20,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Prestador',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Prestador',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'BAU->(Posicione("BAU",1,xFilial("BAU")+BRI->BRI_CODRDA,"BAU_NREDUZ"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'BAU->(Posicione("BAU",1,xFilial("BAU")+BRI->BRI_CODRDA,"BAU_NOME"))',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"RDA	                ",;
			"                                       "})
			
aAdd(aSX3,{	'BRI',; 		// X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'BRI_DATMOV',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt. Movim.',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data da Movimentação',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'dDataBase',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe a Data da Criação do processo",;
			"                                       "})

aAdd(aSX3,{	'BRI',; 		// X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'BRI_FASE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Fase',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Fase',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"1"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Em digitacao;2=Em conferencia;3=Pronto;4=Faturada',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Fase do processo         ",;
			"                                       "})

aAdd(aSX3,{	'BRI',; 		// X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'BRI_QTDPEG',;	// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Qtd. PEG(s)',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Quantidade de PEG(s)',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Quantidade de PEG(s)",;
			"                                       "})

aAdd(aSX3,{	'BRI',; 		// X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'BRI_VLRAPR',;	// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Total Apr.',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Valor total Apresentado',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 99,999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Valor total apresentado",;
			"                                       "})
			
aAdd(aSX3,{	'BRI',; 		// X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'BRI_NUMNF',;	// X3_CAMPO
			'C',;			// X3_TIPO
			10,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Nota Fiscal',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Numero da Nota fisacal',;// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'vazio() .or. existChav("BRI",M->BRI_CODOPE+M->BRI_NUMNF+M->BRI_CODRDA,2)',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Numero da nota fiscal",;
			"                                       "})

aAdd(aSX3,{	'BRI',; 		// X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'BRI_OPERES',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Ope. Re',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Cod. Ope. Responsável',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Codigo do Ope. do Responsável pelo",;
			"processo                            "})

aAdd(aSX3,{	'BRI',; 		// X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'BRI_NOMRES',;	// X3_CAMPO
			'C',;			// X3_TIPO
			40,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Responsável',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Nome Ope. Responsável',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'usrRetName(BRI->BRI_OPERES)',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Nome do Operador responsavel pelo",;
			"processo                           "})       
			
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ BXX
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cOrdBXX := "01"

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Filial',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Filial',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe a filial correspondente        ",;
			"                                       "})
            
cOrdBXX := soma1(cOrdBXX)                                               
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_CHKBOX',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@BMP',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'"LBNO"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"CheckBox",;
			"                                       "})

cOrdBXX := soma1(cOrdBXX)  			
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_IMG',;	// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@BMP',;		// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'PLSACOR()',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Imagem",;
			"                                       "})
cOrdBXX := soma1(cOrdBXX)  
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_CODINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operadora',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Oper. Moviment',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@R !.!!!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Operadora de Movimento	                ",;
			"                                       "})
     
cOrdBXX := soma1(cOrdBXX)  

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_STATUS',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Status',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Status',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Em processamento;1=Acatado;2=Nao acatado;3=Processado',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Status do arquivo de Upload			",;
			"                                       "})

cOrdBXX := soma1(cOrdBXX)  

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_TIPGUI',;	// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tipo Arq.',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo Arq.',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"08"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'01=CONSULTA;02=SP_SADT;03=GSI;05=GRI;06=GHI;07=ODONTO;08=NAO IDENTIFICADA',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Guia contida no arquivo",;
			"                                       "})
                        
cOrdBXX := soma1(cOrdBXX)  

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_QTDEVE',;	// X3_CAMPO
			'N',;			// X3_TIPO
			7,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Qtd.Eventos',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Quantidade de Eventos',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Quantidade de Eventos",;
			"                                       "})
                          
cOrdBXX := soma1(cOrdBXX)  

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_QTDGUI',;	// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Qtd.Guias',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Quantidade de Guias',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Quantidade de guias",;
			"                                       "})

cOrdBXX := soma1(cOrdBXX)  

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cORdBXX,;			// X3_ORDEM
			'BXX_VLRTOT',;	// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Vlr.Total',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Valor total Apresentado',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 99,999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Valor total apresentado",;
			"                                       "})
cOrdBXX := soma1(cOrdBXX)  

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_CODPEG',;	// X3_CAMPO
			'C',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Protocolo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Protocolo',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Protocolo",;
			"                                       "})

cOrdBXX := soma1(cOrdBXX)  
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_CODRDA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Codigo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe a RDA         				",;
			"                                       "})
			              
cOrdBXX := soma1(cOrdBXX)  
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_NOMRDA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			20,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Prestador',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Prestador',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'BAU->(Posicione("BAU",1,xFilial("BAU")+BXX->BXX_CODRDA,"BAU_NREDUZ"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'BAU->(Posicione("BAU",1,xFilial("BAU")+BXX->BXX_CODRDA,"BAU_NOME"))',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"RDA	                ",;
			"                                       "})
cOrdBXX := soma1(cOrdBXX)  
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;
			'BXX_DATMOV',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Data',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'dDataBase',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe a Data da Movimentação         ",;
			"                                       "})
cOrdBXX := soma1(cOrdBXX)  
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_CODUSR',;	// X3_CAMPO
			'C',;			// X3_TIPO
			20,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Usuario',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Nome do Usuario',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informa o Nome do Usuario 				",;
			"                                       "})

cOrdBXX := soma1(cOrdBXX)  
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_SEQUEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			15,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Sequencial',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Sequencial',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			" 				",;
			"                                       "})

cOrdBXX := soma1(cOrdBXX)  

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
	  		cOrdBXX,;			// X3_ORDEM
			'BXX_TPNFS',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Envio Portal',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Envio Portal',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"1"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Tipo de Envio Portal ou Remote			",;
			"                                       "})

cOrdBXX := soma1(cOrdBXX)  
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_ARQIN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Arquivo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Arquivo de Entrada',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o arquivo de entrada			",;
			"                                       "})
                        
cOrdBXX := soma1(cOrdBXX)  
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_CODREG',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Reg.',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo do Registro',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Codigo do Registro			",;
			"                                       "})
                        
cOrdBXX := soma1(cOrdBXX)  
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_DETREG',;	// X3_CAMPO
			'M',;			// X3_TIPO
			999,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Detalhes',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Detalhamento do processamento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Detalhamento do Processamento			",;
			"                                       "})
cOrdBXX := soma1(cOrdBXX)  
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_CHVPEG',;	// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Chv. Peg',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Chave do Peg',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Chave da PEG							",;
			"                                       "})

cOrdBXX := soma1(cOrdBXX)  
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_ARQOUT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			200,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Arq.Log Saida',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Arq.Log Saida',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o arquivo de saida",;
			"                                       "})

             
	
	cOrdBXX := soma1(cOrdBXX)  
		
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cOrdBXX,;			// X3_ORDEM
			'BXX_TPARQU',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tipo Arq.',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo Arq.',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"1"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Consulta;1=SpSadt;2=Hono.Ind.;3=Resmo Int.;4=Odonto',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Tipo de Guias			",;
			"                                       "})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ BCI
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_DESSTA',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_NOMRDA',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BD5',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BD5_GUIINT',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			'PLS498vls(M->BD5_GUIINT)',;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			'BGCPLS',;			// X3_F3
			NIL,;			// X3_NIVEL
			'þA',;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			'',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ BCI
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_CODRDA',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			'P498VRda()',;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_TIPSER',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_TIPGUI',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			
aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_DESFAS',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_CODOPE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_DESOPE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
						
aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_CODLDP',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			'ExistCpo("BCG",M->BCI_CODLDP,1) .and. M->BCI_CODLDP == PLSRETLDP(1)',;			// X3_VALID
			NIL,;			// X3_USADO
			"PLSRETLDP(1)",;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_DESLDP',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})     
			
aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_OPERDA',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_STATUS',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_FASE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_SITUAC',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_TIPPRE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_DESSER',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_TIPO',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			"1=Incluido Manualmente;2=Incluido Eletronicamente",;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			
aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_PROTOC',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			"",;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			"N",;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			
			

			
aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			"17",;			// X3_ORDEM
			'BCI_QTDDIG',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			"Qtd. Guias",;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			"Quantidade de Guias",;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			"S",;			// X3_BROWSE
			"A",;			// X3_VISUAL
			"R",;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})       

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_ARQUIV',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			70,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})       
			   
aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_TIPGUI',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			"N",;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})       

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_DESGUI',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			"S",;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			'posicione("BCL",1,xFilial("BCL")+BCI->(BCI_CODOPE+BCI_TIPGUI),"BCL_DESCRI")',;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})       

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_QTDEVE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			"S",;			// X3_BROWSE
			"V",;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			"N",;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})       

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_QTDEVD',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			"N",;			// X3_BROWSE
			"S",;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})             
			

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_VLRGUI',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})             



aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_DATREC',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})             

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_MES',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})             
			

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_ANO',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})             

aAdd(aSX3,{	'BCT',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCT_PROPRI',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;	   		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'0=Operadora;5=Sistema;7=Cliente;9=Intercambio;X=Importacoes',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})             

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_NOMRES',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})             
			

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_ARQUIV',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})             
			
			
			
aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_NRIMUN',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})             

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_DTDIGI',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			"S",;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL}) 



aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_CODPEG',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			"Protocolo",;	// X3_TITULO
			"Protocolo",;	// X3_TITSPA
			"Protocolo",;	// X3_TITENG
			"Protocolo",;	// X3_DESCRIC
			"Protocolo",;	// X3_DESCSPA
			"Protocolo",;	// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			"'AUTO'",;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL}) 

aAdd( aSX3, { ;
	'BCI'																	, ; //X3_ARQUIVO
	 "08"																	, ; //X3_ORDEM
	'BCI_LOTGUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num Lote Apr'																, ; //X3_TITULO
	''																, ; //X3_TITSPA
	''																, ; //X3_TITENG
	'Numero Lote do Prestador'														, ; //X3_DESCRIC
	''														, ; //X3_DESCSPA
	''														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	X3_RESERV																	, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Numero do Lote da Guia'			  									})	//X3_HELP

cSeq := PLSRETSEQ('BCI','BCI_OPERES')

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BCI_OPERES',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Ope. Re',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Cod. Ope. Responsável',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Codigo do Ope. do Responsável pelo peg",;
			"                                       "})
cSeq := PLSRETSEQ('BCI','BCI_NOMRES',cSeq)

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BCI_NOMRES',;	// X3_CAMPO
			'C',;			// X3_TIPO
			40,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Responsável',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Nome Ope. Responsável',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'usrRetName(BCI->BCI_OPERES)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'usrRetName(BCI->BCI_OPERES)',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Nome do Operador responsavel pelo peg",;
			"                                       "})

cSeq := PLSRETSEQ('BCI','BCI_PROCES',cSeq)

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BCI_PROCES',;	// X3_CAMPO
			'C',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Processo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Código do processo',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Código PROCESSO",;
			"                                       "})

cSeq := "01"
cSeq := PLSRETSEQ('BE4','BE4_GUIINT',cSeq)

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BE4_GUIINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			24,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Guia Solic.',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Guia de Solicitacao',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'PLS498vls(M->BE4_GUIINT)',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'BGCPLS',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"",;
			"                                       "})

cSeq := PLSRETSEQ('BCI','BCI_OPERES')

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BCI_ORIGEM',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Origem',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Origem',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Remote;1=Portal',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"",;
			"                                       "})

SX3->(DbSetOrder(1))	
SX3->(MsSeek("BCT"))
cOrdem := "01"
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BCT"
	cOrdem := SX3->X3_ORDEM
	SX3->(DbSkip())
Enddo
SX3->(DbSkip(-1))

cOrdem := soma1(cOrdem)
			
aAdd(aSX3,{	'BCT',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BCT_ATIUPL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Ativa Upl?',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Ativa no Upload.',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"1"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Sim;0=Não',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Ativa Upload			",;
			"                                       "})


aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_HORPRO',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			'',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_PADINT',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			'',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_TIPALT',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			'',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BW0',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BW0_CODPD1',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;			// X3_USADO
			NIL,;			// X3_RELACAO
			'',;			// X3_F3
			NIL,;			// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BW0',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BW0_CODPD2',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;			// X3_USADO
			NIL,;			// X3_RELACAO
			'',;			// X3_F3
			NIL,;			// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BW0',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BW0_CODPR1',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;			// X3_USADO
			NIL,;			// X3_RELACAO
			'',;			// X3_F3
			NIL,;			// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BW0',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BW0_CODPR2',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;			// X3_USADO
			NIL,;			// X3_RELACAO
			'',;			// X3_F3
			NIL,;			// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BW0',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BW0_DESPR2',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BW0',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BW0_DESPR1',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
            
aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_NOMRDA',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			'If(alltrim(FunName())$"PLSA498",BCI->BCI_NOMRDA,"")',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_CODRDA',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			'If(alltrim(Funname())$"PLSA498",BCI->BCI_CODRDA,"")',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

SX3->(DbSetOrder(1))	
SX3->(MsSeek("BD6"))
cOrdBD6 := "01"
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD6"
	cOrdBD6 := SX3->X3_ORDEM
	SX3->(DbSkip())
Enddo
SX3->(DbSkip(-1))

cOrdBD6 := soma1(cOrdBD6)
aAdd(aSX3,{	'BD6',; 		// X3_ARQUIVO 
			cOrdBD6,;			// X3_ORDEM
			'BD6_SLVPAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cd.Tp.En.',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo Arq.',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"1"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"",;
			"                                       "})
                   
cOrdBD6 := soma1(cOrdBD6)
aAdd(aSX3,{	'BD6',; 		// X3_ARQUIVO 
			cOrdBD6,;			// X3_ORDEM
			'BD6_SLVPRO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cd.Proc.En',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo Arq.',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"1"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"",;
			"                                       "})
                   
cOrdBD6 := soma1(cOrdBD6)
aAdd(aSX3,{	'BD6',; 		// X3_ARQUIVO 
			cOrdBD6,;			// X3_ORDEM
			'BD6_SLVDES',;	// X3_CAMPO
			'C',;			// X3_TIPO
			50,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Descr.En.',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo Arq.',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"1"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"",;
			"                                       "})
                   
aAdd(aSX3,{	'BD5',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BD5_SEQNFS',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			"",;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
                   
aAdd(aSX3,{	'BD6',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BD6_SEQNFS',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			"",;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_SEQNFS',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			"",;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_PRVINT',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			'PLSA92PRVI()',;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})



//Cria os campos BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT no BD5 com a mesma estrutura que eles possuem no BEA
SX3->(DbSetOrder(1))	
SX3->(MsSeek("BD5"))
cOrdem := "01"
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD5"
	cOrdem := SX3->X3_ORDEM
	SX3->(DbSkip())
Enddo
SX3->(DbSkip(-1))

cOrdem := soma1(cOrdem)                          
                               
aCamposNew := { "BEA_OPEMOV", "BEA_ANOAUT" , "BEA_MESAUT" , "BEA_NUMAUT" }
SX3->(DbSetOrder(2))
For i := 1 To Len(aCamposNew)

    SX3->(DbSeek(aCamposNew[i]))

    aAdd(aSX3,{	'BD5',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BD5_'+Subs(aCamposNew[i],5,10),;	// X3_CAMPO
			SX3->X3_TIPO,;			// X3_TIPO
			SX3->X3_TAMANHO,;			// X3_TAMANHO
			SX3->X3_DECIMAL,;			// X3_DECIMAL
			SX3->X3_TITULO,;			// X3_TITULO
			SX3->X3_TITSPA,;			// X3_TITSPA
			SX3->X3_TITENG,;			// X3_TITENG
			SX3->X3_DESCRIC,;			// X3_DESCRIC
			SX3->X3_DESCSPA,;			// X3_DESCSPA
			SX3->X3_DESCENG,;			// X3_DESCENG
			SX3->X3_PICTURE,;			// X3_PICTURE
			SX3->X3_VALID,;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			SX3->X3_RELACAO,;			// X3_RELACAO
			SX3->X3_F3,;			// X3_F3
			SX3->X3_NIVEL,;			// X3_NIVEL
			 X3_RESERV,;			// X3_RESERV
			SX3->X3_CHECK,;			// X3_CHECK
			SX3->X3_TRIGGER,;			// X3_TRIGGER
			SX3->X3_PROPRI,;			// X3_PROPRI
			SX3->X3_BROWSE,;			// X3_BROWSE
			SX3->X3_VISUAL,;			// X3_VISUAL
			SX3->X3_CONTEXT,;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
			SX3->X3_VLDUSER,;			// X3_VLDUSER
			SX3->X3_CBOX,;			// X3_CBOX
			SX3->X3_CBOXSPA,;			// X3_CBOXSPA
			SX3->X3_CBOXENG,;
			SX3->X3_PICTVAR,;			// X3_PICTVAR
			SX3->X3_WHEN,;			// X3_WHEN
			SX3->X3_INIBRW,;			// X3_INIBRW
			SX3->X3_GRPSXG,;			// X3_GRPSXG
			SX3->X3_FOLDER,;			// X3_FOLDER
			SX3->X3_PYME,;			// X3_PYME
			SX3->X3_CONDSQL,;			// X3_CONDSQL
			SX3->X3_CHKSQL,;			// X3_CHKSQL
			SX3->X3_IDXSRV,;			// X3_IDXSRV
			SX3->X3_ORTOGRA,;			// X3_ORTOGRA
			SX3->X3_IDXFLD,;			// X3_IDXFLD
			SX3->X3_TELA,;			// X3_TELA
			NIL,;
			NIL})
Next            


aAdd( aSX3, {'B0D','01','B0D_FILIAL','C',FWSIZEFILIAL(),0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','S','N','V','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'B0D','02','B0D_REGANS','C',6,0,'Registro ANS','Registro ANS','ANS Record','Registro da Operad na ANS','Regis. de la Oper. ANS','Company Record in ANS','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'Posicione("BA0",1,xFilial("BA0")+Alltrim(PLSINTPAD()),"BA0_SUSEP")','',1,	Chr(254) + Chr(65),'','','S','N','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','03','B0D_NUMSOL','C',24,0,'Nº Guia Sol.','Nº Form Int.','Int. Form Nr','Número da guia de Solicit','Numero del form. de Solic','Requis. Form Number','@R !!!!.!!!!.!!.!!!!!!!!','PLSINTHON(M->B0D_NUMSOL)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','BGCPLS',1,	Chr(254) + Chr(65),'','','S','S','A','R','€','','','','','','Inclui','','','','N'} )
aAdd( aSX3, {'B0D','04','B0D_NUMINT','C',24,0,'Chave Protocolo','Chave Protocolo','Chave Protocolo','Chave Protocolo','Chave Protocolo','Chave Protocolo','@!','PLSINTHON(M->B0D_NUMINT)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','BGCPLS',1,	Chr(254) + Chr(65),'','','S','N','V','R','€','','','','','','Inclui','','','','N'} )
aAdd( aSX3, {'B0D','05','B0D_DATGUI','D',8,0,'Data Emissão','Fch.  Emis.','Issue Date','Data de emissão da guia','Fch. de emision del form.','Form issue date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','06','B0D_NUMCAR','C',20,0,'Nº Carteira','Nº Tarjeta','Card Nr.','Nº cartão Beneficiário','Nº tarjeta Beneficiario','Beneficiary card nr.','@R !!!!.!!!!.!!!!!!-!!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','07','B0D_PLANO','C',20,0,'Plano','Plan','Plan','Nome Plano beneficiário','Nombre Plan beneficiario','Name of Beneficiary Plan','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','08','B0D_DATCAR','D',8,0,'Valid. Cart.','Valid. Tarj.','Card Valid.','Validade Carteira Benefic','Validez Tarjeta Benefic.','Beneficiary Card Validity','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','09','B0D_NOME','C',70,0,'Nome','Nomb.','Name','Nome do beneficiário','Nomb. del beneficiario','Beneficiary name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','10','B0D_CNS','C',15,0,'Nº CNS','Nº CNS','CNS Nr.','Número CNS Beneficiário','Numero CNS Beneficiario','Beneficiary CNS Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','11','B0D_CODRDA','C',14,0,'Contratado','Contratado','Contracted','Cód. Oper ou CNPJ/CPF','Cod. Oper. o CNPJ/CPF','Comp. Cd. or CNPJ/CPF','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','12','B0D_NOMCON','C',70,0,'Nome Contrat','Nomb. Contr.','Contr. Name','Nome do Contratado','Nomb. del Contratado','Contracted party name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','13','B0D_CNES','C',7,0,'CNES','CNES','CNES','Cód. CNES Contratado','Cod. CNES Contratado','Code of Contracted party','@!','',X3_USADO,'','',1,	X3_RESERV,'','','S','S','A','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','14','B0D_RDAEXE','C',14,0,'Cód.Executan','Cod. Ejecut.','Exec. Code','Cód Oper ou CNPJ/CPF Exec','Cod Oper o CNPJ/CPF Ejec.','Comp Cd or CNPJ/CPF Exec','@!','Vazio() .Or. PLSINTHON(M->B0D_RDAEXE)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','BASPLS',1,	Chr(254) + Chr(65),'','','S','S','A','R','€','','','','','','!Empty(M->B0D_NUMINT)','','','','N'} )
aAdd( aSX3, {'B0D','15','B0D_NRDAEX','C',70,0,'Nome Execut.','Nombre Ejec.','Exec. Name','Nome do Executante','Nombre del Ejecutante','Executor Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','16','B0D_CNESEX','C',7,0,'CNES Executa','CNES Ejecuta','Exec CNES','CNES do Contratado Execut','CNES del Contratado Ejec.','Contr. Exec. CNES','@!','',X3_USADO,'','',1,	X3_RESERV,'','','S','S','A','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','17','B0D_TIPACO','C',2,0,'Tipo Acomod.','Tipo Acomod.','Lodg. Type','Tipo Acomodação Tab. domí','Tipo Acomodacion Tab. dom','Lodging Type Tab. Dom','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','18','B0D_GRAPAR','C',2,0,'Grau Partic.','Grado Partic','Grau Partic.','Grau Participação Tab dom','Grado Particip. Tab dom','Grau Participação Tab dom','@!','Vazio() .Or. BWT->(ExistCpo("BWT",Plsintpad()+M->B0D_GRAPAR,1))',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','B5DPLS',1,	Chr(254) + Chr(65),'','','S','S','A','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','19','B0D_CODEXE','C',14,0,'Cod.Exe.Serv','Cod.Eje.Serv','ServExeCd','Codigo Prof. executou ser','Codigo Prof. ejecuto ser.','Cd Prof. Exec. Serv.','@!','Vazio() .Or. PLSINTHON(M->B0D_CODEXE)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','BTYPLS',1,	Chr(254) + Chr(65),'','','S','S','A','R','','','','','','','PLSWHENRDA()','','','','N'} )
aAdd( aSX3, {'B0D','20','B0D_NOMEXE','C',70,0,'Execut. Serv','Ejecut. Serv','Serv. Execut','Nome Prof. executou servi','Nombre Prof. ejecuto ser.','Name Prof. Exec. Serv','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','21','B0D_SICONS','C',7,0,'Cons.Prof.','Col. .Prof.','Prof. Counc.','Sigla Conselho Prof. Exec','Sigla Colegio Prof. Ejec.','Acron.Council Prof. Exec.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','22','B0D_NUCONS','C',15,0,'Nº Conselho','Nº Colegio','Council Nr.','Número Conselho Prof. Exe','Numero Colegio Prof. Eje','Council Nr. Prof. Exec.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','23','B0D_UFCONS','C',2,0,'UF Conselho','E/P/R Coleg.','CouncilState','Sigla Conselho Executante','Sigla Colegio Ejecutante','Acron. of Exec. Council','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','24','B0D_CPFEXE','C',11,0,'Nº CPF','Nº CPF','CPF Nr.','Número CPF Prof. Executan','Numero CPF Prof. Ejecutan','Executer CPF Number','@R 999.999.999-99','VAZIO() .OR. Cgc(M->B0D_CPFEXE)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','25','B0D_OBSERV','C',240,0,'Observação','Observacion','Note','Observações','Observaciones','Notes','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','26','B0D_VALTOT','N',8,2,'Valor Total','Valor Total','Total value','Valor Total','Valor Total','Total Value','@E 99999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0D','27','B0D_CID','C',8,0,'CID Princip.','CID Princip.','Main ICD','CID Principal','CID Principal','Main IC of D','@!','Vazio() .Or. BA9->(ExistCpo("BA9",M->BE4_CID,1))',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','BA9PLS',1,	Chr(254) + Chr(65),'','','S','','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','28','B0D_TIPPRE','C',3,0,'Tp Prestador','Tp Prestador','Provider Tp','Tipo do Prestador','Tipo del Prestador','Provider Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','29','B0D_DATPRO','D',8,0,'Data Intern.','Fch. Intern.','Confin.Date','Data da Internacao','Fecha de Internacion','Confinement Date','@D','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','30','B0D_HORPRO','C',4,0,'Hora Intern.','Hora Intern.','Confin.Hour','Hora da Internacao','Hora de Internacion','Confinement Hour','@R !!:!!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','31','B0D_ANOAUT','C',4,0,'Ano','Ano','Year','Ano','Ano','Year','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0D','32','B0D_CODOPE','C',4,0,'Cód. Oper.','Cod. Oper.','Comp. Code','Código Operadora','Codigo Operadora','Company Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'PLSINTPAD()','',1,	Chr(254) + Chr(65),'','','S','N','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','33','B0D_MESAUT','C',2,0,'Mês','Mes','Month','Mês','Mes','Month','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0D','34','B0D_RDACON','C',6,0,'RDA Contrat.','RDA Contrat.','RDA Contrat.','RDA Contratada','RDA Contratada','RDA Contratada','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'B0D','35','B0D_NRLBOR','C',20,0,'N. Lib. Orig','N. Lib. Orig','N. Lib. Orig','Numero Liberacao Original','Numero Liberacao Original','Numero Liberacao Original','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'B0D','36','B0D_GUIORI','C',25,0,'Guia Orig.','Guia Orig.','Guia Orig.','Guia Original','Guia Original','Guia Original','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'B0D','37','B0D_MATRIC','C',6,0,'Matricula','Matricula','Matricula','Matricula','Matricula','Matricula','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'B0D','38','B0D_OPEUSR','C',4,0,'Oper. Usr.','Oper. Usr.','Oper. Usr.','Operadora do usuario','Operadora do usuario','Operadora do usuario','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'B0D','39','B0D_TIPREG','C',2,0,'Tp Registro','Tp Registro','Tp.Record','Tp Registro','Tp Registro','Type of Record','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','40','B0D_DIGITO','C',1,0,'Digito','Digito','Digit','Digito','Digito','Digit','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','41','B0D_VIACAR','N',2,0,'Via Cart.','Copia Tarjet','Card Copy','Via do Cartao','Copia de la Tarjeta','Card Copy','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','42','B0D_CODLDP','C',4,0,'Cod. Local','Cod. Lugar','Local Code','Codigo do Local','Codigo del Lugar','Local Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','43','B0D_TIPINT','C',1,0,'Tipo Intern.','Tipo Intern.','Hosp. Type','Tipo de Internacao','Tipo de Internacion','Hospitalization Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','1=Clinica;2=Cirurgica;3=Obstetrica;4=Pediatrica;5=Psiquiatrica','1=Clinica;2=Quirurgica;3=Obstetricia;4=Pediatrica;5=Psiquiatrica','1=Clinical;2=Surgical;3=Obstetric;4=Pediatric;5=Psychiatric','','','','','','N'} )
aAdd( aSX3, {'B0D','44','B0D_NUMAUT','C',8,0,'Número','Numero','Number','Número','Numero','Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0D','45','B0D_NUMGUI','C',20,0,'Nº da Guia','Nº del Form.','Form Nr.','Número da Guia','Numero del Form.','Form Nr.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'GetSX8Num("B0D","B0D_NUMGUI")','',1,	Chr(254) + Chr(65),'','','S','N','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','46','B0D_OPEMOV','C',4,0,'Operadora','Operadora','Cooperative','Operadora Mov.','Operadora','Cooperative','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0D','47','B0D_STANUM','C',14,0,'Num. Guia','Num. Guia','Form number','Número da Guia','Número de la Guia','Form number','@C','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','S','V','V','','','','','','','','B0D->(B0D_OPEMOV+"."+B0D_ANOAUT+"."+B0D_MESAUT+"."+B0D_NUMAUT)','','','S'} )
aAdd( aSX3, {'B0D','48','B0D_CODEMP','C',4,0,'Empresa','Empresa','Company','Empresa','Empresa','Company','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','49','B0D_OPERDA','C',4,0,'Ope. Rda','Ope. Rda','RDA Oper.','Operadora RDA','Operadora RDA','RDA Oper.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'PLSINTPAD()','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','50','B0D_CODPEG','C',8,0,'Cod. PEG.','Cod. PEG.','Cod. PEG.','Codigo da PEG','Codigo da PEG','Codigo da PEG','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','','N','','','','','','','','','','','','','N'} )
//
// Tabela B0E
//
aAdd( aSX3, {'B0E','01','B0E_FILIAL','C',FWSIZEFILIAL(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','V','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'B0E','02','B0E_IMGSTA','C',7,0,'','','','Imagem Status','','','@BMP','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"DISABLE"','',1,	Chr(132) + Chr(128),'','','','','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','03','B0E_SEQUEN','C',3,0,'Sequencia','Secuencia','Sequence','Sequencia','Secuencia','Sequence','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'PLSAGHISEQ()','',1,	Chr(133) + Chr(128),'','','','S','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','04','B0E_CODOPE','C',4,0,'Cód. Oper.','Cod. Oper.','Cooper.Code','Código Operadora','Codigo Operadora','Cooperative Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'PLSINTPAD()','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','05','B0E_DATPRO','D',8,0,'Data','Fecha','','Data Realização Procedime','Fecha Realizac. Procedim','','@D','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'dDataBase','',1,	Chr(133) + Chr(128),'','','','S','','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','06','B0E_HORINI','C',4,0,'Hora Inicial','Hora Inicial','Initial Hour','Hora Inicial Real. Proced','Hora Inicial Real. Proced','Procedure Initial Hour','@R !!:!!','VAZIO() .OR. PLSVLDHOR(M->B0E_HORINI)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','07','B0E_HORFIM','C',4,0,'Hora Final','Hora Final','Final Hour','Hora Final Real. Proced.','Hora Final Real. Proced.','Procedure Final Hour','@R !!:!!','VAZIO() .OR. PLSVLDHOR(M->B0E_HORFIM)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','08','B0E_CODTAB','C',3,0,'Tabela','Tabla','Table','Código Tabela Procediment','Codigo Tabla Procedimient','Code of Procedure Table','@!',"ExistCpo('BF8',PLSINTPAD()+M->B0E_CODTAB,1)",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','B4BPLS',1,	Chr(133) + Chr(128),'','S','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','09','B0E_CODPAD','C',2,0,'Cód.Tab.Pad','Cod.Tab.Est','Std.Tb.Cd.','Código Tabela','Codigo Tabla','Table Code','@!','BR4->(ExistCpo("BR4",M->B0E_CODPAD,1))',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETMV("MV_PLSTBPD")','B41PLS',1,	Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','10','B0E_CODPRO','C',10,0,'Cod. Procedi','Cod. Proced.','Proced.Code','Código Procedimento Reali','Codigo Procedimiento Real','Procedure Accompl.Code','@!','VAZIO() .OR. PLSA090PRO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','B0EPLS',1,	Chr(133) + Chr(128),'','S','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','11','B0E_DESPRO','C',60,0,'Descrição','Descripcion','Description','Descrição Procedimento Re','Descripcion Procedim. Re','Procedure Accompl.Descr.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(133) + Chr(128),'','','','N','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','12','B0E_QTDPRO','N',2,0,'Quantidade','Cantidad','Amount','Quantidade Proced. Realiz','Cantidad Proced. Realiz','Procedure Accompl.Amount','99','VAZIO() .OR. PLSA090PRO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1,	Chr(133) + Chr(128),'','S','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','13','B0E_VIACES','C',1,0,'Via de Acess','Via de Acces','','Via Acesso Tabela domínio','Via Acceso Tabla dom.','','@!','VAZIO() .Or. BGR->(ExistCpo("BGR",PlsIntPad()+M->B0E_VIACES,1))',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','BHRPLS',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','14','B0E_TECUTI','C',1,0,'Técnica Util','Tecnica Util','','Técnica Utilizada','Tecnica Utilizada','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','C=Convencional;V=Videolaparoscopia','C=Convencional;V=Videolaparoscopia','','','','','','','N'} )
aAdd( aSX3, {'B0E','15','B0E_REDACR','N',6,2,'% Red. Acres','','','Porc. Red. Acréscimo','','','@E 999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','16','B0E_VALOR','N',8,2,'Valor Unitár','Valor Unitar','Unit Vl','Valor Unitário','Valor Unitario','Unit Value','@E 99999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','S','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','17','B0E_VALTOT','N',8,2,'Valor Total','Valor Total','Total Value','Valor Total','Valor Total','Total Value','@E 99999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','18','B0E_CODUNM','C',3,0,'Unidade','','Unit','Unidade RDA','','Medical Unit','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','19','B0E_SEQUNI','C',2,0,'Item Unidade','Item Unidad','','Item Unidade RDA','Item Unidad RDA','','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','20','B0E_TABTIS','C',2,0,'Tab.TISS','','TISS Table','Código Tabela TISS','','Code TISS Table','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','21','B0E_OPEMOV','C',4,0,'Operadora','Operadora','Cooperative','Operadora','Operadora','Cooperative','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','22','B0E_ANOAUT','C',4,0,'Ano','Ano','Year','Ano','Ano','Year','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','23','B0E_MESAUT','C',2,0,'Mês','Mes','Month','Mês','Mes','Month','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','24','B0E_NUMAUT','C',8,0,'Número','Numero','Number','Número','Numero','Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','25','B0E_STATUS','C',1,0,'Status','Estatus','Status','Status','Estatus','Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(132) + Chr(128),'','','','','V','','','','1=Autorizada;0=Nao Autorizada','1=Autorizada;0=No Autorizada','1=Authorized; 0=Non authorized','','','','','','S'} )
aAdd( aSX3, {'B0E','26','B0E_NUMGUI','C',20,0,'Nº GHI','Nº GHI','GHI Nr','Nº guia Solicit.ou senha','Nºform Solic o contrasena','Nr.of Req.Form or Passwrd','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','27','B0E_CODPEG','C',8,0,'Cod. PEG','Cod. PEG','Cod. PEG','Codigo da PEG','Codigo da PEG','Codigo da PEG','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(254) + Chr(65),'','','','N','','','','','','','','','','','','','N'})
aAdd( aSX3, {'B0E','28','B0E_CODLDP','C',4,0,'Cod. Local','Cod. Local','Cod. Local','Codigo do Local','Codigo do Local','Codigo do Local','@!'	,'',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(254) + Chr(65),'','','','N','','','','','','','','','','','','','N'})

aAdd( aSX3, {'B2D','01','B2D_FILIAL','C',FWSIZEFILIAL(),0,'Filial','','','Filial','','','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','S','N','V','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'B2D','02','B2D_SEQUEN','C',3,0,'Sequência','','','Sequência','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','03','B2D_CODGLO','C',3,0,'Cod Crit.','','','Codigo da Critica','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','A','R','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','04','B2D_DESGLO','C',120,0,'Descrição','','','Descrição da Critica','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','05','B2D_INFGLO','C',120,0,'Infor. Glosa','','','Informação da Glosa','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','V','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','06','B2D_OPEMOV','C',4,0,'Oper. Movto.','','','Operadora Movimento','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','','V','','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','07','B2D_ANOAUT','C',4,0,'Ano Autoriz.','','','Ano Autorização','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','','V','','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','08','B2D_MESAUT','C',2,0,'Mes Autoriz.','','','Mes Autorização','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','','V','','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','09','B2D_NUMAUT','C',8,0,'Num. Autor.','','','Numero da  Autorização','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','','V','','','','','','','','','','','1','N'} )

aAdd( aSX3, {'BD7','EZ','BD7_SALDO','N',9,0,'Saldo','Saldo','Saldo','Saldo','Saldo','Saldo','999999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','','','','','','','','','','','','','','','N'} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ B0Y
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAdd(aSX3,{	'B0Y',; 		// X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B0Y_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Filial',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Filial',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe a filial correspondente        ",;
			"                                       "})

aAdd(aSX3,{	'B0Y',; 		// X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B0Y_CAMPO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			10,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Campo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Campo',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Campo",;
			"                                       "})

aAdd(aSX3,{	'B0Y',; 		// X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B0Y_CHAVE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			50,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Chave',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Chave',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Chave",;
			"                                       "})

aAdd(aSX3,{	'B0Y',; 		// X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B0Y_PROXIM',;	// X3_CAMPO
			'C',;			// X3_TIPO
			20,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Proximo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Proximo',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Proximo",;
			"                                       "})

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_ANOPAG',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			"BCI->BCI_ANO",;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_MESPAG',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;			// X3_TITULO
			NIL,;			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			"BCI->BCI_MES",;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

SX3->(DbSetOrder(1))	
SX3->(MsSeek("BAU"))
cOrdBAU := "01"
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAU"
	cOrdBAU := SX3->X3_ORDEM
	SX3->(DbSkip())
Enddo
SX3->(DbSkip(-1))

cOrdBAU := soma1(cOrdBAU)
aAdd(aSX3,{	'BAU',; 		// X3_ARQUIVO 
			cOrdBAU,;			// X3_ORDEM
			'BAU_OBRPTO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Obr.Prot.?',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Obrigatorio Protocolo?',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			' ',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
		    "Informe se o numero do protocolo do Pre ",;
			" stador será obrigatorio para a Geração",;
			" do Pagamento Se 1= Sim ,será obrigato ",;
			" rio o prestador Gerar protocolo na Web  " ,;
			" para ser Gerado o Pagamento Se 2= Não   "  ,;
			" ,Não será obrigatorio Gerar protocolo    "  	})  


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Atualiza SX3                                                               
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ProcRegua( Len(aSX3) )                

dBSelectArea("SX3")

SX3->( DbGoTop() )
SX3->( DbSetOrder(2) )
cCampos := ""
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		
		lFound := SX3->( dbSeek(aSX3[i,3]) )
		
		If !lFound
			SX3->( RecLock("SX3",.T.) )
		Else
			SX3->( RecLock("SX3",.F.) )
		EndIf
		
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+' '
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		If !(Alltrim(aSX3[i,3]) $ "BGH_CODSEQ,BPI_CODSEQ,BFS_CODSEQ,BPI_SEQFIL,BF5_SEQFIL")
			cCampos += aSX3[i,3]+CHR(13)+CHR(10)
		Endif
		
		For j:=1 To Len(aSX3[i])
		
			// Nao troca a ordem do campo caso o campo ja exista. Para evitar de refazer a ordem se rodar o comp. mais de uma vez.
			If j == 2 .and. lFound
				loop
			Endif
			
			If j <= 42
				If aSX3[i,j] != NIL
					FieldPut(j ,aSX3[i,j])
				EndIf
			Else
				// Grava Help
				cHelp1 := Iif(Len(aSX3[i])>42,aSX3[i,43],"")
				cHelp2 := Iif(Len(aSX3[i])>43,aSX3[i,44],"")
				cHelp3 := Iif(Len(aSX3[i])>44,aSX3[i,45],"")
				cHelp4 := Iif(Len(aSX3[i])>45,aSX3[i,46],"")
				cHelp5 := Iif(Len(aSX3[i])>46,aSX3[i,47],"")
				cHelp6 := Iif(Len(aSX3[i])>47,aSX3[i,48],"")
				cCampo := aSX3[i,3]
				
				PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
										{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
										{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
			Endif
		Next j
		
		SX3->( dbCommit() )
		SX3->( MsUnLock() )
		IncProc(STR0044)  //"Atualizando Dicionário de Dados..."
	EndIf
next i

If lSX3
	cTexto := STR0045+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)  //"Foram alteradas as estruturas das seguintes tabelas : "
	cTexto += STR0046+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10)  //"Sendo criados/alterados os seguintes campos: "
EndIf

Return(cTexto)
/*/  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSRETSEQ  ³ Autor ³ Totvs				³ Data ³ 04.02.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Retorna sequencia do compatibilizador						³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/          
Static Function PLSRETSEQ(cAlias,cCampo,cSeq)
LOCAL cRet  := "00"
LOCAL aArea := GetArea()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se deve pegar o ultimo da tabela - posiciona no ultimo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ  
If Empty(cSeq)
	SX3->( dbSetOrder(1) )  
	SX3->( MsSeek( cAlias + "ZZ",.T.) )
	SX3->( DbSkip(-1) )                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ pega a ultima ordem da tabela
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ  
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == cAlias
		cRet := SX3->X3_ORDEM
	EndIf             
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Soma 1 ou retorna o posicionado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ  
SX3->( DbSetOrder(2) )
If  ! SX3->( MsSeek(cCampo) ) 
	If Empty(cSeq)
		cRet := Soma1(cRet,2)
	Else 
		cRet := Soma1(cSeq,2)
	EndIf	
Else
	cRet := SX3->X3_ORDEM
EndIf          

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ  
Return(cRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSXA  ³ Autor ³ MICROSIGA             ³ Data ³ 14/03/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios SXA              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraSXA()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}

AADD(aRegs,{"BCI","1","Dados Gerais                  ","                              ","                              ","S"})
AADD(aRegs,{"BCI","2","Sistema                         ","                              ","                              ","S"})

dbSelectArea("SXA")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SXA", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   EndIf
  Next
 MsUnlock()
Next i


RestArea(aArea)
Return('SXA : ' + cTexto  + CHR(13) + CHR(10))
                                                

Static Function CriaSX6()

Local aSX6   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''
              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX6 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}
             
aadd(aSX6, { space(len(SX6->X6_FIL)),;
			"MV_TISSDIR",;
			"C",;
			"Indica o path dos arquivos relacionados",;
			"",;
			"",;
			"ao fluxo TISS",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"\TISS\",;
			"\TISS\",;
			"\TISS\",;
			""})
                       

aadd(aSX6, { space(len(SX6->X6_FIL)),;
			"MV_PLSEGU",;
			"C",;
			"Indica se devem ser exibidas as guias",;
			"",;
			"",;
			"no portal para criar o protocolo",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"1",;
			"1",;
			"1",;
			""})

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLSRDAG",;
			"C",;
			"Indica o codigo da RDA Generica",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"999999",;
			"999999",;
			"999999",;
			""})

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_TISSVER",;
			"C",;
			"Versao do TISS que esta sendo usada",;
			"",;
			"",;
			"pela operadora",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"2.02.03",;
			"2.02.03",;
			"2.02.03",;
			""})

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLGSENW",;
			"L",;
			"Indica se deve ser gerada senha no",;
			"",;
			"",;
			"momento da autorizacao/liberacao",;
			"",;
			"",;
			"",;
			"",;
			"",;
			".T.",;
			".T.",;
			".T.",;
			""})

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PENDXML",;
			"C",;
			"Endereco que sera exibido no protocolo",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			""})

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PNOMXML",;
			"C",;
			"Nome da operadora que sera impresso",;
			"",;
			"",;
			"no protocolo",;
			"",;        
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			""})

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_POPEXML",;
			"C",;
			"Bairro,Cidade e Estado da operadora",;
			"",;
			"",;
			"no protocolo",;
			"",;        
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			""})

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PCEPXML",;
			"C",;
			"Complemento do endereco que sera impresso",;
			"",;
			"",;
			"no protocolo",;
			"",;        
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			""})

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLSGEIN",;
			"C",;
			"Grupo/Empresa no qual serao incluidos",;
			"",;
			"",;
			"os usuarios genericos que possam ser",;
			"",;        
			"",;
			"criados pelo importador XML",;
			"",;
			"",;
			"0001",;
			"0001",;
			"0001",;
			""})

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLSPLPE",;
			"C",;
			"Produto que sera incluido para",;
			"",;
			"",;
			"os usuarios genericos que possam ser",;
			"",;        
			"",;
			"criados pelo importador XML",;
			"",;
			"",;
			"0001",;
			"0001",;
			"0001",;
			""})
			
aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLSVRPE",;
			"C",;
			"Versao que sera incluido para",;
			"",;
			"",;
			"os usuarios genericos que possam ser",;
			"",;        
			"",;
			"criados pelo importador XML",;
			"",;
			"",;
			"001",;
			"001",;
			"001",;
			""})

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLSFCPE",;
			"C",;
			"Forma de cobranca que sera incluido para",;
			"",;
			"",;
			"os usuarios genericos que possam ser",;
			"",;        
			"",;
			"criados pelo importador XML",;
			"",;
			"",;
			"101",;
			"101",;
			"101",;
			""})

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLCDPXM",;
			"C",;
			"Tipo de tabela dos procedimentos generico",;
			"",;
			"",;
			"que possam ser criados pelo importador",;
			"",;        
			"",;
			"XML",;
			"",;
			"",;
			"01",;
			"01",;
			"01",;
			""})


aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLPSPXM",;
			"C",;
			"Codigo dos procedimentos genericos",;
			"",;
			"",;
			"que possam ser criados pelo importador",;
			"",;        
			"",;
			"XML",;
			"",;
			"",;
			"99999994",;
			"99999994",;
			"99999994",;
			""})
			
aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLNMUDF",;
			"L",;
			"Indica se NAO deve mudr a fase das guias",;
			"",;
			"",;
			"apos execucao da importacao XML",;
			"",;        
			"",;
			"",;
			"",;
			"",;
			".T.",;
			".T.",;
			".T.",;
			""})

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLLIARU",;
			"N",;
			"Quantidade de registros que devem",;
			"",;
			"",;
			"ser exibidos na tela de importacao",;
			"",;        
			"",;
			"XML",;
			"",;
			"",;
			"500",;
			"500",;
			"500",;
			""})      

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLSNAPL",;
			"C",;
			"Tipo de Participacao do tipo NAO",;
			"",;
			"",;
			"se aplica participação financeira",;
			"",;        
			"",;
			"",;
			"",;
			"",;
			"O",;
			"O",;
			"O",;
			""})      			

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_POGTISS",;
			"L",;
			"Indica se devem ser impressas",;
			"",;
			"",;
			"guias no padrao TISS pelo Portal ",;
			"",;        
			"",;
			"do prestador.",;
			"",;
			"",;
			".T.",;
			".T.",;
			".T.",;
			""})      			
			           
aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLSCPP1",;
			"C",;
			"Indica os campos do BD7 que devem",;
			"",;
			"",;
			"ser impressos no arquivo EXCEL",;
			"",;        
			"",;
			"enviado via email para o prestador",;
			"",;
			"",;
			"'BD7_CODRDA,BD7_NUMLOTE,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN,BD7_CODEMP,BD7_MATRIC,BD7_TIPREG,BD7_CODPAD,BD7_CODPRO'",;
			"'BD7_CODRDA,BD7_NUMLOTE,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN,BD7_CODEMP,BD7_MATRIC,BD7_TIPREG,BD7_CODPAD,BD7_CODPRO'",;
			"'BD7_CODRDA,BD7_NUMLOTE,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN,BD7_CODEMP,BD7_MATRIC,BD7_TIPREG,BD7_CODPAD,BD7_CODPRO'",;
			""})      			

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLSCPP2",;
			"C",;
			"Indica os campos do BD7 que devem",;
			"",;
			"",;
			"ser impressos no arquivo EXCEL",;
			"",;        
			"",;
			"enviado via email para o prestador",;
			"",;
			"",;
			"'BD7_NUMIMP,BD7_VLRPAG,BD7_CODUNM,BD7_DATPRO,BD7_TIPUSR,BD7_ITERC,BD7_TIPGUI,BD7_ANOPAG,BD7_MESPAG'",;
			"'BD7_NUMIMP,BD7_VLRPAG,BD7_CODUNM,BD7_DATPRO,BD7_TIPUSR,BD7_ITERC,BD7_TIPGUI,BD7_ANOPAG,BD7_MESPAG'",;
			"'BD7_NUMIMP,BD7_VLRPAG,BD7_CODUNM,BD7_DATPRO,BD7_TIPUSR,BD7_ITERC,BD7_TIPGUI,BD7_ANOPAG,BD7_MESPAG'",;
			""})      			

aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLSCPP3",;
			"C",;
			"Indica os campos do BD7 que devem",;
			"",;
			"",;
			"ser impressos no arquivo EXCEL",;
			"",;        
			"",;
			"enviado via email para o prestador",;
			"",;
			"",;
			" ",;
			" ",;
			" ",;
			""})      			
  
aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLSOBPT",;
			"C",;
			"Indica se será obrigatório a geração do ",;
			"",;
			"",;
			"protocolo na web .0 = nao obriga,1",;
			"",;        
			"",;
			",1 =obriga.Default 0",;
			"",;
			"",;
			"0",;
			"0",;
			"0",;
			""})      			
			
			
aadd(aSX6, {space(len(SX6->X6_FIL)),;
			"MV_PLEXAPR",;
			"C",;
			"Define a informao de busca na tela de geração de,",;
			"",;
			"",;
			" protocolo do portal 1=Autorização,",;
			"",;        
			"",;
			"  0=Senha Default 0",;
			"",;
			"",;
			"0",;
			"0",;
			"0",;
			""})      			
			
dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			IncProc(OemToAnsi(STR0032))
		EndIf
	EndIf
Next i

If lSX6
	cTexto := OemToAnsi(STR0033)+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSBD5BE4  ³ Autor ³ Alexander           ³ Data ³ 08.01.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Atualiza base do B0Y										  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSBD5BE4()
LOCAL cSql  := ""               
LOCAL cMsg	:= ""

if PLSALIASEXI("B0Y") 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³BD5
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	cSql := " SELECT BD5_CODOPE,BD5_CODLDP,BD5_CODPEG, MAX(BD5_NUMERO) AS MAIORNUMERO FROM " + RetSQLName('BD5')
	cSql += "  WHERE BD5_FILIAL = '" + xFilial('BD5') + "' "
	cSql += "    AND D_E_L_E_T_ = ' ' "
	cSql += " GROUP BY BD5_CODOPE,BD5_CODLDP,BD5_CODPEG "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³Executa query														   
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	OPEN QUERY cSql ALIAS "PLSBD5BE4"                         
	
	while !PLSBD5BE4->(eof())
	
		PLSB0YATU('BD5_NUMERO',PLSBD5BE4->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG),PLSBD5BE4->MAIORNUMERO)
		
	PLSBD5BE4->(dbSkip())
	endDo  
	
	CLOSE QUERY "PLSBD5BE4"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³BE4
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	cSql := " SELECT BE4_CODOPE,BE4_CODLDP,BE4_CODPEG, MAX(BE4_NUMERO) AS MAIORNUMERO FROM " + RetSQLName('BE4')
	cSql += "  WHERE BE4_FILIAL = '" + xFilial('BE4') + "' "
	cSql += "    AND D_E_L_E_T_ = ' ' "
	cSql += " GROUP BY BE4_CODOPE,BE4_CODLDP,BE4_CODPEG "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³Executa query														   
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	OPEN QUERY cSql ALIAS "PLSBD5BE4"                         
	
	while !PLSBD5BE4->(eof())
	
		PLSB0YATU('BE4_NUMERO',PLSBD5BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG),PLSBD5BE4->MAIORNUMERO)
		
	PLSBD5BE4->(dbSkip())
	endDo  
	
	CLOSE QUERY "PLSBD5BE4"
	
	cMsg := "Atualizado bd5 e be4"
endIf

return(cMsg)
