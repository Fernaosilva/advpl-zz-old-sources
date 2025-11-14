#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"

#DEFINE TYPE_MODEL	1
#DEFINE TYPE_VIEW  	2

//-- Diretivas indicando as colunas para Matriz de Prioridades de Entrega
#DEFINE PE_QTDCOL 5         
#DEFINE PE_CODPRI 1
#DEFINE PE_TIPPRI 2                          
#DEFINE PE_DEPRI  3
#DEFINE PE_ATEPRI 4
#DEFINE PE_CORPRI 5 

//-- Diretivas indicando as colunas dos documentos da viagem Do TMSA141
#DEFINE VGSTATUS	 1
#DEFINE VGSTROTA	 2
#DEFINE VGMARCA	 3
#DEFINE VGSEQUEN	 4
#DEFINE VGARMAZE	 5
#DEFINE VGLOCALI	 6                                           
#DEFINE VGFILDOC	 7
#DEFINE VGDOCTO	 8
#DEFINE VGSERIE	 9
#DEFINE VGQTDVOL	15
#DEFINE VGPLIQUI	17
#DEFINE VGVIAGEM	20
#DEFINE VGDOCROT	30	//-- Codigo que identifica a q rota pertence o documento

//-- Diretivas indicando as colunas dos documentos da viagem
#DEFINE CTSTATUS	 1
#DEFINE CTSTROTA	 2
#DEFINE CTMARCA	 3
#DEFINE CTSEQUEN	 4
#DEFINE CTARMAZE	 5
#DEFINE CTLOCALI	 6
#DEFINE CTFILDOC	 7
#DEFINE CTDOCTO	 8
#DEFINE CTSERIE	 9
#DEFINE CTREGDES	10                                           
#DEFINE CTDATEMI	11
#DEFINE CTPRZENT	12
#DEFINE CTNOMREM	13
#DEFINE CTNOMDES	14
#DEFINE CTQTDVOL	15
#DEFINE CTVOLORI	16
#DEFINE CTPLIQUI	17
#DEFINE CTPESOM3	18
#DEFINE CTVALMER	19
#DEFINE CTVIAGEM	20
#DEFINE CTSEQDA7	21
#DEFINE CTSOLICI	22			//-- DUE_NOME
#DEFINE CTENDERE	23			//-- DUE_END
#DEFINE CTBAIRRO	24			//-- DUE_BAIRRO
#DEFINE CTMUNICI	25			//-- DUE_MUN
#DEFINE CTDATSOL	26			//-- DT5_DATSOL
#DEFINE CTHORSOL	27			//-- DT5_HORSOL
#DEFINE CTDATPRV	28			//-- DT5_DATPRV
#DEFINE CTHORPRV	29			//-- DT5_HORPRV
#DEFINE CTDOCROT	30			//-- Codigo que identifica a q rota pertence o documento
#DEFINE CTBLQDOC	31			//-- Tipos de bloqueio do documento
#DEFINE CTNUMAGE	32			//-- Numero do Agendamento( Carga Fechada ).
#DEFINE CTITEAGE	33			//-- Item do Agendamento( Carga Fechada ).
#DEFINE CTSERTMS	34			//-- Tipo do Servico.
#DEFINE CTDESSVT	35			//-- Descricao do Servico.
#DEFINE CTESTADO	36
#DEFINE CTDATENT	37
#DEFINE CTUNITIZ	38
#DEFINE CTCODANA	39

#DEFINE NPOSQTDVOL  02
#DEFINE NPOSVALFRE  03
#DEFINE NPOSVALOR   04
#DEFINE NPOSPESO    05
#DEFINE NPOSPESOM3  06
#DEFINE NPOSMETRO3  07
#DEFINE NPOSDOCTOS  08

//-- TMSA200A - Calculo do Lote
#DEFINE LTMARCA  1 
#DEFINE LTCORBRW 2
#DEFINE LTFILORI 3
#DEFINE LTLOTNFC 4
#DEFINE LTDATLOT 5
#DEFINE LTHORLOT 6
#DEFINE LTQTDLOT 7
#DEFINE LTTIPLOT 8
#DEFINE LTSTALOT 9
#DEFINE LTRATEIO 10
#DEFINE LTBACRAT 11
#DEFINE LTCRIRAT 12
#DEFINE LTPRORAT 13
#DEFINE LTORIRAT 14
#DEFINE LTCALRAT 15
#DEFINE LTTABRAT 16
#DEFINE LTTIPRAT 17
#DEFINE LTTPLOTE 18 
#DEFINE LTNUMNFC 19
#DEFINE LTSERNFC 20
#DEFINE LTCLIREM 21
#DEFINE LTLOJREM 22

#DEFINE NROCPOS  22

Static aDadosZona := {}                       
Static aDadosSetor:= {}
Static cNumTmp    := ''    //Numero da programacao temporaria
Static cSeqPrg    := ''    //Sequencia da programacao 
Static cSeqEnt    := ''    //Sequencia de Entrega dos Documentos de Transporte
Static __TotalOff := .T.
Static lTmsRestri := .F. 
Static aRegDF8    := {}
Static aRegVgeInt := {}
Static cDbType	 := TCGetDB()


/*/{Protheus.doc} TMSXCPL1
	Programa responsável por enviar os movimentos de trannsporte como demanda de otimização para o Cockpit Logístico
	A execução é aceita com tela e execução agendada 
@author siegklenes.beulke
@since 29/08/2016
@version 1.0
@example
TMSXCPL1()
@see Integração TMS x Neolog
/*/
Function TMSXCPL1()

	Local oFWMVCWin := Nil
	Local oModel    := Nil
	Local oView     := Nil
	Local aSize	    := Nil 
	
	Private aRotina := Nil
	Private aRotas  := Nil
	Private cSerAdi := Nil
	
	If !OMSXCPL1AT(.T.)
		Return
	EndIf
	
	If !IsBlind()
		aSize := FWGetDialogSize( oMainWnd )
		aRotina := MenuDef()
		aRotas  := {}
		cSerAdi := ""
	Else
		dbSelectArea('DUD')
		dbSelectArea('DT6')
		Pergunte("TMSXCPL1", .F.)
		If AllTrim(MV_PAR01) == "1"  
			BatchProcess("TMSXCPL1","Envio de documentos",,{ || TMSXCPL1EV() })
		Else
			Conout("[TMSXCPL1 - Envio de documentos]: Só é possível selecionar documentos do modal rodoviário para envio ao Cockpit Logístico. Verifique os parâmetros do agendamento")
		EndIf
		Return
	EndIf
	
	If !Pergunte("TMSXCPL1",.T.)
		Return
	ElseIf AllTrim(MV_PAR01) != "1"
		While AllTrim(MV_PAR01) != "1"
			MsgAlert("Só é possível selecionar documentos do modal rodoviário para envio ao Cockpit Logístico")
			If !Pergunte("TMSXCPL1",.T.)
				Return
			EndIf
		EndDo
	EndIf
	
	aDadosZona := {}
	aDadosSetor:= {}
	aRotas     := {}
	
	cNumTmp    := '' 
	cSeqPrg    := ''
	cSeqEnt    := ''   
	aRegDF8    := {}
	aRegVgeInt := {}
	FWExecView("Envio de documentos", "TMSXCPL1", 3,,{||.T.})
	OMSXCLRCH()
	SetKey(VK_F3,Nil)
	SetKey(VK_F4,Nil)
	SetKey(VK_F5,Nil)
	SetKey(VK_F6,Nil)
	SetKey(VK_F7,Nil)
	SetKey(VK_F8,Nil)
	SetKey(VK_F9,Nil)
	SetKey(VK_F10,Nil)
	SetKey(VK_F11,Nil)
	SetKey(VK_F12,Nil)
Return

/*/{Protheus.doc} TMSXCPL1EV
	Envia os movimentos de transporte como demanda de otimização para o Cockpit Logístico de forma agendada
@author siegklenes.beulke
@since 29/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL1EV()
	Local cAliasQry := GetDocsEnv(.F.)
	Local aMarcado := {} 
	Local nX
	Local nOk := 0
	Local nY
	Local lDbg := SuperGetMv("MV_CPLDBG",.F.,"2") == "1"
	
	While !(cAliasQry)->(Eof())
		aAdd(aMarcado,{(cAliasQry)->DT6_RECNO,Nil,(cAliasQry)->DUD_RECNO,''})
		(cAliasQry)->(dbSkip())
	EndDo
	
	nY := Len(aMarcado)
	
	If lDbg
		ConOut('[' + cValToChar(ThreadId()) + '-' + Time() + '-' + cEmpAnt + '/' + cFilAnt + '-TMSXCPL1EV] Enviando ' + AllTrim(Str(nY)) + ' documentos.')
	EndIf
	
	EnviaDoc(MODEL_OPERATION_UPDATE,aMarcado)
	For nX := 1 To nY
		If aMarcado[nX,4] == '2'
			nOk++
		EndIf
	Next nX
	
	If lDbg
		If nOk == nY
			ConOut('[' + cValToChar(ThreadId()) + '-' + Time() + '-' + cEmpAnt + '/' + cFilAnt + '-TMSXCPL1EV] Todos os documentos selecionados foram enviados com sucesso')
		Else
			ConOut('[' + cValToChar(ThreadId()) + '-' + Time() + '-' + cEmpAnt + '/' + cFilAnt + '-TMSXCPL1EV] Foram enviados ' + AllTrim(Str(nOk)) + ' de ' + AllTrim(Str(nY)) + ' com sucesso.')
		EndIf
	EndIf
	(cAliasQry)->(dbCloseArea())
Return

Static Function ModelDef()
	Local oModel
	Local oStruT02 := MdoStruT02()    //Estrutura do Model (Codigo de Barra)
	Local oStruDTC := FWFormModelStruct():New() 
	Local nX
	Local aDadosCpo
	Local aCpoDtcCpl := GetCpoDT6()
	aIndex   := {1, "1", "T01_FILDOC+T01_SERIE+T01_DOC", "Documento"}

	oStruDTC:AddTable('T01',{"T01_FILDOC","T01_SERIE","T01_DOC"},"Documento")   //Codigo de Barras
	
	oStruDTC:AddIndex( ;
			aIndex[1]  , ;       // [01] Ordem do indice
			aIndex[2]  , ;       // [02] ID
			aIndex[3]  , ;       // [03] Chave do indice
			aIndex[4]  , ;       // [04] Descrição do indice
			''         , ;       // [05] Expressão de lookUp dos campos de indice
			''         , ;   		// [06] Nickname do indice
			.T.)                	// [07] Indica se o indice pode ser utilizado pela interface   
	
	//DTC
	
	For nX := 1 to Len(aCpoDtcCpl)
		If SubStr(aCpoDtcCpl[nX],1,3) $ 'DEV|REM|DES|ROI|ROD' 
			aDadosCpo:= TMSX3Cpo(Substr(aCpoDtcCpl[nX],5,Len(aCpoDtcCpl[nX])))
			If !aCpoDtcCpl[nX] $ "DES.A1_END|DES.A1_EST|DES.A1_MUN|DES.A1_BAIRRO|DES.A1_CEP|DES.A1_CGC"                                                                                  
				oStruDTC:AddField(aDadosCpo[1],aDadosCpo[2],"T01_NOM"+SubStr(aCpoDtcCpl[nX],1,3),aDadosCpo[6],aDadosCpo[3],aDadosCpo[4])
			Else
				cCampo:= StrTran( aCpoDtcCpl[nX], 'DES.A1_', '')	  //Remove o caracter
				oStruDTC:AddField(aDadosCpo[1],aDadosCpo[2],"T01_"+cCampo,aDadosCpo[6],aDadosCpo[3],aDadosCpo[4])
			EndIf
		Else
			aDadosCpo := TMSX3Cpo(aCpoDtcCpl[nX])
			oStruDTC:AddField(aDadosCpo[1],aDadosCpo[2],"T01_"+SubStr(aCpoDtcCpl[nX],5,Len(aCpoDtcCpl[nX])),aDadosCpo[6],aDadosCpo[3],aDadosCpo[4])
		EndIf	
	
	Next nX
	
	oStruDTC:AddField("DT6_RECNO","DT6_RECNO","DT6_RECNO", "N", 32, 0, NIL , NIL , NIL, .F., NIL, .F., .F., .T.)
	oStruDTC:AddField(" "," ","DT6_MARK", "L", 1, 0              , {||TMSXCPL1MK()}         , NIL , {}, .F., NIL, .F., .F., .T.)
	//Adiciona o campo como 'botao'
	oStruDTC:AddField('Doc'    , "Legenda", 'T01_LGBLQ' , 'BT' , 1 , 0, {|| TMSA146Leg("L")} , NIL , NIL, NIL, NIL, NIL, .F., .T.)
	oStruDTC:AddField('Cte'    , "Legenda", 'T01_LGCTE' , 'BT' , 1 , 0, {|| TMSXLEG('CTE')} , NIL , NIL, NIL, NIL, NIL, .F., .T.)
	oStruDTC:AddField('Status' , "Legenda", 'T01_LGSTAT', 'BT' , 1 , 0, {|| TMSXLEG('STATUS')} , NIL , NIL, NIL, NIL, NIL, .F., .T.)
	oStruDTC:AddField('CPL'    , "Legenda", 'T01_LGCPL' , 'BT' , 1 , 0, {|| TMSXLEG('CPL')} , NIL , NIL, NIL, NIL, NIL, .F., .T.)
	oStruDTC:AddField('Aging'  , "Aging"  , 'T01_AGING' , 'C' , 7 , 0, NIL, NIL , NIL, NIL, NIL, NIL, .F., .T.)
	oStruDTC:AddField('Dias Entrega'  , "Dias Entrega"  , 'T01_DSENTR' , 'N' , 10 , 0, NIL, NIL , NIL, NIL, NIL, NIL, .F., .T.)
	
	aDadosCpo := TMSX3Cpo("DUD_FILATU")
	oStruDTC:AddField(aDadosCpo[1],aDadosCpo[2],"DUD_FILATU",aDadosCpo[6],aDadosCpo[3],aDadosCpo[4])
	
	oStruDTC:AddField("DUD_RECNO","DUD_RECNO","DUD_RECNO", "N", 32, 0, NIL , NIL , NIL, .F., NIL, .F., .F., .T.)
	
	aDadosCpo := TMSX3Cpo("DT5_DDD")
	oStruDTC:AddField(aDadosCpo[1],aDadosCpo[2],"DT5_DDD",aDadosCpo[6],aDadosCpo[3],aDadosCpo[4])
	
	aDadosCpo := TMSX3Cpo("DT5_TEL")
	oStruDTC:AddField(aDadosCpo[1],aDadosCpo[2],"DT5_TEL",aDadosCpo[6],aDadosCpo[3],aDadosCpo[4])
	
	aDadosCpo := TMSX3Cpo("DT5_SEQEND")
	oStruDTC:AddField(aDadosCpo[1],aDadosCpo[2],"DT5_SEQEND",aDadosCpo[6],aDadosCpo[3],aDadosCpo[4])
	
	aDadosCpo := TMSX3Cpo("DT5_CLIDES")
	oStruDTC:AddField(aDadosCpo[1],aDadosCpo[2],"DT5_CLIDES",aDadosCpo[6],aDadosCpo[3],aDadosCpo[4])
	
	aDadosCpo := TMSX3Cpo("DT5_LOJDES")
	oStruDTC:AddField(aDadosCpo[1],aDadosCpo[2],"DT5_LOJDES",aDadosCpo[6],aDadosCpo[3],aDadosCpo[4])
	
	aDadosCpo := TMSX3Cpo("DT5_SQEDES")
	oStruDTC:AddField(aDadosCpo[1],aDadosCpo[2],"DT5_SQEDES",aDadosCpo[6],aDadosCpo[3],aDadosCpo[4])
	
	
	//Fim DTC
	
	oModel := MPFormModel():New('TMSXCPL1', /*bPreValidacao*/, /*bPosValid*/, { |oMdl| TMSCPLGRV( oMdl ) } /*bCommit*/, /*bCancel*/ )
	
	oModel:AddFields('MdFieldBAS',,oStruT02,,,{||})
	oModel:GetModel('MdFieldBAS'):SetDescription("Envio de documentos")
	
	oModel:AddGrid('MdGridDoc','MdFieldBAS', oStruDTC, /* bLinePre */, /* nLinePost */,/*bPre*/, /*bPos*/, {|oMdlDoc| TMCPLLdDoc(oMdlDoc) } /*BLoad*/ )
	oModel:GetModel('MdGridDoc'):SetDescription("Documentos para envio")
	
	oModel:GetModel('MdGridDoc'):SetNoInsertLine( .T. )
	oModel:GetModel('MdGridDoc'):SetNoDeleteLine( .T. )
	oModel:GetModel('MdGridDoc'):SetOnlyQuery(.T.)
	oModel:GetModel('MdGridDoc'):SetOptional(.T.)
	oModel:SetActivate ( { |oMod| TMSXCPL1AC( oMod ) } )
	
Return oModel
/*/{Protheus.doc} TMSXCPL1MK
	Função responsável por tratar o Check na lista dos itens
@author siegklenes.beulke
@since 29/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL1MK()
	Local oModel := FwModelActive()
	Local oModelBS
	If oModel != Nil 
		oModelBS := oModel:GetModel('MdFieldBAS')
		oModelBS:SetValue("T02_CODBAR","2")
		oModel:LMODIFY := .F. // Tentativa de não apresentar mensagem que deve ser salvo no cancelamento
	EndIf
Return .T.
/*/{Protheus.doc} TMSXCPL1AC
	Utilizado para carregar a lista de dados da grid
@author siegklenes.beulke
@since 29/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL1AC(oModel)

	MudaParametr(.F.,oModel)
	oModel:LMODIFY := .F.
Return .T.
/*/{Protheus.doc} GetDocsEnv
	Realiza a consulta e retorna alias com os documentos.
	No envio sem tela, é considerado apenas os documentos pendentes
@author siegklenes.beulke
@since 29/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function GetDocsEnv(lCampos)
	Local cAl := GetNextAlias()
	Local cQuery
	Local aFilDest  := Iif(!Empty(MV_PAR19),Str2Arr(Upper(MV_PAR19), ";"),{})
	Local aFilOrig  := Iif(!Empty(MV_PAR18),Str2Arr(Upper(MV_PAR18), ";"),{})
	Local aSerTrp   := Iif(!Empty(MV_PAR02),Str2Arr(Upper(MV_PAR02), ";"),{})
	Local aTpDocs   := Iif(!Empty(MV_PAR03),Str2Arr(Upper(MV_PAR03), ";"),{})
	Local cQryPto := ""
	Default lCampos := .T.
	
	cQuery := "SELECT DISTINCT"
	If lCampos
		cQuery += "	DT6.DT6_FILIAL T01_FILIAL,"
		cQuery += "	DT6.DT6_BLQDOC T01_BLQDOC,"
		cQuery += "	DT6.DT6_SITCTE T01_SITCTE,"
		cQuery += "	DUD.DUD_SITCPL T01_SITCPL,"
		cQuery += "	DT6.DT6_STATUS T01_STATUS,"
		cQuery += "	DT6.DT6_FILORI T01_FILORI,"
		cQuery += "	DT6.DT6_FILDES T01_FILDES,"
		cQuery += "	DT6.DT6_FILDOC T01_FILDOC,"
		cQuery += "	DT6.DT6_SERIE  T01_SERIE,"
		cQuery += "	DT6.DT6_DOC    T01_DOC,"
		cQuery += "	DT6.DT6_DOCTMS T01_DOCTMS,"
		cQuery += "	DT6.DT6_DATEMI T01_DATEMI,"
		cQuery += "	DT6.DT6_HOREMI T01_HOREMI,"
		cQuery += "	DUD.DUD_SERTMS T01_SERTMS,"
		cQuery += "	DT6.DT6_SERVIC T01_SERVIC,"
		cQuery += "	Coalesce(DT5.DT5_DATENT,DT6.DT6_PRZENT) T01_PRZENT,"
		cQuery += "	DT6.DT6_ROTENT T01_ROTENT,"
		cQuery += "	DT6.DT6_NUMAGD T01_NUMAGD,"
		cQuery += "	DT6.DT6_ITEAGD T01_ITEAGD,"
		cQuery += "	DYD.DYD_DATAGD T01_DATAGD,"
		cQuery += "	DT6.DT6_CDRORI T01_CDRORI,"
		cQuery += "	ROI.DUY_DESCRI T01_NOMROI,"
		cQuery += "	DT6.DT6_CLIREM T01_CLIREM,"
		cQuery += "	DT6.DT6_LOJREM T01_LOJREM,"
		cQuery += "	REM.A1_NREDUZ  T01_NOMREM,"
		cQuery += "	DT6.DT6_CDRDES T01_CDRDES,"
		cQuery += "	ROD.DUY_DESCRI T01_NOMROD,"
		cQuery += "	DT6.DT6_CLIDES T01_CLIDES,"
		cQuery += "	DT6.DT6_LOJDES T01_LOJDES,"
		cQuery += "	DT6.DT6_NUMSOL T01_NUMSOL,"
		cQuery += "	DES.A1_NREDUZ  T01_NOMDES,"
		cQuery += "	DT6.DT6_VALTOT T01_VALTOT,"
		cQuery += "	DT6.DT6_QTDUNI T01_QTDUNI,"
		cQuery += "	DT6.DT6_VOLORI T01_VOLORI,"
		cQuery += "	DT6.DT6_PESO   T01_PESO  ,"
		cQuery += "	DT6.DT6_METRO3 T01_METRO3,"
		cQuery += "	DT6.DT6_VALMER T01_VALMER, "
		cQuery += "	DT5.DT5_STATUS DT5_STATUS, "
		cQuery += "	DT5.DT5_DDD    DT5_DDD   , "
		cQuery += "	DT5.DT5_TEL    DT5_TEL   , "
		cQuery += "	DT5.DT5_SEQEND DT5_SEQEND, "
		cQuery += "	DT5.DT5_CLIDES DT5_CLIDES, "
		cQuery += "	DT5.DT5_LOJDES DT5_LOJDES, "
		cQuery += "	DT5.DT5_SQEDES DT5_SQEDES, "
		cQuery += "	DUD.DUD_FILATU , "
		cQuery += "	DTP.DTP_TIPLOT , "
	Else
		cQuery += " DUD.DUD_SITCPL,"
	EndIf
	cQuery += "	DT6.R_E_C_N_O_ DT6_RECNO, "
	cQuery += "	DUD.R_E_C_N_O_ DUD_RECNO "
	cQuery += "FROM "
	cQuery += "	" + RetSqlName("DUD") + " DUD "
	cQuery += "INNER JOIN " + RetSqlName("DT6") + " DT6 "
	cQuery += "	ON	DUD.DUD_FILIAL = '" + xFilial("DUD") + "'"
	cQuery += "		AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
	cQuery += "		AND DUD.DUD_FILDOC = DT6.DT6_FILDOC "  
	cQuery += "		AND DUD.DUD_DOC    = DT6.DT6_DOC    "  
	cQuery += "		AND DUD.DUD_SERIE  = DT6.DT6_SERIE  "
	cQuery += "		AND DT6.D_E_L_E_T_ = ' ' "
	cQuery += "		AND DUD.D_E_L_E_T_ = ' ' "
	
	If lCampos
		cQuery += " LEFT JOIN " + RetSqlName("DYD") + " DYD "
		cQuery += "	ON	DYD.DYD_FILIAL = '" + xFilial("DYD") + "'"
		cQuery += "		AND DYD.DYD_NUMAGD = DT6.DT6_NUMAGD "
		cQuery += "		AND DYD.DYD_ITEAGD = DT6.DT6_ITEAGD "
		cQuery += "		AND DYD.D_E_L_E_T_ = ' '"
		
		cQuery += " LEFT JOIN " + RetSqlName("DTP") + " DTP "
		cQuery += "	ON	DTP.DTP_FILIAL = '" + xFilial("DTP") + "'"
		cQuery += "		AND DTP.DTP_LOTNFC = DT6.DT6_LOTNFC "
		
		cQuery += " LEFT JOIN " + RetSqlName("DUY") + " ROI "
		cQuery += "	ON	ROI.DUY_FILIAL = '" + xFilial("DUY") + "'"
		cQuery += "		AND ROI.DUY_GRPVEN = DT6.DT6_CDRORI "
		
		cQuery += " LEFT JOIN " + RetSqlName("DUY") + " ROD "
		cQuery += "	ON	ROD.DUY_FILIAL = '" + xFilial("DUY") + "'"
		cQuery += "		AND ROD.DUY_GRPVEN = DT6.DT6_CDRDES "
		
		cQuery += " LEFT JOIN " + RetSqlName("DT5") + " DT5 "
		cQuery += "	ON	DT5.DT5_FILIAL = '" + xFilial("DT5") + "'"
		cQuery += "		AND DT6.DT6_SERIE  = 'COL'          "
		cQuery += "		AND DT5.DT5_FILDOC = DT6.DT6_FILDOC "
		cQuery += "		AND DT5.DT5_DOC    = DT6.DT6_DOC    "
		cQuery += "		AND DT5.DT5_SERIE  = DT6.DT6_SERIE  "
		cQuery += "		AND DT5.D_E_L_E_T_ = ' '"
	
		cQuery += "   LEFT JOIN " + RetSqlName("SA1") + " REM "      
		cQuery += "   ON  REM.A1_FILIAL  = '"+xFilial('SA1')+"'"
		cQuery += "   AND  REM.A1_COD     = DT6.DT6_CLIREM"
		cQuery += "   AND  REM.A1_LOJA    = DT6.DT6_LOJREM"
		cQuery += "   AND  REM.D_E_L_E_T_ = ' '"          
		
		cQuery += "   LEFT JOIN " + RetSqlName("SA1") + " DES "
		cQuery += "   ON  DES.A1_FILIAL  = '"+xFilial('SA1')+"'"
		cQuery += "   AND  DES.A1_COD     = DT6.DT6_CLIDES"
		cQuery += "   AND  DES.A1_LOJA    = DT6.DT6_LOJDES"
		cQuery += "   AND  DES.D_E_L_E_T_ = ' '"
		
	EndIf
	cQuery += "   WHERE DT6_CLIREM >= '" + MV_PAR06 + "' AND DT6_LOJREM >= '" + MV_PAR07 + "' AND DT6_CLIREM <= '" + MV_PAR08 + "' AND DT6_LOJREM <= '" + MV_PAR09 + "' "
	cQuery += "   AND DT6_CLIDES >= '" + MV_PAR10 + "' AND DT6_LOJDES >= '" + MV_PAR11 + "' AND DT6_CLIDES <= '" + MV_PAR12 + "' AND DT6_LOJDES <= '" + MV_PAR13 + "' "
	cQuery += "   AND DT6_CDRORI >= '" + MV_PAR14 + "' AND DT6_CDRORI <= '" + MV_PAR15 + "' AND DT6_CDRDES >= '" + MV_PAR16 + "' AND DT6_CDRDES <= '" + MV_PAR17 + "' "
	cQuery += "   AND " + GetListSql(aFilOrig,"DT6_FILORI") //MV_PAR18
	cQuery += "   AND (DUD_SERTMS = '1' OR " + GetListSql(aFilDest,"DT6_FILDES") + ")" //MV_PAR19
	cQuery += "   AND " + GetListSql(aSerTrp,"DUD_SERTMS")  //MV_PAR02
	cQuery += "   AND " + GetListSql(aTpDocs,"DT6_DOCTMS")  //MV_PAR03
	cQuery += "	AND DT6.DT6_STATUS NOT IN ('7','9') "
	cQuery += "	AND DUD.DUD_NUMRED = ' ' "
	cQuery += "	AND DUD.DUD_TIPTRA = '" + MV_PAR01 + "' "
	cQuery += "	AND DT6.DT6_DATEMI >= '" + dtos(MV_PAR04) + "' AND DT6.DT6_DATEMI <= '" + dtos(MV_PAR05) + "'"
	//-- Documentos em Aberto sem Viagem OU Documentos em Transito com destino a Filial logada
	cQuery += "   AND	( "
	cQuery += "   		( DUD.DUD_FILORI = '"+ cFilAnt +"' AND DUD.DUD_STATUS = '" + StrZero(1,Len(DUD->DUD_STATUS)) + "' AND  DUD_VIAGEM = '" + Space(Len(DUD->DUD_VIAGEM)) + "' ) "
	cQuery += "			OR "
	cQuery += "   		( DUD.DUD_STATUS = '" + StrZero(2,Len(DUD->DUD_STATUS)) + "' AND DUD_VIAGEM <> '" + Space(Len(DUD->DUD_VIAGEM)) + "' AND DUD.DUD_SERTMS='2' AND DUD.DUD_FILDCA = '" + cFilAnt + "' ) "
	cQuery += "		) "
	
	If !lCampos
		cQuery += "   AND	DUD.DUD_SITCPL IN (' ','1','3') "
		cQuery += "   ORDER BY DUD_SITCPL "
	Else
		cQuery += "   ORDER BY DT6_FILDOC, DT6_SERIE, DT6_DOC    "
	EndIf
	
	If ExistBlock("TMSXCPL101")
		cQryPto := ExecBlock("TMSXCPL101",.F.,.F.,{cQuery})
		If !Empty(cQryPto)
			cQuery := cQryPto
		EndIf
	EndIf

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAl, 	 .T., .T. )
	
	If lCampos
		TCSetField(cAl,'T01_DATEMI', 'D',8,0)
		TCSetField(cAl,'T01_PRZENT', 'D',8,0)
		TCSetField(cAl,'T01_DATAGD', 'D',8,0)
	EndIf
	
Return cAl
/*/{Protheus.doc} TMCPLLdDoc
	Responsável por retornar o array dos dados utilizados no model grid
@author siegklenes.beulke
@since 29/08/2016
@version 1.0
@param oMdlDoc, object, Modelo de negócio que contém dos dados da grid
@param nModoLd, numeric, Modo do retorno dos dados, 1 -> para o Model e carregamento inicial, 2 -> Para recarregamendo da tela
@example
(examples)
@see (links_or_references)
/*/
Static Function TMCPLLdDoc(oMdlDoc,nModoLd)
	Local oStructDTC := oMdlDoc:GetStruct()
	Local aCamposDTC := aClone(oStructDTC:GetFields())
	Local nX
	Local nReg := 0
	Local cQuery := ""
	Local cAliasQry
	Local aLinhas := {}
	Local aMvSerTms := {}
	Local aTmp := {}
	Static nLimitLdDoc := 990
	Default nModoLd := 1 //Padrão
	
	Pergunte("TMSXCPL1",.F.)
	
	cAliasQry := GetDocsEnv()
	
	If (cAliasQry)->(Eof()) .Or. Empty((cAliasQry)->DT6_RECNO)
		If nModoLd == 2
			aAdd(aLinhas,{++nReg,Array(Len(aCamposDTC)+1)})
		Else
			aAdd(aLinhas,{++nReg,Array(Len(aCamposDTC))})
		EndIf
	Else
		While !(cAliasQry)->(Eof())
			
			If nModoLd == 2
				aAdd(aLinhas,{++nReg,Array(Len(aCamposDTC)+1)})
			Else
				aAdd(aLinhas,{++nReg,Array(Len(aCamposDTC))})
			EndIf
			
			For nX := 1 To Len(aCamposDTC)
				If (cAliasQry)->(FieldPos(aCamposDTC[nX][MODEL_FIELD_IDFIELD])) > 0
					aLinhas[nReg][2][nX]	:= (cAliasQry)->&(aCamposDTC[nX][MODEL_FIELD_IDFIELD])
				ElseIf aCamposDTC[nX][MODEL_FIELD_IDFIELD] $ ("T01_LGBLQ")
					aLinhas[nReg][2][nX]	:= StaticCall(TMSA146,TM146Cor,'D',(cAliasQry)->T01_DOC,(cAliasQry)->T01_BLQDOC,,' ' ,,(cAliasQry)->T01_FILDOC,(cAliasQry)->T01_SERIE)
				ElseIf aCamposDTC[nX][MODEL_FIELD_IDFIELD] $ ("T01_LGCTE")
					aLinhas[nReg][2][nX]	:= TMSXCOR('CTE',(cAliasQry)->T01_SITCTE,(cAliasQry)->DTP_TIPLOT)
				ElseIf aCamposDTC[nX][MODEL_FIELD_IDFIELD] $ ("T01_LGSTAT")
					aLinhas[nReg][2][nX]	:= TMSXCOR('STATUS',(cAliasQry)->T01_STATUS,(cAliasQry)->DT5_STATUS,(cAliasQry)->T01_SERIE)
				ElseIf aCamposDTC[nX][MODEL_FIELD_IDFIELD] $ ("T01_LGCPL")
					aLinhas[nReg][2][nX]	:= TMSXCOR('CPL',(cAliasQry)->T01_SITCPL)
				ElseIf aCamposDTC[nX][MODEL_FIELD_IDFIELD] $ ("T01_AGING")
					aLinhas[nReg][2][nX] := TMSXAGE((cAliasQry)->T01_DATEMI,(cAliasQry)->T01_HOREMI)
				ElseIf aCamposDTC[nX][MODEL_FIELD_IDFIELD] $ ("T01_DSENTR")
					aLinhas[nReg][2][nX] := (cAliasQry)->T01_PRZENT - DATE()
				ElseIf aCamposDTC[nX][MODEL_FIELD_IDFIELD] $ ("DT6_MARK")
					aLinhas[nReg][2][nX] := .F.
				EndIf
			Next nX
			
			If nModoLd == 2
				aLinhas[nReg][2][Len(aCamposDTC)+1] := .F.
			EndIf
			
			(cAliasQry)->(dbSkip())
			If nReg >= nLimitLdDoc
				MsgInfo("limite de " + cValToChar(nLimitLdDoc) + " registros atingido")
				Exit
			EndIf
		EndDo
	EndIf
	
	If nModoLd == 2
		For nX := 1 To Len(aLinhas)
			aAdd(aTmp,aClone(aLinhas[nX][2]))
		Next nX
		aLinhas := aTmp
	EndIf
	
	(cAliasQry)->(dbCloseArea())
Return aLinhas

//-------------------------------------------------------------------
/*/ {Protheus.doc} MdoStruT02()
Retorna estrutura do Model - Codigo de Barra
@author Katia
@since 30/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MdoStruT02()

Local oStruT02 := FWFormModelStruct():New()
Local aIndex   := {1, "1", "T02_CODBAR", "Chv.Cte"}

oStruT02:AddTable('T02',{'T02_CODBAR'},"Documentos")   //Codigo de Barras

oStruT02:AddIndex( ;
		aIndex[1]  , ;       // [01] Ordem do indice
		aIndex[2]  , ;       // [02] ID
		aIndex[3]  , ;       // [03] Chave do indice
		aIndex[4]  , ;       // [04] Descrição do indice
		''         , ;       // [05] Expressão de lookUp dos campos de indice
		''         , ;   		// [06] Nickname do indice
		.T.)                	// [07] Indica se o indice pode ser utilizado pela interface   
			
oStruT02:AddField("Documento", "Documento",'T02_CODBAR', 'C',1, 0,{|| .T.} , , {}, .F., , .F., .F., .T., , )

return oStruT02

Static Function ViewDef()
	Local oView
	Local oStructDTC := FWFormViewStruct():New()
	Local aDadosCpo
	Local nX
	Local aCampos := GetCpoDT6()
	Local oModel  := ModelDef()
	Local nDes := 1
	Local aSerTms
	Local aDocTms
	Local aCbx := {}
	Local nModAnt := nModulo
	
	For nX := 1 To Len(aCampos)
		If SubStr(aCampos[nX],1,3) $ 'DEV|REM|DES|ROI|ROD' 
			If !aCampos[nX] $ "DES.A1_END|DES.A1_EST|DES.A1_MUN|DES.A1_BAIRRO|DES.A1_CEP|DES.A1_CGC"
				aDadosCpo:= TMSX3Cpo(Substr(aCampos[nX],5,Len(aCampos[nX])))
				oStructDTC:AddField("T01_NOM"+SubStr(aCampos[nX],1,3),StrZero(nX+nDes,2),aDadosCpo[1],aDadosCpo[2],{""},aDadosCpo[6],aDadosCpo[5],Nil,Nil,.F.,Nil)                                                                                   
			Else                                       
				aDadosCpo:= TMSX3Cpo(Substr(aCampos[nX],5,Len(aCampos[nX])))		
				cCampo:= StrTran( aCampos[nX], 'DES.A1_', '')	  //Remove o caracter
				oStructDTC:AddField("T01_"+cCampo,StrZero(nX+nDes,2),aDadosCpo[1],aDadosCpo[2],{""},aDadosCpo[6],aDadosCpo[5],Nil,Nil,.F.,Nil)
				
			EndIf                                                                                  
		Else
			aDadosCpo := TMSX3Cpo(aCampos[nX])
			oStructDTC:AddField("T01_"+SubStr(aCampos[nX],5,Len(aCampos[nX])),StrZero(nX+nDes,2),aDadosCpo[1],aDadosCpo[2],{""},aDadosCpo[6],aDadosCpo[5],Nil,Nil,.F.,Nil) 
		EndIf	
	Next nX
	
	oStructDTC:AddField( "DT6_MARK"   ,'01' , "M "           , " "            , NIL , 'L', '@BMP', NIL, NIL, .T., NIL, NIL, NIL,	NIL, NIL, .T. )
	oStructDTC:AddField( "T01_LGBLQ"  ,'02' , "Doc"          , "Legenda"      , {} , 'BT' ,'@BMP', NIL, NIL, .T., NIL, NIL, NIL,	NIL, NIL, .T. )
	oStructDTC:AddField( "T01_LGCTE"  ,'03' , "Cte"          , "Legenda"      , {} , 'BT' ,'@BMP', NIL, NIL, .T., NIL, NIL, NIL,	NIL, NIL, .T. )
	oStructDTC:AddField( "T01_LGSTAT" ,'04' , "Status"       , "Legenda"      , {} , 'BT' ,'@BMP', NIL, NIL, .T., NIL, NIL, NIL,	NIL, NIL, .T. )
	oStructDTC:AddField( "T01_LGCPL"  ,'05' , 'CPL'          , "Legenda"      , {} , 'BT' ,'@BMP', NIL, NIL, .T., NIL, NIL, NIL,	NIL, NIL, .T. )
	oStructDTC:AddField( "T01_AGING"  ,'12' , "Aging"        , "Aging"        , {} , 'GET',      , NIL, NIL, .F., NIL, NIL, NIL,	NIL, NIL, .T. )
	oStructDTC:AddField( "T01_DSENTR" ,'16' , "Dias Entrega" , "Dias Entrega" , {} , 'GET',      , NIL, NIL, .F., NIL, NIL, NIL,	NIL, NIL, .T. )
	
	oStructDTC:RemoveField("T01_BLQDOC")
	oStructDTC:RemoveField("T01_SITCTE")
	oStructDTC:RemoveField("T01_SITCPL")
	oStructDTC:RemoveField("T01_STATUS")
	
	nModulo := 43
	aSerTms := TMSValField("SERTMS",.F., ,.F.,.T.,.F.,.T.)
	
	For nX := 1 To Len(aSerTms)
		aAdd(aCbx, aSerTms[nX][1] + "=" + aSerTms[nX][2])  
	Next nX
	
	oStructDTC:SetProperty("T01_SERTMS",MVC_VIEW_COMBOBOX, aClone(aCbx))
	
	aSize(aCbx,0)
	
	aDocTms := TMSValField("DOCTMS",.F., ,.F.,.T.,.F.,.T.)
	
	For nX := 1 To Len(aDocTms)
		aAdd(aCbx, aDocTms[nX][1] + "=" + aDocTms[nX][2])  
	Next nX
	
	oStructDTC:SetProperty("T01_DOCTMS",MVC_VIEW_COMBOBOX, aClone(aCbx))
	
	nModulo := nModAnt 
	
	oView := FWFormView():New()
	oView:SetModel(oModel)
	
	oView:AddGrid('VwGridDoc' , oStructDTC ,'MdGridDoc' )
	oView:CreateHorizontalBox( 'BDoctos', 100)
	
	oView:SetOwnerView('VwGridDoc'  ,'BDoctos')
	oView:SetViewProperty("VwGridDoc", "ENABLENEWGRID")
	oView:SetViewProperty("VwGridDoc", "GRIDFILTER", {.T.}) 
	oView:SetViewProperty("VwGridDoc", "GRIDSEEK", {.T.})
	oView:AddUserButton('Parâmetro - F3','',{|| MudaParametr() })
	oView:AddUserButton('Marcar/Desmarcar Todos - F4','',{|| MarcaDesmarca() })
	oView:AddUserButton('Atualizar Cockpit Logístico - F5','',{|| EnviaOtimizacao() })
	oView:AddUserButton('Desatualizar Cockpit Logístico - F6','',{|| CancelaOtimizacao() })
	oView:AddUserButton('Consultar Registro de Falha - F7','',{|| ConsFalha() })
	oView:AddUserButton('Consultar Documento - F8','',{|| ConsultaDoc() })
	oView:AddUserButton('Consultar Rota Entrega - F9','',{|| ConsRotaEnt() })
	oView:AddUserButton('Consultar Agendamento - F10','',{|| ConsAgendEnt() })
	oView:AddUserButton('Consultar Remetente - F11','',{|| ConsRem() })
	oView:AddUserButton('Consultar Destinatário - F12','',{|| ConsDes() })
	
	// Insere um SetKey
	SetKey(VK_F3,{|| MudaParametr(),TMSXCPL1RV('MdGridDoc') })
	SetKey(VK_F4,{|| MarcaDesmarca(),TMSXCPL1RV('MdGridDoc') })
	SetKey(VK_F5,{|| EnviaOtimizacao(),TMSXCPL1RV('MdGridDoc') })
	SetKey(VK_F6,{|| CancelaOtimizacao(),TMSXCPL1RV('MdGridDoc') })
	SetKey(VK_F7,{|| ConsFalha() })
	SetKey(VK_F8,{|| ConsultaDoc() })
	SetKey(VK_F9,{|| ConsRotaEnt() })
	SetKey(VK_F10,{|| ConsAgendEnt() })
	SetKey(VK_F11,{|| ConsRem() })
	SetKey(VK_F12,{|| ConsDes() })	 

	
Return oView
/*/{Protheus.doc} TMSXCPL1RV
	Executa um refresh de um componente view pertencente a uma FwFormView
@author siegklenes.beulke
@since 29/08/2016
@version 1.0
@param cObjView, characters, Nome do objeto da view que necessitará um refresh da view
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL1RV(cObjView)
	Local oView := FwViewActive()
	
	If oView != Nil
		oView:Refresh(cObjView)
	EndIf
Return

/*/{Protheus.doc} ConsFalha
	Consulta o registro de falha do item posicionado na grid
@author siegklenes.beulke
@since 29/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function ConsFalha()
	Local oModel := FwModelActive()
	Local oModelDoc := oModel:GetModel('MdGridDoc')
	Local aAreaDJW := DJW->(GetArea())
	dbSelectArea("DJW")
	DJW->(dbSetOrder(3))
	If DJW->(dbSeek("DUD"+cValToChar(oModelDoc:GetValue("DUD_RECNO"))))
		FwExecView("Registro de falha","OMSXCPL4")
	Else
		DUD->(dbGoTo(oModelDoc:GetValue("DUD_RECNO")))
		FwExecView("Situação Integração","OMSXCPL5")
	EndIf
	RestArea(aAreaDJW)
Return

/*/{Protheus.doc} GetRecMarcado
	Retorna os registros marcados pelo usuário em formato para envio de atualização/desatualização de dados
	no cockpit logístico e atualização dos dados apresentados em tela, considerando os já filtrados.
@author siegklenes.beulke
@since 29/08/2016
@version 1.0
@param aShow, array, Array que representa somente os dados exibidos, após um filtro ter sido executado em uma grid
@param oModelDoc, object, Modelo de dados da grid
@param nModo, numeric, Modo de operação, representando a atualização/desatualização de dados
@example
(examples)
@see (links_or_references)
/*/
Static Function GetRecMarcado(aShow,oModelDoc,nModo)
	Local aRet := {}
	Local nX
	Local cMsgErro := ""
	Local nLine := oModelDoc:GetLine()
	If !Empty(aShow)
		For nX := 1 To Len(aShow)
			If !Empty(aShow[nX][Len(aShow[nX])-1])
				oModelDoc:GoLine(aShow[nX][Len(aShow[nX])-1])
				If !oModelDoc:IsDeleted(nX) .And. oModelDoc:GetValue("DT6_MARK") == .T.
					
					If nModo == MODEL_OPERATION_UPDATE .Or. nModo == MODEL_OPERATION_DELETE
						
						If oModelDoc:GetValue("T01_SITCPL") == '0'
							cMsgErro := "Documento " + oModelDoc:GetValue("T01_DOC") + " não se aplica na atualização de documentos."
							Exit
						EndIf
						
						If oModelDoc:GetValue("T01_SITCPL") == '5'
							cMsgErro := "Documento " + oModelDoc:GetValue("T01_DOC") + " já possui viagem gerada."
							Exit
						EndIf
						
					EndIf
					
					If nModo == MODEL_OPERATION_UPDATE
						If oModelDoc:GetValue("T01_SITCPL") == '2'
							cMsgErro := "Documento " + oModelDoc:GetValue("T01_DOC") + " já atualizado no CPL."
							Exit
						EndIf
					EndIf
					
					If nModo == MODEL_OPERATION_DELETE
						
						If oModelDoc:GetValue("T01_SITCPL") == '4'
							cMsgErro := "Documento " + oModelDoc:GetValue("T01_DOC") + " já desatualizado no CPL."
							Exit
						EndIf
						
						If oModelDoc:GetValue("T01_SITCPL") == '1' .Or. oModelDoc:GetValue("T01_SITCPL") == '3'
							cMsgErro := "Documento " + oModelDoc:GetValue("T01_DOC") + " não está atualizado no CPL."
							Exit
						EndIf
						
					EndIf
					
					aAdd(aRet,{oModelDoc:GetValue("DT6_RECNO"),oModelDoc:GetLine(),oModelDoc:GetValue("DUD_RECNO"),oModelDoc:GetValue("T01_SITCPL")})
				EndIf
			EndIf
		Next nX
	EndIf
	If !Empty(cMsgErro)
		MsgInfo(cMsgErro)
		aSize(aRet,0)
	Endif
	oModelDoc:GoLine(nLine)
Return aRet

//Função utilizada para concentrar as informações adicionais referente a um documento de transporte
//Quando documento, passar cFilDoc,cDoc e cSerie com DT6_FILDOC, DT6_DOC e DT6_SERIE
//Seleção dos documentos devem refletir nesta função.
Function TMSXCPL1Inf(cFilDoc,cDoc,cSerie)
	Local cQuery
	Local cAl
	Local lOk := .T.
		
	cQuery := "SELECT DT5_DDD, DT5_TEL, DT5_SEQEND, "
	cQuery += "DT5_CLIDES, DT5_LOJDES, DT5_SQEDES, DT6_NUMAGD, DT6_ITEAGD, DT6_PRZENT, "
	cQuery += "DT6_FILIAL, DT6_FILDOC, DT6_SERIE, DT6_DOC, DT5_DATENT, DT5_HORENT "
	cQuery += "FROM "
	cQuery += "	" + RetSqlName("DT6") + " DT6 "
	cQuery += " LEFT JOIN " + RetSqlName("DT5") + " DT5 "
	cQuery += "	ON	DT5.DT5_FILIAL = '" + xFilial("DT5") + "'"
	cQuery += "		AND DT5.DT5_SERIE  = 'COL'          "
	cQuery += "		AND DT5.DT5_FILDOC = DT6.DT6_FILDOC "
	cQuery += "		AND DT5.DT5_DOC    = DT6.DT6_DOC    "
	cQuery += "		AND DT5.DT5_SERIE  = DT6.DT6_SERIE  "
	cQuery += "		AND DT5.D_E_L_E_T_ = ' '"
	cQuery += " WHERE DT6.DT6_FILDOC = '" + cFilDoc + "'"
	cQuery += " 	AND DT6.DT6_DOC = '" + cDoc + "'"   
	cQuery += "	AND DT6.DT6_SERIE = '" + cSerie + "'" 
	
	cAl := GetNextAlias()
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAl, .T., .T. )
	
	If (cAl)->(Eof()) .Or. Empty((cAl)->DT6_DOC)
		Alert("Informações de movimento pendentes para o documento " + cFilDoc + "/" + cDoc + "/" + cSerie + " não foram encotrados")
		lOk := .F.
	Else
		AddOmsxData("DT5_DDD"   ,(cAl)->DT5_DDD   )
		AddOmsxData("DT5_TEL"   ,(cAl)->DT5_TEL   )
		AddOmsxData("DT5_SEQEND",(cAl)->DT5_SEQEND)
		AddOmsxData("DT5_CLIDES",(cAl)->DT5_CLIDES)
		AddOmsxData("DT5_LOJDES",(cAl)->DT5_LOJDES)
		AddOmsxData("DT5_SQEDES",(cAl)->DT5_SQEDES)
		TMSXInfAgd((cAl)->DT6_NUMAGD + (cAl)->DT6_ITEAGD,;
					If( Empty((cAl)->DT5_DATENT), (cAl)->DT6_PRZENT,  (cAl)->DT5_DATENT),;
					(cAl)->DT6_FILIAL,;
					(cAl)->DT6_DOC,;
					(cAl)->DT6_SERIE,;
					(cAl)->DT6_FILDOC,;
					(cAl)->DT5_HORENT)
	EndIf
		
Return lOk
/*/{Protheus.doc} EnviaDoc
	Realiza o envio de documentos para o cockpit logistico
	Atualiza o registro da DUD com a situação da integração.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param nModo, numeric, Operação configurada, MODEL_OPERATION_UPDATE ou MODEL_OPERATION_DELETE
@param aRec, array, Array de registros marcados e visiveis
@example
(examples)
@see (links_or_references)
/*/
Static Function EnviaDoc(nModo,aRec)
	Local nX
	Local nY := Len(aRec)
	Local nOk := 0
	Local aAreaDT6 := DT6->(GetArea())
	Local lBlind := isBlind()
	If !Empty(aRec)
		
		If !lBlind
			ProcRegua(nY)
			OMSXSETFAL(.F.)
		EndIf
		
		For nX := 1 To nY
			
			If !lBlind
				IncProc("Documento " + AllTrim(Str(nX)) + " de " + AllTrim(Str(nY)) + "...")
			EndIf
			
			DT6->(DbGoTo(aRec[nX][1]))
			DUD->(dbGoTo(aRec[nX][3]))
			If CPLENVBATCH("DUD",nModo)
				If DUD->(RecNo()) != aRec[nX][3]
					DUD->(dbGoTo(aRec[nX][3]))
				EndIf
				RecLock('DUD',.F.)
				
				If nModo == MODEL_OPERATION_UPDATE
					DUD->DUD_SITCPL := '2'				
				Else
					DUD->DUD_SITCPL := '4'
				EndIf
				
				MsUnLock()
				aRec[nX][4] := DUD->DUD_SITCPL
				nOk++
			ElseIf !OMSXGETCON()
				Exit
			ElseIf nModo == MODEL_OPERATION_UPDATE
				If DUD->(RecNo()) != aRec[nX][3]
					DUD->(dbGoTo(aRec[nX][3]))
				EndIf
				RecLock('DUD',.F.)
				DUD->DUD_SITCPL := '3'
				MsUnLock()
				aRec[nX][4] := '3'
			EndIf
		Next nX
		OMSXCLRCON()
		
		If !lBlind
			OMSXSETFAL(.T.)
			If nOk == nY
				MsgInfo("Todos os documentos selecionados foram enviados com sucesso")
			Else
				MsgInfo("Foram enviados " + AllTrim(Str(nOk)) + " de " + AllTrim(Str(nY)) + " com sucesso.")
			EndIf
		EndIf
	EndIf
	RestArea(aAreaDT6)
Return
/*/{Protheus.doc} AtuSitDoc
	Atualiza os dados das situações do movimento na tela 
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param oModelDoc, object, oModel da grid
@param aRec, array, Array com os registros marcados em tela
@example
(examples)
@see (links_or_references)
/*/
Static Function AtuSitDoc(oModelDoc,aRec)
	Local nX
	Local nLine := oModelDoc:GetLine()
	For nX := 1 To Len(aRec)
		oModelDoc:GoLine(aRec[nX][2])
		oModelDoc:LoadValue('T01_LGCPL',TMSXCOR('CPL',aRec[nX][4])) 
		oModelDoc:SetValue('T01_SITCPL',aRec[nX][4])
		oModelDoc:SetValue('DT6_MARK',.F.)
	Next nX
	oModelDoc:GoLine(nLine)
Return
/*/{Protheus.doc} MudaParametr
	Função responsável por carregar e atualizar os dados na grid.
	Desliga os filtros aplicados pelo usuário.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param lShow, logical, Exibe o pergunte para o usuário
@param oModel, object, oModel ativo
@example
(examples)
@see (links_or_references)
/*/
Static Function MudaParametr(lShow, oModel)
	Local oModelDoc
	Local aLinhas
	Local nX
	Local nY
	Local aStruc
	Default oModel := FwModelActive()
	Default lShow := .T.
	
	SetKey(VK_F3,Nil)
	oModelDoc := oModel:GetModel('MdGridDoc')
	If lShow
		If !Pergunte("TMSXCPL1",.T.)
			SetKey(VK_F3,{|| MudaParametr(),TMSXCPL1RV('MdGridDoc') })
			Return
		ElseIf AllTrim(MV_PAR01) != "1"
			While AllTrim(MV_PAR01) != "1"
				MsgAlert("Só é possível selecionar documentos do modal rodoviário para envio ao Cockpit Logístico")
				If !Pergunte("TMSXCPL1",.T.)
					SetKey(VK_F3,{|| MudaParametr(),TMSXCPL1RV('MdGridDoc') })
					Return
				EndIf
			EndDo
		EndIf
	Else
		Pergunte("TMSXCPL1",.F.)
	EndIf
	SetKey(VK_F3,{|| MudaParametr(),TMSXCPL1RV('MdGridDoc') })
	CursorWait()
	
	aLinhas := TMCPLLdDoc(oModelDoc,2)
	
	aStruc := oModelDoc:GetStruct()
	oModelDoc:SetNoInsertLine(.F.)
	oModelDoc:SetNoDeleteLine(.F.)
	
	If lShow
		For nX := 1 To Len(OMODELDOC:OOBSINSERTLINE:AOBS[1][2]:OBROWSE:OBROWSEUI:OFWFILTER:ACHECKFIL)
			OMODELDOC:OOBSINSERTLINE:AOBS[1][2]:OBROWSE:OBROWSEUI:OFWFILTER:ACHECKFIL[nX]:= .F.
		Next Nx	
		
		oModelDoc:DeleteLine()
		oModelDoc:ClearData()
		oModelDoc:InitLine()
		oModelDoc:GoLine(1)
	EndIf
		
	For nX := 1 To Len(aLinhas) 
		If nX > 1
			oModelDoc:AddLine(.T.)
		EndIf
		For nY:= 1 To Len(aStruc:AFIELDS)
			If aLinhas[nX][nY] != Nil
				oModelDoc:LoadValue(aStruc:AFIELDS[nY][3],aLinhas[nX][nY])
			EndIf
		Next nY
	Next nX

	oModelDoc:SetNoInsertLine(.T.)
	oModelDoc:SetNoDeleteLine(.T.)
	oModelDoc:GoLine(1)
	
	CursorArrow()
	
Return
/*/{Protheus.doc} EnviaOtimizacao
	Responsável por atualizar o movimento no cockpit logístico,
	de todos os movimentos visiveis e marcados na grid.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function EnviaOtimizacao()
	Local oModel := FwModelActive()
	Local oModelDoc := oModel:GetModel('MdGridDoc')
	Local aShow := oModelDoc:oObsInsertLine:aObs[1][2]:oBrowse:oData:ASHOW
	Local aMarcado := GetRecMarcado(aShow,oModelDoc,MODEL_OPERATION_UPDATE)
	
	If !Empty(aMarcado)
		Processa({||EnviaDoc(MODEL_OPERATION_UPDATE,aMarcado)},"Enviando " + cValToChar(Len(aMarcado)) + " documento(s) ao Cockpit Logístico", "Aguarde")
		AtuSitDoc(oModelDoc,aMarcado)
	EndIf
	oModel:LMODIFY := .F.
Return
/*/{Protheus.doc} CancelaOtimizacao
	Responsável por desatualizar o movimento no cockpit logístico,
	de todos os movimentos visiveis e marcados na grid.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function CancelaOtimizacao()
	Local oModel := FwModelActive()
	Local oModelDoc := oModel:GetModel('MdGridDoc')
	Local aShow := oModelDoc:oObsInsertLine:aObs[1][2]:oBrowse:oData:ASHOW
	Local aMarcado := GetRecMarcado(aShow,oModelDoc,MODEL_OPERATION_DELETE)
	
	If !Empty(aMarcado)
		Processa({||EnviaDoc(MODEL_OPERATION_DELETE,aMarcado)},"Cancelando " + cValToChar(Len(aMarcado)) + " documentos no Cockpit Logístico", "Aguarde")
		AtuSitDoc(oModelDoc,aMarcado)
	EndIf
	
	oModel:LMODIFY := .F.
Return
/*/{Protheus.doc} ConsRotaEnt
	Consulta a rota relacionado ao movimento do documento posicionado na grid
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function ConsRotaEnt()
	Local nModAnt := nModulo
	Local oModel := FwModelActive()
	Local oModelDoc := oModel:GetModel('MdGridDoc')
	Local cSeek := oModelDoc:GetValue('T01_ROTENT')
	INCLUI := .F.
	ALTERA := .F.
	If Empty(cSeek)
		MsgAlert("Rota não informada")
	Else
		dbSelectArea('DA8')
		If DA8->(IndexOrd()) != 1
			DA8->(DbSetOrder(1))
		EndIf
		If !DA8->(dbSeek(xFilial('DA8') + cSeek))
			MsgAlert("Rota não localizada")
		Else
			nModulo := 43
			FwExecView('Consulta de Rota','OMSA100')
			nModulo := nModAnt
		EndIf
	EndIf
	
Return
/*/{Protheus.doc} ConsRem
	Consulta o remetente relacionado ao movimento do documento posicionado na grid
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function ConsRem()
	Local nModAnt := nModulo
	Local oModel := FwModelActive()
	Local oModelDoc := oModel:GetModel('MdGridDoc')
	Local cSeek := oModelDoc:GetValue('T01_CLIREM') + oModelDoc:GetValue('T01_LOJREM')
	If Empty(cSeek)
		MsgAlert("Remetente não informado")
	Else
		nModulo := 43
		ConsSa1(cSeek)
		nModulo := nModAnt
	EndIf
Return
/*/{Protheus.doc} ConsDes
	Consulta o destinatário relacionado ao movimento do documento posicionado na grid
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function ConsDes()
	Local nModAnt := nModulo
	Local oModel := FwModelActive()
	Local oModelDoc := oModel:GetModel('MdGridDoc')
	Local cSeek := oModelDoc:GetValue('T01_CLIDES') + oModelDoc:GetValue('T01_LOJDES')
	If Empty(cSeek)
		MsgAlert("Destinatário não informado")
	Else
		nModulo := 43
		ConsSa1(cSeek)
		nModulo := nModAnt
	EndIf
Return
/*/{Protheus.doc} ConsSa1
	Consulta a SA1 passado por parâmetro
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param cSeek, characters, Código do SA1 para a busca
@example
(examples)
@see (links_or_references)
/*/
Static Function ConsSa1(cSeek)
	dbSelectArea("SA1")
	
	If SA1->(IndexOrd()) != 1
		SA1->(DbSetOrder(1))
	EndIf
	
	If !SA1->(dbSeek(xFilial('SA1') + cSeek))
		MsgAlert("Registro não encontrado")
	Else
		aRotina    := {{"Visualizar" , "A030Visual" , 0 , 2,0   , NIL}}
		cCadastro := "Clientes"
		A030Visual("SA1",SA1->(RecNo()),1)
		aRotina   := {}
		cCadastro := ""
	EndIf
	
Return
/*/{Protheus.doc} ConsAgendEnt
	Consulta o agendamento relacionado ao movimento do documento posicionado na grid
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function ConsAgendEnt()
	Local nModAnt := nModulo
	Local oModel := FwModelActive()
	Local oModelDoc := oModel:GetModel('MdGridDoc')
	Local cSeek := oModelDoc:GetValue('T01_NUMAGD') + oModelDoc:GetValue('T01_ITEAGD')
	INCLUI := .F.
	ALTERA := .F.
	If Empty(cSeek)
		MsgAlert("Não há agendamento")
	Else
		dbSelectArea('DYD')
		If DYD->(IndexOrd()) != 1
			DYD->(DbSetOrder(1))
		EndIf
		If !DYD->(dbSeek(xFilial('DYD') + cSeek))
			MsgAlert("Agendamento não encontrado")
		Else
			nModulo := 43
			FwExecView('Consulta de Agendamento','TMSA018')
			nModulo := nModAnt
		EndIf
	EndIf
	
Return
/*/{Protheus.doc} MarcaDesmarca
	Responsável por marcar/desmarcar todos os registros visiveis na grid
@author siegklenes.beulke
@since 30/08/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
Static Function MarcaDesmarca()
	Local oModel := FwModelActive()
	Local oModelDoc := oModel:GetModel('MdGridDoc')
	Local nX
	Local aShow := oModelDoc:oObsInsertLine:aObs[1][2]:oBrowse:oData:ASHOW
	Local nLine := oModelDoc:GetLine()
	
	Static lMarcar := .T.
	If !Empty(aShow)
		For nX := 1 To Len(aShow)
			If !Empty(aShow[nX][Len(aShow[nX])-1])
				oModelDoc:GoLine(aShow[nX][Len(aShow[nX])-1])
				If !oModelDoc:IsDeleted(nX)
					oModelDoc:SetValue("DT6_MARK",lMarcar) 
				EndIf
			EndIf
		Next nX
	EndIf
	
	lMarcar := !lMarcar
	oModelDoc:GoLine(nLine)
Return

Static Function TMSCPLGRV(oModel)
Return .T.
/*/{Protheus.doc} GetCpoDT6
	Retorna os campos que serão adicionadas automaticamente no model/view.
	Para campos com mesmo nome de origem diferentes, utilizar REM. , DES., ..etc
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function GetCpoDT6()
	//Static _aCPODT6 := {"DT6_FILIAL","DT6_FILDOC","DT6_DOC","DT6_SERIE","DT6_CLIDES","DT6_LOJDES"}
	Static _aCPODT6 := {"DT6_FILIAL",;
							"DT6_BLQDOC",;
							"DT6_SITCTE",;
							"DUD_SITCPL",;
							"DT6_STATUS",;
							"DT6_FILORI",;
							"DT6_FILDES",;
							"DT6_FILDOC",;
							"DT6_SERIE" ,;
							"DT6_DOC"   ,;
							"DT6_DOCTMS",;
							"DT6_DATEMI",;
							"DT6_HOREMI",;
							"DT6_SERTMS",;
							"DT6_SERVIC",;
							"DT6_PRZENT",;
							"DT6_ROTENT",;
							"DT6_NUMAGD",;
							"DT6_ITEAGD",;
							"DYD_DATAGD",;
							"DT6_CDRORI",;
							"ROI.DUY_DESCRI",;
							"DT6_CLIREM",;
							"DT6_LOJREM",;
							"REM.A1_NREDUZ",;
							"DT6_CDRDES",;
							"ROD.DUY_DESCRI",;
							"DT6_CLIDES",;
							"DT6_LOJDES",;
							"DES.A1_NREDUZ",;
							"DT6_NUMSOL",;
							"DT6_VALTOT",;
							"DT6_QTDUNI",;
							"DT6_VOLORI",;
							"DT6_PESO"  ,;
							"DT6_METRO3",;
							"DT6_VALMER"}
Return _aCPODT6
/*/{Protheus.doc} ConsultaDoc
	Realiza a consulta dos dados do documento posicionado na grid.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function ConsultaDoc()
	Local oModel := FwModelActive()
	Local oModelDoc := oModel:GetModel('MdGridDoc')
	Local nModAnt := nModulo
	Local aAreaDT6 := DT6->(GetArea())
	Local lbINCLUI := If(Type("INCLUI") == "L", INCLUI, .F.)
	Local lbALTERA := If(Type("ALTERA") == "L", ALTERA, .F.)
	Private cCadastro:='Manutencao de Documentos'
	INCLUI := .F.
	ALTERA := .F.
	nModulo := 43
	DT6->(dbGoTo(oModelDoc:GetValue("DT6_RECNO")))
	TMSA500MNT('DT6',oModelDoc:GetValue("DT6_RECNO"),2)
	nModulo := nModAnt
	RestArea(aAreaDT6)
	INCLUI := lbINCLUI
	ALTERA := lbALTERA
Return
/*/{Protheus.doc} TMSXLEG
	Exibe a legenda solicitada. É executada em valid do campo que exibe a imagem.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param cTipo, characters, Tipo da legenda
@example
(examples)
@see (links_or_references)
/*/
Function TMSXLEG(cTipo)
	Local aLegenda := {}		
	Local cTitulo  := ""
	
	If cTipo == 'CTE'
		cTitulo  := "Situação CTe"
		Aadd(aLegenda,{"BR_BRANCO"	, "Não Se Aplica"})
		Aadd(aLegenda,{"BR_VERDE"	, "Aguardando"})
		Aadd(aLegenda,{"BR_AZUL"	, "Autorizado"})
		Aadd(aLegenda,{"BR_VERMELHO", "Não Autorizado"})
		Aadd(aLegenda,{"BR_VIOLETA" , "Em Contingencia"})
		Aadd(aLegenda,{"BR_PRETO"   , "Falha Comunicação"})
		Aadd(aLegenda,{"BR_AMARELO" , "Não Transmitido"})
	ElseIf cTipo == 'STATUS'
		cTitulo  := "Status"
		aLegenda := {	{ "BR_VERDE"	, "Em Aberto" },; //
					{ "BR_VERMELHO"	, "Carregado" + ' / ' + "Indicado para Coleta" },; // ### 
					{ "BR_AMARELO"	, "Em Transito" },; //
					{ "BR_LARANJA"	, "Chegada Parcial" + ' / ' + "Documento Informado" },; // ### 
					{ "BR_AZUL"		, "Chegada Final" + ' / ' + "Encerrada" },; // ### 
					{ "BR_CINZA"	, "Indicado para Entrega" },; //
					{ "BR_MARRON"	, "Entregue" },; //
					{ "BR_PINK"		, "Entrega Parcial" },; //
					{ "BR_PRETO"	, "Ordem de Coleta Cancelada" },; //
					{ "BR_BRANCO"	, "Retorno Total" },; //
					{ "BR_CANCEL"	, "CTRC Anulado" },; // 
					{ "PMSEDT4"		, "Cancelamento SEFAZ Aguardando" },; //
					{ "PMSEDT3"		, "Cancelamento SEFAZ Autorizado" },; //
					{ "PMSEDT1"		, "Cancelamento SEFAZ Nao Autorizado" } } //
	ElseIf cTipo == 'CPL'
		cTitulo  := "Situação CPL"
		Aadd(aLegenda,{"BR_PRETO"   , "Não Se Aplica"})
		Aadd(aLegenda,{"BR_CINZA"   , "Não Enviado"})
		Aadd(aLegenda,{"BR_VERDE"	, "Integrado"})
		Aadd(aLegenda,{"BR_VERMELHO", "Rejeitado"})
		Aadd(aLegenda,{"BR_BRANCO"	, "Integração Desfeita"})
		Aadd(aLegenda,{"BR_AZUL"		, "Viagem Recebida"})
	EndIf

	BrwLegenda(cTitulo, "Legenda", aLegenda)
Return .T.
/*/{Protheus.doc} TMSXCOR
	Retorna o id de imagem para ser gravado em campo e exibido em tela
	Cada cTipo tem a sua própria configuração de xInfo1,xInfo2,xInfo3
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param cTipo, characters, Tipo da legenda
@param xInfo1, , Informação 1
@param xInfo2, , Informação 2
@param xInfo3, , Informação 3
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCOR(cTipo,xInfo1,xInfo2,xInfo3)
	Local cRetorno := ""
	If cTipo == 'CTE'
		If Empty(xInfo1) .Or. xInfo2 == "1" .Or. xInfo2 == "2" 
			cRetorno := "BR_BRANCO" 
		ElseIf xInfo1 == "1"	
			cRetorno := "BR_VERDE"
		ElseIf xInfo1 == "2"	
			cRetorno := "BR_AZUL"
		ElseIf xInfo1 == "3"	
			cRetorno := "BR_VERMELHO"
		ElseIf xInfo1 == "4"
			cRetorno := "BR_VIOLETA"
		ElseIf xInfo1 == "5" 
			cRetorno := "BR_PRETO"
		ElseIf xInfo1 == "6" .Or. xInfo1 == "0"
			cRetorno := "BR_AMARELO"
		Else
			cRetorno := "BR_AMARELO"
		EndIf
	ElseIf cTipo == 'STATUS'
		If xInfo1 == '1' .Or. (xInfo3 == 'COL' .And. xInfo2 == '1')
			cRetorno := "BR_VERDE" //-- Em aberto
		ElseIf xInfo1 == '2' .Or. (xInfo3 == 'COL' .And. xInfo2 == '2')
			cRetorno := "BR_VERMELHO"//-- Carregado ### Indicado para Coleta
		ElseIf xInfo1 == '3' .Or. (xInfo3 == 'COL' .And. xInfo2 == '3')
			cRetorno := "BR_AMARELO" //-- Em transito
		ElseIf (xInfo1 == '4' .And. xInfo3 <> 'COL' ) .Or. (xInfo3 == 'COL' .And. xInfo2 == '5')
			cRetorno := "BR_LARANJA" //-- Chegada parcial ### Documento Informado
		ElseIf (xInfo1 == '5' .And. xInfo3 <> 'COL' ) .Or. (xInfo3 == 'COL' .And. xInfo2 == '4')
			cRetorno := "BR_AZUL"    //-- Chegada final   ### Encerrada
		ElseIf xInfo1 == '6'			
			cRetorno := "BR_CINZA"	//-- Indicado p/ entrega
		ElseIf xInfo1 == '7'
			cRetorno := "BR_MARRON"	//-- Entregue
		ElseIf (xInfo3 == 'COL' .And. xInfo2 == '9')
			cRetorno := "BR_PRETO"	//-- Ordem de Coleta Cancelada
		ElseIf xInfo1 == '8'
			cRetorno := "BR_PINK"	//Entrega Parcial
		ElseIf xInfo1 == '9'
			cRetorno := "BR_CANCEL"	//Anulado
		ElseIf xInfo1 == 'A'
			cRetorno := "BR_BRANCO"	//Retorno Total
		ElseIf xInfo1 == 'B'
			cRetorno := "PMSEDT4"	//Cancelamento SEFAZ Aguardando
		ElseIf xInfo1 == 'C'
			cRetorno := "PMSEDT3"	//Cancelamento SEFAZ Autorizado
		ElseIf xInfo1 == 'D'
			cRetorno := "PMSEDT1"	//Cancelamento SEFAZ Nao Autorizado
		Else
			cRetorno := "BR_VERDE" //-- Em aberto
		EndIf
	ElseIf cTipo == 'CPL'
		If xInfo1 == '0'
			cRetorno := "BR_PRETO"
		ElseIf xInfo1 == '1'
			cRetorno := "BR_CINZA"
		ElseIf xInfo1 == '2'
			cRetorno := "BR_VERDE"
		ElseIf xInfo1 == '3'
			cRetorno := "BR_VERMELHO"
		ElseIf xInfo1 == '4'
			cRetorno := "BR_BRANCO"
		ElseIf xInfo1 == '5'
			cRetorno := "BR_AZUL"
		Else
			cRetorno := "BR_CINZA"
		EndIf
	EndIf
Return cRetorno
/*/{Protheus.doc} TMSXAGE
	Retorna o aging do movimento.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param dDataEmi, date, Data emissão documento
@param cHoraEmi, characters, Hora emissão documento
@example
(examples)
@see (links_or_references)
/*/
Static Function TMSXAGE(dDataEmi,cHoraEmi)
	Local cRet := ""
	Local nDias := DATE() - dDataEmi
	Local nHoras := Val(Substr(TIME(),1,2)) - Val(Substr(cHoraEmi,1,2)) 
	
	If nHoras < 0 .And. nDias <> 0
		nDias--
	EndIf
	
	If nDias > 999
		nDias := Round(nDias / 365,2)
		cRet := StrTran(cValToChar(nDias),'.',',') + "a"
	Else
		If nDias <> 0
			cRet := cValToChar(nDias) + "d"
		EndIf
		If nHoras <> 0
			cRet += cValToChar(ABS(nHoras)) + "h"
		EndIf
	EndIf
	
Return cRet
/*/{Protheus.doc} TMSXInfAgd
	Configura as informações de agendamento no envio de dados do OMSXCPL
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param cCdAgd, characters, codigo agendamento
@param dPrzEnt, date, prazo de entrega
@param cDocFILIAL, characters, filial
@param cDocDOC, characters, número do documento
@param cDocSERIE, characters, série do documento
@param cDocFILDOC, characters, filial do documento
@example
(examples)
@see (links_or_references)
/*/
Function TMSXInfAgd(cCdAgd, dPrzEnt, cDocFILIAL, cDocDOC, cDocSERIE, cDocFILDOC,cHrPrzEnt)
	Local dDataIni
	Local dDataFim
	Local cHoraIni
	Local cHoraFim
	Local cAlSql
	Local cQrySql := ""
	If !Empty(cCdAgd)
		If DYD->(IndexOrd()) != 1
			DYD->(DbSetOrder(1))
		EndIf
		If DYD->(dbSeek(xFilial("DYD") + cCdAgd)) .And. DYD->DYD_TIPAGD != "4" .And. !(DYD->DYD_STATUS $ "56")
			If DYD->DYD_PRDAGD $ '13'
				dDataIni := DYD->DYD_DATAGD
				cHoraIni := Transform(StrTran(DYD->DYD_INIAGD,":",""),"@R 99:99") + ":00"
			EndIf
			
			If DYD->DYD_PRDAGD $ '23'
				dDataFim := DYD->DYD_DATAGD
				cHoraFim := Transform(StrTran(DYD->DYD_FIMAGD,":",""),"@R 99:99") + ":00"
			EndIf
			
			If DYD->DYD_PRDAGD == '4'
				cHoraIni := SubStr(DYD->DYD_INIAGD,1,2) + ":00:00"
				cHoraFim := SubStr(DYD->DYD_INIAGD,1,2) + ":59:00"
			EndIf
		EndIf
	EndIf
	
	If Empty(dDataIni)
		dDataIni := Date()
	EndIf
	
	If Empty(dDataFim)
		dDataFim := dPrzEnt
	EndIf
	
	If Empty(dDataFim)
		cQrySql := "SELECT DISTINCT DTC_PRVENT FROM " + RetSqlName("DTC") + " DTC WHERE DTC.D_E_L_E_T_ = '' AND " + StaticCall(OMSXCPL,GetFiltro,{"DTC.DTC_FILIAL","DTC.DTC_DOC","DTC.DTC_SERIE","DTC.DTC_FILDOC"},{cDocFILIAL, cDocDOC, cDocSERIE, cDocFILDOC})
		cQrySql := ChangeQuery( cQrySql )
		cAlSql := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQrySql), cAlSql, .T., .T. )
		
		TCSetField(cAlSql,'DTC_PRVENT', 'D',8,0)
		
		dDataFim := (cAlsql)->DTC_PRVENT
		
		While !(cAlsql)->(Eof())
			If dDataFim > (cAlsql)->DTC_PRVENT .Or. Empty(dDataFim)
				dDataFim := (cAlsql)->DTC_PRVENT
			EndIf
			(cAlsql)->(dbSkip())
		EndDo
		(cAlsql)->(dbClosearea())
	EndIf
	
	If Empty(dDataFim)
		dDataFim := Date()
	EndIf
	
	
	If Empty(cHoraIni)
		cHoraIni := Time()
	EndIf
	
	If Empty(cHoraFim) .And. !Empty(StrTran(cHrPrzEnt,":",""))
		cHoraFim := Transform(StrTran(cHrPrzEnt,":",""),"@R 99:99") + ":00"
	EndIf
	
	If Empty(cHoraFim)
		cHoraFim := "23:59:00"
	EndIf
	
	AddOmsxData("dDataIni",dDataIni)
	AddOmsxData("dDataFim",dDataFim)
	AddOmsxData("cHoraIni",cHoraIni)
	AddOmsxData("cHoraFim",cHoraFim)
	
Return
/*/{Protheus.doc} GetListSql
	converte um range de dados em array para uma lista sql
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param aList, array, Lista de itens. pode ser no estilo de-ate ou igual
@param cCampo, characters, campo utilizada na query
@example
(examples)
@see (links_or_references)
/*/
Static Function GetListSql(aList,cCampo)
	Local cRet := ""
	Local nX
	Local aDeAte := {}
	Local aIn := {} 
	Local cTab
	Local nLen
	Private cSeek
	Private cSeek2
	
	If SubStr(cCampo,3,1) == "_"
		cTab := "S" + SubStr(cCampo,1,2)
	Else
		cTab := SubStr(cCampo,1,3)
	EndIf
	
	nLen := Len(&(cTab + "->" + cCampo))
	
	cRet := "("
	
	If Len(aList) > 0
		For nX := 1 To Len(aList)
			nPos := At("-",aList[nX])
			If nPos > 0
				cSeek := Padr(SubStr(aList[nX],1,(nPos-1)),nLen)
				cSeek2 := Padr(SubStr(aList[nX],nPos+1),nLen)
				If aScan(aDeAte,{|x|x[1] == cSeek .And. x[2] == cSeek2}) == 0
					aAdd(aDeAte, {cSeek,cSeek2})
				Endif
			Else
				cSeek := "'" + Padr(aList[nx],nLen) + "'"
				If aScan(aIn,{|x|x == cSeek}) == 0
					aAdd(aIn,cSeek)
				EndIf
			EndIf
		Next nX
		
		For nX := 1 to Len(aIn)
			
			If nX == 1
				cRet += cCampo + " IN (" + aIn[nX]
			Else
				cRet += "," + aIn[nX]
			EndIf
			
			If nX == Len(aIn)
				cRet += ")"
			EndIf
			
		Next nX
		
		If Len(aDeAte) > 0
			If Len(aIn) > 0
				cRet += " OR "
			EndIf
			For nX := 1 To Len(aDeAte)
				If nX != 1
					cRet += " OR "
				EndIf
				cRet += "(" + cCampo + " >= '" + aDeAte[nX][1]  + "' AND " + cCampo + " <= '" + aDeAte[nX][2]  + "')"
			Next nX
		EndIf
	Else
		cRet += cCampo + " >= '" + Space(nLen)+ "' AND "
		cRet += cCampo + " <= '" + Replicate('Z',nLen)  + "'"
	EndIf
	
	cRet += ")"
Return cRet

/*/{Protheus.doc} Scheddef
	Permite a execução agendada.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function Scheddef()
	Local aParam
	aParam := { "P",;                      //Tipo R para relatorio P para processo   
	"TMSXCPL1",;// Pergunte do relatorio, caso nao use passar ParamDef            
	,;  // Alias            
	,;   //Array de ordens   
	"Envio de documentos pendentes para o Cockpit Logístico"}    
Return aParam