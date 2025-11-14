#INCLUDE "protheus.ch"
#INCLUDE "UPDGHPAD.ch"

#DEFINE X3_NAOUSADO 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ'
#DEFINE X3_USADO 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†'
//#DEFINE X3_RESERV 'ÄÄ'
#DEFINE X3_OBRIGAT 'ÉÄ'
#DEFINE X3_NAOOBRIGAT '˛¿'
STATIC cCodOpe := SPACE(4)
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ UPDPLSDO  ≥ Autor ≥ Tabosa		         ≥ Data ≥ 16.02.14 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ 															   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                                                      ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
User Function UPDPLSDO()
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Inicializa variaveis                                                       |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0   := {}
Local lOpen       := .F.

Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd
Private cCadastro := STR0001 //"Compatibilizador de Dicion·rios x Banco de dados"
Private cCompat   := "UPDPLSDO"
Private cChamado  := "TPWRMQ"
Private cRef      := "Recurso de Glosa TISS 3.X"
Private cRefB     := ""

Set Dele On

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Monta texto para janela de processamento                                   ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
AADD(aSays,STR0002) //"Esta rotina ir· efetuar a compatibilizaÁ„o dos dicion·rios e banco de dados,"
AADD(aSays,STR0003) //"e demais ajustes referentes a FNC abaixo:"
AADD(aSays, "   CHAMADO: " + cChamado) //"   CHAMADO: "
AADD(aSays,STR0004 + cRef) //"   ReferÍncia: "
AADD(aSays,Space(23) + cRefB) //"   ReferÍncia: "
AADD(aSays,STR0005) //"AtenÁ„o: efetuar backup dos dicion·rios e do banco de dados previamente "
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Monta botoes para janela de processamento                                  ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
AADD(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Exibe janela de processamento                                              ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Processa calculo                                                           ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {"Sim","N„o"}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.) //"Processando"###"Aguarde , processando preparaÁ„o dos arquivos"
	EndIf
EndIf
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Fim do programa                                                            |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Return()
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ProcATU   ≥ Autor ≥                       ≥ Data ≥  /  /    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao dos arquivos           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function ProcATU(lEnd,aRecnoSM0,lOpen)

Local cTexto    := ""
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local cCodigo	:= ""

PRIVATE _Filial

ProcRegua(1)
IncProc(STR0010) //"Verificando integridade dos dicion·rios...."
If Empty(cCodOpe)
	MsgStop("Informe uma operadora para processamento! O compatibilizador nao sera executado.")
    return
Endif

If lOpen

	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		dbSelectArea("SM0")
		dbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))

		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		EndIf

		lSel:=.T.
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		_Filial := aRecnoSM0[nI][5]+aRecnoSM0[nI][6]+space(len(aRecnoSM0[nI][7]))
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0025 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) //"Grupo Empresa: "

		ProcRegua(8)

		Begin Transaction

		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	    //≥Cria Tabela				      ≥
	  	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		IncProc("Atualizando Campos...")
		cTexto += PLSAtuSX2()
	    //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	    //≥Atualiza os dicion·rios        ≥
	  	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		IncProc("Atualizando Campos...")
		cTexto += PLSAtuSX3()
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	    //≥Atualiza as Consultas	      ≥
	  	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		//IncProc("Atualizando Consultas...")
		//cTexto += PLSAtuSXB()
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	    //≥Atualiza os Indices		      ≥
	  	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		IncProc("Atualizando Indices...")
		cTexto += PLSAtuSIX()
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	    //≥Atualiza os Helps de Campo     ≥
	  	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	   	IncProc("Atualizando Help de Campo...")
	    cTexto += PlsAtuHlp()

		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	    //≥Atualiza os dicion·rios        ≥
	  	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		IncProc("Atualizando BCQ...")
		cTexto += PLSAtuBCQ()

		IncProc("Atualizando Menu Portal")


		aCodigo := {}
		aMenu2  := {}
		
		AAdd( aMenu2, { "000008","      ","Recurso de Glosa"	,"Recurso de Glosa"	,"Recurso de Glosa"	,"000125"	,"PLSXFUN" ,"W_PPLRECGLO.APW",9 } )



		For nX := 1 To Len(aMenu2)

		    AI8->(DbSetORder(1))
		     nRecAI8 := 0

		     cSql3 := " SELECT MAX(AI8_CODMNU) MAX FROM "+RetSqlName("AI8")
			 cSql3 += " WHERE "
			 cSql3 += " D_E_L_E_T_ = ' ' "
			 PlsQuery(cSql3,'TrbAX1')

		    lFound := .F.
		    cSql := 'SELECT R_E_C_N_O_ REC FROM '+RetSqlName('AI8')
			cSql += " WHERE AI8_FILIAL = '"+xFilial('AI8')+"'"
			cSql += " AND AI8_PORTAL = '"+aMenu2[nX][1]+"'"
		    cSql += " AND AI8_ROTINA like '%"+aMenu2[nX][8]+"%'"
			cSql += " AND D_E_L_E_T_ = ' ' "
			PlsQuery(cSql,'TrbSql')
			If !TrbSql->(Eof()) .and. TrbSql->REC <> 0
				lFound := .T.
				nRecAI8 := TrbSql->REC
			Endif

			cSql2 := " SELECT AI8_CODMNU FROM "+RetSqlName("AI8")+""
			cSql2 += " WHERE "
			cSql2 += " AI8_PORTAL = '"+aMenu2[nX][1]+"' AND "
			cSql2 += " AI8_TEXTO LIKE '%Principal%' AND "
			cSql2 += " D_E_L_E_T_ = ' ' "
			PlsQuery(cSql2,'TrbAXX')

			If lFound
				AI8->(DbGoTo(nRecAI8))
			Endif
			AI8->(RecLock("AI8",!lFound))
			AI8->AI8_FILIAL := xFilial("AI8")
			AI8->AI8_PORTAL := aMenu2[nX][1]
			If !lFound
				AI8->AI8_CODMNU := strzero(VAL(TrbAX1->MAX)+1,6)
			Endif
			AI8->AI8_TEXTO  := aMenu2[nX][3]
			If AI8->(FieldPos("AI8_TEXTOS"))<>0
				AI8->AI8_TEXTOS := aMenu2[nX][5]
			EndIf
			If AI8->(FieldPos("AI8_TEXTOE"))<>0
				AI8->AI8_TEXTOE := aMenu2[nX][4]
			EndIf
			AI8->AI8_CODPAI := TrbAXX->AI8_CODMNU
			AI8->AI8_WEBSRV := aMenu2[nX][7]
			AI8->AI8_ROTINA := aMenu2[nX][8]

			If AI8->(FieldPos("AI8_ORDEM"))<>0
				AI8->AI8_ORDEM := aMenu2[nX][9]
			endif
			AI8->(MsUnLock())

			TrbSql->(DbCloseArea())
			TrbAXX->(DbCloseArea())
			TrbAX1->(DbCloseArea())
		Next
		
		End Transaction

		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0016 +"["+aArqUpd[nx]+"]") // Atualizacao Concluida
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0017, STR0019 + aArqUpd[nx] + STR0018 ,{STR0030},2)  //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cTexto += STR0019 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX

		IncProc("Atualizado layout de guias")
		//If !FindFunction('_xFAtuGAn')
			//MSgAlert('Atualize o programa PLSLOAD.PRW e execute novamente o compatibilizador.')
		//Else
			//cTexto += _xFAtuGAn(cCodOpe)
		//Endif

		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Atualiza os Campos Guia                 ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		//RpcSetType(2)
		//RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		dbSelectArea("SM0")
		dbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))

		If  MsgYesNo("Deseja carregar as configuraÁıes da Guia do Portal ?" + CHR(13)+CHR(10) +;
						"Os dados importados se referem ‡ vers„o 3.01.00 da TISS." + CHR(13)+CHR(10) +;
					   "Efetue um backup das tabelas B7A, B7B, B7C e BCL antes de continuar.","Compatibilizador") 
			IncProc( "Importando configuraÁıes do portal" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Helps de Campo"
			LoadGTISS()
		EndIf

		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
		
	Next nI

	If lOpen

		cTexto := STR0020 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao "

		If !lSel
			cTexto+= STR0026 //"N„o foram selecionadas nenhuma empresa para AtualizaÁ„o"
		EndIf
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)

		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0021 +" ["+cChamado+"]"+ STR0022  From 3,0 to 340,417 PIXEL //"   FNC: "###"   ReferÍncia: "
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER

	EndIf

EndIf

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥MyOpenSM0Ex≥ Autor ≥Sergio Silveira       ≥ Data ≥07/01/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Efetua a abertura do SM0 exclusivo                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao FIS                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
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
	Aviso( STR0017, STR0023, { "Ok" }, 2 ) //"Compatibilizador de Dicion·rios x Banco de dados"###"AtenÁ„o: N„o foi possÌvel abrir o arquivo de empresas!"###"Ok"
EndIf

Return( lOpen )


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ PLSAtuSX2∫ Autor ≥ Microsiga          ∫ Data ≥  22/06/09   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX2 - Arquivos      ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ PLSAtuSX2 -                                                ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function PLSAtuSX2()

Local aSX2      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local cAlias    := ''
Local cTexto    := 'Inicio da Atualizacao do SX2' + CRLF + CRLF
Local cPath     := ''
Local cEmpr     := ''

aEstrut := { 'X2_CHAVE', 'X2_PATH', 'X2_ARQUIVO', 'X2_NOME'  , 'X2_NOMESPA', 'X2_NOMEENG', ;
			 'X2_DELET', 'X2_MODO', 'X2_TTS'    , 'X2_ROTINA', 'X2_PYME'   , 'X2_UNICO'  }

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
			"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO",;
			"X2_DISPLAY","X2_SYSOBJ","X2_USROBJ"}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )	// X2_CHAVE

cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

AADD (aSX2,{'B4D',; 	   								// X2_ALIAS
			 '',;										// X2_PATH
			 'B4D'+Substr(RetSqlName("BA1"),4),;		// X2_ARQUIVO
			 'Cabecalho Recurso de Glosa' ,;		// X2_NOME
			 'Cabecalho Recurso de Glosa' ,;		// X2_NOMESPA
			 'Cabecalho Recurso de Glosa'  ,;		// X2_NOMEENG
			 '',;										// X2_ROTINA
			 'C',;										// X2_MODO
			 'E',;										// X2_MODOUN
			 'E',;										// X2_MODOEMP
			 0,;										// X2_DELET
			 '',;										// X2_TTS
			 'B4D_FILIAL+B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT',;//'B4D_FILIAL+B4D_OPEMOV+B4D_ANOAUT+B4D_MESAUT+B4D_NUMAUT',; // X2_UNICO
			 'N',;										// X2_PYME
			 33,;										// X2_MODULO
			 ''})										// X2_DISPLAY


AADD (aSX2,{'B4E',; 	   								// X2_ALIAS
			 '',;										// X2_PATH
			 'B4E'+Substr(RetSqlName("BA1"),4),;		// X2_ARQUIVO
			 'Itens Recurso de Glosa' ,;				// X2_NOME
			 'Itens Recurso de Glosa' ,;				// X2_NOMESPA
			 'Itens Recurso de Glosa' ,;				// X2_NOMEENG
			 '',;										// X2_ROTINA
			 'C',;										// X2_MODO
			 'E',;										// X2_MODOUN
			 'E',;										// X2_MODOEMP
			 0,;										// X2_DELET
			 '',;										// X2_TTS
			 'B4E_FILIAL+B4E_OPEMOV+B4E_ANOAUT+B4E_MESAUT+B4E_NUMAUT+B4E_SEQUEN',; // X2_UNICO
			 'N',;										// X2_PYME
			 33,;										// X2_MODULO
			 ''})										// X2_DISPLAY

AADD (aSX2,{'BVO',; 	   								// X2_ALIAS
			 '',;										// X2_PATH
			 'BVO'+Substr(RetSqlName("BA1"),4),;		// X2_ARQUIVO
			 'Hist. Recurso de Glosa' ,;				// X2_NOME
			 'Hist. Recurso de Glosa' ,;				// X2_NOMESPA
			 'Hist. Recurso de Glosa' ,;				// X2_NOMEENG
			 '',;										// X2_ROTINA
			 'C',;										// X2_MODO
			 'E',;										// X2_MODOUN
			 'E',;										// X2_MODOEMP
			 0,;										// X2_DELET
			 '',;										// X2_TTS
			 'BVO_FILIAL+BVO_OPEMOV+BVO_CODLDP+BVO_CODPEG+BVO_NUMAUT+BVO_SEQUEN+BVO_SEQREC',; // X2_UNICO
			 'N',;										// X2_PYME
			 33,;										// X2_MODULO
			 ''})										// X2_DISPLAY


dbSelectArea( 'SX2' )
SX2->(dbSetOrder( 1 ))

For nI := 1 To Len( aSX2 )
	If !Empty(aSX2[nI][1])
		If !SX2->( MsSeek(aSX2[nI,1]) )
			SX2->( RecLock("SX2",.T.) )
		Else
			SX2->( RecLock("SX2",.F.) )
		EndIf
		lSX2	:= .T.
		If !(aSX2[nI,1]$cAlias)
			cAlias += aSX2[nI,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX2[nI,1])
		EndIf
		For nJ:=1 To Len(aSX2[nI])
			If SX2->( FieldPos(aEstrut[nJ]) ) >0 .And. aSX2[nI,nJ] != NIL
				SX2->( FieldPut(FieldPos(aEstrut[nJ]),aSX2[nI,nJ]) )
			EndIf
		Next nJ
		SX2->( dbCommit() )
		SX2->( MsUnLock() )
		IncProc("Atualizando Dicion·rio de Dados..."+aSX2[nI,1]+")")
		ProcessMessage()
	EndIf

Next nI

If lSX2
	cTexto += "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
EndIf

cTexto += CRLF + 'Final da Atualizacao dos Dicion·rios de Tabelas' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥PLSAtuSX3 ≥ Autor ≥ Leonardo Candido      ≥ Data ≥16/02/2012≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function PLSAtuSX3()

Local aArea 		:= GetArea()
Local nI      		:= 0
Local nJ      		:= 0
Local aSX3  		:= {}
Local cTexto 		:= ""
//Local lInclui		:= .F.
Local cOrdemBAQ     := ""
Local cOrdemBAQ2    := ""
Local cOrdemBAU     := ""
Local cOrdem := '00'
Local lSX3			:= .F.
Local cAlias		:= ""
Local cCampos		:= ""
Local aHelpB0X2     := {}
Local aHelpB0X3     := {}
Local aHelpBAQ1     := {}
Local aHelpBAQ2     := {}
Local aHelpBAU      := {}


aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}


dbSelectArea("SX3")
SX3->(DbSetOrder(1))
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Cria B4D 		                                                              |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
SX3->(MsSeek("B4D"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B4D"
 cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
 cOrdem:= '01'
EndIf
AADD(aSX3,{	'B4D',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_FILIAL',;								   				// X3_CAMPO
			'C',;														// X3_TIPO
			FWSizeFilial() ,;							   				// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Filial',;													// X3_TITULO
			'Filial',;		   							   				// X3_TITSPA
			'Filial',;									   				// X3_TITENG
			'Filial do Sistema',;						   				// X3_DESCRIC
			'Filial do Sistema',;						   				// X3_DESCSPA
			'Filial do Sistema',;		   				   				// X3_DESCENG
			'@!',;										   				// X3_PICTURE
			'',;										   				// X3_VALID
			'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ',;							   			// X3_USADO
			'',;		   								   				// X3_RELACAO
			'',;										   				// X3_F3
			1,;															// X3_NIVEL
			"˛A",;										   				// X3_RESERV
			'',;										   				// X3_CHECK
			'',;		   								   				// X3_TRIGGER
			'',;		   												// X3_PROPRI
			'N',;										   				// X3_BROWSE
			'',;										   				// X3_VISUAL
			'',;		   								   				// X3_CONTEXT
			'',;		   								   				// X3_OBRIGAT
			'',;														// X3_VLDUSER
			'',;														// X3_CBOX
			'',;										   				// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;		   								   				// X3_PICTVAR
			'',;		   												// X3_WHEN
			'',;		   								   				// X3_INIBRW
			'033',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			''})		   								   				// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_SEQB4D',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			6,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Seq. Glosa',;		   										// X3_TITULO
			'Seq. Glosa',;												// X3_TITSPA
			'Seq. Glosa',;												// X3_TITENG
			'Seq. Glosa',;												// X3_DESCRIC
			'Seq. Glosa',;		   										// X3_DESCSPA
			'Seq. Glosa',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   		 											// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_OPEMOV',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Operadora',;		   										// X3_TITULO
			'Operadora',;												// X3_TITSPA
			'Operadora',;												// X3_TITENG
			'Operadora',;												// X3_DESCRIC
			'Operadora',;		   										// X3_DESCSPA
			'Operadora',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'If(Empty(M->B4D_OPEMOV),.T.,BA0->(ExistCpo("BA0",M->B4D_OPEMOV,1)))',;// X3_VALID
			X3_NAOUSADO,;		  											// X3_USADO
			'PlsintPad()',;		   									// X3_RELACAO
			'B89PLS',;													// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_ANOAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ano Autori',;		   										// X3_TITULO
			'Ano Autori',;												// X3_TITSPA
			'Ano Autori',;												// X3_TITENG
			'Ano Autori',;												// X3_DESCRIC
			'Ano Autori',;		   										// X3_DESCSPA
			'Ano Autori',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_MESAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Mes Autori',;		   										// X3_TITULO
			'Mes Autori',;												// X3_TITSPA
			'Mes Autori',;												// X3_TITENG
			'Mes Autori',;												// X3_DESCRIC
			'Mes Autori',;		   										// X3_DESCSPA
			'Mes Autori',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_NUMAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro Autori',;		   										// X3_TITULO
			'Nro Autori',;												// X3_TITSPA
			'Nro Autori',;												// X3_TITENG
			'Nro Autori',;												// X3_DESCRIC
			'Nro Autori',;		   										// X3_DESCSPA
			'Nro Autori',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
			'B4D'																	, ; //X3_ARQUIVO
			cOrdem																	, ; //X3_ORDEM
			'B4D_CODLDP'															, ; //X3_CAMPO
			'C'																		, ; //X3_TIPO
			4																		, ; //X3_TAMANHO
			0																		, ; //X3_DECIMAL
			'Local Digit'															, ; //X3_TITULO
			'Local Digit'															, ; //X3_TITSPA
			'Local Digit'															, ; //X3_TITENG
			'Codigo Local de Digitacao'											, ; //X3_DESCRIC
			'Codigo Local de Digitacao'											, ; //X3_DESCSPA
			'Codigo Local de Digitacao'											, ; //X3_DESCENG
			''																		, ; //X3_PICTURE
			''																		, ; //X3_VALID
			X3_NAOUSADO															, ; //X3_USADO
			''																		, ; //X3_RELACAO
			''																		, ; //X3_F3
			0																		, ; //X3_NIVEL
			Chr(254) + Chr(192)														, ; //X3_RESERV
			''																		, ; //X3_CHECK
			''																		, ; //X3_TRIGGER
			'S'																		, ; //X3_PROPRI
			'N'																		, ; //X3_BROWSE
			'V'																		, ; //X3_VISUAL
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
			''																		, ; //X3_FOLDER
			''																		} ) //X3_PYME


cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
			'B4D'																	, ; //X3_ARQUIVO
			cOrdem																	, ; //X3_ORDEM
			'B4D_ORIMOV'															, ; //X3_CAMPO
			'C'																		, ; //X3_TIPO
			1																		, ; //X3_TAMANHO
			0																		, ; //X3_DECIMAL
			'Origem Movto'															, ; //X3_TITULO
			'Origen Movim'															, ; //X3_TITSPA
			'Transact.Or.'															, ; //X3_TITENG
			'Origem do Movimento'													, ; //X3_DESCRIC
			'Origen del Movimiento'													, ; //X3_DESCSPA
			'Origin of Transaction'													, ; //X3_DESCENG
			'@!'																	, ; //X3_PICTURE
			''																		, ; //X3_VALID
			X3_NAOUSADO															, ; //X3_USADO
			''																		, ; //X3_RELACAO
			''																		, ; //X3_F3
			1																		, ; //X3_NIVEL
			Chr(254) + Chr(192)														, ; //X3_RESERV
			''																		, ; //X3_CHECK
			''																		, ; //X3_TRIGGER
			''																		, ; //X3_PROPRI
			''																		, ; //X3_BROWSE
			'V'																		, ; //X3_VISUAL
			''																		, ; //X3_CONTEXT
			''																		, ; //X3_OBRIGAT
			''																		, ; //X3_VLDUSER
			'1=Guias de Consultas/Servicos;2=Guia de Internacao;3=Outros'			, ; //X3_CBOX
			'1=Form de Consultas/Servicios;2=Form de Internacion;3=Otros'			, ; //X3_CBOXSPA
			'1=Service/Appointment Forms;2=Hospitalization Form;3=Others'			, ; //X3_CBOXENG
			''																		, ; //X3_PICTVAR
			''																		, ; //X3_WHEN
			''																		, ; //X3_INIBRW
			''																		, ; //X3_GRPSXG
			'5'																		, ; //X3_FOLDER
			'S'																		} ) //X3_PYME


cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
			'B4D'																	, ; //X3_ARQUIVO
			cOrdem																	, ; //X3_ORDEM
			'B4D_CODPEG'															, ; //X3_CAMPO
			'C'																		, ; //X3_TIPO
			8																		, ; //X3_TAMANHO
			0																		, ; //X3_DECIMAL
			'PEG'																	, ; //X3_TITULO
			'PEG'																	, ; //X3_TITSPA
			'PEG'																	, ; //X3_TITENG
			'Codigo da PEG'															, ; //X3_DESCRIC
			'Codigo da PEG'															, ; //X3_DESCSPA
			'Codigo da PEG'															, ; //X3_DESCENG
			'@!'																	, ; //X3_PICTURE
			''																		, ; //X3_VALID
			X3_NAOUSADO															, ; //X3_USADO
			''																		, ; //X3_RELACAO
			''																		, ; //X3_F3
			0																		, ; //X3_NIVEL
			Chr(254) + Chr(192)														, ; //X3_RESERV
			''																		, ; //X3_CHECK
			''																		, ; //X3_TRIGGER
			'S'																		, ; //X3_PROPRI
			'S'																		, ; //X3_BROWSE
			'V'																		, ; //X3_VISUAL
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
			''																		, ; //X3_FOLDER
			''																		} ) //X3_PYME

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_STATUS',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Status',;		   											// X3_TITULO
			'Status',;													// X3_TITSPA
			'Status',;													// X3_TITENG
			'Status',;													// X3_DESCRIC
			'Status',;		   											// X3_DESCSPA
			'Status',;		   											// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'"0"',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER			
			'0=Sem rec de glosa;1=Rec Glosa Protocolado;2=Rec Glosa Em Analise;3=Rec Glosa Autorizado;4=Rec Glosa Negado;5=Aut Parcial',;
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'X3COMBO("B4D_STATUS",B4D->B4D_STATUS)',;				// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_GUIREF',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			18,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro.Gui.Ref',;		   									// X3_TITULO
			'Nro.Gui.Ref',;											// X3_TITSPA
			'Nro.Gui.Ref',;											// X3_TITENG
			'N˙mero da Guia Referenciada',;							// X3_DESCRIC
			'N˙mero da Guia Referenciada',;		   					// X3_DESCSPA
			'N˙mero da Guia Referenciada',;		   					// X3_DESCENG
			'@R !!!!.!!.!!!!!!!!!!!!',;								// X3_PICTURE
			'If(Empty(M->B4D_GUIREF),.T.,PLA09ALIB(M->B4D_GUIREF))',;// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

aAdd( aSX3, { ;
	'B4D'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'B4D_TIPGUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo de Guia'														, ; //X3_TITULO
	'Tipo de Guia'														, ; //X3_TITSPA
	'Tipo de Guia'														, ; //X3_TITENG
	'Tipo de Guia'														, ; //X3_DESCRIC
	'Tipo de Guia'														, ; //X3_DESCSPA
	'Tipo de Guia'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	X3_NAOOBRIGAT															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_DATSOL',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Data Sol.',;		   										// X3_TITULO
			'Data Sol.',;												// X3_TITSPA
			'Data Sol.',;												// X3_TITENG
			'Data SolicitaÁ„o',;										// X3_DESCRIC
			'Data SolicitaÁ„o',;		   								// X3_DESCSPA
			'Data SolicitaÁ„o',;		   								// X3_DESCENG
			'@D',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'dDataBase',;		   										// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'!EMPTY(M->B4D_GLOPRT) .AND. M->B4D_STATUS $ " ,0,4"',;	// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_USUARI',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			17,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Matricula',;		   										// X3_TITULO
			'Matricula',;												// X3_TITSPA
			'Matricula',;												// X3_TITENG
			'Matricula',;												// X3_DESCRIC
			'Matricula',;		   										// X3_DESCSPA
			'Matricula',;		   										// X3_DESCENG
			'@R !!!!.!!!!.!!!!!!.!!-!',;								// X3_PICTURE
			'PLA09AUSU()',;											// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'If(Inclui,"",B4D->(B4D_OPEUSR+B4D_CODEMP+B4D_MATRIC+B4D_TIPREG+B4D_DIGITO))',;// X3_RELACAO
			'BY2PLS',;													// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'B4D->(B4D_OPEUSR+B4D_CODEMP+B4D_MATRIC+B4D_TIPREG+B4D_DIGITO)',;// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_OPEUSR',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Operadora',;		   										// X3_TITULO
			'Operadora',;												// X3_TITSPA
			'Operadora',;												// X3_TITENG
			'Operadora',;												// X3_DESCRIC
			'Operadora',;		   										// X3_DESCSPA
			'Operadora',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP



cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_CODEMP',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Empresa',;		   										// X3_TITULO
			'Empresa',;												// X3_TITSPA
			'Empresa',;												// X3_TITENG
			'Empresa',;												// X3_DESCRIC
			'Empresa',;		   										// X3_DESCSPA
			'Empresa',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_CONEMP',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			12,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Contrato',;		   										// X3_TITULO
			'Contrato',;												// X3_TITSPA
			'Contrato',;												// X3_TITENG
			'Contrato',;												// X3_DESCRIC
			'Contrato',;		   										// X3_DESCSPA
			'Contrato',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_SUBCON',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			9,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Subcontrato',;		   									// X3_TITULO
			'Subcontrato',;											// X3_TITSPA
			'Subcontrato',;											// X3_TITENG
			'Subcontrato',;											// X3_DESCRIC
			'Subcontrato',;		   									// X3_DESCSPA
			'Subcontrato',;		   									// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_VERCON',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Versao Cont.',;		   									// X3_TITULO
			'Versao Cont.',;											// X3_TITSPA
			'Versao Cont.',;											// X3_TITENG
			'Versao Cont.',;											// X3_DESCRIC
			'Versao Cont.',;		   									// X3_DESCSPA
			'Versao Cont.',;		   									// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_VERSUB',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ver.Sub.Con.',;		   									// X3_TITULO
			'Ver.Sub.Con.',;											// X3_TITSPA
			'Ver.Sub.Con.',;											// X3_TITENG
			'Ver.Sub.Con.',;											// X3_DESCRIC
			'Ver.Sub.Con.',;		   									// X3_DESCSPA
			'Ver.Sub.Con.',;		   									// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_MATRIC',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			6,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Matricula',;		   										// X3_TITULO
			'Matricula',;												// X3_TITSPA
			'Matricula',;												// X3_TITENG
			'Matricula',;												// X3_DESCRIC
			'Matricula',;		   										// X3_DESCSPA
			'Matricula',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;			  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_TIPREG',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Tipo Reg.',;		   										// X3_TITULO
			'Tipo Reg.',;												// X3_TITSPA
			'Tipo Reg.',;												// X3_TITENG
			'Tipo Reg.',;												// X3_DESCRIC
			'Tipo Reg.',;		   										// X3_DESCSPA
			'Tipo Reg.',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_DIGITO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Digito',;		   											// X3_TITULO // //'Filial'
			'Digito',;													// X3_TITSPA //'Filial'
			'Digito',;													// X3_TITENG //'Filial'
			'Digito',;													// X3_DESCRIC // //'Filial do Sistema'
			'Digito',;		   											// X3_DESCSPA //'Filial do Sistema'
			'Digito',;		   											// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_NOMUSR',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			70,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nome Usr.',;		   										// X3_TITULO
			'Nome Usr.',;												// X3_TITSPA
			'Nome Usr.',;												// X3_TITENG
			'Nome Usr.',;												// X3_DESCRIC
			'Nome Usr.',;		   										// X3_DESCSPA
			'Nome Usr.',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

//inicio do cadastro dos campos da guia de Recurso de Glosa os procedimentos ou item assistencial est„o na B4E
cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_REGANS',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			6,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Reg Ans',;		   										// X3_TITULO
			'Reg Ans',;												// X3_TITSPA
			'Reg Ans',;												// X3_TITENG
			'Registro ANS',;											// X3_DESCRIC
			'Registro ANS',;		   									// X3_DESCSPA
			'Registro ANS',;		   									// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'Posicione("BA0",1,xFilial("B4A")+M->B4D_OPEMOV,"BA0_SUSEP")',;	// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

/*cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_GUIOPE',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro.Guia.Prest',;		   								// X3_TITULO
			'Nro.Guia.Prest',;										// X3_TITSPA
			'Nro.Guia.Prest',;										// X3_TITENG
			'Nro da guia no prestador',;								// X3_DESCRIC
			'Nro da guia no prestador',;								// X3_DESCSPA
			'Nro da guia no prestador',;								// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP
*/
cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	 	  											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_NOMOPE',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			60,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nome Oper.',;		   										// X3_TITULO
			'Nome Oper.',;												// X3_TITSPA
			'Nome Oper.',;												// X3_TITENG
			'Nome da Operadora',;										// X3_DESCRIC
			'Nome da Operadora',;	   									// X3_DESCSPA
			'Nome da Operadora',;	   									// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;	// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_OBJREC',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Obj Recurso',;   											// X3_TITULO
			'Obj Recurso',;											// X3_TITSPA
			'Obj Recurso',;											// X3_TITENG
			'Objeto do Recurso',;										// X3_DESCRIC
			'Objeto do Recurso',;		   								// X3_DESCSPA
			'Objeto do Recurso',;		   								// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1=Protocolo;2=Guia',;									// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_NGLOPE',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			20,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro.Gui.Oper.',;   										// X3_TITULO
			'Nro.Gui.Oper.',;											// X3_TITSPA
			'Nro.Gui.Oper.',;											// X3_TITENG
			'Nro Guia do Recurso Glosa da Operadora',;				// X3_DESCRIC
			'Nro Guia do Recurso Glosa da Operadora',;				// X3_DESCSPA
			'Nro Guia do Recurso Glosa da Operadora',;				// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_CODRDA',;		   									// X3_CAMPO
			'C',;														// X3_TIPO
			6,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cod. Ope.',;   											// X3_TITULO
			'Cod. Ope.',;												// X3_TITSPA
			'Cod. Ope.',;												// X3_TITENG
			'Codigo na Operadora',;									// X3_DESCRIC
			'Codigo na Operadora',;									// X3_DESCSPA
			'Codigo na Operadora',;									// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_NOMCON',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			70,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nome Contr.',;   											// X3_TITULO
			'Nome Contr.',;											// X3_TITSPA
			'Nome Contr.',;											// X3_TITENG
			'Nome do Contratado',;									// X3_DESCRIC
			'Nome do Contratado',;									// X3_DESCSPA
			'Nome do Contratado',;									// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_OPELOT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ope. Lote',;   											// X3_TITULO
			'Ope. Lote',;												// X3_TITSPA
			'Ope. Lote',;												// X3_TITENG
			'Operadora do Lote',;										// X3_DESCRIC
			'Operadora Lote',;										// X3_DESCSPA
			'Operadora Lote',;										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP
			
			
cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_NUMLOT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			12,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Num. Lote',;   											// X3_TITULO
			'Num. Lote',;												// X3_TITSPA
			'Num. Lote',;												// X3_TITENG
			'Numero do Lote',;										// X3_DESCRIC
			'Numero do Lote',;										// X3_DESCSPA
			'Numero do Lote',;										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_GLOPRT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cod.Glo.Prot.',;   										// X3_TITULO
			'Cod.Glo.Prot.',;											// X3_TITSPA
			'Cod.Glo.Prot.',;											// X3_TITENG
			'Codigo da Glosa do Protocolo',;						// X3_DESCRIC
			'Codigo da Glosa do Protocolo',;						// X3_DESCSPA
			'Codigo da Glosa do Protocolo',;						// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_JUSPRO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			150,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Justif. Protoclo',;   									// X3_TITULO
			'Justif. Protoclo',;										// X3_TITSPA
			'Justif. Protoclo',;										// X3_TITENG
			'Justificativa Glosa Integral Protocolo',;				// X3_DESCRIC
			'Justificativa Glosa Integral Protocolo',;				// X3_DESCSPA
			'Justificativa Glosa Integral Protocolo',;				// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'!EMPTY(M->B4D_GLOPRT) .AND. M->B4D_STATUS $ " ,0,4"',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_ACAPRO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Prot. Acatado',;   												// X3_TITULO
			'Prot. Acatado',;												// X3_TITSPA
			'Prot. Acatado',;												// X3_TITENG
			'Protocolo Acatado',;												// X3_DESCRIC
			'Protocolo Acatado',;												// X3_DESCSPA
			'Protocolo Acatado',;												// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'N=N„o;S=Sim',;											// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'M->B4D_OBJREC == "1" .AND. M->B4D_STATUS $ "1,2"',;	// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_GUIPRE',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			20,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nr.Guia Prest.',;   										// X3_TITULO
			'Nr.Guia Prest.',;										// X3_TITSPA
			'NR.Guia Prest.',;										// X3_TITENG
			'Numero da Guia no Prestador',;							// X3_DESCRIC
			'Numero da Guia no Prestador',;							// X3_DESCSPA
			'Numero da Guia no Prestador',;							// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_ATROPE',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			20,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nr.Guia Oper',;		   									// X3_TITULO
			'Nr.Guia Oper',;											// X3_TITSPA
			'Nr.Guia Oper',;											// X3_TITENG
			'Numero da Guia Atrib. pela Operadora',;							// X3_DESCRIC
			'Numero da Guia Atrib. pela Operadora',;		   					// X3_DESCSPA
			'Numero da Guia Atrib. pela Operadora',;		   					// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_SENHA',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			20,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Senha',;			   										// X3_TITULO
			'Senha',;													// X3_TITSPA
			'Senha',;													// X3_TITENG
			'Senha',;													// X3_DESCRIC
			'Senha',;		   											// X3_DESCSPA
			'Senha',;		   											// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_GLOGUI',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cod.Glo.Guia',;											// X3_TITULO
			'Cod.Glo.Guia',;											// X3_TITSPA
			'Cod.Glo.Guia',;											// X3_TITENG
			'Codigo da Glosa da Guia',;								// X3_DESCRIC
			'Codigo da Glosa da Guia',;								// X3_DESCSPA
			'Codigo da Glosa da Guia',;								// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_JUSGUI',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			250,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Justif. Guia',;   										// X3_TITULO
			'Justif. Guia',;											// X3_TITSPA
			'Justif. Guia',;											// X3_TITENG
			'Justificativa Glosa Integral da Guia',;				// X3_DESCRIC
			'Justificativa Glosa Integral da Guia',;				// X3_DESCSPA
			'Justificativa Glosa Integral da Guia',;				// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'!EMPTY(M->B4D_GLOGUI) .AND. M->B4D_STATUS $ " ,0,4"',;	// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_ACAGUI',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Guia Acatado',;   										// X3_TITULO
			'Guia Acatado',;											// X3_TITSPA
			'Guia Acatado',;											// X3_TITENG
			'Guia Acatado',;											// X3_DESCRIC
			'Guia Acatado',;											// X3_DESCSPA
			'Guia Acatado',;											// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'N=N„o;S=Sim',;											// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'M->B4D_OBJREC <> "1" .AND. M->B4D_STATUS $ "1,2"',;	// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_DESGLO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			200,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Descr. Glosa',;   										// X3_TITULO
			'Descr. Glosa',;											// X3_TITSPA
			'Descr. Glosa',;											// X3_TITENG
			'DescriÁ„o da Glosa',;				// X3_DESCRIC
			'DescriÁ„o da Glosa',;				// X3_DESCSPA
			'DescriÁ„o da Glosa',;				// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;	// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_GLOPLS',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cod.Glo.Pls',;											// X3_TITULO
			'Cod.Glo.Pls',;											// X3_TITSPA
			'Cod.Glo.Pls',;											// X3_TITENG
			'Codigo da Glosa Interno',;								// X3_DESCRIC
			'Codigo da Glosa Interno',;								// X3_DESCSPA
			'Codigo da Glosa Interno',;								// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_TOTREC',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;														// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Tot. Recur.',;											// X3_TITULO
			'Tot. Recur.',;											// X3_TITSPA
			'Tot. Recur.',;											// X3_TITENG
			'Vlr Total Recursado',;									// X3_DESCRIC
			'Vlr Total Recursado',;		   							// X3_DESCSPA
			'Vlr Total Recursado',;		   							// X3_DESCENG
			'@E 999,999,999.99',;										// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_TOTACA',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;														// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Tot. Acat.',;											// X3_TITULO
			'Tot. Acat.',;											// X3_TITSPA
			'Tot. Acat.',;											// X3_TITENG
			'Vlr Total Acatado',;									// X3_DESCRIC
			'Vlr Total Acatado',;		   							// X3_DESCSPA
			'Vlr Total Acatado',;		   							// X3_DESCENG
			'@E 999,999,999.99',;										// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	  											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_DATREC',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Dt. Recur.',;		   										// X3_TITULO
			'Dt. Recur.',;												// X3_TITSPA
			'Dt. Recur.',;												// X3_TITENG
			'Data do Recurso',;										// X3_DESCRIC
			'Data do Recurso',;		   								// X3_DESCSPA
			'Data do Recurso',;		   								// X3_DESCENG
			'@D',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		 		  										// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'M->B4D_STATUS $ " ,0,4"',;	// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_VLRGLO',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;														// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Valor Glosado',;											// X3_TITULO
			'Valor Glosado',;											// X3_TITSPA
			'Valor Glosado',;											// X3_TITENG
			'Vlr Total Glosado',;									// X3_DESCRIC
			'Vlr Total Glosado',;		   							// X3_DESCSPA
			'Vlr Total Glosado',;		   							// X3_DESCENG
			'@E 999,999,999.99',;										// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})
			
cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_SEQREC',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Seq. Glosa',;		   										// X3_TITULO
			'Seq. Glosa',;												// X3_TITSPA
			'Seq. Glosa',;												// X3_TITENG
			'Seq. Glosa',;												// X3_DESCRIC
			'Seq. Glosa',;		   										// X3_DESCSPA
			'Seq. Glosa',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4D',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4D_QTDIRP',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			3,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Qtd.Rec.Port',;											// X3_TITULO
			'Qtd.Rec.Port',;											// X3_TITSPA
			'Qtd.Rec.Port',;											// X3_TITENG
			'Qtd.Rec.Incluidos Portal',;									// X3_DESCRIC
			'Qtd.Rec.Incluidos Portal',;		   							// X3_DESCSPA
			'Qtd.Rec.Incluidos Portal',;		   							// X3_DESCENG
			'999',;										// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Cria B4E                                                               |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
SX3->(MsSeek("B4E"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B4E"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_FILIAL',;								   				// X3_CAMPO
			'C',;														// X3_TIPO
			FWSizeFilial() ,;							   				// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Filial',;													// X3_TITULO
			'Filial',;		   							   				// X3_TITSPA
			'Filial',;									   				// X3_TITENG
			'Filial do Sistema',;						   				// X3_DESCRIC
			'Filial do Sistema',;						   				// X3_DESCSPA
			'Filial do Sistema',;		   				   				// X3_DESCENG
			'@!',;										   				// X3_PICTURE
			'',;										   				// X3_VALID
			'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ',;							   			// X3_USADO
			'',;		   								   				// X3_RELACAO
			'',;										   				// X3_F3
			1,;															// X3_NIVEL
			"˛A",;										   				// X3_RESERV
			'',;										   				// X3_CHECK
			'',;		   								   				// X3_TRIGGER
			'',;		   												// X3_PROPRI
			'N',;										   				// X3_BROWSE
			'',;										   				// X3_VISUAL
			'',;		   								   				// X3_CONTEXT
			'',;		   								   				// X3_OBRIGAT
			'',;														// X3_VLDUSER
			'',;														// X3_CBOX
			'',;										   				// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;		   								   				// X3_PICTVAR
			'',;		   												// X3_WHEN
			'',;		   								   				// X3_INIBRW
			'033',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			''})		   								   				// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_SEQB4D',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			6,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Seq. Glosa',;		   										// X3_TITULO
			'Seq. Glosa',;												// X3_TITSPA
			'Seq. Glosa',;												// X3_TITENG
			'Seq. Glosa',;												// X3_DESCRIC
			'Seq. Glosa',;		   										// X3_DESCSPA
			'Seq. Glosa',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,; 											// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_OPEMOV',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Operadora',;		   										// X3_TITULO
			'Operadora',;												// X3_TITSPA
			'Operadora',;												// X3_TITENG
			'Operadora',;												// X3_DESCRIC
			'Operadora',;		   										// X3_DESCSPA
			'Operadora',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'If(Empty(M->B4E_OPEMOV),.T.,BA0->(ExistCpo("BA0",M->B4E_OPEMOV,1)))',;// X3_VALID
			X3_NAOUSADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'B89PLS',;													// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   									// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP



cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_ANOAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ano Autori',;		   										// X3_TITULO
			'Ano Autori',;												// X3_TITSPA
			'Ano Autori',;												// X3_TITENG
			'Ano Autori',;												// X3_DESCRIC
			'Ano Autori',;		   										// X3_DESCSPA
			'Ano Autori',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_MESAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Mes Autori',;		   										// X3_TITULO
			'Mes Autori',;												// X3_TITSPA
			'Mes Autori',;												// X3_TITENG
			'Mes Autori',;												// X3_DESCRIC
			'Mes Autori',;		   										// X3_DESCSPA
			'Mes Autori',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP




cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
			'B4E'																	, ; //X3_ARQUIVO
			cOrdem																	, ; //X3_ORDEM
			'B4E_CODLDP'															, ; //X3_CAMPO
			'C'																		, ; //X3_TIPO
			4																		, ; //X3_TAMANHO
			0																		, ; //X3_DECIMAL
			'Local Digit'															, ; //X3_TITULO
			'Local Digit'															, ; //X3_TITSPA
			'Local Digit'															, ; //X3_TITENG
			'Codigo Local de Digitacao'											, ; //X3_DESCRIC
			'Codigo Local de Digitacao'											, ; //X3_DESCSPA
			'Codigo Local de Digitacao'											, ; //X3_DESCENG
			''																	, ; //X3_PICTURE
			''																		, ; //X3_VALID
			X3_NAOUSADO															, ; //X3_USADO
			''																		, ; //X3_RELACAO
			''																		, ; //X3_F3
			0																		, ; //X3_NIVEL
			X3_NAOOBRIGAT															, ; //X3_RESERV
			''																		, ; //X3_CHECK
			''																		, ; //X3_TRIGGER
			'U'																		, ; //X3_PROPRI
			'S'																		, ; //X3_BROWSE
			'V'																		, ; //X3_VISUAL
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
			''																		, ; //X3_FOLDER
			''																		} ) //X3_PYME


cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
			'B4E'																	, ; //X3_ARQUIVO
			cOrdem																	, ; //X3_ORDEM
			'B4E_ORIMOV'															, ; //X3_CAMPO
			'C'																		, ; //X3_TIPO
			1																		, ; //X3_TAMANHO
			0																		, ; //X3_DECIMAL
			'Origem Movto'															, ; //X3_TITULO
			'Origen Movim'															, ; //X3_TITSPA
			'Transact.Or.'															, ; //X3_TITENG
			'Origem do Movimento'													, ; //X3_DESCRIC
			'Origen del Movimiento'													, ; //X3_DESCSPA
			'Origin of Transaction'													, ; //X3_DESCENG
			'@!'																	, ; //X3_PICTURE
			''																		, ; //X3_VALID
			X3_NAOUSADO															, ; //X3_USADO
			''																		, ; //X3_RELACAO
			''																		, ; //X3_F3
			1																		, ; //X3_NIVEL
			X3_NAOOBRIGAT															, ; //X3_RESERV
			''																		, ; //X3_CHECK
			''																		, ; //X3_TRIGGER
			''																		, ; //X3_PROPRI
			''																		, ; //X3_BROWSE
			'V'																		, ; //X3_VISUAL
			''																		, ; //X3_CONTEXT
			''																		, ; //X3_OBRIGAT
			''																		, ; //X3_VLDUSER
			'1=Guias de Consultas/Servicos;2=Guia de Internacao;3=Outros'			, ; //X3_CBOX
			'1=Form de Consultas/Servicios;2=Form de Internacion;3=Otros'			, ; //X3_CBOXSPA
			'1=Service/Appointment Forms;2=Hospitalization Form;3=Others'			, ; //X3_CBOXENG
			''																		, ; //X3_PICTVAR
			''																		, ; //X3_WHEN
			''																		, ; //X3_INIBRW
			''																		, ; //X3_GRPSXG
			'5'																		, ; //X3_FOLDER
			'S'																		} ) //X3_PYME


cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
			'B4E'																	, ; //X3_ARQUIVO
			cOrdem																	, ; //X3_ORDEM
			'B4E_CODPEG'															, ; //X3_CAMPO
			'C'																		, ; //X3_TIPO
			8																		, ; //X3_TAMANHO
			0																		, ; //X3_DECIMAL
			'PEG'																	, ; //X3_TITULO
			'PEG'																	, ; //X3_TITSPA
			'PEG'																	, ; //X3_TITENG
			'Codigo da PEG'															, ; //X3_DESCRIC
			'Codigo da PEG'															, ; //X3_DESCSPA
			'Codigo da PEG'															, ; //X3_DESCENG
			'@!'																	, ; //X3_PICTURE
			''																		, ; //X3_VALID
			X3_NAOUSADO															, ; //X3_USADO
			''																		, ; //X3_RELACAO
			''																		, ; //X3_F3
			0																		, ; //X3_NIVEL
			X3_NAOOBRIGAT															, ; //X3_RESERV
			''																		, ; //X3_CHECK
			''																		, ; //X3_TRIGGER
			'U'																		, ; //X3_PROPRI
			'S'																		, ; //X3_BROWSE
			'V'																		, ; //X3_VISUAL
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
			''																		, ; //X3_FOLDER
			''																		} ) //X3_PYME



cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_NUMAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro Autori',;		   										// X3_TITULO
			'Nro Autori',;												// X3_TITSPA
			'Nro Autori',;												// X3_TITENG
			'Nro Autori',;												// X3_DESCRIC
			'Nro Autori',;		   										// X3_DESCSPA
			'Nro Autori',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_SEQUEN',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Seq. Des.',;		   											// X3_TITULO
			'Seq. Des.',;													// X3_TITSPA
			'Seq. Des.',;													// X3_TITENG
			'Sequencial',;												// X3_DESCRIC
			'Sequencial',;		   										// X3_DESCSPA
			'Sequencial',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'PLSA09BSEQ()',;											// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

aAdd( aSX3, { ;
	'B4E'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'B4E_TIPGUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo de Guia'														, ; //X3_TITULO
	'Tipo de Guia'														, ; //X3_TITSPA
	'Tipo de Guia'														, ; //X3_TITENG
	'Tipo de Guia'														, ; //X3_DESCRIC
	'Tipo de Guia'														, ; //X3_DESCSPA
	'Tipo de Guia'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	X3_NAOOBRIGAT															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_DATPRO',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Dt. Reali.',;		   										// X3_TITULO
			'Dt. Reali',;												// X3_TITSPA
			'Dt. Reali',;												// X3_TITENG
			'Data de RealizaÁ„o',;									// X3_DESCRIC
			'Data de RealizaÁ„o',;									// X3_DESCSPA
			'Data de RealizaÁ„o',; 									// X3_DESCENG
			'@D',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;			  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_DATFIN',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Dt. Final',;		   										// X3_TITULO
			'Dt. Final',;												// X3_TITSPA
			'Dt. Final',;												// X3_TITENG
			'Data Final do Periodo',;								// X3_DESCRIC
			'Data Final do Periodo',;								// X3_DESCSPA
			'Data Final do Periodo',; 								// X3_DESCENG
			'@D',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;			  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_CODPAD',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Tp.Pad.',;		   										// X3_TITULO
			'Tp.Pad.',;												// X3_TITSPA
			'Tp.Pad.',;												// X3_TITENG
			'Tabela',;													// X3_DESCRIC
			'Tabela',;		   											// X3_DESCSPA
			'Tabela',;		   											// X3_DESCENG
			'@!',;														// X3_PICTURE
			'Vazio() .Or. (BR4->(ExistCpo("BR4",M->B4E_CODPAD,1)))',;// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'GETMV("MV_PLSTBPD")',;									// X3_RELACAO
			'B41PLS',;													// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;	   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_CODPRO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			10,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cod.Proc.',;		   										// X3_TITULO
			'Cod.Proc.',;												// X3_TITSPA
			'Cod.Proc.',;												// X3_TITENG
			'Cod. Procedimento',;										// X3_DESCRIC
			'Cod. Procedimento',;		   								// X3_DESCSPA
			'Cod. Procedimento',;		   								// X3_DESCENG
			'@!',;														// X3_PICTURE
			'Vazio() .Or. (PLSA090PRO())',;							// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'PLSB4E',;													// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_DESPRO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			150,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'DescriÁ„o',;		   										// X3_TITULO
			'DescriÁ„o',;												// X3_TITSPA
			'DescriÁ„o',;												// X3_TITENG
			'DescriÁ„o',;												// X3_DESCRIC
			'DescriÁ„o',;		   										// X3_DESCSPA
			'DescriÁ„o',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_STATUS',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Status Rec',;		   											// X3_TITULO
			'Status Rec',;													// X3_TITSPA
			'Status Rec',;													// X3_TITENG
			'Status Rec',;													// X3_DESCRIC
			'Status Rec',;		   											// X3_DESCSPA
			'Status Rec',;		   											// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'"0"',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER			
			'0=Sem rec de glosa;1=Rec Glosa Protocolado;2=Rec Glosa Em Analise;3=Rec Glosa Autorizado;4=Rec Glosa Negado;5=Aut Parcial',;
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'X3COMBO("B4E_STATUS",B4E->B4E_STATUS)',;				// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_GRAUPA',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Grau Part.',;		   										// X3_TITULO
			'Grau Part.',;												// X3_TITSPA
			'Grau Part.',;												// X3_TITENG
			'Grau Part.',;												// X3_DESCRIC
			'Grau Part.',;		   										// X3_DESCSPA
			'Grau Part.',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'Vazio() .Or. (ExistCpo("BWT",M->(B4E_OPEMOV+B4E_GRAUPA),1) .AND. PLSA090PRO())',;		// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'BGDPLS',;													// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_CODGLO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cod. Glosa',;												// X3_TITULO
			'Cod. Glosa',;												// X3_TITSPA
			'Cod. Glosa',;												// X3_TITENG
			'Codigo da Glosa',;										// X3_DESCRIC
			'Codigo da Glosa',;  										// X3_DESCSPA
			'Codigo da Glosa',;   									// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_GLOTIS',;	   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cod. TISS Glo.',;										// X3_TITULO
			'Cod. TISS Glo.',;										// X3_TITSPA
			'Cod. TISS Glo.',;										// X3_TITENG
			'Codigo TISS da Glosa',;									// X3_DESCRIC
			'Codigo TISS da Glosa',;  								// X3_DESCSPA
			'Codigo TISS da Glosa',;   								// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'IIF(Empty(ALLTRIM(B4E->B4E_CODGLO)), "", PLSGETVINC("BTU_CDTERM", "BCT", .F., "38", ALLTRIM(B4E->B4E_CODGLO)))',;// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_VLRGLO',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;														// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Vlr. Glosado',;		   									// X3_TITULO
			'Vlr. Glosado',;											// X3_TITSPA
			'Vlr. Glosado',;											// X3_TITENG
			'Vlr. Glosado',;										// X3_DESCRIC
			'Vlr. Glosado',;		   								// X3_DESCSPA
			'Vlr. Glosado',;		   								// X3_DESCENG
			'@E 999,999,999.99',;										// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP
			
			
cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_VLRREC',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;														// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Vlr.Recurso',;		   									// X3_TITULO
			'Vlr.Recurso',;											// X3_TITSPA
			'Vlr.Recurso',;											// X3_TITENG
			'Vlr. Recursado',;										// X3_DESCRIC
			'Vlr. Recursado',;		   								// X3_DESCSPA
			'Vlr. Recursado',;		   								// X3_DESCENG
			'@E 999,999,999.99',;										// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_JUSPRE',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			150,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Just. Prest.',;		   									// X3_TITULO
			'Just. Prest.',;											// X3_TITSPA
			'Just. Prest.',;											// X3_TITENG
			'Justificativa Prestador',;								// X3_DESCRIC
			'Justificativa Prestador',;		   						// X3_DESCSPA
			'Justificativa Prestador',;		   						// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_VLRACA',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;														// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Vlr.Acatado',;		   									// X3_TITULO
			'Vlr.Acatado',;											// X3_TITSPA
			'Vlr.Acatado',;											// X3_TITENG
			'Vlr. Acatado',;											// X3_DESCRIC
			'Vlr. Acatado',;		   									// X3_DESCSPA
			'Vlr. Acatado',;		   									// X3_DESCENG
			'@E 999,999,999.99',;										// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_SLDREC',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;														// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Saldo Recurso',;		   									// X3_TITULO
			'Saldo Recurso',;											// X3_TITSPA
			'Saldo Recurso',;											// X3_TITENG
			'Saldo Recurso',;											// X3_DESCRIC
			'Saldo Recurso',;		   									// X3_DESCSPA
			'Saldo Recurso',;		   									// X3_DESCENG
			'@E 999,999,999.99',;										// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_JUSOPE',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			250,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Just. Oper.',;		   									// X3_TITULO
			'Just. Oper.',;											// X3_TITSPA
			'Just. Oper.',;											// X3_TITENG
			'Justificativa Operadora',;								// X3_DESCRIC
			'Justificativa Operadora',;		   						// X3_DESCSPA
			'Justificativa Operadora',;		   						// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP
			
aAdd( aSX3, { ;
	'B4E'																	, ; //X3_ARQUIVO
	"00"																	, ; //X3_ORDEM
	'B4E_IMGSTA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	''																		, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Image Status'															, ; //X3_DESCRIC
	'Imagen Estatus'														, ; //X3_DESCSPA
	'Image Status'															, ; //X3_DESCENG
	'@BMP'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO															, ; //X3_USADO
	''		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	X3_NAOOBRIGAT															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'5'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
			
			
cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_SEQREC',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Seq. Glosa',;		   										// X3_TITULO
			'Seq. Glosa',;												// X3_TITSPA
			'Seq. Glosa',;												// X3_TITENG
			'Seq. Glosa',;												// X3_DESCRIC
			'Seq. Glosa',;		   										// X3_DESCSPA
			'Seq. Glosa',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'B4E',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'B4E_DESGLO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			200,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Descr. Glosa',;   										// X3_TITULO
			'Descr. Glosa',;											// X3_TITSPA
			'Descr. Glosa',;											// X3_TITENG
			'DescriÁ„o da Glosa',;				// X3_DESCRIC
			'DescriÁ„o da Glosa',;				// X3_DESCSPA
			'DescriÁ„o da Glosa',;				// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;	// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Cria BVO 		                                                              |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
SX3->(MsSeek("BVO"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BVO"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_FILIAL',;								   			// X3_CAMPO
			'C',;														// X3_TIPO
			FWSizeFilial() ,;							   				// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Filial',;													// X3_TITULO
			'Filial',;		   							   				// X3_TITSPA
			'Filial',;									   				// X3_TITENG
			'Filial do Sistema',;						   			// X3_DESCRIC
			'Filial do Sistema',;						   			// X3_DESCSPA
			'Filial do Sistema',;		   				   			// X3_DESCENG
			'@!',;										   				// X3_PICTURE
			'',;										   				// X3_VALID
			'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ',;							   			// X3_USADO
			'',;		   								   				// X3_RELACAO
			'',;										   				// X3_F3
			1,;															// X3_NIVEL
			"˛A",;										   				// X3_RESERV
			'',;										   				// X3_CHECK
			'',;		   								   				// X3_TRIGGER
			'',;		   												// X3_PROPRI
			'N',;										   				// X3_BROWSE
			'',;										   				// X3_VISUAL
			'',;		   								   				// X3_CONTEXT
			'',;		   								   				// X3_OBRIGAT
			'',;														// X3_VLDUSER
			'',;														// X3_CBOX
			'',;										   				// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;		   								   				// X3_PICTVAR
			'',;		   												// X3_WHEN
			'',;		   								   				// X3_INIBRW
			'033',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			''})		   								   				// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_SEQB4D',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			6,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Seq. Glosa',;		   										// X3_TITULO
			'Seq. Glosa',;												// X3_TITSPA
			'Seq. Glosa',;												// X3_TITENG
			'Seq. Glosa',;												// X3_DESCRIC
			'Seq. Glosa',;		   										// X3_DESCSPA
			'Seq. Glosa',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   		 											// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_STATUS',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Status',;		   											// X3_TITULO
			'Status',;													// X3_TITSPA
			'Status',;													// X3_TITENG
			'Status',;													// X3_DESCRIC
			'Status',;		   											// X3_DESCSPA
			'Status',;		   											// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'"0"',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER			
			'0=Pendente;1=ConcluÌdo',;
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'X3COMBO("BVO_STATUS",BVO->BVO_STATUS)',;				// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_SEQREC',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Seq Recurso',;		   										// X3_TITULO
			'Seq Recurso',;												// X3_TITSPA
			'Seq Recurso',;												// X3_TITENG
			'Seq Recurso',;												// X3_DESCRIC
			'Seq Recurso',;		   										// X3_DESCSPA
			'Seq Recurso',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   									// X3_RELACAO
			'',;													// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_DATREC',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Data Recurso',;		   										// X3_TITULO
			'Data Recurso',;												// X3_TITSPA
			'Data Recurso',;												// X3_TITENG
			'Data do recurso',;												// X3_DESCRIC
			'Data do recurso',;		   										// X3_DESCSPA
			'Data do recurso',;		   										// X3_DESCENG
			'@D',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_HORREC',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			5,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Hora Recurso',;		   										// X3_TITULO
			'Hora Recurso',;												// X3_TITSPA
			'Hora Recurso',;												// X3_TITENG
			'Hora do recurso',;												// X3_DESCRIC
			'Hora do recurso',;		   										// X3_DESCSPA
			'Hora do recurso',;		   										// X3_DESCENG
			'99:99',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_DATRES',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Data Resposta',;		   										// X3_TITULO
			'Data Resposta',;												// X3_TITSPA
			'Data Resposta',;												// X3_TITENG
			'Data do Resposta',;												// X3_DESCRIC
			'Data do Resposta',;		   										// X3_DESCSPA
			'Data do Resposta',;		   										// X3_DESCENG
			'@D',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_HORRES',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			5,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Hora Resposta',;		   										// X3_TITULO
			'Hora Resposta',;												// X3_TITSPA
			'Hora Resposta',;												// X3_TITENG
			'Hora da Resposta',;												// X3_DESCRIC
			'Hora da Resposta',;		   										// X3_DESCSPA
			'Hora da Resposta',;		   										// X3_DESCENG
			'99:99',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_VLRREC',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;														// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Tot. Recur.',;											// X3_TITULO
			'Tot. Recur.',;											// X3_TITSPA
			'Tot. Recur.',;											// X3_TITENG
			'Vlr Total Recursado',;									// X3_DESCRIC
			'Vlr Total Recursado',;		   							// X3_DESCSPA
			'Vlr Total Recursado',;		   							// X3_DESCENG
			'@E 999,999,999.99',;										// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_VLRACA',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;														// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Tot. Acatado',;											// X3_TITULO
			'Tot. Acatado',;											// X3_TITSPA
			'Tot. Acatado',;											// X3_TITENG
			'Vlr Total Acatado',;									// X3_DESCRIC
			'Vlr Total Acatado',;		   							// X3_DESCSPA
			'Vlr Total Acatado',;		   							// X3_DESCENG
			'@E 999,999,999.99',;										// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_CODPAD',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Tp.Pad.',;		   										// X3_TITULO
			'Tp.Pad.',;												// X3_TITSPA
			'Tp.Pad.',;												// X3_TITENG
			'Tabela',;													// X3_DESCRIC
			'Tabela',;		   											// X3_DESCSPA
			'Tabela',;		   											// X3_DESCENG
			'@!',;														// X3_PICTURE
			'Vazio() .Or. (BR4->(ExistCpo("BR4",M->BVO_CODPAD,1)))',;// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'GETMV("MV_PLSTBPD")',;									// X3_RELACAO
			'',;													// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_CODPRO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			10,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cod.Proc.',;		   										// X3_TITULO
			'Cod.Proc.',;												// X3_TITSPA
			'Cod.Proc.',;												// X3_TITENG
			'Cod. Procedimento',;										// X3_DESCRIC
			'Cod. Procedimento',;		   								// X3_DESCSPA
			'Cod. Procedimento',;		   								// X3_DESCENG
			'@!',;														// X3_PICTURE
			'Vazio() .Or. (PLSA090PRO())',;							// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;													// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_DESPRO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			150,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Desc Proc',;		   										// X3_TITULO
			'Desc Proc',;												// X3_TITSPA
			'Desc Proc',;												// X3_TITENG
			'DescriÁ„o Proced',;												// X3_DESCRIC
			'DescriÁ„o Proced',;		   										// X3_DESCSPA
			'DescriÁ„o Proced',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_SEQUEN',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Seq. Des',;		   											// X3_TITULO
			'Seq. Des',;													// X3_TITSPA
			'Seq. Des',;													// X3_TITENG
			'Sequencial Proc',;												// X3_DESCRIC
			'Sequencial Proc',;		   										// X3_DESCSPA
			'Sequencial Proc',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;											// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_OPEMOV',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Operadora',;		   										// X3_TITULO
			'Operadora',;												// X3_TITSPA
			'Operadora',;												// X3_TITENG
			'Operadora',;												// X3_DESCRIC
			'Operadora',;		   										// X3_DESCSPA
			'Operadora',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'If(Empty(M->BVO_OPEMOV),.T.,BA0->(ExistCpo("BA0",M->BVO_OPEMOV,1)))',;// X3_VALID
			X3_NAOUSADO,;		  											// X3_USADO
			'PlsintPad()',;		   									// X3_RELACAO
			'B89PLS',;													// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
			'BVO'																	, ; //X3_ARQUIVO
			cOrdem																	, ; //X3_ORDEM
			'BVO_CODLDP'															, ; //X3_CAMPO
			'C'																		, ; //X3_TIPO
			4																		, ; //X3_TAMANHO
			0																		, ; //X3_DECIMAL
			'Local Digit'															, ; //X3_TITULO
			'Local Digit'															, ; //X3_TITSPA
			'Local Digit'															, ; //X3_TITENG
			'Codigo Local de Digitacao'											, ; //X3_DESCRIC
			'Codigo Local de Digitacao'											, ; //X3_DESCSPA
			'Codigo Local de Digitacao'											, ; //X3_DESCENG
			''																		, ; //X3_PICTURE
			''																		, ; //X3_VALID
			X3_NAOUSADO															, ; //X3_USADO
			''																		, ; //X3_RELACAO
			''																		, ; //X3_F3
			0																		, ; //X3_NIVEL
			Chr(254) + Chr(192)														, ; //X3_RESERV
			''																		, ; //X3_CHECK
			''																		, ; //X3_TRIGGER
			'U'																		, ; //X3_PROPRI
			'S'																		, ; //X3_BROWSE
			'V'																		, ; //X3_VISUAL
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
			''																		, ; //X3_FOLDER
			''																		} ) //X3_PYME


cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
			'BVO'																	, ; //X3_ARQUIVO
			cOrdem																	, ; //X3_ORDEM
			'BVO_CODPEG'															, ; //X3_CAMPO
			'C'																		, ; //X3_TIPO
			8																		, ; //X3_TAMANHO
			0																		, ; //X3_DECIMAL
			'PEG'																	, ; //X3_TITULO
			'PEG'																	, ; //X3_TITSPA
			'PEG'																	, ; //X3_TITENG
			'Codigo da PEG'															, ; //X3_DESCRIC
			'Codigo da PEG'															, ; //X3_DESCSPA
			'Codigo da PEG'															, ; //X3_DESCENG
			'@!'																	, ; //X3_PICTURE
			''																		, ; //X3_VALID
			X3_NAOUSADO															, ; //X3_USADO
			''																		, ; //X3_RELACAO
			''																		, ; //X3_F3
			0																		, ; //X3_NIVEL
			Chr(254) + Chr(192)														, ; //X3_RESERV
			''																		, ; //X3_CHECK
			''																		, ; //X3_TRIGGER
			'U'																		, ; //X3_PROPRI
			'S'																		, ; //X3_BROWSE
			'V'																		, ; //X3_VISUAL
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
			''																		, ; //X3_FOLDER
			''																		} ) //X3_PYME

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_NUMAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro Autori',;		   										// X3_TITULO
			'Nro Autori',;												// X3_TITSPA
			'Nro Autori',;												// X3_TITENG
			'Nro Autori',;												// X3_DESCRIC
			'Nro Autori',;		   										// X3_DESCSPA
			'Nro Autori',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_NAOUSADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											// X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_NGLOPE',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			20,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro.Gui.Oper.',;   										// X3_TITULO
			'Nro.Gui.Oper.',;											// X3_TITSPA
			'Nro.Gui.Oper.',;											// X3_TITENG
			'Nro Guia do Recurso Glosa da Operadora',;				// X3_DESCRIC
			'Nro Guia do Recurso Glosa da Operadora',;				// X3_DESCSPA
			'Nro Guia do Recurso Glosa da Operadora',;				// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP

cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_JUSRDA',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			150,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Justif.Prest',;		   										// X3_TITULO
			'Justif.Prest',;												// X3_TITSPA
			'Justif.Prest',;												// X3_TITENG
			'Justif.Prestador',;												// X3_DESCRIC
			'Justif.Prestador',;		   										// X3_DESCSPA
			'Justif.Prestador',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP


cOrdem := soma1(cOrdem)
AADD(aSX3,{	'BVO',; 	   											//X3_ARQUIVO
			cOrdem,;													// X3_ORDEM
			'BVO_JUSOPE',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			150,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Justif.Oper',;		   										// X3_TITULO
			'Justif.Oper',;												// X3_TITSPA
			'Justif.Oper',;												// X3_TITENG
			'Justif.Operadora',;												// X3_DESCRIC
			'Justif.Operadora',;		   										// X3_DESCSPA
			'Justif.Operadora',;		   										// X3_DESCENG
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  										// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			' ',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			' ',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP
			
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Cria BCI 		                                                              |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
SX3->(MsSeek("BCI"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BCI"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
aAdd( aSX3, { ;
	'BCI'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BCI_CODGLO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Glosa'																, ; //X3_TITULO
	'Cod Glosa'																, ; //X3_TITSPA
	'Cod Glosa'																, ; //X3_TITENG
	'Codigo da Glosa'														, ; //X3_DESCRIC
	'Codigo da Glosa'														, ; //X3_DESCSPA
	'Codigo da Glosa'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'BCT->(ExistCpo("BCT",PLSINTPAD()+M->BDX_CODGLO,1)) .And. PLSVLDGD()'		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	X3_NAOOBRIGAT															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
	'BCI'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BCI_VLRGLO'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	17																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Valor Glosa'															, ; //X3_TITULO
	'Valor Glosa'															, ; //X3_TITSPA
	'Valor Glosa'															, ; //X3_TITENG
	'Valor da Glosa'														, ; //X3_DESCRIC
	'Valor da Glosa'														, ; //X3_DESCSPA
	'Valor da Glosa'														, ; //X3_DESCENG
	'@E 99,999,999,999,999.99'												, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	X3_NAOOBRIGAT														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
	'BCI'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BCI_SITRG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sit. Rec. Gl'															, ; //X3_TITULO
	'Sit. Rec. Gl'															, ; //X3_TITSPA
	'Sit. Rec. Gl'															, ; //X3_TITENG
	'Sit. Rec. Glosa'														, ; //X3_DESCRIC
	'Sit. Rec. Glosa'														, ; //X3_DESCSPA
	'Sit. Rec. Glosa'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	X3_NAOOBRIGAT															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Sem rec de glosa;1=Rec Glosa Protocolado;2=Rec Glosa Em Analise;3=Rec Glosa Autorizado;4=Rec Glosa Negado;5=Aut. Parc', ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Cria BD5 		                                                              |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
SX3->(MsSeek("BD5"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD5"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
aAdd( aSX3, { ;
	'BD5'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BD5_CODGLO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Glosa'																, ; //X3_TITULO
	'Cod Glosa'																, ; //X3_TITSPA
	'Cod Glosa'																, ; //X3_TITENG
	'Codigo da Glosa'														, ; //X3_DESCRIC
	'Codigo da Glosa'														, ; //X3_DESCSPA
	'Codigo da Glosa'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	X3_NAOOBRIGAT															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
	'BD5'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BD5_SITRG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sit. Rec. Gl'															, ; //X3_TITULO
	'Sit. Rec. Gl'															, ; //X3_TITSPA
	'Sit. Rec. Gl'															, ; //X3_TITENG
	'Sit. Rec. Glosa'														, ; //X3_DESCRIC
	'Sit. Rec. Glosa'														, ; //X3_DESCSPA
	'Sit. Rec. Glosa'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	X3_NAOOBRIGAT															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Sem rec de glosa;1=Rec Glosa Protocolado;2=Rec Glosa Em Analise;3=Rec Glosa Autorizado;4=Rec Glosa Negado;5=Aut. Parc', ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Cria BE4 		                                                              |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
SX3->(MsSeek("BE4"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE4"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
aAdd( aSX3, { ;
	'BE4'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BE4_CODGLO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Glosa'																, ; //X3_TITULO
	'Cod Glosa'																, ; //X3_TITSPA
	'Cod Glosa'																, ; //X3_TITENG
	'Codigo da Glosa'														, ; //X3_DESCRIC
	'Codigo da Glosa'														, ; //X3_DESCSPA
	'Codigo da Glosa'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	X3_NAOOBRIGAT															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
	'BE4'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BE4_SITRG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sit. Rec. Gl'															, ; //X3_TITULO
	'Sit. Rec. Gl'															, ; //X3_TITSPA
	'Sit. Rec. Gl'															, ; //X3_TITENG
	'Sit. Rec. Glosa'														, ; //X3_DESCRIC
	'Sit. Rec. Glosa'														, ; //X3_DESCSPA
	'Sit. Rec. Glosa'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	X3_NAOOBRIGAT															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Sem rec de glosa;1=Rec Glosa Protocolado;2=Rec Glosa Em Analise;3=Rec Glosa Autorizado;4=Rec Glosa Negado;5=Aut. Parc', ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Cria BD5 		                                                              |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
SX3->(MsSeek("BA0"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BA0"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
aAdd( aSX3, { ;
	'BA0'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BA0_MAXRG'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Max. Rec. Glosa'														, ; //X3_TITULO
	'Max. Rec. Glosa'														, ; //X3_TITSPA
	'Max. Rec. Glosa'														, ; //X3_TITENG
	'Max. Rec. Glosa'														, ; //X3_DESCRIC
	'Max. Rec. Glosa'														, ; //X3_DESCSPA
	'Max. Rec. Glosa'														, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'N'																		} ) //X3_PYME

cOrdem := soma1(cOrdem)
aAdd( aSX3, { ;
	'BA0'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BA0_PRZREC'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prazo Rec Glosa'														, ; //X3_TITULO
	'Prazo Rec Glosa'														, ; //X3_TITSPA
	'Prazo Rec Glosa'														, ; //X3_TITENG
	'Prazo Rec Glosa (Dias)'														, ; //X3_DESCRIC
	'Prazo Rec Glosa (Dias)'														, ; //X3_DESCSPA
	'Prazo Rec Glosa (Dias)'														, ; //X3_DESCENG
	'999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'N'																		} ) //X3_PYME


ProcRegua(Len(aSX3))
SX3->(dbGoTop()) // X3_CAMPO
SX3->(dbSetOrder(2)) // X3_CAMPO
dbSelectArea("SX3")

For nI:= 1 To Len(aSX3)

	If !Empty(aSX3[nI][1])
		If !dbSeek(aSX3[nI,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf

		lSX3	:= .T.

		If !(aSX3[nI,1]$cAlias)
			cAlias += CHR(13)+CHR(10)+aSX3[nI,1]+CHR(13)+CHR(10)
			AADD(aArqUpd,aSX3[nI,1])
		EndIf

		cCampos += aSX3[nI,3]+CHR(13)+CHR(10)

		For nJ:=1 To Len(aSX3[nI])
		    If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf
				If aEstrut[nJ] == "L_DELETED"
				     If Len(aSX3[nI]) == nJ .And. aSX3[nI,nJ] != Nil .And. aSX3[nI,nJ] == .T.
				          dbDelete()
				     EndIf
				EndIf
			Else
			 PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicion·rio de Dados...")
	EndIf
Next nI

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10)
EndIf

cTexto += 'Final da Atualizacao dos Dicion·rios de Campos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

RestArea(aArea)
Return(cTexto)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥PLSAtuSXB ≥ Autor ≥ Leonardo Candido     ≥ Data ≥ 16/02/2012≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao das consultas SXB	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ UPDPLSDO		                                              ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function PLSAtuSXB()

Local aSXB   		:= {}
Local aEstrut		:= {}
Local nI      		:= 0
Local nJ      		:= 0
Local cTexTo    	:= ""
//Local cAlias    	:= ""
Local aAliasAux 	:= {}

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

dbSelectArea("SXB")
SXB->(dbSetOrder(1)) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA


cTexTo := "Inicio da AtualizaÁ„o do SXB" + CHR(13) + CHR(10)

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//PLSB4E
AADD(aSXB,{	"PLSB4E",;  		  	//XB_ALIAS
      '1',; 	  	 	   				//XB_TIPO
      '01',; 			 				//XB_SEQ
      'RE',; 					  		//XB_COLUNA
      'Tabela Padrao',;				//XB_DESCRI
      'Tabela Padrao',; 				//XB_DESCSPA
      'Tabela Padrao',; 				//XB_DESCENG
      'BR8',; 							//XB_CONTEM
      ''}) 		  				  		//XB_WCONTEM

AADD(aSXB,{	"PLSB4E",; 			//XB_ALIAS
      '2',; 			  		  		//XB_TIPO
      '01',; 					 		//XB_SEQ
      '01',; 					 		//XB_COLUNA
      'Descr. Procedimento ',; 		//XB_DESCRI
      'Descr. Procedimento ',;		//XB_DESCSPA
      'Descr. Procedimento ',; 		//XB_DESCENG
      'PLSPESPROC(M->B4E_CODPAD,.F.)',;	//XB_CONTEM
      ''}) 						  		//XB_WCONTEM

AADD(aSXB,{	"PLSB4E",; 			//XB_ALIAS
      '5',; 					  		//XB_TIPO
      '01',; 					  		//XB_SEQ
      '01',; 					  		//XB_COLUNA
      '',;   							//XB_DESCRI
      '',; 								//XB_DESCSPA
      '',; 								//XB_DESCENG
      'BR8_CODPSA',; 				 	//XB_CONTEM
      ''}) 						  		//XB_WCONTEM
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//PLSB4D
AADD(aSXB,{	"PLSB4D",;  		  	//XB_ALIAS
      '1',; 	  	 	   				//XB_TIPO
      '01',; 			 				//XB_SEQ
      'RE',; 					  		//XB_COLUNA
      'Tabela Padrao',;				//XB_DESCRI
      'Tabela Padrao',; 				//XB_DESCSPA
      'Tabela Padrao',; 				//XB_DESCENG
      'BE4',; 							//XB_CONTEM
      ''}) 		  				  		//XB_WCONTEM

AADD(aSXB,{	"PLSB4D",; 			//XB_ALIAS
      '2',; 			  		  		//XB_TIPO
      '01',; 					 		//XB_SEQ
      '01',; 					 		//XB_COLUNA
      'Pesquisa Autorizacoes ',; 	//XB_DESCRI
      'Pesquisa Autorizacoes ',;		//XB_DESCSPA
      'Pesquisa Autorizacoes ',; 	//XB_DESCENG
      'PLSPESAUT(M->B4D_GUIREF)',; 	//XB_CONTEM
      ''}) 						  		//XB_WCONTEM

AADD(aSXB,{	"PLSB4D",; 			//XB_ALIAS
      '5',; 					  		//XB_TIPO
      '01',; 					  		//XB_SEQ
      '01',; 					  		//XB_COLUNA
      '',;   							//XB_DESCRI
      '',; 								//XB_DESCSPA
      '',; 								//XB_DESCENG
      '',; 				 				//XB_CONTEM
      ''}) 						  		//XB_WCONTEM
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
AADD(aSXB,{	"PLSB4E",;  		  		//XB_ALIAS
      '1',; 	  	 	   				//XB_TIPO
      '01',; 			 				//XB_SEQ
      'DB',; 					  		//XB_COLUNA
      'Tabela Dominio',;				//XB_DESCRI //'Grupo Empresa'
      'Tabela Dominio',; 				//XB_DESCSPA //'Grupo Empresa'
      'Tabela Dominio',; 				//XB_DESCENG //'Grupo Empresa'
      'BTQ',; 							//XB_CONTEM
      ''}) 		  				  		//XB_WCONTEM

AADD(aSXB,{	"PLSB4E",; 					//XB_ALIAS
      '2',; 			  		  		//XB_TIPO
      '01',; 					 		//XB_SEQ
      '01',; 					 		//XB_COLUNA
      'Codigo',; 					//XB_DESCRI //'Operadora + Codigo'
      'Codigo',;					//XB_DESCSPA //'Operadora + Codigo'
      'Codigo',; 		   			//XB_DESCENG //'Operadora + Codigo'
      '',; 								//XB_CONTEM
      ''}) 						  		//XB_WCONTEM

 AADD(aSXB,{	"PLSB4E",; 					//XB_ALIAS
      '4',; 			  		  		//XB_TIPO
      '01',; 					 		//XB_SEQ
      '01',; 					 		//XB_COLUNA
      'Codigo',; 					//XB_DESCRI //'Operadora + Codigo'
      'Codigo',;					//XB_DESCSPA //'Operadora + Codigo'
      'Codigo',; 		   			//XB_DESCENG //'Operadora + Codigo'
      'BTQ_CDTERM',; 								//XB_CONTEM
      ''}) 						  		//XB_WCONTEM

      AADD(aSXB,{	"PLSB4E",; 					//XB_ALIAS
      '4',; 			  		  		//XB_TIPO
      '01',; 					 		//XB_SEQ
      '02',; 					 		//XB_COLUNA
      'Descricao',; 					//XB_DESCRI //'Operadora + Codigo'
      'Descricao',;					//XB_DESCSPA //'Operadora + Codigo'
      'Descricao',; 		   			//XB_DESCENG //'Operadora + Codigo'
      'BTQ_DESTER',; 								//XB_CONTEM
      ''}) 						  		//XB_WCONTEM

AADD(aSXB,{	"PLSB4E",; 			  		//XB_ALIAS
      '5',; 					  		//XB_TIPO
      '01',; 					  		//XB_SEQ
      '01',; 					  		//XB_COLUNA
      '',;   				//XB_DESCRI //'Descricao'
      '',; 				//XB_DESCSPA //'Descricao'
      '',; 				//XB_DESCENG //'Descricao'
      'BTQ_CDTERM',; 				 		//XB_CONTEM
      ''}) 						  		//XB_WCONTEM

AADD(aSXB,{	"PLSB4E",; 			  		//XB_ALIAS
      '6',; 					  		//XB_TIPO
      '01',; 					  		//XB_SEQ
      '',; 					  		//XB_COLUNA
      '',;   				//XB_DESCRI //'Descricao'
      '',; 				//XB_DESCSPA //'Descricao'
      '',; 				//XB_DESCENG //'Descricao'
      '@#PLSA09Aprt()[1]',; 				 		//XB_CONTEM
      ''}) 						  		//XB_WCONTEM

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))	// XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA

For nI := 1 To Len(aSXB)

	If !Empty(aSXB[nI][1])

		If !dbSeek(aSXB[nI][1]+aSXB[nI][2]+aSXB[nI,3]+aSXB[nI][4])
			RecLock("SXB",.T.)
		Else
			RecLock("SXB",.F.)
		EndIf

		nPos := Ascan(aAliasAux, aSXB[nI,1])
		If nPos == 0
			cTexto += aSXB[nI,1]+CHR(13)+CHR(10)
			AADD(aAliasAux, aSXB[nI,1])
		EndIf

	   	For nJ:=1 To Len(aSXB[nI])
			If !Empty(FieldName(FieldPos(aEstrut[nJ]))) .And. aSXB[nI,nJ] != NIL
				FieldPut(FieldPos(aEstrut[nJ]),aSXB[nI,nJ])
			EndIf
		Next nJ

		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicion·rio de Consultas...")

   	EndIf
Next nI

cTexto += "A consulta "+ aSXB[1][1] +" foi criada/alterada com sucesso..."+CHR(13)+CHR(10)

cTexto += CRLF + 'Final da Atualizacao da Consulta Padrao' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return(cTexto)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥PLSAtuSIX ≥ Autor ≥ Leonardo Candido     ≥ Data ≥ 16/02/2012≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao dos indices SIX		  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ UPDPLSDO		                                              ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function PLSAtuSIX()

Local cTexto    := 'Inicio da Atualizacao do SIX' + CRLF + CRLF
Local lDelInd   := .F.
Local aSIX      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
//Local lAlt      := .F.
Local cAlias	:= ""


aEstrut := { 'INDICE', 'ORDEM', 'CHAVE', 'DESCRICAO', 'DESCSPA', 'DESCENG', 'PROPRI', 'F3', 'NICKNAME', 'SHOWPESQ' }

dbSelectarea("SIX")
SIX->(dbSetOrder(1)) // SIX_INDICE + SIX_ORDEM

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Indices B4D				      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
AADD( aSIX, { 	'B4D'								, ; //INDICE
				'1'									, ; //ORDEM
				'B4D_FILIAL + B4D_OPEMOV + B4D_ANOAUT + B4D_MESAUT + B4D_NUMAUT'		   	, ; //CHAVE
				'Operadora + Ano + Mes + Nro Solicitacao'						, ; //DESCRICAO
				'Operadora + Ano + Mes + Nro Solicitacao'						, ; //DESCSPA
				'Operadora + Ano + Mes + Nro Solicitacao'						, ; //DESCENG
				'S'									, ; //PROPRI
				''									, ; //F3
				''									, ; //NICKNAME
				'S'									} ) //SHOWPESQ

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Indices B4D				      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
AADD( aSIX, { 	'B4D'								, ; //INDICE
				'2'									, ; //ORDEM
				'B4D_FILIAL + B4D_NOMUSR '		   	, ; //CHAVE
				'Nome Usuario'						, ; //DESCRICAO
				'Nome Usuario'						, ; //DESCSPA
				'Nome Usuario'						, ; //DESCENG
				'S'									, ; //PROPRI
				''									, ; //F3
				''									, ; //NICKNAME
				'S'									} ) //SHOWPESQ

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Indices B4D				      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
AADD( aSIX, { 	'B4D'								, ; //INDICE
				'3'									, ; //ORDEM
				'B4D_FILIAL + B4D_OPEUSR + B4D_CODEMP + B4D_MATRIC + B4D_TIPREG + B4D_DIGITO'		   	, ; //CHAVE
				'Matricula Usuario'						, ; //DESCRICAO
				'Matricula Usuario'						, ; //DESCSPA
				'Matricula Usuario'						, ; //DESCENG
				'S'									, ; //PROPRI
				''									, ; //F3
				''									, ; //NICKNAME
				'S'									} ) //SHOWPESQ

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Indices B4D				      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
AADD( aSIX, { 	'B4D'								, ; //INDICE
				'4'									, ; //ORDEM
				'B4D_FILIAL + B4D_GUIREF '		   	, ; //CHAVE
				'Guia Referenciada'						, ; //DESCRICAO
				'Guia Referenciada'						, ; //DESCSPA
				'Guia Referenciada'						, ; //DESCENG
				'S'									, ; //PROPRI
				''									, ; //F3
				''									, ; //NICKNAME
				'S'									} ) //SHOWPESQ
				
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Indices B4D				      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
AADD( aSIX, { 	'B4D'								, ; //INDICE
				'5'									, ; //ORDEM
				'B4D_FILIAL+B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT'	, ; //CHAVE
				'Guia Referenciada'						, ; //DESCRICAO
				'Guia Referenciada'						, ; //DESCSPA
				'Guia Referenciada'						, ; //DESCENG
				'S'									, ; //PROPRI
				''									, ; //F3
				''									, ; //NICKNAME
				'S'									} ) //SHOWPESQ

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Indices B4D				      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
AADD( aSIX, { 	'B4D'								, ; //INDICE
				'6'									, ; //ORDEM
				'B4D_FILIAL+B4D_SEQB4D+B4D_SEQREC'	, ; //CHAVE
				'Sequencial'						, ; //DESCRICAO
				'Sequencial'						, ; //DESCSPA
				'Sequencial'						, ; //DESCENG
				'S'									, ; //PROPRI
				''									, ; //F3
				''									, ; //NICKNAME
				'S'									} ) //SHOWPESQ
				
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Indices B4E				      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
AADD(aSIX, {	'B4E'								,;	// INDICE
				'1'									,;	// ORDEM
				'B4E_FILIAL+B4E_OPEMOV+B4E_ANOAUT+B4E_MESAUT+B4E_NUMAUT+B4E_SEQUEN'				,;	// CHAVE
				'Operadora + Ano + Mes + Nro Solicitacao + Sequencial'							,;	// Descricao
				'Operadora + Ano + Mes + Nro Solicitacao + Sequencial'							,;	// Descricao Espanhol
		     	'Operadora + Ano + Mes + Nro Solicitacao + Sequencial'							,;	// Descricao ingles
				'S'									,; // PROPRI
				''									,; // F3
				''									,; // NICK NAME
				'S'									}) // SHOW PESQ

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Indices B4E				      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
AADD(aSIX, {	'B4E'								,;	// INDICE
				'2'									,;	// ORDEM
				'B4E_FILIAL+B4E_SEQB4D+B4E_SEQUEN'				,;	// CHAVE
				'Sequencial Recurso + Sequencia item'							,;	// Descricao
				'Sequencial Recurso + Sequencia item'							,;	// Descricao Espanhol
		     	'Sequencial Recurso + Sequencia item'							,;	// Descricao ingles
				'S'									,; // PROPRI
				''									,; // F3
				''									,; // NICK NAME
				'S'									}) // SHOW PESQ

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Indices B4E				      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
AADD(aSIX, {	'B4E'								,;	// INDICE
				'3'									,;	// ORDEM
				'B4E_FILIAL+B4E_OPEMOV+B4E_CODLDP+B4E_CODPEG+B4E_NUMAUT+B4E_ORIMOV+B4E_SEQUEN+B4E_STATUS',;	// CHAVE
				'CHAVE DA GUIA'							,;	// Descricao
				'CHAVE DA GUIA'							,;	// Descricao Espanhol
		     	'CHAVE DA GUIA'							,;	// Descricao ingles
				'S'									,; // PROPRI
				''									,; // F3
				''									,; // NICK NAME
				'S'									}) // SHOW PESQ



//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Indices BVO				      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
AADD(aSIX, {	'BVO'								,;	// INDICE
				'1'									,;	// ORDEM
				'BVO_FILIAL+BVO_SEQB4D+BVO_SEQREC+BVO_SEQUEN '				,;	// CHAVE
				'Sequencia do Recurso'							,;	// Descricao
				'Sequencial'							,;	// Descricao Espanhol
		     	'Sequencial'							,;	// Descricao ingles
				'S'									,; // PROPRI
				''									,; // F3
				''									,; // NICK NAME
				'S'									}) // SHOW PESQ


AADD(aSIX, {	'BVO'								,;	// INDICE
				'2'									,;	// ORDEM
				'BVO_FILIAL+BVO_OPEMOV+BVO_CODLDP+BVO_CODPEG+BVO_NUMAUT+BVO_SEQUEN+BVO_SEQREC'				,;	// CHAVE
				'RECURSO'							,;	// Descricao
				'RECURSO'							,;	// Descricao Espanhol
		     	'RECURSO'							,;	// Descricao ingles
				'S'									,; // PROPRI
				''									,; // F3
				''									,; // NICK NAME
				'S'									}) // SHOW PESQ

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Atualizando os Indices	      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea( 'SIX' )
SIX->( dbSetOrder( 1 ) )

cTexto += "Indices atualizados  : "+CHR(13)+CHR(10)

For nI := 1 To Len( aSIX )
	If !Empty(aSIX[nI,1])
		If !MsSeek(aSIX[nI,1]+aSIX[nI,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf

		If PadR(UPPER(AllTrim(CHAVE)),160) != PadR(UPPER(Alltrim(aSIX[nI,3])),160)
			AADD(aArqUpd,aSIX[nI,1])
			lSix := .T.
			If !(aSIX[nI,1]$cAlias)
				cAlias := aSIX[nI,1]
				cTexto += +CHR(13)+CHR(10)+("Alias - "+cAlias)+CHR(13)+CHR(10)
			EndIf

			For nJ:=1 To Len(aSIX[nI])
				If FieldPos(aEstrut[nJ])>0
					FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()

			If lDelInd
				TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + aSix[nI,2]) //Exclui sem precisar baixar o TOP
			Endif
		Else
			MsUnLock()
		Endif
		IncProc("Atualizando dicion·rio de indices...")
	EndIf
	cTexto  += ("Õndice " + aSix[nI][2] + ": " + aSix[nI][1] + " - " + aSix[nI][3] + Chr(13) + Chr(10))
Next nI

cTexto += CRLF + 'Final da Atualizacao dos Indices' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return (cTexto+CHR(13)+CHR(10))



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ UpdEmp   ≥ Autor ≥ Luciano Aparecido     ≥ Data ≥ 15.05.07 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Trata Empresa. Verifica as Empresas para Atualizar         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ UPDPLSDO			                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static function  UpdEmp(aRecnoSM0,lOpen)

Local cVar     	:= Nil
Local oDlg     	:= Nil
Local cTitulo  	:= STR0027 //"Escolha a(s) Empresa(s) que ser·(„o) Atualizada(s)"
Local lMark    	:= .F.
Local oOk      	:= LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      	:= LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     	:= Nil
Local bCode 	:= {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Atualizando estruturas. Aguarde... ","AtenÁ„o!",.F.)}  //"Atualizando estruturas. Aguarde... [" //"AtenÁ„o!"
Local nI 		:=0
Local aRecSM0 	:={}

Private lChk    := .F.
Private oLbx 	:= Nil

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")

	/////////////////////////////////////////
	//| Carrega o vetor conforme a condicao |/
	//////////////////////////////////////////
	dbGotop()

	aRecSM0:=FWLoadSM0()


	For nI := 1 To Len(aRecSM0)
		AADD(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI

	///////////////////////////////////////////////////
	//| Monta a tela para usuario visualizar consulta |
	///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, "N„o existe bancos a consultar", {"Ok"} ) // //"N„o existe bancos a consultar"
		Return
	EndIf

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL

	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ","Grupo Emp","DescriÁ„o","CÛdigo","Empresa","Unidade","Filial","DescriÁ„o","Recno" ; //"Grupo Emp"###"DescriÁ„o"###"CÛdigo"###"Empresa"###"Unidade"###"Filial"###"DescriÁ„o"###"Recno"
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
	//| Para marcar e desmarcar todos existem duas opÁoes, acompanhe...
	////////////////////////////////////////////////////////////////////

	DEFINE FONT oFontAutor NAME "Currie" SIZE 000,-011

	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	@ 110,85 SAY "Codigo Operadora :" SIZE 100,010 PIXEL OF oDlg FONT oFontAutor
	@ 110,155 MSGET  oPlaOld  Var cCodOpe when .t.  PICTURE "@!" SIZE 020,08  OF oDlg PIXEL

	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER

EndIf

Return


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ PlsAtuHlp∫ Autor ≥ TOTVS              ∫ Data ≥ 14/10/2011  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao dos Helps de Campos    ≥±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ SIGAPLS                                                    ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function PlsAtuHlp()
Local cTexto := ''
//B4D
PutHelp("PB4D_OPEMOV",{"Informe o codigo da operadora","",""}, {},{},.T.)
PutHelp("PB4D_ANOAUT",{"Ano base da transacao","",""}, {},{},.T.)
PutHelp("PB4D_MESAUT",{"Mes base da transacao","",""}, {},{},.T.)
PutHelp("PB4D_NUMAUT",{"Numero da transacao","",""}, {},{},.T.)
PutHelp("PB4D_REGANS",{"Registro da operadora de plano","privado de assistencia a sa˙de na ","ANS"}, {},{},.T.)
PutHelp("PB4D_GUIREF",{"N˙mero da guia a qual o anexo","esta vinculado",""}, {},{},.T.)
PutHelp("PB4D_SENHA",{"Senha de autorizaÁ„o emitida","pela Operadora",""}, {},{},.T.)
PutHelp("PB4D_DATSOL",{"Data em que o profissional esta","solicitando os procedimentos ou","itens assistenciais"}, {},{},.T.)
PutHelp("PB4D_ATROPE",{"N˙mero que identifica a guia","atribuida pela Operadora",""}, {},{},.T.)
PutHelp("PB4D_OBJREC",{"Objeto do recurso. 1 se for","Recurso de Protocolo ou 2 se for Recurso de Guia"}, {},{},.T.)
PutHelp("PB4D_NGLOPE",{"N˙mero da guia de recurso de glosas atribuÌdo pela operadora"}, {},{},.T.)
PutHelp("PB4D_CODRDA",{"CÛdigo identificador do","prestador contratado executante junto a operadora,","conforme contrato estabelecido."}, {},{},.T.)
PutHelp("PB4D_NUMLOT",{"N˙mero do lote atribuÌdo pelo","prestador ao enviar um conjunto de guias para","a operadora."}, {},{},.T.)
PutHelp("PB4D_NUMPRO",{"N˙mero do protocolo atribuÌdo","pela operadora ao lote de guias","encaminhado pelo prestador."}, {},{},.T.)
PutHelp("PB4D_GLOPRT",{"CÛdigo do motivo de glosa do","protocolo."}, {},{},.T.)
PutHelp("PB4D_JUSPRO",{"Justificativa do prestador","para apresentaÁ„o do recurso de glosa"}, {},{},.T.)
PutHelp("PB4D_ACAPRO",{"Indica se o recurso apresentado","pelo prestador para o protocolo","foi acatado pela operadora."}, {},{},.T.)
PutHelp("PB4D_GUIPRE",{"N˙mero identificador da guia a","que se refere o recurso."}, {},{},.T.)
PutHelp("PB4D_GLOGUI",{"CÛdigo do motivo de glosa da guia."}, {},{},.T.)
PutHelp("PB4D_JUSGUI",{"Justificativa do prestador para","apresentaÁ„o do recurso de glosa."}, {},{},.T.)
PutHelp("PB4D_ACAGUI",{"Indica se o recurso apresentado","pelo prestador para a guia foi acatado","pela operadora."}, {},{},.T.)
PutHelp("PB4D_TOTREC",{"Valor total das guias ou dos","procedimentos apresentados como recurso","pelo prestador."}, {},{},.T.)
PutHelp("PB4D_TOTACA",{"Valor total acatado pela","operadora do que foi apresentado no","recurso de glosa."}, {},{},.T.)
PutHelp("PB4D_DATREC",{"Data em que o prestador","est· apresentando o recurso de","glosa."}, {},{},.T.)
//B4E
PutHelp("PB4E_DATPRO",{"Data de realizaÁ„o do procedimento","ou itens assistenciais"}, {},{},.T.)
PutHelp("PB4E_CODPAD",{"CÛdigo da tabela utilizada para identificar os","procedimentos ou itens assistenciais."}, {},{},.T.)
PutHelp("PB4E_CODPRO",{"CÛdigo identificador do procedimento","conforme tabela de domÌnio."}, {},{},.T.)
PutHelp("PB4E_DATFIN",{"Data final do perÌodo de internaÁ„o"}, {},{},.T.)
PutHelp("PB4E_GRAUPA",{"Grau de participaÁ„o do profissional","na equipe executante do serviÁo"}, {},{},.T.)
PutHelp("PB4E_CODGLO",{"CÛdigo do motivo da glosa do","procedimento ou item assistencial,"}, {},{},.T.)
PutHelp("PB4E_GLOTIS",{"CÛdigo do motivo da glosa do","procedimento ou item assistencial,"}, {},{},.T.)
PutHelp("PB4E_VLRREC",{"Valor da guia ou do","procedimento apresentado como recurso pelo","prestador."}, {},{},.T.)
PutHelp("PB4E_JUSPRE",{"Justificativa do prestador","para apresentaÁ„o do recurso","de glosa"}, {},{},.T.)
PutHelp("PB4E_VLRACA",{"Valor da guia ou do","procedimento recursado acatado pela","operadora."}, {},{},.T.)
PutHelp("PB4E_JUSOPE",{"Justificativa da","operadora ao n„o deferir totalmente","o recurso de glosa"}, {},{},.T.)
PutHelp("PBA0_PRZREC",{"Prazo em dias para o","Prestador apresentar","o recurso de glosa"}, {},{},.T.)
PutHelp("PBA0_MAXRG" ,{"Quantidade m·xima para","solicitar recurso de glosa","para uma mesma glosa"}, {},{},.T.)

cTexto += 'Atualizacao dos helps de campos' + CRLF

Return cTexto

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ PlsAtuHlp∫ Autor ≥ TOTVS              ∫ Data ≥ 30/04/2014  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao para inserir dados na BCQ							    ≥±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ SIGAPLS                                                    ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function PLSAtuBCQ()
Local cTexto := ''
Local aBCQ   := {}

DbSelectArea("BCQ")
BCQ->(dbSetOrder(1)) //BCQ_FILIAL + BCQ_CODOPE + BCQ_ALIAS

If (!BCQ->(MsSeek(xFilial("BCQ")+cCodOpe+"B4D")))

	RecLock("BCQ",.T.)
	BCQ->BCQ_FILIAL := xFilial('BCQ')
	BCQ->BCQ_CODOPE := cCodOpe
	BCQ->BCQ_ALIAS  := "B4D"
	BCQ->BCQ_PODEXC := "0"
	BCQ->BCQ_PROPRI := "1"
	MsUnLock()

	cTexto += 'Registro adicionado na tabela BCQ.' + CRLF

Else
	cTexto += 'Registro j· existia na BCQ.' + CRLF
EndIf

Return cTexto


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ LoadGTISS∫ Autor ≥Everton M. Fernandes∫ Data ≥  13/02/2014 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Carrega a configuraÁ„o das guias do Portal                 ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function LoadGTISS()
LOCAL nI		:= {}

LOCAL aB7B		:= {}
LOCAL aB7C		:= {}
LOCAL aBCL		:= {}
LOCAL aBTP		:= {}
LOCAL aBCS		:= {}
LOCAL aBCM		:= {}
LOCAL aBCG		:= {}
Local aTabelas :={aB7B,aB7C,aBCL,aBCS,aBCM,aBCG}

TCSQLEXEC("DELETE FROM "+RetSqlName("BCL")+" WHERE BCL_TIPGUI IN ('10')")
TCSQLEXEC("DELETE FROM "+RetSqlName("BCM")+" WHERE BCM_TIPGUI IN ('10')")
//TCSQLEXEC("DELETE FROM "+RetSqlName("BCQ")+" WHERE BCQ_ALIAS IN ('B')")
TCSQLEXEC("DELETE FROM "+RetSqlName("BCS")+" WHERE BCS_TIPGUI IN ('10')")

Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         1},{"B7B_DESCRI","REGISTRO ANS        "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cRegAns             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","001"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",         6},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         3},{"B7B_DESCRI","NOME DA OPERADORA   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomOpe             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",       100},{"B7B_TIPO","T"},{"B7B_GRUPO","001"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        70},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         4},{"B7B_DESCRI","OBJETO DO RECURSO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cObjRec             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        20},{"B7B_TIPO","C"},{"B7B_GRUPO","001"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","1=Recurso de Protocolo;2=Recurso de Guia;=                                                          "},{"B7B_MAXLEN",         1},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         5},{"B7B_DESCRI","NRO GUIA GLO OPERADO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cGloOpe             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","001"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        20},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         6},{"B7B_DESCRI","CODIGO NA OPERADORA "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodOpe             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        50},{"B7B_TIPO","T"},{"B7B_GRUPO","002"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        14},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         7},{"B7B_DESCRI","NOME DO CONTRATADO  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomCon             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        75},{"B7B_TIPO","T"},{"B7B_GRUPO","002"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        70},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         8},{"B7B_DESCRI","NUMERO DO LOTE      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumLot             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        50},{"B7B_TIPO","T"},{"B7B_GRUPO","003"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        12},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         9},{"B7B_DESCRI","NUMERO DO PROTOCOLO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumPro             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        50},{"B7B_TIPO","T"},{"B7B_GRUPO","003"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        12},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        10},{"B7B_DESCRI","COD. GLOSA PROTOCOLO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cGloPrt             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","003"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                      																																	"},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",         4},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        11},{"B7B_DESCRI","JUSTIF GLOSA PROTOCO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cJusPro             "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",       100},{"B7B_TIPO","T"},{"B7B_GRUPO","003"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",       150},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        12},{"B7B_DESCRI","ACATADO             "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAcaPro             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","C"},{"B7B_GRUPO","003"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","S=Sim;N=Nao;=                                                                                       "},{"B7B_MAXLEN",         1},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        13},{"B7B_DESCRI","NRO GUIA PRESTADOR  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cGuiPre             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        75},{"B7B_TIPO","T"},{"B7B_GRUPO","004"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        20},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        14},{"B7B_DESCRI","NRO GUIA ATRIB OPERA"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAtrOpe             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        75},{"B7B_TIPO","T"},{"B7B_GRUPO","004"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        20},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        15},{"B7B_DESCRI","SENHA               "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cSenha              "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        50},{"B7B_TIPO","T"},{"B7B_GRUPO","004"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        20},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        16},{"B7B_DESCRI","CODIGO GLOSA DA GUIA"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cGloGui             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","004"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                      																																	"},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",         4},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        17},{"B7B_DESCRI","JUSTIF GLOSA GUIA   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cJusGui             "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",       100},{"B7B_TIPO","T"},{"B7B_GRUPO","004"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",       150},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        18},{"B7B_DESCRI","ACATADO             "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAcaGui             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","C"},{"B7B_GRUPO","004"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","S=Sim;N=Nao;=                                                                                       "},{"B7B_MAXLEN",         1},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        19},{"B7B_DESCRI","DATA DE REALIZACAO  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cDatPro             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        10},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'99/99/9999');                                                      "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        20},{"B7B_DESCRI","DATA FINAL PERIODO  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cDatFim             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        10},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        21},{"B7B_DESCRI","TABELA              "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodPad             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        20},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",         2},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        22},{"B7B_DESCRI","PROC/ITEM ASSISTENCI"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodPro             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","fChkCodPro('cCodPad','cCodPro','cDesPro','0,1,2,3,4,6,7,8','B4D_USUARI','cRda')                                                                       "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                         																																					"},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        10},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        23},{"B7B_DESCRI","DESCRICAO           "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cDesPro             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        75},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",       150},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        24},{"B7B_DESCRI","GRAU DE PARTICIPACAO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cGrauPa             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                      																																	"},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",         2},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        25},{"B7B_DESCRI","CODIGO DA GLOSA     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodGlo             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                      																																	"},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",         4},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        26},{"B7B_DESCRI","VALOR RECURSADO     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cVlrRec             "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        14},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","return FormatMoeda(this, event, ',', '.');                                                          "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        27},{"B7B_DESCRI","JUSTIF PRESTADOR    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cJusPre             "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",       100},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",       150},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        28},{"B7B_DESCRI","VALOR ACATADO       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cVlrAca             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        14},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                           "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        29},{"B7B_DESCRI","JUSTIF OPERADORA    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cJusOpe             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",       100},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",       450},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        30},{"B7B_DESCRI","VLR TOTAL RECURSADO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cTotRec             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","006"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        14},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","return FormatMoeda(this, event, ',', '.');                                                          "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        31},{"B7B_DESCRI","VLR TOTAL ACATADO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cTotAca             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","006"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        14},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","return FormatMoeda(this, event, ',', '.');                                                          "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        32},{"B7B_DESCRI","DATA DO RECURSO     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cDatRec             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","006"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","<%=Date()%>                                                                                                                                                                                             "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",        10},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'99/99/9999');                                                      "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        33},{"B7B_DESCRI","ASS CONTRATADO      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        50},{"B7B_TIPO","T"},{"B7B_GRUPO","006"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",         0},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        34},{"B7B_DESCRI","DATA ASS OPERADORA  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        25},{"B7B_TIPO","T"},{"B7B_GRUPO","006"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",         0},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        35},{"B7B_DESCRI","ASS OPERADORA       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        50},{"B7B_TIPO","T"},{"B7B_GRUPO","006"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",         0},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","10"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         2},{"B7B_DESCRI","NRO GUIA PRESTADOR  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumAut             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        50},{"B7B_TIPO","T"},{"B7B_GRUPO","001"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_MASCAR","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_CMPTOT","          "},{"B7B_DETALH","                                                                                                                                                      "},{"B7B_TIPGRV"," "},{"B7B_CMPUSU","          "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_ACTION","                                                                                                                            "},{"B7B_CBOX","                                                                                                    "},{"B7B_MAXLEN",         0},{"B7B_IMPRIM","S"},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CSS","                                                  "}})

Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","10"},{"B7C_TISVER","       "},{"B7C_ORDEM","001"},{"B7C_DESCRI","RECURSO DE GLOSA                                                                                    "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_TISVER","3.01.00"},{"B7C_VARGRU","GrpRecGlo      "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","10"},{"B7C_TISVER","       "},{"B7C_ORDEM","002"},{"B7C_DESCRI","DADOS DO CONTRATADO                                                                                 "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_TISVER","3.01.00"},{"B7C_VARGRU","GrpDadContr    "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","10"},{"B7C_TISVER","       "},{"B7C_ORDEM","003"},{"B7C_DESCRI","DADOS DO RECURSO DO PROTOCOLO                                                                       "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_TISVER","3.01.00"},{"B7C_VARGRU","GrpDadProt     "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","10"},{"B7C_TISVER","       "},{"B7C_ORDEM","004"},{"B7C_DESCRI","DADOS DO RECURSO DA GUIA                                                                            "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_TISVER","3.01.00"},{"B7C_VARGRU","GrpDadGuia     "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","10"},{"B7C_TISVER","       "},{"B7C_ORDEM","005"},{"B7C_DESCRI","DADOS DO RECURSO DO PROCEDIMENTO OU ITEM ASSISTENCIAL                                               "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_TISVER","3.01.00"},{"B7C_VARGRU","GrpDadItens    "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","10"},{"B7C_TISVER","       "},{"B7C_ORDEM","006"},{"B7C_DESCRI","VALORES E ASSINATURAS                                                                               "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_TISVER","3.01.00"},{"B7C_VARGRU","GrpVlrs        "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","10"},{"B7C_TISVER","       "},{"B7C_ORDEM","007"},{"B7C_DESCRI","DADOS DO RECURSO DO PROCEDIMENTO OU ITEM ASSISTENCIAL                                               "},{"B7C_TIPO","G"},{"B7C_GRUPAI","005"},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","TabItens            "},{"B7C_TISVER","3.01.00"},{"B7C_VARGRU","Grptens        "},{"B7C_FUNSAV","fMontItensRecGlo()                                                         "}})

Aadd(aBCL,{{"BCL_FILIAL","  "},{"BCL_CODOPE",cCodOpe},{"BCL_TIPGUI","10"},{"BCL_DESCRI","GUIA DE RECURSO DE GLOSA      "},{"BCL_ALIAS","BD5"},{"BCL_RDMAKE","PLSA500                                           "},{"BCL_TIPORD","1"},{"BCL_CODCOR","05"},{"BCL_FUNINI","PLSA720INI                                        "},{"BCL_TIPINI","1"},{"BCL_FUNSAI","PLSA720SAI                                        "},{"BCL_TIPSAI","1"},{"BCL_FUNEDT","PLSA720EDT                                        "},{"BCL_TIPEDT","1"},{"BCL_FUNGRV","PLSA720GRV                                        "},{"BCL_TIPGRV","1"},{"BCL_FUNMFS","PLSA720MF                                         "},{"BCL_TIPMFS","1"},{"BCL_GUIREL","  "},{"BCL_FUNPRO","PLSA720PRO                                        "},{"BCL_TIPPRO","1"},{"BCL_PERINC","1"},{"BCL_TIPFBT","1"},{"BCL_FUNBTO","                                                  "},{"BCL_QTDFOL",         2},{"BCL_FUNAJU","PLSA720AJU                                        "},{"BCL_TIPAJU","1"},{"BCL_FUNACP","PLSA720CPO                                        "},{"BCL_TIPACP","1"},{"BCL_CDORIT","1"},{"BCL_FASE","3"},{"BCL_GUIPAP"," "},{"BCL_PERGUN","        "},{"BCL_QTDCMP",         0},{"BCL_FUNCAO","                                        "},{"BCL_TISVER","3.01.00"},{"BCL_PORGRV","fProcFormRecGlo(FrmGuia); return false;                               "},{"BCL_PORIMP","                                                                   "},{"BCL_PORLOA","RECGLOLoad()                                                          "},{"BCL_PORVOL","window.location='W_PPLRECGLO.APW'                                      "},{"BCL_PORTIT","GUIA DE RECURSO DE GLOSA                                                                            "},{"BCL_PORIMG","                    "}})

Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","10"},{"BCM_CAMPO","B43_NIVPAC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","02"},{"BCM_CAMPO","BD5_DESPAC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BD5_NUMIMP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","09"},{"BCM_CAMPO","BD5_DATPRO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","10"},{"BCM_CAMPO","BD5_HORPRO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","11"},{"BCM_CAMPO","BD5_OPEUSR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD5_USUARI"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BD5_MATANT"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BD5_NOMUSR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD5_OPERDA"},{"BCM_SOMLEI","1"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","15"},{"BCM_CAMPO","BD5_CODRDA"},{"BCM_SOMLEI","1"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","17"},{"BCM_CAMPO","BD5_NOMRDA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","18"},{"BCM_CAMPO","BD5_LOCATE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","18"},{"BCM_CAMPO","BD5_TIPRDA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","19"},{"BCM_CAMPO","BD5_CODLOC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","20"},{"BCM_CAMPO","BD5_DESLOC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BD5_DESCI3"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BD5_ENDLOC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD5_CODESP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","23"},{"BCM_CAMPO","BD5_DESESP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","26"},{"BCM_CAMPO","BD5_CID   "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","27"},{"BCM_CAMPO","BD5_DESCID"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","27"},{"BCM_CAMPO","BD5_OPESOL"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","28"},{"BCM_CAMPO","BD5_ESTSOL"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","29"},{"BCM_CAMPO","BD5_SIGLA "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BD5_CIDSEC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","31"},{"BCM_CAMPO","BD5_DSCDSC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","31"},{"BCM_CAMPO","BD5_REGSOL"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","32"},{"BCM_CAMPO","BD5_NOMSOL"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","34"},{"BCM_CAMPO","BD5_ATEAMB"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","34"},{"BCM_CAMPO","BD5_TIPPAC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","35"},{"BCM_CAMPO","BD5_CDPFSO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","36"},{"BCM_CAMPO","BD5_CODEMP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","37"},{"BCM_CAMPO","BD5_MATRIC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","38"},{"BCM_CAMPO","BD5_CDPFRE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","38"},{"BCM_CAMPO","BD5_TIPREG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","39"},{"BCM_CAMPO","BD5_CPFUSR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","40"},{"BCM_CAMPO","BD5_IDUSR "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","41"},{"BCM_CAMPO","BD5_DATNAS"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","42"},{"BCM_CAMPO","BD5_CPFRDA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","43"},{"BCM_CAMPO","BD5_VALOR "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","44"},{"BCM_CAMPO","BD5_VLRBPR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","45"},{"BCM_CAMPO","BD5_VLRGLO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","46"},{"BCM_CAMPO","BD5_OPELOT"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","47"},{"BCM_CAMPO","BD5_VLRPF "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","48"},{"BCM_CAMPO","BD5_VLRBPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BD5_NUMLOT"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","50"},{"BCM_CAMPO","BD5_VLRPAG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","51"},{"BCM_CAMPO","BD5_SEQPF "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","52"},{"BCM_CAMPO","BD5_NUMATE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","53"},{"BCM_CAMPO","BD5_DIGITO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","54"},{"BCM_CAMPO","BD5_FASE  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","55"},{"BCM_CAMPO","BD5_SITUAC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD5_CONEMP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","57"},{"BCM_CAMPO","BD5_MESPAG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","58"},{"BCM_CAMPO","BD5_VERCON"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","59"},{"BCM_CAMPO","BD5_ANOPAG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD5_SUBCON"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","61"},{"BCM_CAMPO","BD5_VERSUB"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","62"},{"BCM_CAMPO","BD5_LOCAL "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","63"},{"BCM_CAMPO","BD5_MATVID"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","64"},{"BCM_CAMPO","BD5_DTDIGI"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","74"},{"BCM_CAMPO","BD5_MATUSA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","76"},{"BCM_CAMPO","BD5_QTDEVE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","82"},{"BCM_CAMPO","BD5_VLRMAN"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","88"},{"BCM_CAMPO","BD5_PACOTE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","89"},{"BCM_CAMPO","BD5_VLRPAC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","90"},{"BCM_CAMPO","BD5_SENHA "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","91"},{"BCM_CAMPO","BD5_CID3  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","92"},{"BCM_CAMPO","BD5_CID4  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","93"},{"BCM_CAMPO","BD5_DESCI4"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","94"},{"BCM_CAMPO","BD5_CID5  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","95"},{"BCM_CAMPO","BD5_DESCI5"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","96"},{"BCM_CAMPO","BD5_REGEXE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","97"},{"BCM_CAMPO","BD5_NOMEXE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","99"},{"BCM_CAMPO","BD5_ESTEXE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","A0"},{"BCM_CAMPO","BD5_SIGEXE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD5_VLRTAD"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD5_VLRTPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","B4"},{"BCM_CAMPO","BD5_NRAEMP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","B5"},{"BCM_CAMPO","BD5_NRAOPE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","B6"},{"BCM_CAMPO","BD5_CODPLA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","b7"},{"BCM_CAMPO","BD5_DESPLA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","B9"},{"BCM_CAMPO","BD5_TPGRV "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","C1"},{"BCM_CAMPO","BD5_PODRFS"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","C5"},{"BCM_CAMPO","BD5_SEQIMP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","D4"},{"BCM_CAMPO","BD5_BLOPAG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","D5"},{"BCM_CAMPO","BD5_MOTBPG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","D6"},{"BCM_CAMPO","BD5_DESBPG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","F0"},{"BCM_CAMPO","BD5_TIPSAI"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","Z1"},{"BCM_CAMPO","BD5_NUMTIT"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","Z2"},{"BCM_CAMPO","BD5_PARCEL"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","Z3"},{"BCM_CAMPO","BD5_TIPTIT"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","Z4"},{"BCM_CAMPO","BD5_TIPMAJ"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","Z5"},{"BCM_CAMPO","BD5_LOTGUI"},{"BCM_SOMLEI","1"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD5_LOCREQ"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD5"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD5_PREFIX"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","06"},{"BCM_CAMPO","BD6_IMGSTA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BD6_CODPAD"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BD6_SEQUEN"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","08"},{"BCM_CAMPO","BD6_CODPRO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","09"},{"BCM_CAMPO","BD6_DESPRO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","10"},{"BCM_CAMPO","BD6_HORPRO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","10"},{"BCM_CAMPO","BD6_QTDPRO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","11"},{"BCM_CAMPO","BD6_VLRBPR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD6_QTDAPR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD6_VLRGLO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BD6_VLRBPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BD6_VLRPF "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD6_VLRPAG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD6_YVLGAP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD6_YVLRAP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","15"},{"BCM_CAMPO","BD6_VLRACB"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","20"},{"BCM_CAMPO","BD6_FASE  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD6_CODESP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD6_PERTAD"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","23"},{"BCM_CAMPO","BD6_VLRTAD"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD6_TPPF  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD6_VLRTPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BD6_ALIAPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BD6_DALIPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","47"},{"BCM_CAMPO","BD6_STATUS"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","48"},{"BCM_CAMPO","BD6_DATPRO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","50"},{"BCM_CAMPO","BD6_OPEINT"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","54"},{"BCM_CAMPO","BD6_DNIVAU"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD6_NIVAUT"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","57"},{"BCM_CAMPO","BD6_NIVCRI"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD6_NOMSOL"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","62"},{"BCM_CAMPO","BD6_CDPFSO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","83"},{"BCM_CAMPO","BD6_PROCCI"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","84"},{"BCM_CAMPO","BD6_VIA   "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","85"},{"BCM_CAMPO","BD6_PERVIA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","90"},{"BCM_CAMPO","BD6_SEQPF "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","92"},{"BCM_CAMPO","BD6_QTD1  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","93"},{"BCM_CAMPO","BD6_PERC1 "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","94"},{"BCM_CAMPO","BD6_QTD2  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","95"},{"BCM_CAMPO","BD6_PERC2 "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","96"},{"BCM_CAMPO","BD6_QTD3  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","97"},{"BCM_CAMPO","BD6_PERC3 "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","98"},{"BCM_CAMPO","BD6_QTD4  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","99"},{"BCM_CAMPO","BD6_PERC4 "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A0"},{"BCM_CAMPO","BD6_QTD5  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A1"},{"BCM_CAMPO","BD6_PERC5 "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD6_QTD6  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD6_NIVEL "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD6_PERC6 "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A4"},{"BCM_CAMPO","BD6_CDNV01"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A5"},{"BCM_CAMPO","BD6_CDNV02"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A5"},{"BCM_CAMPO","BD6_CODTAB"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A6"},{"BCM_CAMPO","BD6_CDNV03"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A7"},{"BCM_CAMPO","BD6_CDNV04"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B0"},{"BCM_CAMPO","BD6_CODPLA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B0"},{"BCM_CAMPO","BD6_VLRMAN"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B3"},{"BCM_CAMPO","BD6_DALITB"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B5"},{"BCM_CAMPO","BD6_ALIATB"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B5"},{"BCM_CAMPO","BD6_PERCOP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C0"},{"BCM_CAMPO","BD6_VLRAPR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C3"},{"BCM_CAMPO","BD6_INTERC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C4"},{"BCM_CAMPO","BD6_TIPINT"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C6"},{"BCM_CAMPO","BD6_TIPUSR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C7"},{"BCM_CAMPO","BD6_MODCOB"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C8"},{"BCM_CAMPO","BD6_QUACOB"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C9"},{"BCM_CAMPO","BD6_GUIACO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D3"},{"BCM_CAMPO","BD6_PERHES"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D4"},{"BCM_CAMPO","BD6_OPEORI"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D4"},{"BCM_CAMPO","BD6_PROREL"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D5"},{"BCM_CAMPO","BD6_PRPRRL"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D6"},{"BCM_CAMPO","BD6_CDPDRC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E3"},{"BCM_CAMPO","BD6_FATMUL"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E7"},{"BCM_CAMPO","BD6_BLOCPA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E7"},{"BCM_CAMPO","BD6_CHVNIV"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_BLOPAG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_DESBPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_DESBPG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_TPTABP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F1"},{"BCM_CAMPO","BD6_ENVCON"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F1"},{"BCM_CAMPO","BD6_MOTBPG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F4"},{"BCM_CAMPO","BD6_MOTBPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F4"},{"BCM_CAMPO","BD6_PAGRDA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F5"},{"BCM_CAMPO","BD6_VRPRDA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G1"},{"BCM_CAMPO","BD6_CONSFR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G2"},{"BCM_CAMPO","BD6_F_VLOR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G3"},{"BCM_CAMPO","BD6_F_VFRA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G4"},{"BCM_CAMPO","BD6_F_PPER"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G5"},{"BCM_CAMPO","BD6_F_TXOR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G6"},{"BCM_CAMPO","BD6_F_TOOR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G7"},{"BCM_CAMPO","BD6_F_POTX"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G8"},{"BCM_CAMPO","BD6_CODERR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G8"},{"BCM_CAMPO","BD6_PAGAPR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G9"},{"BCM_CAMPO","BD6_CDTBRC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G9"},{"BCM_CAMPO","BD6_SEQIMP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G9"},{"BCM_CAMPO","BD6_VLTXPG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","H1"},{"BCM_CAMPO","BD6_DALITC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","H2"},{"BCM_CAMPO","BD6_MATCOB"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","H3"},{"BCM_CAMPO","BD6_NOMCOB"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I0"},{"BCM_CAMPO","BD6_YVLOPM"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I1"},{"BCM_CAMPO","BD6_RDAEDI"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I2"},{"BCM_CAMPO","BD6_NOMEDI"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I3"},{"BCM_CAMPO","BD6_TRDAED"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I4"},{"BCM_CAMPO","BD6_RPEDI "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I5"},{"BCM_CAMPO","BD6_TPRDAE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I6"},{"BCM_CAMPO","BD6_CNPJED"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I7"},{"BCM_CAMPO","BD6_MAJORA"},{"BCM_SOMLEI","1"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I8"},{"BCM_CAMPO","BD6_LOTGUI"},{"BCM_SOMLEI","1"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BD7_CODUNM"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","09"},{"BCM_CAMPO","BD7_NLANC "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","11"},{"BCM_CAMPO","BD7_CODRDA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD7_NOMRDA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD7_REGPRE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","15"},{"BCM_CAMPO","BD7_NOMPRE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","16"},{"BCM_CAMPO","BD7_CDPFPR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","18"},{"BCM_CAMPO","BD7_SIGLA "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","19"},{"BCM_CAMPO","BD7_ESTPRE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","20"},{"BCM_CAMPO","BD7_PERCEN"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","20"},{"BCM_CAMPO","BD7_PRTXPG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BD7_CODPLA"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BD7_SEQUEN"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD7_VLRPAG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","23"},{"BCM_CAMPO","BD7_TIPCOE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","24"},{"BCM_CAMPO","BD7_COEFUT"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD7_ALIAUS"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD7_DALIUS"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","31"},{"BCM_CAMPO","BD7_CODPAD"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","32"},{"BCM_CAMPO","BD7_CODPRO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BD7_PODDIG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","34"},{"BCM_CAMPO","BD7_TPPRAD"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","35"},{"BCM_CAMPO","BD7_VLRBPR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","36"},{"BCM_CAMPO","BD7_VLRAPR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","37"},{"BCM_CAMPO","BD7_VLRMAN"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","38"},{"BCM_CAMPO","BD7_VLRGLO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","39"},{"BCM_CAMPO","BD7_PERADC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","40"},{"BCM_CAMPO","BD7_PROCAD"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","41"},{"BCM_CAMPO","BD7_PERAC "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","42"},{"BCM_CAMPO","BD7_CHAC  "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","44"},{"BCM_CAMPO","BD7_CODCRI"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","45"},{"BCM_CAMPO","BD7_DESCRI"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","51"},{"BCM_CAMPO","BD7_MODCOB"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","52"},{"BCM_CAMPO","BD7_DESERR"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","54"},{"BCM_CAMPO","BD7_DSCCLI"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","55"},{"BCM_CAMPO","BD7_FATMUL"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD7_ACCCLI"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD7_REFTDE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","57"},{"BCM_CAMPO","BD7_UNITDE"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD7_BLOPAG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD7_MOTBLO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","61"},{"BCM_CAMPO","BD7_DESBLO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","62"},{"BCM_CAMPO","BD7_VLRBLO"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","64"},{"BCM_CAMPO","BD7_PERHES"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","66"},{"BCM_CAMPO","BD7_VLRTPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","67"},{"BCM_CAMPO","BD7_COEFPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","68"},{"BCM_CAMPO","BD7_TPCOPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","69"},{"BCM_CAMPO","BD7_PERPF "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","70"},{"BCM_CAMPO","BD7_ALIPF "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","71"},{"BCM_CAMPO","BD7_DALIPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","71"},{"BCM_CAMPO","BD7_FTMTPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","79"},{"BCM_CAMPO","BD7_CODESP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","80"},{"BCM_CAMPO","BD7_DESESP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","85"},{"BCM_CAMPO","BD7_PDCGAU"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","85"},{"BCM_CAMPO","BD7_VLRPF "},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","86"},{"BCM_CAMPO","BD7_VLCGAN"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","86"},{"BCM_CAMPO","BD7_VLRTAX"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","87"},{"BCM_CAMPO","BD7_USCGAN"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","98"},{"BCM_CAMPO","BD7_PROBD7"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A0"},{"BCM_CAMPO","BD7_VLRBPF"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A1"},{"BCM_CAMPO","BD7_CODUNC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A1"},{"BCM_CAMPO","BD7_VLRTAD"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD7_RFTDEC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD7_SEQIMP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD7_PRCHES"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A4"},{"BCM_CAMPO","BD7_VTXPCT"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A5"},{"BCM_CAMPO","BD7_VTXPAP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A6"},{"BCM_CAMPO","BD7_PROCCI"},{"BCM_SOMLEI","1"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A7"},{"BCM_CAMPO","BD7_MAJORA"},{"BCM_SOMLEI","1"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A8"},{"BCM_CAMPO","BD7_LOTGUI"},{"BCM_SOMLEI","1"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_PRTXPG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_VLTXAP"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_VLTXPG"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","M7"},{"BCM_CAMPO","BD6_SEQREC"},{"BCM_SOMLEI","0"}})
Aadd(aBCM,{{"BCM_FILIAL","  "},{"BCM_CODOPE",cCodOpe},{"BCM_TIPGUI","10"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","M6"},{"BCM_CAMPO","BD6_SITRG "},{"BCM_SOMLEI","0"}})



Aadd(aBCS,{{"BCS_FILIAL",xFilial('BCS')},{"BCS_CODOPE",cCodOpe},{"BCS_TIPGUI","10"},{"BCS_ALIAS","BD5"/*"B4D"*/},{"BCS_TIPO","2"},{"BCS_CKEY","F8"},{"BCS_SOMLEI","0"},{"BCS_ORDMON","01"},{"BCS_ORDGRV","01"},{"BCS_GRVAUT","1"},{"BCS_OBRIG","1"},{"BCS_LININI",1},{"BCS_LINFIN",350},{"BCS_COLINI",2},{"BCS_COLFIN",167},{"BCS_ORDFOL","01"},{"BCS_EXPF",""},{"BCS_BOTITE",""},{"BCS_GEROBJ",""}})
Aadd(aBCS,{{"BCS_FILIAL",xFilial('BCS')},{"BCS_CODOPE",cCodOpe},{"BCS_TIPGUI","10"},{"BCS_ALIAS","BD6"/*"B4D"*/},{"BCS_TIPO","1"},{"BCS_CKEY","F9"},{"BCS_SOMLEI","0"},{"BCS_ORDMON","02"},{"BCS_ORDGRV","02"},{"BCS_GRVAUT","1"},{"BCS_OBRIG","1"},{"BCS_LININI",1},{"BCS_LINFIN",100},{"BCS_COLINI",2},{"BCS_COLFIN",350},{"BCS_ORDFOL","02"},{"BCS_EXPF","PLSA720BAJ"},{"BCS_BOTITE",""},{"BCS_GEROBJ",""}})
Aadd(aBCS,{{"BCS_FILIAL",xFilial('BCS')},{"BCS_CODOPE",cCodOpe},{"BCS_TIPGUI","10"},{"BCS_ALIAS","BD7"/*"B4D"*/},{"BCS_TIPO","1"},{"BCS_CKEY","F8"},{"BCS_SOMLEI","0"},{"BCS_ORDMON","03"},{"BCS_ORDGRV","03"},{"BCS_GRVAUT","0"},{"BCS_OBRIG","1"},{"BCS_LININI",105},{"BCS_LINFIN",167},{"BCS_COLINI",2},{"BCS_COLFIN",350},{"BCS_ORDFOL","02"},{"BCS_EXPF","PLSA720BAJ"},{"BCS_BOTITE",""},{"BCS_GEROBJ",""}})
Aadd(aBCG,{{"BCG_FILIAL","  "},{"BCG_CODOPE",cCodOpe},{"BCG_CODLDP","0010"},{"BCG_DESCRI","MOVIMENTACAO DE RECURSO DE GLOSA                            "}})
	For nI:=1 to Len(aTabelas) 
		If Len(aTabelas[nI]) > 0
		    cAlias := substr(aTabelas[nI][1][1][1],1,3)  
		    SX2->(DbSetOrder(1))
		    If SX2->(MsSeek(cAlias))
			    DbSelectArea(cAlias)
			    DbSetOrder(1)
			    //If  !MsSeek(xFilial(cAlias))        
					PlsLoadAlias(cAlias,aTabelas[nI])
				//Endif
			Endif
		Endif
	Next nI

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥PlsLoadAlias∫ Autor ≥Everton M. Fernandes∫ Data ≥13/02/2014 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Carrega os dados de forma genÈrica                         ≥±±
±±∫          ≥ Copiado do PLSLOAD                                         ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function PlsLoadAlias(cAlias,aTrab)

LOCAL nY		:= 0
LOCAL nX		:= 0
LOCAL cFil		:= xFilial(cAlias)//PLSRETDAD( aTrab[1],cAlias+"_FILIAL","" )
LOCAL cTipGui	:= PLSRETDAD( aTrab[1],cAlias+"_TIPGUI","" )
LOCAL cVerTis	:= PLSRETDAD( aTrab[1],cAlias+"_TISVER","" )
LOCAL cChave	:= ""
LOCAL cCampo	:= ""
LOCAL cCodTab	:= ""
LOCAL cGrupai	:= ""
LOCAL cB7AAlias := ""
LOCAL cAliPai	:= ""

LOCAL lInclui	:= .T.

If !Empty(AllTrim(cFil+cTipGui)) .OR. cAlias $ 'BTP,BCG'
	
	DbSelectArea(cAlias)    

	ProcRegua(Len(aTrab))
		
	For nX := 1 to Len(aTrab)
		
		cFil	:= xFilial(cAlias)//PLSRETDAD( aTrab[nX],cAlias+"_FILIAL","" )
		cTipGui	:= PLSRETDAD( aTrab[nX],cAlias+"_TIPGUI","" )
		cVerTis	:= PLSRETDAD( aTrab[nX],cAlias+"_TISVER","" )
		
		Do Case
			Case cAlias == "BCL"
				//cFil := _Filial
				cCodOpe := PlsIntPad()
				cChave := cFil+cCodOpe+cTipGui
			Case cAlias == "B7B"
				cOrdem		:= PLSRETDAD( aTrab[nX],cAlias+"_ORDEM","" )
				cChave := cFil+cTipGui+cVerTis+alltrim(str(cOrdem))
				B7B->( DbSetOrder(2) )
			Case cAlias == "B7C"
				cGrupai	:= PadR(PLSRETDAD( aTrab[nX],"B7C_GRUPAI","" ),posicione("SX3",2,"B7C_GRUPAI","X3_TAMANHO") )
				cOrdem		:= PLSRETDAD( aTrab[nX],"B7C_ORDEM","" )
				cChave := cFil+cTipGui+cVerTis+cGrupai+cOrdem
				B7C->( DbSetOrder(1) )
			Case cAlias == "BCS"
				//BCS_FILIAL+BCS_CODOPE+BCS_TIPGUI+BCS_ALIAS
				BCS->( DbSetOrder(1) )
				cChave := cFil+cCodOpe+cTipGui+PLSRETDAD( aTrab[nX],"BCS_ALIAS","" )
			Case cAlias == "BCM"
				//BCM_FILIAL+BCM_CODOPE+BCM_TIPGUI+BCM_ALIAS+BCM_ORDEM+BCM_CAMPO
				BCM->( DbSetOrder(1) )
				cChave := cFil+;
							PLSRETDAD( aTrab[nX],"BCM_CODOPE","" )+;
							PLSRETDAD( aTrab[nX],"BCM_TIPGUI","" )+;
							PLSRETDAD( aTrab[nX],"BCM_ALIAS","" )+;
							PLSRETDAD( aTrab[nX],"BCM_ORDEM","" )+;
							PLSRETDAD( aTrab[nX],"BCM_CAMPO","" )
			Case cAlias == "BCG"
				//BCG_FILIAL+BCG_CODLDP+BCG_CODOPE
				BCG->( DbSetOrder(1) )
				cChave := cFil+PLSRETDAD( aTrab[nX],"BCG_CODLDP","" )+cCodOpe
		EndCase
		
		lInclui := !&(cAlias)->(DbSeek(cChave))
		
		RecLock(cAlias,lInclui)
		
		IncProc(Alltrim(X2Nome(cAlias))+"...")
					
		For nY := 1 to Len(aTrab[nX])
	
			If !("_FILIAL" $ aTrab[nX][nY][1])
				If ValType(aTrab[nX][nY][2])<>"U"
					FieldPut(FieldPos(aTrab[nX][nY][1]),aTrab[nX][nY][2])
				EndIf
		   	Else
				FieldPut(FieldPos(aTrab[nX][nY][1]),xFilial(cAlias))
			Endif

		Next nY		
			
		MsUnlock()
	
	Next nX
EndIf


Return

