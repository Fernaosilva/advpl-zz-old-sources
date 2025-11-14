#INCLUDE "protheus.ch"
#INCLUDE "bpmprocinc.ch"
#INCLUDE "bpmprocs.ch"

#DEFINE PROC_INCLUSAO  1
#DEFINE PROC_CONSULTA  2
#DEFINE PROC_ALTERACAO 3
#DEFINE PROC_EXCLUSAO  4
#DEFINE PROC_SEMPERMIS 0

#DEFINE APROCS_APROCS_IT  8
#DEFINE APROCS_PROC       1
#DEFINE APROCS_VRPROC     2
#DEFINE APROCS_NOME       3
#DEFINE APROCS_REGIP4     4
#DEFINE APROCS_GRUPOS     5
#DEFINE APROCS_SUBPROCS   6
#DEFINE APROCS_ANTECESSOR 7
#DEFINE APROCS_PROCESSADO 8

#DEFINE APROCS_SUBPROCS_IT     3
#DEFINE APROCS_SUBPROCS_NOME   1
#DEFINE APROCS_SUBPROCS_REGIP4 2
#DEFINE APROCS_SUBPROCS_ARVORE 3


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥BPMPROCS  ∫Autor  ≥Marcello            ∫Fecha ≥             ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Programa para a manutencao do cadastro de processos.        ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ BPM - Desenhador                                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function BPMProcs()
	Local oDlg
	Local oTreeProc
	Local aScrRes := {}
	
	//Cria os arquivos com as definicoes dos shapes
	BPMCriaIP6()
	BPMCriaIP7()
	BPMAjustaSXB()
	DBSelectArea("IP4")
	DBSelectArea("IP5")
	DBSelectArea("IP8")
	DBSelectArea("IP9")
	DBSelectArea("IP4")
	aScrRes := MsAdvSize(,.F.,400)
	oDlg:=TDialog():New(aScrRes[7],0,aScrRes[6],aScrRes[5],STR0001,,,,,,,,,.T.,,,,,) //"BPM - Processos"
		oTreeProc:=TreeProcs():New(oDlg)
		oDlg:bInit := {|| oTreeProc:CarProc(),oTreeProc:VerBtn()}
	oDlg:Activate(,,,,{|| oTreeProc:Free()})
Return()
/**/
Class TreeProcs
	Data oPerm
	Data oAcesProc
	Data oEditor
	Data oViewer
	Data oSpltProc
	Data oPnlBtn
	Data oPnlTree
	Data oPnlProc
	Data oTreeProc
	Data oFolder
	Data oFldSub
	Data oBtnEnc
	Data oBtnGrv
	Data oBtnNovo
	Data oBtnAlt
	Data oBtnExc
	Data oBtnCanc
	Data oBtnCop
	Data oBtnUsr
	Data oBtnCfg
	Data oBtnShB
	//
	Data oBtnZoomT
	Data oBtnZoom_
	Data oBtnCon
	Data oSepar
	Data aViewers
	//
	Data nEstado
	Data cProcID
	Data cProcVer
	Data cProcNome
	Data cProcResp
	Data cProcDesc
	Data cNoCorrente
	Data cNoAnterior
	Data lNovaVer
	Data aProcs
	Data aGrupos
	
	Method New() constructor
	Method Free()
	Method CarProc()
	Method RefazArvore()
	Method TrocProc(nRegIP4)
	Method VerProc(a,b,c,cCargo)
	Method NovProc()
	Method AltProc()
	Method ExcProc()
	Method TelProc(oWnd)
	Method GrvProc()
	Method CopProc()
	Method CancEdic()
	Method VerBtn()
	Method VldResp(cResp,cNome)
	Method ZoomTFlx()
	Method Zoom_Flx()
	Method AltPermProc()
	Method CfgGrpProc()
EndClass
/**/
Method New(oWndTree) Class TreeProcs
	Local oBmp
	Local nG := 0
	
	::oPerm       := BPMPermFluxo():New()	//controle para manutencao de fluxos
	::oAcesProc   := BPMAcesProc():New()
	::cProcVer    := ""
	::cProcNome   := ""
	::cProcResp   := ""
	::cProcDesc   := ""
	::cNoCorrente := ""
	::cNoAnterior := ""
	::aProcs      := {}
	::aGrupos     := {}
	::nEstado     := PROC_CONSULTA
	::lNovaVer    := .F.
	::aViewers    := {}
	::oSpltProc := tSplitter():New(0,0,oWndTree,100,100,0)
		::oSpltProc:Align := CONTROL_ALIGN_ALLCLIENT
		::oPnlTree := TPanel():New(01,01,,::oSpltProc,,,,,,10,10,.F.,.T.)
			::oPnlTree:Align  := CONTROL_ALIGN_LEFT
			::oPnlTree:nWidth := 200
			::oTreeProc:=DbTree():New(00,00,10,10,::oPnlTree,,,.T.,.F.)
			::oTreeProc:Align    := CONTROL_ALIGN_ALLCLIENT
			::oTreeProc:nClrPane := RGB(221,221,221)
			::oTreeProc:bValid   := {|a,b,c,cNew| ::VerProc(a,b,c,cNew)}
		::oPnlProc := TPanel():New(01,01,,::oSpltProc,,,,,,10,10,.F.,.T.)
			::oPnlProc:Align := CONTROL_ALIGN_ALLCLIENT
		::oPnlBtn:=TPanel():New(00,00,,oWndTree,,,,,RGB(120,120,120),12,12,.F.,.F.)
 			::oPnlBtn:Align := CONTROL_ALIGN_LEFT
			oBmp := TBitmap():New(0,0,100,5000,"ger_bg1.png",,,::oPnlBtn,,,,,,,,,.T.,,)
				oBmp:lStretch:= .T.
			::oBtnEnc  := TBtnBmp():NewBar("bpm_ico_sair","bpm_ico_sair",,,,{|| oWndTree:End()},,::oPnlBtn,,,STR0002,,,,,"") //"Encerra a execuÁ„o"
				::oBtnEnc:Align  := CONTROL_ALIGN_TOP
			::oBtnCanc := TBtnBmp():NewBar("bpm_ico_fechar","bpm_ico_fechar",,,,{|| ::CancEdic()},,::oPnlBtn,,,STR0003,,,,,"") //"Cancela as alteraÁıes sobre o fluxo atual"
				::oBtnCanc:Align  := CONTROL_ALIGN_TOP
				::oBtnCanc:lVisible := .F.
			::oBtnNovo := TBtnBmp():NewBar("bpm_ico_adicionar","bpm_ico_adicionar",,,,{|| ::NovProc()},,::oPnlBtn,,,STR0004,,,,,"") //"Incluir novo fluxo de processo"
				::oBtnNovo:Align  := CONTROL_ALIGN_TOP
				::oBtnNovo:lVisible := .F.
			::oBtnCop  := TBtnBmp():NewBar("bpm_ico_copiar","bpm_ico_copiar",,,,{|| ::CopProc()},,::oPnlBtn,,,STR0005,,,,,"") //"Copiar o fluxo atual para um novo processo"
				::oBtnCop:Align  := CONTROL_ALIGN_TOP
				::oBtnCop:lVisible := .F.
			::oBtnAlt  := TBtnBmp():NewBar("bpm_ico_editar","bpm_ico_editar",,,,{|| ::AltProc()},,::oPnlBtn,,,STR0006,,,,,"") //"Altera o fluxo atual"
				::oBtnAlt:Align  := CONTROL_ALIGN_TOP
				::oBtnAlt:lVisible := .F.
			::oBtnExc  := TBtnBmp():NewBar("bpm_ico_deletar","bpm_ico_deletar",,,,{|| ::ExcProc()},,::oPnlBtn,,,STR0007,,,,,"") //"Apaga o fluxo atual"
				::oBtnExc:Align  := CONTROL_ALIGN_TOP
				::oBtnExc:lVisible := .F.
			::oBtnGrv  := TBtnBmp():NewBar("bpm_ico_gravar","bpm_ico_gravar",,,,{|| ::GrvProc()},,::oPnlBtn,,,STR0008,,,,,"") //"Grava as alteraÁıes do fluxo atual"
				::oBtnGrv:Align  := CONTROL_ALIGN_TOP
				::oBtnGrv:lVisible := .F.
			::oBtnUsr  := TBtnBmp():NewBar("bpm_ico_usuarios" ,"bpm_ico_usuarios" ,,,,{|| ::AltPermProc()},,::oPnlBtn,,,STR0009,,,,,"") //"Indica quais usu·rios/grupos ter„o acesso ao fluxo"
				::oBtnUsr:Align  := CONTROL_ALIGN_TOP
				::oBtnUsr:lVisible := .F.
			::oBtnCfg  := TBtnBmp():NewBar("ger_ico_ferramentas" ,"ger_ico_ferramentas" ,,,,{|| ::CfgGrpProc() },,::oPnlBtn,,,STR0010,,,,,"") //"ConfiguraÁ„o da ·rvore de processos"
				::oBtnCfg:Align  := CONTROL_ALIGN_TOP
				::oBtnCfg:lVisible := .F.
/*			oBtnExe  := TBtnBmp():NewBar("bpm_ico_execucao" ,"bpm_ico_execucao" ,,,,{|| ::CfgGrpProc() },,::oPnlBtn,,,STR0010,,,,,"") //"ConfiguraÁ„o da ·rvore de processos"
				oBtnExe:Align  := CONTROL_ALIGN_TOP
				oBtnExe:lVisible := .T.
			oBtnImp  := TBtnBmp():NewBar("bpm_ico_impressora" ,"bpm_ico_impressora" ,,,,{|| callIReport("PROCESSOS",{})},,::oPnlBtn,,,"Relacao de diagramas",,,,,"") 
				oBtnImp:Align  := CONTROL_ALIGN_TOP
				oBtnImp:lVisible := .T.*/
			//
			::oSepar := TPanel():New(00,00,,::oPnlBtn,,,,,RGB(221,221,221),12,100,.F.,.F.)
				::oSepar:Align    := CONTROL_ALIGN_TOP
				::oSepar:nHeight  := 2
				::oSepar:lVisible := .F.
			::oBtnZoomT := TBtnBmp():NewBar("bpm_ico_zoom_mais","bpm_ico_zoom_mais",,,,{|| ::ZoomTFlx()},,::oPnlBtn,,,STR0011,,,,,"") //"+Zoom"
				::oBtnZoomT:Align    := CONTROL_ALIGN_TOP
				::oBtnZoomT:lVisible := .F.
			::oBtnZoom_ := TBtnBmp():NewBar("bpm_ico_zoom_menos","bpm_ico_zoom_menos",,,,{|| ::Zoom_Flx()},,::oPnlBtn,,,STR0012,,,,,"") //"-Zoom"
				::oBtnZoom_:Align    := CONTROL_ALIGN_TOP
				::oBtnZoom_:lVisible := .F.
			::oBtnCon  := TBtnBmp():NewBar("bpm_ico_relacionar","bpm_ico_relacionar",,,,{|| ::oEditor:GetDoc(1):AddConnector(0)},,::oPnlBtn,,,STR0013,,,,,"") //"Conexao"
				::oBtnCon:Align    := CONTROL_ALIGN_TOP
				::oBtnCon:lVisible := .F.
			::oBtnShB  := TBtnBmp():NewBar("devolnf.png","devolnf.png",,,,{|| ::oEditor:RefazShBox()},,::oPnlBtn,,,STR0044,,,,,"")
			::oBtnShB:Align    := CONTROL_ALIGN_TOP
			::oBtnShB:lVisible := .F.
Return()
/**/
Method Free() Class TreeProcs
	If ::oEditor <> Nil
		::oEditor:Free()
	Endif
	If ::oViewer <> Nil
		::oViewer:Free()
	Endif
	If ::oFolder <> Nil
		::oFolder:Free()
	Endif
	If ::oFldSub <> Nil
		::oFldSub:Free()
	Endif
Return(.T.)
/**/
Method CarProc() Class TreeProcs
	Local oGrps
	Local oMeter
	Local aArea       := {}
	Local aProcs      := {}
	Local aGrupos     := {}
	Local aProcsPerm  := {}
	Local nG          := 0
	Local nPos        := 0
	Local cCargo      := ""
	Local cQuery      := ""
	Local cAliasIP    := ""
	Local cProcs      := ""

	::VerBtn(.T.)
	If ::oPerm:PermVisualizacao() .Or. ::oPerm:PermAlteracao()	
		If Empty(::aGrupos)
			oGrps := BPMGrpProc():New()
			aGrupos := oGrps:RetGrupos()
			For nG := 1 To Len(aGrupos)
				Aadd(::aGrupos,{aGrupos[nG,1],aGrupos[nG,2],{}})
			Next
			aProcs := oGrps:RetProcsGrp()	//todos os processos
			For nG := 1 To Len(aProcs)
				nPos := Ascan(::aGrupos,{|grp| grp[1] == aProcs[nG,1]})
				If nPos > 0
					Aadd(::aGrupos[nPos,3],aProcs[nG,6])
				Endif
			Next
			oGrps:Free()
		Endif
		If Empty(::aProcs)
			aArea := GetArea()
			aProcsPerm := ::oAcesProc:RetProcsUsr()
			For nG := 1 To Len(aProcsPerm)
				If cProcs <> ""
					cProcs += ","
				Endif
				cProcs += "'" + aProcsPerm[nG,1] + "'"
			Next
			If cProcs <> ""
				cProcs := "(" + cProcs + ")"
			Else
				cProcs := "('')"
			Endif
			DbSelectArea("IP4")
			oMeter := BPMPnlMsg():New(::oPnlProc,STR0010)
			cQuery := "select count(*) as NREGIP4 from " + RetSQLName("IP4")
			cQuery += " where IP4_FILIAL = '" + xFilial("IP4") + "'"
			cQuery += " and IP4_SATUS <> '" + BPM_PROC_STAT_INATIVO + "'"
			cQuery += " and IP4_PROC in " + cProcs
			cQuery += " and D_E_L_E_T_ = ''"
			cAliasIP := GetNextAlias()
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP,.F.,.T.)
			DbSelectArea(cAliasIP)
			nG := (cAliasIP)->NREGIP4
			DbCloseArea()
			/**/
			cQuery := "select count(*) as NREGIPJ from " + RetSQLName("IPJ")
			cQuery += " where IPJ_FILIAL = '" + xFilial("IPJ") + "'"
			cQuery += " and D_E_L_E_T_ = ''"
			cAliasIP := GetNextAlias()
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP,.F.,.T.)
			DbSelectArea(cAliasIP)
			nG += (cAliasIP)->NREGIPJ
			DbCloseArea()
			oMeter:TtlMtr(nG + 1)
			/**/
			::aProcs := {}
			cQuery := "select IP4_PROC,IP4_VRPROC,IP4_NOME,R_E_C_N_O_ from " + RetSQLName("IP4")
			cQuery += " where IP4_FILIAL = '" + xFilial("IP4") + "'"
			cQuery += " and IP4_SATUS <> '" + BPM_PROC_STAT_INATIVO + "'"
			cQuery += " and IP4_PROC in " + cProcs
			cQuery += " and D_E_L_E_T_ = ''"
			cAliasIP := GetNextAlias()
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP,.F.,.T.)
			While !((cAliasIP)->(Eof()))
				Aadd(::aProcs,Array(APROCS_APROCS_IT))
				nG := Len(::aProcs)
				::aProcs[nG,APROCS_PROC]       := IP4_PROC		//processo
				::aProcs[nG,APROCS_VRPROC]     := IP4_VRPROC	//versao
				::aProcs[nG,APROCS_NOME]       := IP4_NOME		//nome do processo
				::aProcs[nG,APROCS_REGIP4]     := R_E_C_N_O_	//registro no IP4
				::aProcs[nG,APROCS_GRUPOS]     := 0				//grupos
				::aProcs[nG,APROCS_SUBPROCS]   := {}			//sub-processos
				::aProcs[nG,APROCS_ANTECESSOR] := 0				//quantidade de "pais"
				::aProcs[nG,APROCS_PROCESSADO] := .F.			//processado
				(cAliasIP)->(DbSkip())
				oMeter:Inc()
			Enddo
			DbSelectArea(cAliasIP)
			DbCloseArea()
			/**/
			//Sub-Processos
			aProcs := {}
			cQuery := "select IPJ_PRCPAI,IPJ_VERPAI,IPJ_PRCFIL,IPJ_VERFIL,IP4_NOME,IP4.R_E_C_N_O_ as REGIP4"
			cQuery += " from " + RetSQLName("IPJ") + " IPJ, " + RetSQLName("IP4") + " IP4"
			cQuery += " where IPJ_FILIAL = '" + xFilial("IPJ") + "'"
			cQuery += " and IP4_FILIAL = '" + xFilial("IP4") + "'"
			cQuery += " and IP4_PROC = IPJ_PRCFIL"
			cQuery += " and IP4_VRPROC = IPJ_VERFIL"
			cQuery += " and IPJ.D_E_L_E_T_ = ''"
			cQuery += " and IP4.D_E_L_E_T_ = ''"
			cAliasIP := GetNextAlias()
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP,.F.,.T.)
			While !((cAliasIP)->(Eof()))
				nPos := Ascan(::aProcs,{|aproc| aproc[APROCS_PROC] == (cAliasIP)->IPJ_PRCPAI .and. aproc[APROCS_VRPROC] == (cAliasIP)->IPJ_VERPAI})
				If nPos > 0
					//atualizo a lista de sub-processos no processo principal
					Aadd(::aProcs[nPos,APROCS_SUBPROCS],Array(APROCS_SUBPROCS_IT))
					nG := Len(::aProcs[nPos,APROCS_SUBPROCS])
					nH := ::aProcs[nPos,APROCS_REGIP4]
					::aProcs[nPos,APROCS_SUBPROCS,nG,APROCS_SUBPROCS_NOME]   := (cAliasIP)->IP4_NOME
					::aProcs[nPos,APROCS_SUBPROCS,nG,APROCS_SUBPROCS_REGIP4] := (cAliasIP)->REGIP4
					::aProcs[nPos,APROCS_SUBPROCS,nG,APROCS_SUBPROCS_ARVORE] := .T.
					//atualizo a quantidade de antecessores no filho
					nPos := Ascan(::aProcs,{|aproc| aproc[APROCS_REGIP4] == (cAliasIP)->REGIP4})
					If nPos > 0
						::aProcs[nPos,APROCS_ANTECESSOR]++
					Endif
				Endif
				(cAliasIP)->(DbSkip())
				oMeter:Inc()
			Enddo
			DbSelectArea(cAliasIP)
			DbCloseArea()
			oMeter:Inc()
			oMeter:Free()
			RestArea(aArea)
		Endif
	Endif
	aProcs := {}
	aProcs   := Aclone(Asort(::aProcs,,,{|x,y| Upper(x[APROCS_NOME]) < Upper(y[APROCS_NOME])}))
	::aProcs := Aclone(aProcs)
	::RefazArvore()
	::VerBtn()
Return()
/**/
Method RefazArvore() Class TreeProcs
	Local oMeter
	Local nG      := 0
	Local nH      := 0
	Local nPos    := 0
	Local nGrp    := 0
	Local nTtlGrp := 0
	Local nPosRec := 0
	Local nProcs  := 0
	Local aRamo   := {}    

	//Verificando se ha recursividade
	oMeter := BPMPnlMsg():New(::oPnlProc,STR0018) //"Montando o processo principal e sub-processos. Aguarde..."
	oMeter:TtlMtr(nTtlGrp + (2 * Len(::aProcs)) + 1)
	nG := 0
	aRamo := {}
	While nG < Len(::aProcs)
		nG++
		If Len(::aProcs[nG,APROCS_SUBPROCS]) > 0
			If !(::aProcs[nG,APROCS_PROCESSADO])
				::aProcs[nG,APROCS_PROCESSADO] := .T.
				aRamo  := {::aProcs[nG,APROCS_REGIP4]}
				aPilha := {{nG,0,Aclone(aRamo)}}
				nH     := 0
				While !Empty(aPilha)
					While nH < Len(::aProcs[nG,APROCS_SUBPROCS])
						nH++
						nPos := Ascan(::aProcs,{|aproc| aproc[APROCS_REGIP4] == ::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_REGIP4]})
						If nPos > 0
							nPosRec := Ascan(aRamo,::aProcs[nPos,APROCS_REGIP4])
							If nPosRec > 0
								::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_ARVORE] := .F.
								::aProcs[nPos,APROCS_ANTECESSOR]--
								::aProcs[nPos,APROCS_ANTECESSOR] := Max(0,::aProcs[nPos,APROCS_ANTECESSOR])
							Else
								If !Empty(::aProcs[nPos,APROCS_SUBPROCS])
									::aProcs[nPos,APROCS_PROCESSADO] := .T.
									Aadd(aPilha,{nG,nH,Aclone(aRamo)})
									Aadd(aRamo,::aProcs[nPos,APROCS_REGIP4])
									nG := nPos
									nH := 0
								Endif
							Endif
						Endif
					Enddo
					nPos := Len(aPilha)
					If nPos > 0
						nG := aPilha[nPos,1]
						nH := aPilha[nPos,2]
						aRamo := aClone(aPilha[nPos,3])
						aPilha := Asize(aPilha,nPos - 1)
					Endif
				Enddo
			Endif
		Endif
		oMeter:Inc()
	Enddo
	/**/
	::oTreeProc:Reset()
	// Processos agrupados
	::oTreeProc:AddTree(PadR(If(SM0->M0_CODIGO == "99","TOTVS",SM0->M0_NOME),TamSX3("IP4_NOME")[1]),,"predio","predio",,,"000000|000000")
	For nGrp := 1 To Len(::aGrupos)
		::oTreeProc:AddTree(::aGrupos[nGrp,2],,"folder14","folder15",,,::aGrupos[nGrp,1])
		aRamo := {}
		For nProcs := 1 To Len(::aGrupos[nGrp,3])
			nG := Ascan(::aProcs,{|aproc| aproc[APROCS_REGIP4] == ::aGrupos[nGrp,3,nProcs]})
			If nG > 0
				::aProcs[nG,APROCS_GRUPOS]++
				If (::aProcs[nG,APROCS_ANTECESSOR]) == 0
					Aadd(aRamo,::aProcs[nG,APROCS_REGIP4])
					cCargo := AllTrim(Str(::aProcs[nG,APROCS_REGIP4])) + "|"
					If Len(::aProcs[nG,APROCS_SUBPROCS]) > 0
						::oTreeProc:AddTree(PadR(::aProcs[nG,APROCS_NOME],TamSX3("IP4_NOME")[1]),,"f14_pret","f14_pret",,,cCargo)
						aPilha := {{nG,0}}
						nH := 0
						While !Empty(aPilha)
							While nH < Len(::aProcs[nG,APROCS_SUBPROCS])
								nH++
								If ::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_ARVORE]
									nPos := Ascan(::aProcs,{|aproc| aproc[APROCS_REGIP4] == ::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_REGIP4]})
									If nPos > 0
										Aadd(aRamo,::aProcs[nPos,APROCS_REGIP4])
										If Len(::aProcs[nPos,APROCS_SUBPROCS]) > 0
											::oTreeProc:AddTree(PadR(::aProcs[nPos,APROCS_NOME],TamSX3("IP4_NOME")[1]),,,,"","",AllTrim(Str(::aProcs[nPos,APROCS_REGIP4]))+"|")
											Aadd(aPilha,{nG,nH})
											nG := nPos
											nH := 0
										Else
											::oTreeProc:AddTreeItem(PadR(::aProcs[nPos,APROCS_NOME],TamSX3("IP4_NOME")[1]),"","",AllTrim(Str(::aProcs[nPos,APROCS_REGIP4]))+"|")
										EndiF
									Endif
								Endif
							Enddo
							::oTreeProc:EndTree()
							nPos := Len(aPilha)
							If nPos > 0
								nG := aPilha[nPos,1]
								nH := aPilha[nPos,2]
								aPilha := Asize(aPilha,nPos - 1)
							Endif
						Enddo
					Else
						::oTreeProc:AddTreeItem(PadR(::aProcs[nG,APROCS_NOME],TamSX3("IP4_NOME")[1]),"f14_pret","f14_pret",cCargo)
					Endif
				Endif
			Endif
		Next
		// Sub-processos que pertencem ao grupo mas os processos principais nao
		For nProcs := 1 To Len(::aGrupos[nGrp,3])
			If Ascan(aRamo,::aGrupos[nGrp,3,nProcs]) == 0
				nG := Ascan(::aProcs,{|aproc| aproc[APROCS_REGIP4] == ::aGrupos[nGrp,3,nProcs]})
				If nG > 0
					::aProcs[nG,APROCS_GRUPOS]++
					Aadd(aRamo,::aProcs[nG,APROCS_REGIP4])
					cCargo := AllTrim(Str(::aProcs[nG,APROCS_REGIP4])) + "|"
					If Len(::aProcs[nG,APROCS_SUBPROCS]) > 0
						::oTreeProc:AddTree(PadR(::aProcs[nG,APROCS_NOME],TamSX3("IP4_NOME")[1]),,"f14_pret","f14_pret",,,cCargo)
						aPilha := {{nG,0}}
						nH := 0
						While !Empty(aPilha)
							While nH < Len(::aProcs[nG,APROCS_SUBPROCS])
								nH++
								If ::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_ARVORE]
									nPos := Ascan(::aProcs,{|aproc| aproc[APROCS_REGIP4] == ::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_REGIP4]})
									If nPos > 0
										Aadd(aRamo,::aProcs[nPos,APROCS_REGIP4])
										If Len(::aProcs[nPos,APROCS_SUBPROCS]) > 0
											::oTreeProc:AddTree(PadR(::aProcs[nPos,APROCS_NOME],TamSX3("IP4_NOME")[1]),,,,"","",AllTrim(Str(::aProcs[nPos,APROCS_REGIP4]))+"|")
											Aadd(aPilha,{nG,nH})
											nG := nPos
											nH := 0
										Else
											::oTreeProc:AddTreeItem(PadR(::aProcs[nPos,APROCS_NOME],TamSX3("IP4_NOME")[1]),"","",AllTrim(Str(::aProcs[nPos,APROCS_REGIP4]))+"|")
										EndiF
									Endif
								Endif
							Enddo
							::oTreeProc:EndTree()
							nPos := Len(aPilha)
							If nPos > 0
								nG := aPilha[nPos,1]
								nH := aPilha[nPos,2]
								aPilha := Asize(aPilha,nPos - 1)
							Endif
						Enddo
					Else
						::oTreeProc:AddTreeItem(PadR(::aProcs[nG,APROCS_NOME],TamSX3("IP4_NOME")[1]),"f14_pret","f14_pret",cCargo)
					Endif
				Endif
			Endif
		Next
		::oTreeProc:EndTree()
		//
		oMeter:Inc()
	Next
	//Processos nao agrupados
	aPilha := {}
	aRamo  := {}
	nG     := 0
	nH     := 0
	nPos   := 0
	While nG < Len(::aProcs)
		nG++
		If ::aProcs[nG,APROCS_GRUPOS] == 0
			If ::aProcs[nG,APROCS_ANTECESSOR] == 0
				cCargo := AllTrim(Str(::aProcs[nG,APROCS_REGIP4])) + "|"
				If Len(::aProcs[nG,APROCS_SUBPROCS]) > 0
					::oTreeProc:AddTree(PadR(::aProcs[nG,APROCS_NOME],TamSX3("IP4_NOME")[1]),,"f14_pret","f14_pret",,,cCargo)
					aPilha := {{nG,0}}
					nH := 0
					While !Empty(aPilha)
						While nH < Len(::aProcs[nG,APROCS_SUBPROCS])
							nH++
							If ::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_ARVORE]
								nPos := Ascan(::aProcs,{|aproc| aproc[APROCS_REGIP4] == ::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_REGIP4]})
								If nPos > 0
									If Len(::aProcs[nPos,APROCS_SUBPROCS]) > 0
										::oTreeProc:AddTree(PadR(::aProcs[nPos,APROCS_NOME],TamSX3("IP4_NOME")[1]),,,,"","",AllTrim(Str(::aProcs[nPos,APROCS_REGIP4]))+"|")
										Aadd(aPilha,{nG,nH})
										nG := nPos
										nH := 0
									Else
										::oTreeProc:AddTreeItem(PadR(::aProcs[nPos,APROCS_NOME],TamSX3("IP4_NOME")[1]),"","",AllTrim(Str(::aProcs[nPos,APROCS_REGIP4]))+"|")
									EndiF
								Endif
							Endif
						Enddo
						::oTreeProc:EndTree()
						nPos := Len(aPilha)
						If nPos > 0
							nG := aPilha[nPos,1]
							nH := aPilha[nPos,2]
							aPilha := Asize(aPilha,nPos - 1)
						Endif
					Enddo
				Else
					::oTreeProc:AddTreeItem(PadR(::aProcs[nG,APROCS_NOME],TamSX3("IP4_NOME")[1]),"f14_pret","f14_pret",cCargo)
				Endif
			Endif
		Endif
		oMeter:Inc()
	Enddo
	::oTreeProc:EndTree()
	If !Empty(::cNoCorrente)
		::oTreeProc:TreeSeek(::cNoCorrente)
	Endif
	::oTreeProc:Refresh()
	oMeter:Inc()
	oMeter:Free()
Return()
/**/
Method VerProc(a,b,c,cCargo) Class TreeProcs
	Local nRegIP4 := 0
	Local nPos    := 0
	Local lRet    := .T.
	
	::VerBtn(.T.)
	nPos := At("|",cCargo)
	nRegIP4 := Val(Substr(cCargo,1,nPos-1))
	If nRegIP4 <> 0
		IP4->(DbGoto(nRegIP4))
		If IP4->(Eof())
			MsgAlert(STR0015,STR0016) //"Registro n„o encontrado no arquivo de fluxos"###"Fluxos"
			lRet := .F.
		Else
			If nRegIP4 <> 0
				cCargo := Substr(cCargo,1,nPos)
			Endif
			::TrocProc(cCargo)
			::cNoAnterior := ::cNoCorrente
			::cNoCorrente := AllTrim(cCargo)
		Endif
	Else
		If ::oEditor <> Nil
			::oEditor:Free()
		Endif
		If ::oViewer <> Nil
			::oViewer:Free()
		Endif
		If ::oFolder <> Nil
			::oFolder:Free()
		Endif
		If ::oFldSub <> Nil
			::oFldSub:Free()
		Endif
		::aViewers    := {}
		::cProcID     := ""
		::cProcVer    := ""
		::cProcNome   := ""
		::cProcDesc   := ""
		::cProcResp   := ""
		::cNoCorrente := ""
		::cNoAnterior := ""
	Endif
	::VerBtn()
Return(lRet)
/**/
Method TrocProc(cCargo) Class TreeProcs
	Local oFld
	Local oViu
	Local oMeter
	Local oFtArial10B
	Local nPos     := 0
	Local nG       := 0
	Local nH       := 0
	Local nPosPrc  := 0
	Local aSubPrc  := {}
	Local aPilha   := {}
	Local aTitProc := {}
	Local aRamo    := {}
	Local lRet     := .T.
	
	::nEstado := PROC_CONSULTA
	nPos := At("|",cCargo)
	nRegIP4 := Val(Substr(cCargo,1,nPos-1))
	If nRegIP4 <> 0
		IP4->(DbGoto(nRegIP4))
		If IP4->(Eof())
			MsgAlert(STR0015,STR0016)
			lRet := .F.
		Else
			oFtArial10B := TFont():New("Arial",,20,,.T.,,,10,.T.,,,,,,,)
			If ::oEditor <> Nil
				::oEditor:Free()
			Endif
			If ::oViewer <> Nil
				::oViewer:Free()
			Endif
			If ::oFldSub <> Nil
				::oFldSub:Free()
			Endif
			If ::oFolder <> Nil
				::oFolder:Free()
			Endif
			::aViewers  := {}
			::cProcID   := IP4->IP4_PROC
			::cProcVer  := IP4->IP4_VRPROC
			::cProcNome := IP4->IP4_NOME
			::cProcDesc := IP4->IP4_DESCR
			::cProcResp := IP4->IP4_RESP
			::oAcesProc:CarrPerms(::cProcID,::cProcVer)
			::oAcesProc:VerPermProc(::cProcID,::cProcVer,__cUserID)
			aTitulos := {AllTrim(IP4->IP4_NOME),AllTrim(IP4->IP4_NOME) + " (" + STR0016 + ")"}
			aFluxos  := {cCargo,cCargo+"flx"}
			nPosPrc  := Ascan(::aProcs,{|aproc| aproc[APROCS_REGIP4] == nRegIP4})
			If nPosPrc > 0
				If !Empty(::aProcs[nPosPrc,APROCS_SUBPROCS])
					Aadd(aTitulos,STR0017) //"Sub-Processos"
					Aadd(aFluxos,"SUBPROCS")
				Endif
			Endif
			::oFolder := TFolder():New(0,0,aTitulos,aFluxos,::oPnlProc,,,CLR_WHITE,.T.)
				::oFolder:Align := CONTROL_ALIGN_ALLCLIENT
				::oFolder:bChange := {|| (::oBtnZoomT:lActive := ::oFolder:nOption > 1),(::oBtnZoom_:lActive := ::oFolder:nOption > 1),(::oBtnCon:lActive := ::oFolder:nOption == 2),(::oBtnShB:lActive := ::oFolder:nOption == 2)}
			::TelProc(::oFolder:aDialogs[1])
			If nPosPrc > 0
				If !Empty(::aProcs[nPosPrc,APROCS_SUBPROCS])
					nG := 0
					nH := 0
					aPilha := {}
					oMeter := BPMPnlMsg():New(::oPnlProc,STR0018) //"Montando o processo principal e sub-processos. Aguarde..."
					oMeter:TtlMtr(Len(::aProcs[nPosPrc,APROCS_SUBPROCS])+1)
					aRamo := {::aProcs[nPosPrc,APROCS_REGIP4]}
					While nG < Len(::aProcs[nPosPrc,APROCS_SUBPROCS])
						nG++
						nPos := Ascan(aRamo,::aProcs[nPosPrc,APROCS_SUBPROCS,nG,APROCS_SUBPROCS_REGIP4])
						If nPos == 0
							Aadd(aRamo,::aProcs[nPosPrc,APROCS_SUBPROCS,nG,APROCS_SUBPROCS_REGIP4])
							nPos := Ascan(::aProcs,{|aproc| aproc[APROCS_REGIP4] == ::aProcs[nPosPrc,APROCS_SUBPROCS,nG,APROCS_SUBPROCS_REGIP4]})
							Aadd(aSubPrc,{::aProcs[nPosPrc,APROCS_SUBPROCS,nG,APROCS_SUBPROCS_NOME],::aProcs[nPosPrc,APROCS_SUBPROCS,nG,APROCS_SUBPROCS_REGIP4],(nPos > 0)})
							If nPos > 0
								Aadd(aPilha,{nG,nH})
								nG := nPos
								nH := 0
								While !Empty(aPilha)
									While nH < Len(::aProcs[nG,APROCS_SUBPROCS])
										nH++
										nPos := Ascan(aRamo,::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_REGIP4])
										If nPos == 0
											Aadd(aRamo,::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_REGIP4])
											nPos := Ascan(::aProcs,{|aproc| aproc[APROCS_REGIP4] == ::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_REGIP4]})
											Aadd(aSubPrc,{::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_NOME],::aProcs[nG,APROCS_SUBPROCS,nH,APROCS_SUBPROCS_REGIP4],(nPos > 0)})
											If nPos > 0
												If !Empty(::aProcs[nPos,APROCS_SUBPROCS])
													Aadd(aPilha,{nG,nH})
													nG := nPos
													nH := 0
												Endif
											Endif
										Endif
									Enddo
									nPos := Len(aPilha)
									If nPos == 0
										nH := 0
									Else
										nG := aPilha[nPos,1]
										nH := aPilha[nPos,2]
										aPilha := Asize(aPilha,nPos - 1)
									Endif
								Enddo
							Endif
						Endif
						oMeter:Inc()
					Enddo
					oMeter:Inc()
					aTitulos := {}
					aFluxos  := {}
					Aadd(aTitProc,"(Principal) " + IP4->IP4_NOME)
					oMeter:TtlMtr(1 + (Len(aSubPrc)*2))
					For nG := 1 To Len(aSubPrc)
						Aadd(aTitulos,AllTrim(aSubPrc[nG,1]))
						Aadd(aFluxos,AllTrim(Str(aSubPrc[nG,2])))
						Aadd(aTitProc,aSubPrc[nG,1])
						::oFldSub := TFolder():New(0,0,aTitulos,aFluxos,::oFolder:aDialogs[3],,,CLR_WHITE,.T.)
						::oFldSub:Align := CONTROL_ALIGN_ALLCLIENT
						oMeter:Inc()
					Next
					oMeter:Inc()
					::oViewer := BPMViewer():New(::oFolder:aDialogs[2],.F.,.F.)
					::oViewer:CarrFluxo(nRegIP4,"",.F.)
					oMeter:Inc()
					::aViewers := Array(Len(aSubPrc))
					For nG := 1 To Len(aSubPrc)
						If aSubPrc[nG,3]
							::aViewers[nG] := BPMViewer():New(::oFldSub:aDialogs[nG],.F.,.F.)
							::aViewers[nG]:CarrFluxo(aSubPrc[nG,2],"",.F.)
						Else
							::aViewers[nG] := TPanel():New(0,0,STR0019,::oFldSub:aDialogs[nG],oFtArial10B,.T.,,,,10,10,.F.,.F.) //"Usu·rio sem acesso a este processo."
							::aViewers[nG]:Align := CONTROL_ALIGN_ALLCLIENT
						Endif
						oMeter:Inc()
					Next
					oMeter:Free()
				Else
					::oViewer := BPMViewer():New(::oFolder:aDialogs[2],.F.,.F.)
					::oViewer:CarrFluxo(nRegIP4,"",.T.)
				Endif
			Else
				::oViewer := TPanel():New(0,0,STR0019,::oFolder:aDialogs[2],oFtArial10B,.T.,,,,10,10,.F.,.F.)	//"Usuario sem acesso a este processo."
				::oViewer:Align := CONTROL_ALIGN_ALLCLIENT
				::nEstado := PROC_SEMPERMIS
			Endif
		Endif
	Endif
Return(lRet)
/**/
Method CopProc() Class TreeProcs
	Local oMeter
	Local oBpmDoc
	Local cBuffer  := ""
	Local nPos     := 0
	Local nG       := 0
	Local nRegIP4  := 0
	Local aShapes  := {}
	 
	
	::VerBtn(.T.)
	::lNovaVer := .F.
	If ::oEditor <> Nil
		::oEditor:Free()
	Endif
	If ::oViewer <> Nil
		::oViewer:Free()
	Endif
	If ::oFldSub <> Nil
		::oFldSub:Free()
	Endif
	If ::oFolder <> Nil
		::oFolder:Free()
	Endif
	::aViewers  := {}
	::cProcVer  := ""
	::cProcNome := ""
	::cProcResp := ""
	::cProcDesc := ""
	::nEstado   := PROC_INCLUSAO
	aTitulos := {STR0020,STR0021} //"NOVO"###"NOVO (fluxo)"
	aFluxos  := {STR0020,STR0021}
	::oFolder := TFolder():New(0,0,aTitulos,aFluxos,::oPnlProc,,,CLR_WHITE,.T.)
		::oFolder:Align := CONTROL_ALIGN_ALLCLIENT
		::oFolder:bChange := {|| (::oBtnZoomT:lActive := ::oFolder:nOption > 1),(::oBtnZoom_:lActive := ::oFolder:nOption > 1),(::oBtnCon:lActive := ::oFolder:nOption == 2),(::oBtnShB:lActive := ::oFolder:nOption == 2)}
		::TelProc(::oFolder:aDialogs[1])
	nPos := At("|",::cNoCorrente)
	nRegIP4 := Val(Substr(::cNoCorrente,1,nPos-1))
	::oEditor := BPMEdit():New(::oFolder:aDialogs[2],.F.)
	::oEditor:Hide()
	::oEditor:CarrFluxo(nRegIP4,.T.)
	::oEditor:Show()
	::oEditor:nRegIP4 := 0 
	
	::oEditor:aFluxo := {}
	
	oMeter := BPMMeter():New(::oSpltProc:oWnd,2,STR0022,{STR0023,STR0024}) //"CÛpia de fluxo"###"VerificaÁ„o dos shapes"###"Propriedades dos shapes"
	oBpmDoc := ::oEditor:GetDoc(1)
	aShapes := oBpmDoc:GetShapes()
	oMeter:DefTtl(Len(aShapes)+1,1)
	For nPos := 1 To Len(aShapes)
		aShapes[nPos]:RetPropsSh()
		aShapes[nPos]:nRegIP5 := 0
		oMeter:DefTtl(Len(aShapes[nPos]:aProps)+1,2)
		For nG := 1 To Len(aShapes[nPos]:aProps)
			aShapes[nPos]:AltRIP8Prop(nG,0)
			aShapes[nPos]:AltVAntProp(nG,"",.T.)
			oMeter:Inc(2)
		Next
		oMeter:Inc(2)
		oMeter:Inc(1)
	Next
	oMeter:Inc(1)
	oMeter:Free()
	::oPnlTree:lVisible := .F.
	::VerBtn()
Return()
/**/
Method NovProc() Class TreeProcs
	Local aTitulos := {}
	Local aFluxos  := {}
	
	::VerBtn(.T.)
	::lNovaVer := .F.
	If ::oEditor <> Nil
		::oEditor:Free()
	Endif
	If ::oViewer <> Nil
		::oViewer:Free()
	Endif
	If ::oFldSub <> Nil
		::oFldSub:Free()
	Endif
	If ::oFolder <> Nil
		::oFolder:Free()
	Endif
	::aViewers  := {}
	::cProcVer  := ""
	::cProcNome := ""
	::cProcResp := ""
	::cProcDesc := ""
	::nEstado   := PROC_INCLUSAO
	aTitulos := {STR0020,STR0021}
	aFluxos  := {STR0020,STR0021}
	::oFolder := TFolder():New(0,0,aTitulos,aFluxos,::oPnlProc,,,CLR_WHITE,.T.)
		::oFolder:Align := CONTROL_ALIGN_ALLCLIENT
		::oFolder:bChange := {|| (::oBtnZoomT:lActive := ::oFolder:nOption > 1),(::oBtnZoom_:lActive := ::oFolder:nOption > 1),(::oBtnCon:lActive := ::oFolder:nOption == 2),(::oBtnShB:lActive := ::oFolder:nOption == 2)}
		::TelProc(::oFolder:aDialogs[1])
		::oEditor := BPMEdit():New(::oFolder:aDialogs[2],.F.)
	::oEditor:NovFluxo(STR0020)
	::VerBtn()
	::oPnlTree:lVisible := .F.
Return()
/**/
Method AltProc() Class TreeProcs
	Local nReg   := 0
	
	nReg := ::oViewer:nRegIP4
	::lNovaVer := .F.
	IP4->(DbGoto(nReg))
	If RecLock("IP4",.F.)
//		If IPA->(DbSeek(xFilial("IPA") + IP4->IP4_PROC + IP4->IP4_VRPROC))
//			MsgAlert("O fluxo deste processo n„o pode ser alterado, pois existem inst‚ncias dele em execuÁ„o.","Processo em producao.")
//			IP4->(MsUnLock())
//	  	Else
			::VerBtn(.T.)
			::oEditor := BPMEdit():New(::oFolder:aDialogs[2],.F.)
			::oEditor:Hide()
			::oEditor:CarrFluxo(nReg,.T.)
			::nEstado := PROC_ALTERACAO
			If ::oViewer <> Nil
				::oViewer:Hide()
			Endif
			::oEditor:Show()
			::VerBtn()
			::oPnlTree:lVisible := .F.
// 		Endif
	Endif
Return()
/**/
Method ExcProc() Class TreeProcs
	Local oGrps
	Local nReg     := 0
	Local nPosProc := 0
	Local nRegIP4  := 0
	Local nG       := 0
	Local nPosSub  := 0
	Local lRet     := .T.
	Local aIPJ     := {}
	Local aSubProc := {}
	
	nReg    := ::oViewer:nRegIP4
	IP4->(DbGoto(nReg))
	/*
	If IPA->(DbSeek(xFilial("IPA") + IP4->IP4_PROC + IP4->IP4_VRPROC))
		MsgAlert(STR0025,STR0026) //"Este processo n„o pode ser excluÌdo, pois existem inst‚ncias dele em execuÁ„o ou j· finalizadas."###"Inst‚ncias em execuÁ„o"
		lRet := .F.
	Else */
		aIPJ := IPJ->(GetArea())
		IPJ->(DbSetOrder(2))
		If IPJ->(DbSeek(xFilial("IPJ") + IP4->IP4_PROC + IP4->IP4_VRPROC))
			MsgAlert(STR0027,STR0017) //"Este processo n„o pode ser excluÌdo, pois pertence ao fluxo de outro processo."
			lRet := .F.
		Endif
		IPJ->(RestArea(aIPJ))
//	Endif
	If lRet
		lRet     := .F.
		nPosProc := Ascan(::aProcs,{|aproc| aproc[APROCS_PROC] == IP4->IP4_PROC .And. aproc[APROCS_VRPROC] == IP4->IP4_VRPROC})
		aSubProc := ::aProcs[nPosProc,APROCS_SUBPROCS]
		If RecLock("IP4",.F.)
			If MsgYesNo(STR0028 + AllTrim(IP4->IP4_NOME),STR0029) //"Confirma a exclus„o desta vers„o do processo "###"Exclus„o de Processo"
				lRet := .F.
				Begin Sequence
			 		If RecLock("IP4",.F.)
						Begin Transaction
							::oEditor := BPMEdit():New(::oFolder:aDialogs[2],.F.)
							::oEditor:Hide()
							::oEditor:CarrFluxo(nReg,.F.)
							oGrps := BPMGrpProc():New()
							lRet  := oGrps:ExcGrpsProc(IP4->IP4_PROC,IP4->IP4_VRPROC)
							oGrps:Free()
							If lRet
								If ::oAcesProc:ExclProc(IP4->IP4_PROC,IP4->IP4_VRPROC)
						 			::oEditor:ExcFluxo()
									IP4->(DbDelete())
									IP4->(MsUnLock())
									IP4->(DbCommit())
									lRet := .T.
								Endif
							Endif
						End Transaction
					Endif
				End Sequence
				If !lRet
					DisarmTransaction()
				Endif
			Endif
		Endif
	Endif
	If lRet
		::VerBtn(.T.)
		If ::oViewer <> Nil
			::oViewer:Free()
		Endif
		If ::oEditor <> Nil
			::oEditor:Free()
		Endif
		If ::oFldSub <> Nil
			::oFldSub:Free()
		Endif
		::oFolder:Free()
		::aViewers := {}
		::cNoCorrente := ::cNoAnterior
		::cNoAnterior := ""
		::nEstado := PROC_CONSULTA
		::aProcs := {}
		::CarProc()
		::VerProc(,,,::cNoCorrente)
		::VerBtn()
	Endif
Return()
/**/
Method GrvProc() Class TreeProcs
	Local lOK      := .F.
	Local cCargo   := "" 
	Local cRespAnt := ""
   
   	Local oBPMDoc   	            
      	                                            
   	If ::nEstado == PROC_INCLUSAO	
   		oBPMDoc := ::oEditor:getDoc(1)
   		
   		oBPMDoc:cProc   := ::cProcID
   		oBPMDoc:cVersao := ::cProcVer
   	Endif 
	
	If ::oEditor:VerFluxo()
		lOK := .T.
		Do Case
			Case Empty(::cProcID)
				MsgStop(STR0030,STR0031) //"O cÛdigo do processo n„o foi informado."###"Processo"
				lOk := .F.
			Case Empty(::cProcVer)
				MsgStop(STR0032,STR0031) //"A vers„o do processo n„o foi informada."
				lOk := .F.
			Case ::nEstado == PROC_INCLUSAO
				If IP4->(DbSeek(xFilial("IP4") + ::cProcID + ::cProcVer))
					MsgStop(STR0033,STR0031) //"O cÛdigo/vers„o informados j· cadastrados."
					lOk := .F.
				Endif
			Case !Empty(::cProcResp)
				PswOrder(1)
				If !PswSeek(::cProcResp,.T.)
					MsgStop(STR0034,STR0035) //"Usu·rio informado como respons·vel n„o existe."###"Respons·vel"
					lOK := .F.
				Endif
		EndCase
		If lOK
			::VerBtn(.T.)
			DbSelectArea("IP4")
			If ::nEstado == PROC_INCLUSAO		//inclusao
				cRespAnt := ""
				RecLock("IP4",.T.)
				Replace IP4->IP4_FILIAL	With xFilial("IP4")
				Replace IP4->IP4_SATUS	With BPM_PROC_STAT_DESENV		//desenvolvimento
			Else
				IP4->(DbGoto(::oEditor:nRegIP4))
				RecLock("IP4",.F.)
				cRespAnt := IP4->IP4_RESP
			Endif
			Replace IP4->IP4_PROC	With ::cProcID
			Replace IP4->IP4_VRPROC	With ::cProcVer
			Replace IP4->IP4_NOME	With ::cProcNome
			Replace IP4->IP4_RESP	With ::cProcResp
			Replace IP4->IP4_DESCR	With ::cProcDesc
			MsUnLock()
			FkCommit(.T.)
			::oEditor:nRegIP4 := IP4->(Recno())
			cCargo := AllTrim(Str(::oEditor:nRegIP4)) + "|"
			::oEditor:GrvFluxo()
			::lNovaVer := .F.
			If ::nEstado == PROC_INCLUSAO
				::cNoCorrente := cCargo
			Endif
			//
			//Acesso para o responsavel
			If !Empty(::cProcResp)
				::oAcesProc:IncPermProc(::cProcID,::cProcVer,::cProcResp)
			Endif
			//Acesso para quem desenhou o fluxo
			If ::nEstado == PROC_INCLUSAO
				::oAcesProc:IncPermProc(::cProcID,::cProcVer,__cUserID)
			Endif
			//Quando ha troca de responsavel, apaga a permissao do responsavel anterior
			If !Empty(cRespAnt) .And. cRespAnt <> ::cProcResp
				If MsgYesNo(STR0036,STR0037) //"O respons·vel pelo processo foi alterado. Deseja que a permiss„o do respons·vel anterior seja apagada"###"BPM - Troca Respons·vel"
					::oAcesProc:DelPermProc(::cProcID,::cProcVer,cRespAnt)
				Endif
			Endif
			//
			If ::nEstado == PROC_INCLUSAO
				::AltPermProc()
				oGrp := BPMGrpProc():New()
				oGrp:DefGrpProc(::cProcID,::cProcVer,.F.)
				If oGrp:lAltVinculo .Or. oGrp:lAltCadGrp
					::aGrupos := {}
				Endif
				oGrp:Free()
			Endif
			::aProcs := {}
			::CarProc()
			::nEstado := PROC_CONSULTA
			::VerProc(,,,cCargo)
			::VerBtn()
			::oPnlTree:lVisible := .T.
		Endif
	Else
		::oFolder:nOption := 2
	Endif
Return()
/**/
Method CancEdic() Class TreeProcs
	::VerBtn(.T.)
	IP4->(MsUnLock())
	::lNovaVer := .F.
	If ::oEditor <> Nil
		::oEditor:Free()
		::oEditor := Nil
	Endif
	::nEstado := PROC_CONSULTA
	::VerProc(,,,::oTreeProc:GetCargo())
	::VerBtn()
	::oPnlTree:lVisible := .T.
Return()
/**/
Method TelProc(oWnd) Class TreeProcs
	Local oID
	Local oVersao
	Local oNome
	Local oDesc
	Local oResp
	Local oNomeResp
	Local oFtArial10B
	Local M->IP4_PROC   := ""
	Local M->IP4_VRPROC := ""
	Local M->IP4_NOME   := ""
	Local M->IP4_DESCR  := "" 
	Local M->IP4_RESP   := "" 
	Local cNomeResp     := ""

	oFtArial10B := TFont():New("Arial",,,,.T.,,,10,.T.,,,,,,,)
	If ::nEstado == PROC_INCLUSAO
		M->IP4_PROC   := CriaVar("IP4_PROC")
		M->IP4_VRPROC := CriaVar("IP4_VRPROC")
		M->IP4_NOME   := CriaVar("IP4_NOME")
		M->IP4_RESP   := CriaVar("IP4_RESP")
		M->IP4_DESCR  := CriaVar("IP4_DESCR")
		cNomeResp     := ""
	Else
		M->IP4_PROC   := ::cProcID
		M->IP4_VRPROC := ::cProcVer
		M->IP4_NOME   := ::cProcNome
		M->IP4_DESCR  := ::cProcDesc
		M->IP4_RESP   := ::cProcResp
		PswOrder(1)
		If PswSeek(::cProcResp,.T.)
			cNomeResp := AllTrim(PswRet(1)[1,2])
		Endif
	Endif 
	oWnd:nClrPane := RGB(255,255,255)
	//Processo/versao
	TSay():New(20,10,{|| AllTrim(RetTitle("IP4_PROC"))+"/"+AllTrim(RetTitle("IP4_VRPROC"))},oWnd,,,,,,.T.,,,100,10,,,,,,)
	@28,010 MsGet oID Var M->IP4_PROC Size 005,05 Pixel Of oWnd Font oFtArial10B When (::nEstado == PROC_INCLUSAO) Valid {|| ::cProcID := M->IP4_PROC,.T.}
		oID:bSetGet := {|u| if(PCount()>0,M->IP4_PROC:=u,M->IP4_PROC),(::cProcID:=M->IP4_PROC)} 
	@28,040 MsGet oVersao Var M->IP4_VRPROC Size 005,05 Pixel Of oWnd Font oFtArial10B When (::nEstado == PROC_INCLUSAO) Valid {|| ::cProcVer := M->IP4_VRPROC,.T.}
		oVersao:bSetGet := {|u| if(PCount()>0,M->IP4_VRPROC:=u,M->IP4_VRPROC),(::cProcVer:=M->IP4_VRPROC)} 
	//Nome do processo
  	TSay():New(50,10,{|| AllTrim(RetTitle("IP4_NOME"))},oWnd,,,,,,.T.,,,100,10,,,,,,)
	@58,010 MsGet oNome Var M->IP4_NOME Size 300,08 Pixel Of oWnd Font oFtArial10B When (::nEstado == PROC_INCLUSAO .Or. ::nEstado == PROC_ALTERACAO)  Valid {|| ::cProcNome := M->IP4_NOME,.T.}
	oNome:bSetGet := {|u| if(PCount()>0,M->IP4_NOME:=u,M->IP4_NOME),(::cProcNome:=M->IP4_NOME)}
	//Responsavel
	TSay():New(80,10,{|| AllTrim(RetTitle("IP4_RESP"))},oWnd,,,,,,.T.,,,100,10,,,,,,)
	@88,010 MsGet oResp Var M->IP4_RESP Size 010,08 Pixel Of oWnd Font oFtArial10B When (::nEstado == PROC_INCLUSAO .Or. ::nEstado == PROC_ALTERACAO) F3 "US2" Valid ::VldResp(M->IP4_RESP,@cNomeResp)
		oResp:bSetGet := {|u| if(PCount()>0,M->IP4_RESP:=u,M->IP4_RESP),(::cProcResp:=M->IP4_RESP)}
	@88,045 MsGet oNomeResp Var cNomeResp Size 265,08 Pixel Of oWnd Font oFtArial10B When .F.
	//Descricao
	TSay():New(110,10,{|| AllTrim(RetTitle("IP4_DESCR"))},oWnd,,,,,,.T.,,,100,10,,,,,,)
	oDesc := TMultiGet():New(118,010,{|u| If(Pcount()>0, M->IP4_DESCR:=u,M->IP4_DESCR),::cProcDesc:=M->IP4_DESCR},oWnd,300,50,oFtArial10B,.F.,,,,.T.,,,{|| ::nEstado == PROC_INCLUSAO .Or. ::nEstado == PROC_ALTERACAO},,,.F.,{|| ::cProcDesc := M->IP4_DESCR,.T.},,,,.T.)
		oDesc:lWordWrap := .T.
		oDesc:cVariable := "M->IP4_DESCR"
		oDesc:cReadVar  := "M->IP4_DESCR"
		oDesc:EnableHScroll(.F.)
		oDesc:EnableVScroll(.T.)
	If ::nEstado == PROC_INCLUSAO
		oID:SetFocus()
	Else
		If ::nEstado == PROC_ALTERACAO
			oNome:SetFocus()
		Endif
	Endif
Return()
/**/
Method VldResp(cResp,cNome) Class TreeProcs
	Local lRet := .T.
	
	If !Empty(cResp)
		PswOrder(1)
		If PswSeek(cResp,.T.)
			cNome := PswRet(1)[1,2]
		Else
			MsgStop(STR0038,STR0035) //"Usu·rio n„o cadastrado."
			lRet := .F.
		Endif
	Else
		cNome := ""
	Endif
Return(lRet)
/**/
Method VerBtn(lDesabilitar) Class TreeProcs
	Default lDesabilitar := .F.
	
	If lDesabilitar
		::oBtnGrv:lActive   := .F.
		::oBtnNovo:lActive  := .F.
		::oBtnCop:lActive   := .F.
		::oBtnAlt:lActive   := .F.
		::oBtnExc:lActive   := .F.
		::oBtnCanc:lActive  := .F.
		::oBtnUsr:lActive   := .F.
		::oBtnCfg:lActive   := .F.
		::oBtnEnC:lActive   := .F.
		::oBtnCanc:lActive  := .F.
		::oBtnZoom_:lActive := .F.
		::oBtnZoomT:lActive := .F.
		::oBtnCon:lActive   := .F.
		::oBtnShB:lActive   := .F.
	Else
		::oBtnGrv:lActive  := .T.
		::oBtnNovo:lActive := .T.
		::oBtnCop:lActive  := .T.
		::oBtnAlt:lActive  := .T.
		::oBtnExc:lActive  := .T.
		::oBtnCanc:lActive := .T.
		::oBtnUsr:lActive  := .T.
		::oBtnCfg:lActive  := .T.
		::oBtnEnC:lActive  := .T.
		::oBtnCanc:lActive := .T.
		//
		::oBtnGrv:lVisible   := (::nEstado==PROC_ALTERACAO .Or. ::nEstado==PROC_INCLUSAO)
		::oBtnNovo:lVisible  := (::nEstado==PROC_CONSULTA .Or. ::nEstado==PROC_SEMPERMIS) .And. ::oPerm:PermInclusao()
		::oBtnCop:lVisible   := (::nEstado==PROC_CONSULTA) .And. !Empty(::cNoCorrente) .And. ::oPerm:PermCopia() .And. ::oPerm:PermInclusao()
		::oBtnAlt:lVisible   := (::nEstado==PROC_CONSULTA) .And. !Empty(::cNoCorrente) .And. ::oPerm:PermAlteracao()
		::oBtnExc:lVisible   := (::nEstado==PROC_CONSULTA) .And. !Empty(::cNoCorrente) .And. ::oPerm:PermExclusao()
		::oBtnCanc:lVisible  := (::nEstado==PROC_ALTERACAO .Or. ::nEstado==PROC_INCLUSAO)
		::oBtnUsr:lVisible   := (::nEstado==PROC_CONSULTA) .And. !Empty(::cNoCorrente) .And. ::oPerm:PermAlteracao()
		::oBtnCfg:lVisible   := (::nEstado==PROC_CONSULTA  .Or. ::nEstado==PROC_SEMPERMIS)
		//
		::oSepar:lVisible    := (!Empty(::cNoCorrente) .And. ::nEstado <> PROC_SEMPERMIS) .Or. (::nEstado==PROC_ALTERACAO .Or. ::nEstado==PROC_INCLUSAO)
		::oBtnZoom_:lVisible := ::oSepar:lVisible
			::oBtnZoom_:lActive := (::oFolder <> Nil) .And. (::oFolder:nOption > 1)
		::oBtnZoomT:lVisible := ::oSepar:lVisible
			::oBtnZoomT:lActive := (::oFolder <> Nil) .And. (::oFolder:nOption > 1)
		::oBtnCon:lVisible   := (::nEstado==PROC_ALTERACAO .Or. ::nEstado==PROC_INCLUSAO)
			::oBtnCon:lActive := (::oFolder <> Nil) .And. (::oFolder:nOption == 2)
		::oBtnShB:lVisible   := (::nEstado==PROC_ALTERACAO .Or. ::nEstado==PROC_INCLUSAO)
			::oBtnShB:lActive := (::oFolder <> Nil) .And. (::oFolder:nOption  == 2)
	Endif
Return()
/**/
Method ZoomTFlx() Class TreeProcs
	If ::oFolder:nOption == 2	//fluxo principal
		If ::nEstado == PROC_CONSULTA
			::oViewer:GetDoc(1):ZoomIn()
		Else
			::oEditor:GetDoc(1):ZoomIn()
		Endif
	Else
		If ::oFolder:nOption == 3
			::aViewers[::oFldSub:nOption]:GetDoc(1):ZoomIn()
		Endif
	Endif
Return()
/**/
Method Zoom_Flx() Class TreeProcs
	If ::oFolder:nOption == 2	//fluxo principal
		If ::nEstado == PROC_CONSULTA
			::oViewer:GetDoc(1):ZoomOut()
		Else
			::oEditor:GetDoc(1):ZoomOut()
		Endif
	Else
		If ::oFolder:nOption == 3
			::aViewers[::oFldSub:nOption]:GetDoc(1):ZoomOut()
		Endif
	Endif
Return()
/**/
Method AltPermProc() Class TreeProcs
	::oAcesProc:PermProcs(::cProcID,::cProcVer,.F.,.T.)
	If !Empty(::cProcResp)
		If !(::oAcesProc:VerPermProc(::cProcID,::cProcVer,::cProcResp))
			MsgAlert(STR0039,STR0040) //"O acesso para o respons·vel pelo processo n„o pode ser retirado."###"BPM - Respons·vel"
			::oAcesProc:IncPermProc(::cProcID,::cProcVer,::cProcResp)
		Endif
	Endif
	If !(::oAcesProc:VerPermProc(::cProcID,::cProcVer,__cUserID))
		If MsgYesNo(STR0041 + __cUserID + STR0042,STR0043) //"A permiss„o a este processo para o usu·rio atual - "###" - foi retirada. No prÛximo acesso ao sistema este processo n„o lhe estar· disponÌvel. Deseja restaurar a permiss„o"###"BPM - Acesso"
			::oAcesProc:IncPermProc(::cProcID,::cProcVer,__cUserID)
		Endif
	Endif
Return()
/**/
Method CfgGrpProc() Class TreeProcs
	Local oGrps
	
	oGrps := BPMGrpProc():New()
	oGrps:GrpsxProcs()
	If oGrps:lAltVinculo .Or. oGrps:lAltCadGrp
		::aGrupos := {}
		::aProcs  := {}
		::CarProc()
	Endif
	oGrps:Free()
Return()
