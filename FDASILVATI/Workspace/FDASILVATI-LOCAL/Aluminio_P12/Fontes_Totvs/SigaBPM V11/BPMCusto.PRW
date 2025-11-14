#INCLUDE "protheus.ch"
#INCLUDE "bpmprocinc.ch"
#INCLUDE "bpmcustoprc.ch"

#DEFINE PROC_INCLUSAO  1
#DEFINE PROC_CONSULTA  2
#DEFINE PROC_ALTERACAO 3
#DEFINE PROC_EXCLUSAO  4

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMPROCS  ºAutor  ³Aline Correa do Valeº Data ³ 20.06.2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Programa para consulta de custos de processos/sub/atividadesº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico - SigaBPM                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BPMCusto()
	Local oExp 
	Local oPermEstat

	// Parametros utilizados na rotina
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01         Codigo do processo            	  ³
	//³ mv_par02         Versao do processo            	  ³
	//³ mv_par03         ID do processo                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPermEstat := BPMPermCEstat():New()
	If oPermEstat:PermUso()
		BPMAjustaSXB()
		AjustaSX1("BPMCUS")
	 	If pergunte("BPMCUS",.t.)
			oExp := TreePrc():New()
			oExp:Exec()
		Endif
	Else
		MsgStop(STR0001)	//"Usuário sem permissão para acessar esta rotina","Custo do Processo"
	Endif
	oPermEstat:Free()
Return

Class TreePrc
	Data oEditor
	Data oViewer
	Data oPnlSpl
	Data oPnlCusto
	Data oExp
	Data oBtnPrint
	Data oFolder
	Data oFldMain
	Data nEstado
	Data cProcID
	Data cProcVer
	Data cProcNome
	Data cProcResp
	Data cRespNome
	Data cProcDesc
	Data aProcs
	Data aProcFlx
	Data oGdCusto
	Data oGdProcs
	Data aHeader
	Data aHPRoc
	Data aBrowse
	Data aGetDad
	Data nCustoFlx
	Data nTempoFlx
	Data cMetaFlx
	Data nDiasFlx
	
	Method New() constructor
	Method Exec()
	Method CarProc()
	Method TrocProc(nRegIP4)
	Method VerProc(a,b,c,cCargo)
	Method TelProc(oWnd)
	Method Print(oWnd)
	Method ReportPrint(oReport, nCount1, nCount2)
	Method ReportDef()
EndClass
/**/

Method New(oWndTree) Class TreePrc
	Local nG := 0
	Local aScrRes := {}
	
	::cProcVer    := ""
	::cProcNome   := ""
	::cProcResp   := ""
	::cRespNome   := ""
	::cProcDesc   := ""
	::aProcs  := {}
	::aProcFlx  := {}
	::nEstado   := PROC_CONSULTA
	::aHeader := {}
	::aHProc := {}
	::nTempoFlx := 0
	::cMetaFlx := ''
	::nCustoFlx := 0

	aScrRes := MsAdvSize(.F.,400)
	::oExp := MsExplorer():New(STR0002,aScrRes[7],0,aScrRes[6],aScrRes[5],,.T.,.F.,.T.,,,,)	//"Custo do Processo"
	::oBtnPrint := ::oExp:AddDefButton("impressao.png",STR0003,{|| ::Print()})	//"Imprimir"
//	::oBtnPrint:Align := CONTROL_ALIGN_LEFT
	::oBtnPrint:lVisible := .F.
	::oExp:AddDefButton("final",STR0024,{|| ::oExp:Deactivate()})		//Sair
/*	::oBtnPrint := TBtnBmp():NewBar("bmpimprimir","bmpimprimir",,,,{|| ::Print()},,::oExp,,,"Imprimir",,,,,"")
	::oBtnPrint:Align  := CONTROL_ALIGN_TOP
	::oBtnPrint:lVisible := .t.*/
	//::oExp:DefaultBar()
	//For nG := 1 To Len(::oExp:aDButton)
	//	::oExp:aDButton[nG]:lVisible := .F.
	//Next
	//
	::oExp:oTree:nClrPane  := RGB(221,221,221)
	::oExp:oTree:bValid    := {|a,b,c,cNew| ::VerProc(a,b,c,cNew)}
	//
	::oPnlSpl := TPanel():New(40,30,,::oExp:oDlg,,.T.,,,RGB(215,215,215),5,5,.F.,.F.)
	::oPnlSpl:bLClicked := {|| ::oExp:oTree:oParent:lVisible := !(::oExp:oTree:oParent:lVisible ),::oPnlSpl:Align := CONTROL_ALIGN_LEFT,::oPnlSpl:nWidth := 5,::oExp:oDlg:Refresh()}
	::oPnlSpl:Align := CONTROL_ALIGN_LEFT
	::oPnlSpl:nWidth := 5
	//
	::aHeader := {}
	Aadd(::aHeader,{ RetTitle("IPA_ATIVID"),	"IPA_ATIVID","",6,0,".F.",,"C"} )
	Aadd(::aHeader,{ RetTitle("IPA_ATIVID"),	"IPA_ATIVID","",6,0,".F.",,"C"} )
	Aadd(::aHeader,{ AllTrim(STR0004) + " (ddd:hh:mm)",	"TEMPO","",12,0,".F.",,"C"} )	//"Duracao"
	Aadd(::aHeader,{ STR0005,	"META","",12,0,".F.",,"C"} )	//"Meta"
	Aadd(::aHeader,{ STR0006,	"Custo","@e 999,999,999.99",14,2,".F.",,"N"} )	//"Custo"
	Aadd(::aHeader,{ STR0025,	"TIPOCUSTO","@",14,0,".F.",,"C"} )		//"Tipo custo"
	Aadd(::aHeader,{ RetTitle("IPA_CODUSU"),	"IPA_CODUSU","",30,0,".F.",,"C"} )
	::aHProc := {}
	Aadd(::aHProc,{ RetTitle("IPA_ID"),	"IPA_ID","",6,0,".F.",,"C"} )
	Aadd(::aHProc,{ RetTitle("IPA_DATAI"),	"IPA_DATAI","@E",8,0,".F.",,"D"} )
	Aadd(::aHProc,{ RetTitle("IP4_NOME"),	"IP4_NOME","",40,0,".F.",,"C"} )
	Aadd(::aHProc,{ STR0006,"Custo","@e 999,999,999.99",14,2,".F.",,"N"} )	//"Custo"
	Aadd(::aHProc,{ AllTrim(STR0007) + " (ddd:hh:mm)","TEMPO","@",12,0,".F.",,"C"} )		//"Duracao Dias"
	Aadd(::aHProc,{ STR0008,"TEMPO","@",12,0,".F.",,"C"} )		//"Duracao Horas"
	Aadd(::aHProc,{ STR0005,"META","@",12,0,".F.",,"C"} )		//"Meta"
Return
/**/
Method Exec() Class TreePrc
	::oExp:oDlg:bInit := {|| ::CarProc()}
	::oExp:Activate()
Return

/**/
Method CarProc() Class TreePrc
	Local oMeter
	Local aArea     := {}
	Local aProcs    := {}
	Local nG        := 0
	Local nH        := 0
	Local cFilIP4   := xFilial("IP4")
	Local cQuery    := ""
	Local cAliasIP  := ""
	
	If Empty(::aProcs)
		aArea := GetArea()
		
		DbSelectArea("IP4")  

		//Retorna processo e subprocesso 
		cQuery := "select IP4_PROC,IP4_VRPROC,IP4_NOME,R_E_C_N_O_ from " + RetSQLName("IP4")
		cQuery += " where IP4_FILIAL = '" + cFilIP4 + "'"
		cQuery += " and IP4_SATUS <> '" + BPM_PROC_STAT_INATIVO + "'" 
		
		if(!empty(mv_par01))
			cQuery += " and IP4_PROC = '" + mv_par01 + "'"
		endif
		if(!empty(mv_par02))
			cQuery += " and IP4_VRPROC = '" + mv_par02 + "'"
		endif    
		
		cQuery += " and D_E_L_E_T_ = ''" 
		
		cAliasIP := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP,.f.,.t.)   
		 
		DbSelectArea(cAliasIP)
		
		While !((cAliasIP)->(Eof()))
			Aadd(::aProcs,{IP4_PROC,IP4_VRPROC,IP4_NOME,R_E_C_N_O_,0,{}})
			(cAliasIP)->(DbSkip())
		Enddo 
				
		DbCloseArea()	   
		 
	Endif   
	
	aProcs   := Aclone(Asort(::aProcs,,,{|x,y| Upper(x[3]) < Upper(y[3])}))
	::aProcs := Aclone(aProcs)
	aPilha := {}
	nG     := 0
	nH     := 0
	nPos   := 0   
	
	::oExp:oTree:Reset()
	::oExp:oTree:AddTree(PadR(If(SM0->M0_CODIGO == "99","TOTVS",SM0->M0_NOME),TamSX3("IP4_NOME")[1]),,,,"predio","predio","000000","000000")
	
	oMeter := BPMPnlMsg():New(::oExp:oDlg,STR0009)		//"Montando a árvore de processos. Aguarde..."
	oMeter:TtlMtr(Len(::aProcs)) 
	
	While nG < Len(::aProcs)
		nG++ 
		
		::oExp:oTree:AddTree(PadR(::aProcs[nG,3],TamSX3("IP4_NOME")[1]),,,,"","",AllTrim(Str(::aProcs[nG,4]))+"|"+AllTrim(Str(::aProcs[nG,5])))

			::oExp:oTree:EndTree()

		oMeter:Inc() 
	Enddo   
	
	::oExp:oTree:EndTree()
	::oExp:oTree:Refresh()
	oMeter:Free() 
	
Return   



/**/
Method VerProc(a,b,c,cCargo) Class TreePrc
	Local nRegIP4 := 0
	Local nRegIPJ := 0
	Local nPos    := 0
	Local lRet    := .T.
	
	nPos := At("|",cCargo)
	nRegIP4 := Val(Substr(cCargo,1,nPos-1))
	nRegIPJ := Val(Substr(cCargo,nPos+1))
	::oBtnPrint:lVisible := .F.
	If nRegIP4 <> 0
		IP4->(DbGoto(nRegIP4))
		If IP4->(Eof())
			MsgAlert(STR0010,STR0011)		//"Registro não encontrado no arquivo de fluxos","Fluxos"
			lRet := .F.
		Else
			If nRegIPJ == 0
				::aProcFlx := {}
				::aBrowse := {}
				::aGetDad := {}
				::nTempoFlx := 0
				::cMetaFlx := ''
				::nCustoFlx := 0
 				::TrocProc(cCargo)
			Endif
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

		If ::oFldMain <> Nil
			::oFldMain:Free()
		Endif

		::cProcID   := ""
		::cProcVer  := ""
		::cProcNome := ""
		::cProcDesc := ""
		::cProcResp := ""
		::cRespNome := ""
		::oExp:aDButton[7]:lVisible := .F.
	Endif
Return(lRet)
/**/
Method TrocProc(cCargo) Class TreePrc
	Local oFld
	Local oViu
	Local oMeter
	Local oFtArial10B
	Local nPos       := 0
	Local nG         := 0
	Local nH         := 0
	Local nPosPrc    := 0
	Local nTempoExec := 0
	Local nTempoEsp  := 0
	Local nMinutos   := 0
	Local aSubPrc    := {}
	Local aPilha     := {}
	Local aTitProc   := {}
	Local lRet       := .T.
	Local cQuery     := ""
	Local cAliasPrc  := ""
    Local cQuery2    := ""
	Local cArqCusto  := ""
	Local cMeta      := ""
	Local cTipoCusto := ""
	Local cTempo     := ""
	Local aMeta      := {}
	Local aMetaFlx   := {}

	If ::oEditor <> Nil
		::oEditor:Free()
	Endif
	If ::oViewer <> Nil
		::oViewer:Free()
	Endif
	If ::oFolder <> Nil
		::oFolder:Free()
	Endif
	If ::oFldMain <> Nil
		::oFldMain:Free()
	Endif
	
	nPos := At("|",cCargo)
	nRegIP4 := Val(Substr(cCargo,1,nPos-1))
	If nRegIP4 <> 0
		IP4->(DbGoto(nRegIP4))
		If IP4->(Eof())
			MsgAlert(STR0010,STR0011)		//"Registro não encontrado no arquivo de fluxos","Fluxos"
			lRet := .F.
		Else
			::oBtnPrint:lVisible := .T.
			oFtArial10B := TFont():New("Arial",,,,.T.,,,10,.T.,,,,,,,)
			::cProcID   := IP4->IP4_PROC
			::cProcVer  := IP4->IP4_VRPROC
			::cProcNome := IP4->IP4_NOME
			::cProcDesc := IP4->IP4_DESCR
			::cProcResp := IP4->IP4_RESP
			/*
			aTitulos := {AllTrim(IP4->IP4_NOME),AllTrim(IP4->IP4_NOME) + " (fluxo)"}
			aFluxos  := {cCargo,cCargo+"flx"}
			nPosPrc  := Ascan(::aProcs,{|aproc| aproc[4] == nRegIP4})
			If nPosPrc > 0
				If !Empty(::aProcs[nPosPrc,6])
					Aadd(aTitulos,STR0016)	//"Sub-Processos"
					Aadd(aFluxos,"SUBPROCS")
				Endif
			Endif
			::oFolder := TFolder():New(0,0,aTitulos,aFluxos,::oExp:oDlg,,,,.T.)
			::oFolder:lVisible := .F.
			::oFolder:Align := CONTROL_ALIGN_ALLCLIENT
			::oFolder:nOption := 1
			If nPosPrc > 0
				If !Empty(::aProcs[nPosPrc,6])
					nG := 0
					nH := 0
					aPilha := {}
					oMeter := BPMPnlMsg():New(::oExp:oDlg,STR0012)	//"Montando o processo principal e sub-processos. Aguarde..."
					oMeter:TtlMtr(Len(::aProcs[nPosPrc,6]))
					While nG < Len(::aProcs[nPosPrc,6])
						nG++
						Aadd(aSubPrc,{::aProcs[nPosPrc,6,nG,3],::aProcs[nPosPrc,6,nG,4]})
						Aadd(aPilha,{nG,nH})
						nG := Ascan(::aProcs,{|aproc| aproc[4] == ::aProcs[nPosPrc,6,nG,4]})
						While !Empty(aPilha)
							While nH < Len(::aProcs[nG,6])
								nH++
								Aadd(aSubPrc,{::aProcs[nG,6,nH,3],::aProcs[nG,6,nH,4]})
								nPos := Ascan(::aProcs,{|aproc| aproc[1] == ::aProcs[nG,6,nH,1] .And. aproc[2] == ::aProcs[nG,6,nH,2]})
								If !Empty(::aProcs[nPos,6])
									Aadd(aPilha,{nG,nH})
									nG := nPos
									nH := 0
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
						oMeter:Inc()
					Enddo
					aTitulos := {}
					aFluxos  := {}
					Aadd(aTitProc,STR0013 + " " + IP4->IP4_NOME)	//(Principal)
					oMeter:TtlMtr(1 + (Len(aSubPrc)*2))
					For nG := 1 To Len(aSubPrc)
						Aadd(aTitulos,AllTrim(aSubPrc[nG,1]))
						Aadd(aFluxos,AllTrim(Str(aSubPrc[nG,2])))
						Aadd(aTitProc,aSubPrc[nG,1])
						oFld := TFolder():New(0,0,aTitulos,aFluxos,::oFolder:aDialogs[3],,,,.T.)
						oFld:Align := CONTROL_ALIGN_ALLCLIENT
						oMeter:Inc()
					Next
					::oViewer := BPMViewer():New(::oFolder:aDialogs[2])
					::oViewer:CarrFluxo(nRegIP4,"",.F.)
					oMeter:Inc()
					For nG := 1 To Len(aSubPrc)
						oViu := BPMViewer():New(oFld:aDialogs[nG])
						oViu:CarrFluxo(aSubPrc[nG,2],"",.F.)
						oMeter:Inc()
					Next
					oMeter:Free()
				Else
					::oViewer := BPMViewer():New(::oFolder:aDialogs[2])
					::oViewer:CarrFluxo(nRegIP4,"",.F.)
				Endif
			Endif
			*/
//			::oFldMain := TFolder():New(180,180,{STR0014,STR0015},{STR0014+"2",STR0015+"2"},::oFolder:aDialogs[1],,,,.T.)	//"Descricao","Processos"
			::oFldMain := TFolder():New(180,180,{STR0014,STR0015},{STR0014+"2",STR0015+"2"},::oExp:oDlg,,,,.T.)	//"Descricao","Processos"
			::oFldMain:Align := CONTROL_ALIGN_ALLCLIENT
			::TelProc(::oFldMain:aDialogs[1])
			//----
			oMeter := BPMMeter():New(::oExp:oDlg)
			cQuery := "select count(*) as nTTLPROC"			
			cQuery += " FROM " + RetSQLName("IPA") +" IPA, " +  RetSQLName("IP8") +" IP8, " +  RetSQLName("IP4") +" IP4 "
			cQuery += " WHERE IPA_FILIAL = '" + xFilial("IPA") + "'"
			cQuery += " AND IPA_PROC = '" + ::cProcID + "' AND IPA_VRPROC = '" + ::cProcVer + "'"
			cQuery += " AND IP8_PROC = IPA_PROC AND IP8_VRPROC = IPA_VRPROC AND IP8_ITEM = '002' AND IP8_ATIVID = IPA_ATIVID"
			cQuery += " AND IP4_PROC = IPA_PROC AND IP4_VRPROC = IPA_VRPROC"
			cQuery += " AND IPA.D_E_L_E_T_ = '' AND IP8.D_E_L_E_T_ = '' AND IP4.D_E_L_E_T_ = ''"
			
			if(!empty(mv_par03))
				cQuery += " and IPA_ID = '" + mv_par03 + "'"
			endif   
			
			cAliasPrc := GetNextAlias()
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasPrc,.f.,.T.)
			oMeter:DefTtl((cAliasPrc)->nTTLPROC+1,1)
            dbCloseArea()  
            
			//adiciona processos do IPA
			cQuery := "select IPA.R_E_C_N_O_,IPA_PROC,IPA_VRPROC,IPA_ID,IPA_ATIVID,IPA_CODUSU,IP8_VALOR, IPA_DATAI,IPA_HORAI,IPA_DATAF,IPA_HORAF,IPA_CODUSU, IP4_NOME"
			cQuery += " FROM " + RetSQLName("IPA") +" IPA, " +  RetSQLName("IP8") +" IP8, " +  RetSQLName("IP4") +" IP4 "
			cQuery += " WHERE IPA_FILIAL = '" + xFilial("IPA") + "'"
			cQuery += " AND IPA_PROC = '" + ::cProcID + "' AND IPA_VRPROC = '" + ::cProcVer + "'"
			cQuery += " AND IP8_PROC = IPA_PROC AND IP8_VRPROC = IPA_VRPROC AND IP8_ITEM = '002' AND IP8_ATIVID = IPA_ATIVID"
			cQuery += " AND IP4_PROC = IPA_PROC AND IP4_VRPROC = IPA_VRPROC"
			cQuery += " AND IPA.D_E_L_E_T_ = '' AND IP8.D_E_L_E_T_ = '' AND IP4.D_E_L_E_T_ = ''"  
			
			if(!empty(mv_par03))
				cQuery += " and IPA_ID = '" + mv_par03 + "'"
			endif  
			
			cQuery += " ORDER BY IPA_ID, IPA.R_E_C_N_O_"
			cAliasPrc := GetNextAlias()
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasPrc,.f.,.T.)
			tcSetField(cAliasPrc,"IPA_DATAI","D",8,0)
			tcSetField(cAliasPrc,"IPA_DATAF","D",8,0)

			dbSelectArea(cAliasPrc)
			dbgotop()
			::aBrowse := {}
			::aGetDad := {}
			while (cAliasPrc)->(!eof())
				::nDiasFlx := 0
				::nTempoFlx:= 0
				::cMetaFlx := ''
				::nCustoFlx:= 0
				cIpaId     := IPA_ID
				cArqCusto  := GetNextAlias()
				while (cAliasPrc)->(!eof() .and. IPA_ID == cIpaID)
					if(!empty(IPA_DATAF)) //tarefa finalizada
						nDias := IPA_DATAF - IPA_DATAI
						nTempo := DataHora2Val( IPA_DATAI , IPA_HORAI , IPA_DATAF , IPA_HORAF , "H" )
						nDias  := DataHora2Val( IPA_DATAI , IPA_HORAI , IPA_DATAF , IPA_HORAF , "D" ) //Int(nTempo / 24)
						cTempo := StrZero(nDias,3)+":"+StrTran(StrZero(nTempo - (nDias * 24),5,2),".",":")
						
						cQuery2 := "SELECT DISTINCT IPA_CODUSU, IP7_SHAPE,IP7_ITEM,IP7_PROPR,IP8_VALOR,IPA_ID,IPA_ATIVID, IP5_ATIVID, IPA_PROC, IPA_VRPROC, IP4_NOME, IP4.R_E_C_N_O_ "
						cQuery2 += "FROM " + RetSQLName("IPA") +" IPA, " +  RetSQLName("IP8") +" IP8, "+  RetSQLName("IP4") +" IP4, "+  RetSQLName("IPK") +" IPK, "+  RetSQLName("IP7") +" IP7, "+  RetSQLName("IP5") +" IP5 "
						cQuery2 += "WHERE IPA_PROC = IP8_PROC AND IPA_VRPROC = IP8_VRPROC AND IPA_ATIVID = IP8_ATIVID AND IPA_VRPROC = IP4_VRPROC "
						cQuery2 += "AND IPA_PROC = IP5_PROC AND IPA_VRPROC = IP5_VRPROC AND IPA_ATIVID = IP5_ATIVID "
						cQuery2 += "AND IP8_SHAPE = IP7_SHAPE AND IP8_ITEM = IP7_ITEM AND (IP7_PROPR = 'CUSTO' OR IP7_PROPR = 'META' OR IP7_PROPR = 'TIPOCUSTO') "
						cQuery2 += "AND IPA_PROC = IP4_PROC AND IPA_VRPROC = IPK_VRPROC AND IPA_PROC = IPK_PROC "
						cQuery2 += "AND IP8.D_E_L_E_T_ = ' ' AND IPA.D_E_L_E_T_ = ' ' AND IP4.D_E_L_E_T_ = ' ' AND IPK.D_E_L_E_T_ = ' ' AND IP7.D_E_L_E_T_ = ' ' "
						cQuery2 += "AND IPA_PROC = '" + ::cProcID + "' AND IPA_VRPROC = '" + ::cProcVer + "'"
						cQuery2 += " AND IPA_ID = '" + cIpaID + "' AND IPA_ATIVID = '" + (cAliasPrc)->IPA_ATIVID+"' ""
						cQuery2 += "ORDER BY IPA_PROC, IPA_VRPROC, IPA_ID, IPA_ATIVID, IP7_PROPR"
						cQuery2 := ChangeQuery(cQuery2)
						dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery2),cArqCusto,.f.,.T.)
						dbGotop()

						cMeta      := ''
						cTipoCusto := ''
						nCusto     := 0
						while(!eof())
							nCusto     := if(alltrim(IP7_PROPR) == 'CUSTO'    ,val(IP8_VALOR)    ,nCusto)
							cMeta      := if(alltrim(IP7_PROPR) == 'META'     ,alltrim(IP8_VALOR),cMeta)
							cTipoCusto := if(alltrim(IP7_PROPR) == 'TIPOCUSTO',alltrim(IP8_VALOR),cTipoCusto)
							dbskip()
						enddo
						dbCloseArea()
						dbSelectArea(cAliasPrc)
					else
						nDias      := 0
						nTempo     := 0
						nCusto     := 0
						cTipoCusto := "1"
						cTempo     := "00:00:00"
					endif
					::nDiasFlx  += nDias
					::nTempoFlx += nTempo
					nMinutos := ::nTempoFlx - Int(::nTempoFlx)
					::nTempoFlx := Int(::nTempoFlx) + Int(nMinutos/0.60) + (nMinutos % 0.60)
					cMeta := Transform(cMeta,"@R 99:99:99:99")
					/**/
					If cTipoCusto == "2"		//custo proporcional
						//converte em segundos as horas de execucao
						nTempoExec := Int(nTempo) * 3600
						nMinutos := (nTempo - Int(nTempo)) * 100
						nTempoExec += (nMinutos * 60)
						//converte a meta em segundos
						nTempoEsp := Val(Substr(cMeta,1,2)) * 86400	//dias    --> segundos
						nTempoEsp += Val(Substr(cMeta,4,2)) * 3600		//horas   --> segundos
						nTempoEsp += Val(Substr(cMeta,7,2)) * 60		//minutos --> segundos
						nTempoEsp += Val(Substr(cMeta,10,2))			//segundos
						//recalcula o valor do custo
						nCusto := (nTempoExec / nTempoEsp) * nCusto
					Endif
					/**/
					if(!empty(::cMetaFlx))
						aMetaFlx := aBiToken(::cMetaFlx,":")
						for ng:=1 to len(aMetaFlx)
							aMetaFlx[ng] := if(valtype(aMetaFlx[ng])=="C",val(aMetaFlx[ng]),aMetaFlx[ng])
						next
						while(len(aMetaFlx)<4)
							aadd(aMetaFlx,0)
						enddo
						aMeta := aBiToken(cMeta,":")
						for ng:=1 to len(aMeta)
							aMeta[ng] := if(valtype(aMeta[ng])=="C",val(aMeta[ng]),aMeta[ng])
						next
						while(len(aMeta)<4)
							aadd(aMeta,0)
						enddo
						::cMetaFlx := ''
						for ng:=1 to len(aMeta)
							::cMetaFlx += if(ng>1,":","")+StrZero(aMetaFlx[ng]+aMeta[ng],2)
						next
					else
						::cMetaFlx := cMeta
					endif
					::nCustoFlx += nCusto
					nPos := Ascan(::aProcFlx,{|aproc| aproc[1] == IPA_ID})
					if(nPos > 0)
						::aProcFlx[nPos][4] := ::nCustoFlx
						::aProcFlx[nPos][5] := StrZero(::nDiasFlx,3) + ":" + strTran(StrZero(::nTempoFlx - (::nDiasFlx * 24),5,2),".",":")
						::aProcFlx[nPos][6] := strTran(StrZero(::nTempoFlx,8,2),".",":")
						::aProcFlx[nPos][7] := ::cMetaFlx
					else
						aadd(::aProcFlx,{IPA_ID,IPA_DATAI, IP4_NOME,::nCustoFlx,StrZero(::nDiasFlx,3) + ":" + strTran(StrZero(::nTempoFlx - (::nDiasFlx * 24),5,2),".",":"),strTran(StrZero(::nTempoFlx,8,2),".",":"),::cMetaFlx,.f.})
					endif

					PswOrder(1)
					if(!empty(IPA_CODUSU) .and. PswSeek(IPA_CODUSU,.T.))
						aadd(::aBrowse,{IPA_ATIVID,IP8_VALOR, cTempo, cMeta, nCusto,If(cTipoCusto == "2",STR0026,STR0027),AllTrim(PswRet(1)[1,2]),.f.})		//"Propocional","Fixo"
					else
						aadd(::aBrowse,{IPA_ATIVID,IP8_VALOR, cTempo, cMeta, nCusto,If(cTipoCusto == "2",STR0026,STR0027),STR0017,.f.})		//"** SISTEMA **" "Propocional","Fixo"
					endif

					(cAliasPrc)->(dbSkip())
					oMeter:Inc(1)
				enddo
				if(!empty(::aBrowse))
					aadd(::aGetDad,{cIpaId,::aBrowse})
				else
					aadd(::aGetDad,{cIpaId,{{'','','',0,STR0017,.f.}}})		//"** SISTEMA **"
				endif
				::aBrowse := {}
				oMeter:Inc(1)
				::oExp:oTree:EndTree()
			enddo
			if(!empty(::aGetDad))
				::aBrowse := ::aGetDad[1][2]
			endif
			(cAliasPrc)->(dbCloseArea())
			oMeter:Inc(1)
            oMeter:Free()
			::oGdProcs := MsNewGetDados():New(50,0,180,180,,'changeGet(self)','AllwaysTrue()',,,,len(::aProcFlx),,,,::oFldMain:aDialogs[2],::aHProc,::aProcFlx)
			::oGdProcs:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
			::oGdProcs:bChange := {|| changeGet(self)}
			::oGdProcs:ForceRefresh()

//			::oGdCusto := MsNewGetDados():New(50,0,180,180,,'AllwaysTrue()','AllwaysTrue()',,,,len(::aBrowse),,,,::oFolder:aDialogs[1],::aHeader,::aBrowse)
			::oGdCusto := MsNewGetDados():New(50,0,180,180,,'AllwaysTrue()','AllwaysTrue()',,,,len(::aBrowse),,,,::oFldMain:aDialogs[2],::aHeader,::aBrowse)
			::oGdCusto:oBrowse:Align := CONTROL_ALIGN_BOTTOM
			::oGdCusto:ForceRefresh()

			dbSelectArea("IP4")
/*			::oFolder:nOption := 1
			::oFolder:lVisible := .T.*/
			::oFldMain:aDialogs[2]:lVisible := .t.
		Endif
	Endif
Return(lRet)
/**/
Method TelProc(oWnd) Class TreePrc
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

	oFtArial10B := TFont():New("Arial",,,,.T.,,,10,.T.,,,,,,,)
	If ::nEstado == PROC_INCLUSAO
		M->IP4_PROC   := CriaVar("IP4_PROC")
		M->IP4_VRPROC := CriaVar("IP4_VRPROC")
		M->IP4_NOME   := CriaVar("IP4_NOME")
		M->IP4_RESP   := CriaVar("IP4_RESP")
		M->IP4_DESCR  := CriaVar("IP4_DESCR")
		::cRespNome     := ""
	Else
		M->IP4_PROC   := ::cProcID
		M->IP4_VRPROC := ::cProcVer
		M->IP4_NOME   := ::cProcNome
		M->IP4_DESCR  := ::cProcDesc
		M->IP4_RESP   := ::cProcResp
		PswOrder(1)
		If PswSeek(::cProcResp,.T.)
			::cRespNome := AllTrim(PswRet(1)[1,2])
		Endif
	Endif 
	oWnd:nClrPane := RGB(255,255,255)
	//Processo/versao
	TSay():New(10,10,{|| AllTrim(RetTitle("IP4_PROC"))+"/"+AllTrim(RetTitle("IP4_VRPROC"))},oWnd,,,,,,.T.,,,100,10,,,,,,)
	@18,010 MsGet oID Var M->IP4_PROC Size 025,08 Pixel Of oWnd Font oFtArial10B When .f.
		oID:bSetGet := {|u| if(PCount()>0,M->IP4_PROC:=u,M->IP4_PROC),(::cProcID:=M->IP4_PROC)} 
	@18,045 MsGet oVersao Var M->IP4_VRPROC Size 05,08 Pixel Of oWnd Font oFtArial10B When .f.
	//	oVersao:bSetGet := {|u| if(PCount()>0,M->IP4_VRPROC:=u,M->IP4_VRPROC),(::cProcVer:=M->IP4_VRPROC)} 
	//Nome do processo
	@18,080 MsGet oNome Var M->IP4_NOME Size 260,08 Pixel Of oWnd Font oFtArial10B When .f.
	oNome:bSetGet := {|u| if(PCount()>0,M->IP4_NOME:=u,M->IP4_NOME),(::cProcNome:=M->IP4_NOME)}
	//Responsavel
	TSay():New(30,10,{|| AllTrim(RetTitle("IP4_RESP"))},oWnd,,,,,,.T.,,,200,10,,,,,,)
	@38,010 MsGet oResp Var M->IP4_RESP Size 025,08 Pixel Of oWnd Font oFtArial10B When .f.
		oResp:bSetGet := {|u| if(PCount()>0,M->IP4_RESP:=u,M->IP4_RESP),(::cProcResp:=M->IP4_RESP)}
	@38,080 MsGet oNomeResp Var ::cRespNome Size 260,08 Pixel Of oWnd Font oFtArial10B When .F.
	//Descricao
	TSay():New(50,10,{|| AllTrim(RetTitle("IP4_DESCR"))},oWnd,,,,,,.T.,,,200,10,,,,,,)
	oDesc := TMultiGet():New(58,010,{|u| If(Pcount()>0, M->IP4_DESCR:=u,M->IP4_DESCR),::cProcDesc:=M->IP4_DESCR},oWnd,330,22,oFtArial10B,.F.,,,,.T.,,,{|| ::nEstado == PROC_INCLUSAO .Or. ::nEstado == PROC_ALTERACAO},,,.F.,{|| ::cProcDesc := M->IP4_DESCR,.T.},,,,.T.)
	oDesc:lWordWrap := .T.
	oDesc:cVariable := "M->IP4_DESCR"
	oDesc:cReadVar  := "M->IP4_DESCR"
	oDesc:EnableHScroll(.F.)
	oDesc:EnableVScroll(.T.)
//	TSay():New(80,10,{ || "Custo:"},oWnd,,,,,,.T.,,,150,10,,,,,,)
//	@ 88,010 MsGet oID Var ::nCustoFlx Size 050,08 Pixel Of oWnd Font oFtArial10B picture "@E 999,999,999.99" When .f.

//	TSay():New(80,80,{ || "Tempo:"},oWnd,,,,,,.T.,,,150,10,,,,,,)
//	@ 88,080 MsGet oID Var ::nTempoFlx Size 050,08 Pixel Of oWnd Font oFtArial10B When .f.

	If ::nEstado == PROC_INCLUSAO
		oID:SetFocus()
	Else
		If ::nEstado == PROC_ALTERACAO
			oNome:SetFocus()
		Endif
	Endif
Return

/**/
Method Print(oWnd) Class TreePrc
	Local oReport
	Local cCargo  := ""
	Local nPos    := 0
	Local nRegIP4 := 0

	cCargo := ::oExp:oTree:GetCargo()
	nPos := At("|",cCargo)
	nRegIP4 := Val(Substr(cCargo,1,nPos-1))
	If nRegIP4 <> 0
		IP4->(DbGoto(nRegIP4))
		oReport:= ::ReportDef()
		oReport:PrintDialog()
	Endif
Return

Method ReportDef() Class TreePrc
Local oReport
Local oSection1
Local oSection2
Local nCount1 := 0
Local nCount2 := 0
Local ni := 0

oReport:= TReport():New("BPMCUSTO",STR0018,"BPMCUSTO", {|oReport| ::ReportPrint(oReport, @nCount1, @nCount2)},STR0019)		//"Custo de processo"###"Calculo de custo dos processos executados"
oReport:SetPortrait()
oReport:SetTotalInLine(.F.)

oSection1:= TRSection():New(oReport,"Dados de Processo",{},/*aOrdem*/)

TRCell():New(oSection1,"IP4_PROC"  ,"IP4","Procsso"   ,/*Picture*/,49,/*lPixel*/,{|| ::cProcID })
TRCell():New(oSection1,"IP4_VRPROC","IP4","Versao"   ,/*Picture*/,40,/*lPixel*/,{|| ::cProcVer })
TRCell():New(oSection1,"IP4_RESP"  ,"IP4","Responsavel",/*Picture*/,04,/*lPixel*/,{|| ::cProcResp+" - "+::cRespNome })
TRCell():New(oSection1,"IP4_DESC"  ,"IP4","Descricao"  ,/*Picture*/,20,/*lPixel*/,{|| ::cProcNome })

oSection2:= TRSection():New(oSection1,STR0020,/*{tabelas}*/,/*aOrdem*/)		//"Custo do processo-por Fluxo"
oSection2:lReadOnly := .T. //Se retirar este comando desposiciona os totalizadores
//oSection2:SetCellBorder("RIGHT")
//oSection2:SetCellBorder("LEFT")
//oSection2:SetCellBorder("BOTTOM")

TRCell():New(oSection2,::ahproc[01][2],"",::ahproc[01][1],::ahproc[01][3],::ahproc[01][4]+::ahproc[01][5],/*lPixel*/, {|| ::aProcFlx[nCount1,01] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oSection2,::ahproc[02][2],"",::ahproc[02][1],::ahproc[02][3],::ahproc[02][4]+::ahproc[02][5],/*lPixel*/, {|| ::aProcFlx[nCount1,02] },"CENTER",,"CENTER",,,.T.)
TRCell():New(oSection2,::ahproc[03][2],"",::ahproc[03][1],::ahproc[03][3],::ahproc[03][4]+::ahproc[03][5],/*lPixel*/, {|| ::aProcFlx[nCount1,03] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oSection2,::ahproc[04][2],"",::ahproc[04][1],::ahproc[04][3],::ahproc[04][4]+::ahproc[04][5],/*lPixel*/, {|| ::aProcFlx[nCount1,04] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oSection2,::ahproc[05][2],"",::ahproc[05][1],::ahproc[05][3],::ahproc[05][4]+::ahproc[05][5],/*lPixel*/, {|| ::aProcFlx[nCount1,05] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oSection2,::ahproc[06][2],"",::ahproc[06][1],::ahproc[06][3],::ahproc[06][4]+::ahproc[06][5],/*lPixel*/, {|| ::aProcFlx[nCount1,06] },"RIGHT",,"RIGHT",,,.T.)

oSection3:= TRSection():New(oSection1,STR0020,/*{tabelas}*/,/*aOrdem*/)		//"Custo do processo-por Fluxo"
oSection3:lReadOnly := .T. //Se retirar este comando desposiciona os totalizadores

TRCell():New(oSection3,::aheader[1][2],"",::aheader[1][1],::aheader[01][3],::aheader[01][4]+::aheader[01][5],/*lPixel*/, {|| ::aGetdad[nCount1][2][nCount2][01] },"LEFT",,"LEFT",,,.T.)
TRCell():New(oSection3,::aheader[2][2],"",::aheader[2][1],::aheader[02][3],::aheader[02][4]+::aheader[02][5],/*lPixel*/, {|| ::aGetdad[nCount1][2][nCount2][02] },"LEFT",,"LEFT",,,.T.)
TRCell():New(oSection3,::aheader[3][2],"",::aheader[3][1],::aheader[03][3],::aheader[03][4]+::aheader[03][5],/*lPixel*/, {|| ::aGetdad[nCount1][2][nCount2][03] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oSection3,::aheader[4][2],"",::aheader[4][1],::aheader[04][3],::aheader[04][4]+::aheader[04][5],/*lPixel*/, {|| ::aGetdad[nCount1][2][nCount2][04] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oSection3,::aheader[5][2],"",::aheader[5][1],::aheader[05][3],::aheader[05][4]+::aheader[05][5],/*lPixel*/, {|| ::aGetdad[nCount1][2][nCount2][05] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oSection3,::aheader[6][2],"",::aheader[6][1],::aheader[06][3],::aheader[06][4]+::aheader[06][5],/*lPixel*/, {|| ::aGetdad[nCount1][2][nCount2][06] },"LEFT",,"LEFT",,,.T.)

oSection3:SetCellBorder("ALL",,,.T.)
oSection3:SetCellBorder("RIGHT")
oSection3:SetCellBorder("LEFT")

TRPosition():New(oReport:Section(1),"IP4",1,{|| IP4_PROC })

Return oReport

/**/
function changeGet(o)

if(!empty(o:aGetDad))
	o:oGdCusto:aCols := o:aGetDad[o:oGdProcs:nAt][2]
	o:oGdCusto:forceRefresh()
endif

return(.t.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³Autor ³Aline Correa do Vale   ³ Data ³24/07/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Method ReportPrint(oReport, nCount1, nCount2) Class TreePrc
Local oSection1   := oReport:Section(1)
Local oSection2   := oReport:Section(2)
Local oSection3   := oReport:Section(3)
Local nPrinted := 1
Local ni := 0
Local ng := 0
Local nx := 0
Local nc := 0
Local nCount2 := 0
Local nCount1 := 0
Local cId := ''
Local lPrintTot := .f.

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(Len(::aGetDad))

oReport:Section(1):Init()
oReport:Section(1):PrintLine()
For nCount1 := 1 To Len(::aProcFlx)
	If cId <> ::aProcFlx[nCount1][1]
		//oReport:Section(1):Section(1):Finish()
		//oReport:Section(1):Finish()
		//-- Impressao do totalizador
		oReport:Section(1):Section(1):Init()
		oReport:Section(1):Section(1):PrintLine()

//		If lPrintTot
		oReport:Section(1):Section(2):Init()
//		oReport:Section(1):Section(2):Init()
		for nCount2 := 1 to len(::aGetdad[nCount1][2])
			oReport:Section(1):Section(2):PrintLine()
		next
		oReport:Section(1):Section(2):Finish()
		oReport:Section(1):Section(1):Finish()
//		EndIf
//		lPrintTot := .T.
	EndIf

	oReport:IncMeter()
	oReport:Section(1):Section(1):PrintLine()
	cId := ::aProcFlx[nCount1][1]

Next nCount1
oReport:Section(1):Finish()

return

//if nPrinted < 2
	oReport:SkipLine()
	//oReport:Box( oReport:Row(),10,oReport:Row() + oReport:LineHeight() * 7, 2290 )
	oReport:PrintText(STR0018,,10)
	oReport:PrintText(STR0015 + ": "+::cProcID + '/'+::cProcVer,,10)
	oReport:PrintText(STR0014 + ": "+::cProcNome,,10)	//descricao
	oReport:PrintText(STR0021 + ": "+::cProcResp+" - "+::cRespNome,,10)	//"Responsavel
	oReport:PrintText(STR0014 + ": "+::cProcNome,,10)		//"Descricao
	oReport:SkipLine(2)
//endif
for nc:=1 to len(::aProcFlx)
	cId := ::aProcFlx[nc][1] //::aGetDad[nc][1]

	oReport:say(oReport:row(),10,::ahproc[1][1])
	oReport:say(oReport:row(),480,::ahproc[2][1])
//	oReport:say(oReport:row(),960,::ahproc[3][1])
	oReport:say(oReport:row(),960,::ahproc[4][1])
	oReport:say(oReport:row(),1140,::ahproc[5][1])
	oReport:say(oReport:row(),2800,::ahproc[6][1])
	oReport:say(oReport:row(),2000,::ahproc[7][1])
	oReport:Line(oReport:Row(),0,oReport:Row(), 2290 )

	oReport:incRow()
	ni := Ascan(::aGetdad,{|aproc| aproc[1] == cId})
	if(ni>0 .and. cId == ::aGetdad[ni][1])
		oReport:say(oReport:row(),10,Transf(::aProcFlx[nc][1],::ahproc[1][3]))
		oReport:say(oReport:row(),480,Transf(::aProcFlx[nc][2],::ahproc[2][3]))
//		oReport:say(oReport:row(),960,Transf(::aProcFlx[nc][3],::ahproc[3][3]))
		oReport:say(oReport:row(),900,Transf(::aProcFlx[nc][4],::ahproc[4][3]))
		oReport:say(oReport:row(),1140,Transf(::aProcFlx[nc][5],::ahproc[5][3]))
		oReport:say(oReport:row(),1800,Transf(::aProcFlx[nc][6],::ahproc[6][3]))
		oReport:say(oReport:row(),2000,Transf(::aProcFlx[nc][7],::ahproc[7][3]))

		oReport:incRow()

		if(len(::aGetdad[ni][2]) > 0)
			oReport:incRow()
			oReport:say(oReport:row(),10,::aheader[1][1])
			oReport:say(oReport:row(),200,::aheader[2][1])
			oReport:say(oReport:row(),800,::aheader[3][1])
			oReport:say(oReport:row(),1200,::aheader[4][1])
			oReport:say(oReport:row(),1600,::aheader[5][1])
			oReport:say(oReport:row(),2000,::aheader[6][1])
			oReport:skipline()

			oReport:Line ( oReport:Row(),10,oReport:Row(), 2290 )
			oReport:skipline()

		endif
		for ng:=1 to len(::aGetdad[ni][2])
			if(oReport:Row() > oReport:LineHeight() * 100)
				//oReport:Box( oReport:Row(),10,oReport:Row() + oReport:LineHeight() * 3, 2290 )
				oReport:SkipLine()
				oReport:PrintText(STR0022,, 050 ) // Continua na Proxima pagina ....
				oReport:EndPage()
				oReport:startPage()

				oReport:SkipLine()
				oReport:Box( oReport:Row(),10,oReport:Row() + oReport:LineHeight() * 7, 2290 )
				oReport:Say(0,0,STR0023)		//"Inicio da pagina"
				oReport:PrintText("Custo por Processo",,10)
				oReport:PrintText(STR0015 + ": "+::cProcID + '/'+::cProcVer,,10)	//"Processo
				oReport:PrintText(STR0014 + ": "+::cProcNome,,10)	//"Descricao
				oReport:PrintText(STR0021 + ": "+::cProcResp+" - "+::cRespNome,,10)	//"Responsavel
				oReport:PrintText(STR0014 + ": "+::cProcNome,,10)	//"Descricao
				oReport:SkipLine(2)

			EndIf
			oReport:say(oReport:row(),10,Transf(::aGetdad[ni][2][ng][1],::aHeader[1][3]))
			oReport:say(oReport:row(),200,Transf(::aGetdad[ni][2][ng][2],::aHeader[2][3]))
			oReport:say(oReport:row(),800,Transf(::aGetdad[ni][2][ng][3],::aHeader[3][3]))
			oReport:say(oReport:row(),1200,Transf(::aGetdad[ni][2][ng][4],::aHeader[4][3]))
			oReport:say(oReport:row(),1600,Transf(::aGetdad[ni][2][ng][5],::aHeader[5][3]))
			oReport:say(oReport:row(),2000,Transf(::aGetdad[ni][2][ng][6],::aHeader[6][3]))

			oReport:incRow()
			If oReport:Cancel()
				Exit
			EndIf
		next

		oReport:IncMeter()
		oReport:incRow()
		If oReport:Row() > oReport:LineHeight() * 100
			oReport:Box( oReport:Row(),10,oReport:Row() + oReport:LineHeight() * 3, 2290 )
			oReport:SkipLine()
			oReport:PrintText(STR0022,, 050 ) // Continua na Proxima pagina ....
			oReport:EndPage()
			oReport:startPage()
		EndIf

	endif
	If oReport:Cancel()
		Exit
	EndIf
next
//			o:aGetDad[o:oGdProcs:nAt][2]
//			aadd(::aProcFlx,{IPA_ID,IPA_DATAI,IP8_VALOR,::nCustoFlx,::nDiasFlx,::nTempoFlx,::cMetaFlx,.f.})
//			for ng:=1 to len(::aBrowse[ni])-1
//				oReport:PrintText(::aBrowse[ni][ng],,)
//1=ipa_id 2=ipa_data inicio 3-ip8_valor 4-::nCustoFlx 5-::nDiasFlx 6-::nDiasFlx 7-::nTempoFlx 8-::cMetaFlx
//			next
//		next

	//Aadd(::aHProc,{ "Custo",	"Custo","@e 999,999,999.99",14,2,".F.",,"N"} )
	//aadd(::aBrowse,{IPA_ATIVID,IP8_VALOR, cTempo, cMeta, nCusto,AllTrim(PswRet(1)[1,2]),.f.})
//		TRCell():New(oSection2,::aheader[ni][2],"",::aheader[ni][1],::aheader[ni][3],/*::aheader[ni][4]Tamanho*/,/*lPixel*/,/*{|| ::aBrowse[ni][2] }*/)

//	oReport:printtext(::aHeader)

//	oReport:Print()
oReport:endpage()
oReport:Finish()
nPrinted ++
return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Cristiane Moreto       ³ Data ³12.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01","Processo"     ," "," ","mv_ch1","C",6,0,0,"G","Vazio().Or.ExistCpo('IP4')","IP4",,,"mv_par01")  //"Codigo do processo"
PutSx1(cPerg,"02","Versao"       ," "," ","mv_ch2","C",3,0,0,"G","","",,,"mv_par02")  //"Versao do processo"
PutSx1(cPerg,"03","Identificador"," "," ","mv_ch3","C",6,0,0,"G","","",,,"mv_par03")  //"ID do processo"

Return

/*
//Desenvolvida para retornar apenas processo
cQuery := " SELECT IP4.IP4_PROC, IP4.IP4_VRPROC, IP4.IP4_NOME, R_E_C_N_O_
cQuery += " FROM " + RetSQLName("IP4") + " IP4"
cQuery += " WHERE NOT EXISTS"
cQuery += "    ( "
cQuery += "    SELECT IPJ.IPJ_PRCFIL, IPJ.IPJ_VERFIL "
cQuery += "    FROM " + RetSQLName("IPJ") + " IPJ"
cQuery += "    WHERE IPJ.IPJ_PRCFIL = IP4.IP4_PROC AND IPJ.IPJ_VERFIL = IP4.IP4_VRPROC AND IPJ.D_E_L_E_T_ = '' "
cQuery += "    ) "
cQuery += " AND IP4_FILIAL = '" + cFilIP4 + "'"
cQuery += " AND IP4_SATUS <> '" + BPM_PROC_STAT_INATIVO + "'"

if(!empty(mv_par01))
cQuery += " and IP4_PROC = '" + mv_par01 + "'"
endif

if(!empty(mv_par02))
cQuery += " and IP4_VRPROC = '" + mv_par02 + "'"
endif

cQuery += " and IP4.D_E_L_E_T_ = ''"
	
	*/
