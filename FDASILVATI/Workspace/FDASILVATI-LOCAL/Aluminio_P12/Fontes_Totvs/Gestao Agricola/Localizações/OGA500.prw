#Include 'Protheus.ch'
#Include "FWMVCDEF.CH"
#Include "OGA500.CH"
/*
+=================================================================================================+
| Progama   : OGA500                                                                              |
| Descrição : Certificado                                                                         |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 16/02/2016                                                                          |
+=================================================================================================+ 
*/ 
Function OGA500()
cCadastro := Posicione("SX2",1,"NJA","X2_NOMESPA")
aRotina   := MenuDef()
					 
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('NJA')
oBrowse:SetDescription(cCadastro)
oBrowse:DisableDetails()

oBrowse:AddLegend("NJA_STACER = '1'","RED"	,X3CboxDesc("NJA_STACER","1")) 
oBrowse:AddLegend("NJA_STACER = '2'","YELLOW",X3CboxDesc("NJA_STACER","2")) 
oBrowse:AddLegend("NJA_STACER = '3'","GREEN"	,X3CboxDesc("NJA_STACER","3")) 
oBrowse:AddLegend("NJA_STACER = '4'","ORANGE",X3CboxDesc("NJA_STACER","4")) 
oBrowse:AddLegend("NJA_STACER = '5'","BLACK"	,X3CboxDesc("NJA_STACER","5")) 
oBrowse:AddLegend("NJA_STACER = '6'","BLUE"	,X3CboxDesc("NJA_STACER","6")) 
//1=Pendente;2=Enviar certificacao;3=Certificada;4=Enviar anulacao;5=Anulada;6=Liquidada                                          

oBrowse:Activate()
Return

/*
+=================================================================================================+
| Função    : MenuDef                                                                             |
| Descrição : Menu                                                                                |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 16/02/2016                                                                          |
+=================================================================================================+ 
*/ 
Static Function MenuDef()
Local aMenu := {}
ADD OPTION aMenu Title OemToAnsi(STR0001)	Action 'Axpesqui'							OPERATION 1  ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0002)	Action 'OGA500MAR(2)'					OPERATION 2  ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0003)	Action 'OGA500MAR(3)'					OPERATION 3  ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0004)	Action 'OGA500MAR(4)'	  				OPERATION 4  ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0005)	Action 'OGA500MAR(5)'     				OPERATION 5  ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0006)	Action 'OGA500STA(2)'		   		OPERATION 7  ACCESS 0      
ADD OPTION aMenu Title OemToAnsi(STR0007)	Action 'OGA500STA(3)'		       	OPERATION 8  ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0008)	Action 'OGA500STA(4)'            	OPERATION 9  ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0009)	Action 'OGA500STA(5)'			    	OPERATION 10 ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0010)	Action 'OGA600(NJA->NJA_CODCET)'	OPERATION 11 ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0011)	Action 'OGA500TRA()'						OPERATION 13 ACCESS 0	  
Return aMenu

/*
+=================================================================================================+
| Função    : OGA500MAR                                                                           |
| Descrição : Seleção dos romaneios para o certificado                                            |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 16/02/2016                                                                          |
+=================================================================================================+ 
*/ 
Function OGA500MAR(nOpcx)
Local cMarca		:= GetMark(),lInverte := .T.,nx,aCampBr := {},cCodOri := NJA->NJA_CETORI,nLiqNJA := NJA->NJA_LIQUID
Local vVetC1		:= {"NJJ_FILIAL","NJJ_CODROM","NJJ_DSTIPO","NJJ_DATA","NJM_CODENT","NJJ_NOMENT",;
							 "NJM_LOJENT","NJM_NLJENT","NJM_CODCTR"}
Local vVetC2		:= {"NJJ_DESPRO","NJJ_PLACA","B5_CULTRA","B5_CTVAR"}
Local vVetC3		:= {"NJJ_PSSUBT","NJJ_PSLIQU", "NJJ_UM1PRO"}
Local aStrut		:= {{"OK","C",2,0}},vVetNoC := {"OK"}
Private aSize		:= MsAdvSize(,.f.,430), aObjects := {}
Private vVetCG	:= {"NJA_DESORI","NJA_DESUMI","NJA_DESSEC","NJA_PESOBR","NJA_DESOUT","NJA_LIQUID","NJA_SALDO"}
Private aTELA[0][0],aGETS[0],vVetCGD := {},nOpPr := nOpcx,inclui := .t.
Private lTemtr := If(nOpcx = 5 .And. !Empty(NJA->NJA_CETORI),.t.,.f.)

DbSelectArea("SX3")
DbSetOrder(2)	
For nx := 1 To Len(vVetC1)
	If DbSeeK(vVetC1[nx]+Space(Len(SX3->X3_CAMPO)-Len(vVetC1[nx])))
		Aadd(aStrut,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		Aadd(vVetNoC,SX3->X3_TITSPA)
	EndIf
Next nX

Aadd(aStrut,{"STATUS","C",20,0})
Aadd(vVetNoC,STR0016)

For nx := 1 To Len(vVetC2)
	If DbSeeK(vVetC2[nx]+Space(Len(SX3->X3_CAMPO)-Len(vVetC2[nx])))
		Aadd(aStrut,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		Aadd(vVetNoC,SX3->X3_TITSPA)
	EndIf
Next nX

Aadd(aStrut,{"NNR_DESCRI","C",20,0})
Aadd(vVetNoC,STR0025)

For nx := 1 To Len(vVetC3)
	If DbSeeK(vVetC3[nx]+Space(Len(SX3->X3_CAMPO)-Len(vVetC3[nx])))
		Aadd(aStrut,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		Aadd(vVetNoC,SX3->X3_TITSPA)
	EndIf
Next nX				 

Aadd(aStrut,{"PERUMID"	,"N",7 ,2})
Aadd(aStrut,{"QTDUMIDA"	,"N",12,2})
Aadd(aStrut,{"PERSECA"	,"N",7 ,2})
Aadd(aStrut,{"QTDSECA"	,"N",12,2})
Aadd(aStrut,{"PERARMA"	,"N",7 ,2})
Aadd(aStrut,{"QTDARME"	,"N",12,2})
Aadd(aStrut,{"PEROUTR"	,"N",7 ,2})
Aadd(aStrut,{"QTDOUTR"	,"N",12,2})

Aadd(vVetNoC,	"% "+STR0018)
Aadd(vVetNoC,STR0017)
Aadd(vVetNoC,"% "+STR0019)
Aadd(vVetNoC,STR0020)
Aadd(vVetNoC,"% "+STR0021)
Aadd(vVetNoC,STR0022)
Aadd(vVetNoC,	STR0023)
Aadd(vVetNoC,	STR0024)

cAlT3 	:= GetNextAlias()
cArqTrb := CriaTrab(aStrut)
cIndTem :=Substr(CriaTrab(NIL,.F.),1,7)+"1"
DbUseArea(.T.,__LOCALDRIVER,cArqTrb,cAlT3,.T.,.F.)
IndRegua(cAlT3,cIndTem,"NJJ_FILIAL+NJJ_CODROM",,,STR0041+"...")
DbClearIndex()
DbSetIndex(cIndTem+OrdBagExt())

For nx := 1 To Len(aStrut)
	Aadd(aCampBr,{aStrut[nx,1],,vVetNoC[nx]," "})
Next nx
            
Aadd(aObjects,{050,050,.t.,.t.})
Aadd(aObjects,{100,100,.t.,.t.})
aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
aPosObj := MsObjSize(aInfo, aObjects,.t.)
Store 0 To nPesob,ntotdao,ntotduo,ntotdse,ntotout,ntotliq

cCodC := CriaVar("NJJ_CODCET")
If nOpcx = 3
	If !PERGUNTE("OGA500"+Space(Len(sx1->x1_grupo)-6))
		Return
	EndIf
	cFilt := "NJJ_FILIAL = '"+Xfilial("NJJ")+"' .And. NJJ_CODCET = '"+cCodC+"' .And. NJJ_STACTP = '3' .And. NJJ_CODSAF = '"+mv_par01+"'"
	cFilt += " .And. NJJ_CODPRO = '"+mv_par02+"' .And. NJJ_CODENT = '"+mv_par03+"' .And. NJJ_LOJENT = '"+mv_par04+"'"
	cFilt += If(mv_par05 = 1," .And. NJJ_TIPO = '1'"," .And. NJJ_TIPO <> '1'")
		
	cNumNJA	:= GETSXENUM("NJA","NJA_CODCET")
	aMatCD	:= {{"NJA_FILIAL",Xfilial("NJA")},{"NJA_CODCET",cNumNJA},{"NJA_STACER","1"},{"NJA_PROD",mv_par02},{"NJA_CODSAF",mv_par01},;
					 {"NJA_TIPO",Str(mv_par05,1)},{"NJA_DEPOSI",mv_par03},{"NJA_LOJA",mv_par04},{"NJA_LOJDES",mv_par04},{"NJA_INGPRO",Val(mv_par06)},;
					 {"NJA_DESTIN",mv_par03},{"NJA_DESORI",ntotdao},{"NJA_DESUMI",ntotduo},{"NJA_DESSEC",ntotdse},{"NJA_PESOBR",nPesob},;
					 {"NJA_DESOUT",nTotout},{"NJA_LIQUID",nTotliq},{"NJA_SALDO",nTotliq}}
Else
	cFilt  := "NJJ_FILIAL = '"+Xfilial("NJJ")+"' .And. NJJ_CODCET = '"+NJA->NJA_CODCET+"'"
	aMatCD := {{"NJA_FILIAL",Xfilial("NJA")},{"NJA_STACER",NJA->NJA_STACER},{"NJA_PROD",NJA->NJA_PROD},{"NJA_CODSAF",NJA->NJA_CODSAF},;
					 {"NJA_TIPO",NJA->NJA_TIPO},{"NJA_DEPOSI",NJA->NJA_DEPOSI},{"NJA_LOJA",NJA->NJA_LOJA},{"NJA_INGPRO",NJA->NJA_INGPRO},;
					 {"NJA_DESTIN",NJA->NJA_DESTIN},{"NJA_LOJADES",NJA->NJA_LOJDES},{"NJA_DESORI",NJA->NJA_DESORI},{"NJA_DESUMI",NJA->NJA_DESUMI},;
					 {"NJA_DESSEC",NJA->NJA_DESSEC},{"NJA_PESOBR",NJA->NJA_PESOBR},{"NJA_DESOUT",NJA->NJA_DESOUT},{"NJA_LIQUID",NJA->NJA_LIQUID},;
					 {"NJA_SALDO",NJA->NJA_LIQUID-(NJA->NJA_TRANSF+NJA->NJA_LIQDAD)}}
EndIf

IndRegua('NJJ',CriaTrab(NIL,.F.),'NJJ_FILIAL+NJJ_CODROM',,cFilt,STR0026+"....")

DbSelectArea("NJJ")
DbGotop()
While !Eof()
	vVetDes := {{0,0},{0,0},{0,0},{0,0}}
	DbSelectArea("NJK")
	DbSetOrder(1)
	If Dbseek(xFilial("NJK")+NJJ->NJJ_CODROM)
		While !Eof() .And. NJK->NJK_FILIAL = Xfilial("NJK") .And. NJK->NJK_CODROM = NJJ->NJJ_CODROM
			DbSelectArea("NNH")
			DbSetOrder(1)
     		If Dbseek(xFilial("NNH")+NJK->NJK_CODDES)
				vVetDes[Val(NNH->NNH_TIPO),1] := NJK->NJK_READES
				vVetDes[Val(NNH->NNH_TIPO),2] := NJK->NJK_QTDDES
			EndIf
			DbSelectArea("NJK")
			DbSkip()
		End
	EndIf
	DbSelectArea("SB5")
	DbSetOrder(1)
	Dbseek(xFilial("SB5")+NJJ->NJJ_CODPRO)
	
	DbSelectArea("NJM")
	DbSetOrder(1)
	Dbseek(xFilial("NJM")+NJJ->NJJ_CODROM)
	
	nLiq    := NJJ->NJJ_PSSUBT-(vVetDes[1,2]+vVetDes[2,2]+vVetDes[3,2]+vVetDes[4,2])
	aMatTRB := {{"NJJ_FILIAL",NJJ->NJJ_FILIAL},{"NJJ_CODROM",NJJ->NJJ_CODROM},;
					  {"NJJ_DSTIPO",Posicione('SX5',1,xFilial('SX5')+'K5'+NJJ->NJJ_TIPO,'X5_DESCRI')},;
					  {"NJJ_DATA",NJJ->NJJ_DATA},{"NJM_CODENT",NJJ->NJJ_CODENT},{"NJM_CODCTR",NJM->NJM_CODCTR},;
					  {"NJJ_NOMENT",Posicione('NJ0',1,XFILIAL('NJ0')+NJJ->NJJ_CODENT+NJJ->NJJ_LOJENT,'NJ0_NOME')},;
					  {"NJM_LOJENT",NJJ->NJJ_LOJENT},{"NJM_NLJENT",Posicione('NJ0',1,XFILIAL('NJ0')+NJJ->NJJ_CODENT+NJJ->NJJ_LOJENT,'NJ0_NOME')},;
					  {"STATUS",X3CboxDesc("NJJ_STATUS",NJJ->NJJ_STATUS)},;
					  {"NJJ_DESPRO",Posicione('SB1',1,XFILIAL('SB1')+NJJ->NJJ_CODPRO,'B1_DESC')},;
					  {"NJJ_PLACA",NJJ->NJJ_PLACA},{"B5_CULTRA",SB5->B5_CULTRA},{"B5_CTVAR",SB5->B5_CTVAR},;
					  {"NNR_DESCRI",Posicione("NNR",1,xFilial("NNR")+NJM->NJM_LOCAL,"NNR_DESCRI")},{"NJJ_PSSUBT",NJJ->NJJ_PSSUBT},;
					  {"NJJ_PSLIQU",nLiq},{"NJJ_UM1PRO",NJJ->NJJ_UM1PRO},;
					  {"PERUMID",vVetDes[1,1]},{"QTDUMIDA",vVetDes[1,2]},{"PERSECA",vVetDes[2,1]},{"QTDSECA",vVetDes[2,2]},;
					  {"PERARMA",vVetDes[3,1]},{"QTDARME",vVetDes[3,2]},{"PEROUTR",vVetDes[4,1]},{"QTDOUTR",vVetDes[4,2]}}
	DbSelectArea(cAlT3)
	RecLock(cAlT3,.T.)
	AGRGRAVAREG(cAlT3,aMatTRB)
	MsUnLock()
	DbSelectArea("NJJ")
	DbSkip()
End
DbselectArea("NJJ")
Set filter To

If nOpcx = 4 .Or. nOpcx = 2
	DbSelectArea(cAlT3)
	DbGotop()
	While !Eof()
		RecLock(cAlT3,.F.)
		(cAlT3)->OK := cMarca
		MsUnlock()
		DbSkip()
	End
Endif

DbSelectArea("NJA")
RegtoMemory("NJA",(nOPCX == 3))
nOpca := 0
nReg  := 1

DbSelectArea(cAlT3)
DbGotop()    
Define MsDialog oDlg Title Ccadastro From aSize[7],00 To aSize[6],aSize[5] PIXEL
	oDlg:lMaximized	:= .T.
	oPanel1OS			:= TPanel():New(01,01,,oDlg,,,,,,0,aPosObj[2,1]+65,.F.,.F.)
	oPanel1OS:Align	:= CONTROL_ALIGN_TOP
	oEnchoice			:= MsMGet():New("NJA",nReg,nOpcx,,,,,aPosObj[1],,3,,,,oPanel1OS,,.T.)
	
	oMark := MsSelect():New(cAlT3,"OK",,aCampBr,.F.,@cMarca,{35,oDlg:nLeft,oDlg:nBottom,oDlg:nRight})
	If nOpPr = 3 .Or. nOpPr = 4
		oMARK:bMARK						:= {|| OGA500CALB()}
		oMARK:oBROWSE:lHASMARK 		:= .T.
		oMARK:oBROWSE:lCANALLMARK	:= .T.
		oMARK:oBROWSE:bALLMARK		:= {|| PROCESSA({|lEND| OGA500MIN(cMARCA)})}
	EndIf
	oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	
Activate MsDialog oDlg On Init EnchoiceBar(oDlg,{||nOpca:=1, If(!obrigatorio(aGets,aTela),nOpca := 0,If(!OGA500CALB(),nOpca := 0,oDlg:End()))},{||oDlg:End()},;
		AlignObject(oDlg,{oEnchoice:oBox},1))

If nOpca == 1
	If nOpPr = 5
		DbSelectArea(cAlT3)
		DbGotop()
		While !Eof()
			DbSelectArea("NJJ")
			DbSetOrder(1)
			If Dbseek(xFilial("NJJ")+(cAlT3)->NJJ_CODROM)
				RecLock("NJJ",.F.)
				NJJ->NJJ_CODCET := "  "
				MsUnlock()
			EndIf
			DbSelectArea(cAlT3)
			DbSkip()
		End
		DbselectArea("NJA")
		Dbdelete()
			
		If lTemtr 
			DbSelectArea("NJA")
			DbSetOrder(1)
			If Dbseek(xFilial("NJA")+cCodOri)// Certificado de transferência
				RecLock("NJA",.F.)
				NJA->NJA_SALDO  += nLiqNJA
				NJA->NJA_TRANSF -= nLiqNJA
				MsUnlock()
			EndIf
  		EndIf
		Return
	ElseIf nOpPr = 3 .Or. nOpPr = 4
		For nx := 1 To Len(vVetCG)
			nPos := aScan(aMatCD,{|x| x[1] == vVetCG[nx]})
			If nPos > 0
				aMatCD[nPos,2] := vVetCGD[nx]
			Endif
		Next nx
		
		ConfirmSX8()
		DbSelectArea("NJA")
		RecLock("NJA",If(nOpcx = 3,.T.,.f.))
		AGRGRAVAREG("NJA",aMatCD)
		NJA->NJA_OBS := M->NJA_OBS
		MsUnlock()
		
     DbSelectArea(cAlT3)
		DbGotop()
		While !Eof()
			DbSelectArea("NJJ")
			DbSetOrder(1)
			If Dbseek(xFilial("NJJ")+(cAlT3)->NJJ_CODROM)
				RecLock("NJJ",.f.)
				NJJ->NJJ_CODCET := If(!Empty((cAlT3)->OK),NJA->NJA_CODCET,' ')
				MsUnlock()
			Endif
			DbSelectArea(cAlT3)
			DbSkip()
		End
	EndIf
Else
	RollbackSx8()
EndIf
DbSelectArea(cAlT3)
DbCloseArea()
Return

/*
+=================================================================================================+
| Função    : OGA500CAR                                                                           |
| Descrição : Atribui valores a campo                                                             |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 16/02/2016                                                                          |
+=================================================================================================+ 
| Referência: Dicionário de dados                                                                 |
+=================================================================================================+ 
*/ 
Function OGA500CAR(cCampo)
Local cCamTes := Alltrim(cCampo)+Space(10-Len(Alltrim(cCampo)))
DbSelectArea("SX3")
DbSetOrder(2)
DbSeek(cCamTes)
If nOpPr = 3
	nPos  := aScan(aMatCD,{|x| x[1] == Alltrim(cCamTes)})
	If nPos = 0
	   If !Empty(SX3->X3_CONTEXT)
			cCont := If(cCampo = "NJA_NOMPRO",Posicione('SB1',1,xFilial('SB1')+mv_par02,'B1_DESC'),;
			  							  					  Posicione('NJ0',1,xFilial('NJ0')+mv_par03+mv_par04,'NJ0_NOME'))
		EndIf
	Else		  							  					  
		cCont := aMatCD[nPos,2]
		DbSelectArea("SX3")
		DbSetOrder(2)
		DbSeek(cCamTes)
		If !Empty(SX3->X3_CBOX)
			cCont := X3CboxDesc(cCampo,cCont) //AGRRETSX3BOX(cCamTes,cCont)
		EndIf
	EndIf
Else
	cCont := If(Empty(SX3->X3_CONTEXT),&('NJA->'+cCamTes),;
	            If(cCampo = "NJA_NOMPRO",Posicione('SB1',1,xFilial('SB1')+NJA->NJA_PROD,'B1_DESC'),;
															Posicione('NJ0',1,xFilial('NJ0')+NJA->NJA_DEPOSI+NJA->NJA_LOJA,'NJ0_NOME')))
EndIf
Return cCont

/*
+=================================================================================================+
| Função    : OGA500CALB                                                                          |
| Descrição : Calcula e mostra os valores selecionados                                            |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 16/02/2016                                                                          |
+=================================================================================================+ 
*/ 
Static Function OGA500CALB()
Local nRecno,nPesob,ntotdao,ntotduo,ntotdse,nTotout,ntotliq
Store 0 To nPesob,ntotdao,ntotduo,ntotdse,nTotout,ntotliq

DbSelectArea(cAlT3)
nRecno := Recno()
DbGotop()
While !Eof()
	If !Empty((cAlT3)->OK)
		nPesob	+= (cAlT3)->NJJ_PSSUBT
		ntotdao += (cAlT3)->QTDARME
		ntotduo += (cAlT3)->QTDUMIDA
		ntotdse += (cAlT3)->QTDSECA
		ntotout += (cAlT3)->QTDOUTR
	EndIf
	DbSkip()
End
ntotliq 		 := nPesob-(ntotdao+ntotduo+ntotdse+ntotout)
M->NJA_DESORI := ntotdao
M->NJA_DESUMI := ntotduo
M->NJA_DESORI := ntotdao
M->NJA_DESUMI := ntotduo
M->NJA_DESSEC := ntotdse
M->NJA_PESOBR := nPesob
M->NJA_DESOUT := nTotout
M->NJA_LIQUID := ntotliq
M->NJA_SALDO	 := nTotliq-(M->NJA_TRANSF+M->NJA_LIQDAD)
vVetCGD			 := {ntotdao,ntotduo,ntotdse,nPesob,nTotout,ntotliq,M->NJA_SALDO}
lRefresh 		 := .t.
oEnchoice:Refresh()
DbSelectArea(cAlT3)
DbGoto(nRecno)
If lTemtr
	If !MsgYesNo(STR0027)
		Return .f.
	EndIf
Endif
Return .t.

/*
+=================================================================================================+
| Função    : OGA500MIN                                                                           |
| Descrição : Inverte a marcação                                                                  |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 16/02/2016                                                                          |
+=================================================================================================+ 
*/ 
Static Function OGA500MIN(cMARCA)
Dbselectarea(cAlT3)
nRecno := Recno()
DbGotop()
While !Eof()
	RecLock(cAlT3,.F.)
	(cAlT3)->OK := If((cAlT3)->OK == cMarca,"  ",cMarca)
	MsUnlock()
	DbSkip()
End
OGA500CALB()
Dbselectarea(cAlT3)
DbGoto(nRecno)
Return NIL

/*
+=================================================================================================+
| Função    : OGA500STA                                                                           |
| Descrição : Alteração do status do certificado                                                  |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 16/02/2016                                                                          |
+=================================================================================================+ 
*/ 
Function OGA500STA(nOpc)
If Empty(NJA->NJA_SALDO)
	Alert(STR0028)
	Return
EndIf

If nOpc = 2
//   "Enviar certificação"
ElseIf nOpc = 3
	If NJA->NJA_STACER = "3"
		Alert(STR0029)
		Return
	Else
		Alert("Nessa fase de testes vai gerar um comprovante aleatório")
	EndIf
//	"Certificação"
ElseIf nOpc = 4
//	"Enviar anulação"
Else // nOpc = 5
//	"Anular"
EndIf

DbSelectArea("NJA")
RecLock("NJA",.F.)
NJA->NJA_STACER := Str(nOpc,1)

If nOpc = 3
	NJA->NJA_COMPRO := StrZero(Recno(),10)
EndIf
MsUnlock()

alert(STR0030+" "+aRotina[4+nOpc,1]+" "+STR0031)
Return .t.

/*
+=================================================================================================+
| Função    : OGA500TRA                                                                           |
| Descrição : Transferência de certificado                                                        |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 24/02/2016                                                                          |
+=================================================================================================+ 
*/ 
Function OGA500TRA()
Local vVetTRB  := AGRCOPIAREG("NJA"),aMatD := {},nRecno,nRecax,nOpc := 0,cOBS := NJA->NJA_OBS
Local cCliente := CriaVar("A1_COD"),cLoja := CriaVar("A1_LOJA"),nTransf := 0
Local cDestLoj := NJA->NJA_DESTIN+NJA->NJA_LOJA,cLoDes := NJA->NJA_LOJA
Private cNomC  := CriaVar("A1_NOME")

DbSelectArea("NJA")
nRecno := Recno()
nRecax := nRecno

If !OGA500VLSS(STR0032)
	Return .f.
EndIf
	 
DEFINE MSDIALOG oDlg FROM 20,40  TO 350,641 TITLE OemToAnsi(STR0033) Of oMainWnd 	 PIXEL
	@5,4    Say OemToAnsi(XTITULO("NJA_CETORI"))											SIZE 45 ,9 Of oDlg 				 PIXEL
	@5,50   MSGET NJA->NJA_CODCET																SIZE 55 ,9 Of oDlg 				 PIXEL Picture "@!" When .f.
	@5,120  Say OemToAnsi(XTITULO("NJA_COMPRO"))											SIZE 45 ,9 Of oDlg 				 PIXEL
	@5,160  MSGET NJA->NJA_COMPRO 																SIZE 40 ,9 Of oDlg 				 PIXEL Picture "@!" When .f.
	@5,220  Say OemToAnsi(XTITULO("NJA_CODSAF"))											SIZE 40 ,9 Of oDlg 				 PIXEL
	@5,240  MSGET NJA->NJA_CODSAF 																SIZE 30 ,9 Of oDlg 				 PIXEL Picture "@!" When .f.
			
	@20,4   Say OemToAnsi(XTITULO("NJA_DESTIN"))											SIZE 40 ,9 Of oDlg 				 PIXEL
	@20,50  MSGET NJA->NJA_DESTIN																SIZE 55 ,9 Of oDlg 				 PIXEL Picture "@!" When .f.
	@20,120 Say OemToAnsi(XTITULO("NJA_LOJA")) 											SIZE 40 ,9 Of oDlg 				 PIXEL
	@20,135 MSGET NJA->NJA_LOJA  																SIZE 20 ,9 Of oDlg 				 PIXEL Picture "@!" When .f.
	@20,170 MSGET Posicione("SA1",1,xFilial("SA1")+cDestLoj,"A1_NOME")		SIZE 120,9 Of oDlg					 PIXEL Picture "@!" When .f.
	
	@35,4   Say OemToAnsi(XTITULO("NJA_PRO"))												SIZE 40 ,9 Of oDlg 				 PIXEL
	@35,50  MSGET NJA->NJA_PROD																	SIZE 55 ,9 Of oDlg 				 PIXEL Picture "@!" When .f.
	@35,120 MSGET Posicione("SB1",1,xFilial("SB1")+NJA->NJA_PROD,"B1_DESC")SIZE 120,9 Of oDlg 				 PIXEL Picture "@!" When .f.
	
	@50,4   Say OemToAnsi(XTITULO("NJA_SALDO"))											SIZE 40 ,9 Of oDlg 				 PIXEL
	@50,50  MSGET NJA->NJA_SALDO																	SIZE 55 ,9 Of oDlg 				 PIXEL Picture "@E 99,999,999.99" When .f.
	
	@65,4   Say OemToAnsi(XTITULO("NJA_DEPOSI"))	 										SIZE 40 ,9 Of oDlg 				 PIXEL
	@65,50  MSGET cCliente 															        	SIZE 55 ,9 Of oDlg 				 PIXEL Valid ExistCpo("NJ0",cCliente) F3 "NJ0" Picture "@!"
	@65,120 Say OemToAnsi(XTITULO("NJA_LOJA")) 						 					SIZE 40 ,9 Of oDlg 				 PIXEL
	@65,135 MSGET cLoja       				 												 		SIZE 20 ,9 Of oDlg 		 		 PIXEL Valid OGA500VL(cCliente,cLoja) Picture "@!"
	@65,170 MSGET cNomC                                                   	SIZE 120,9 Of oDlg 				 PIXEL Picture "@!" When .f.
	
	@80,4   Say OemToAnsi(STR0032)     														SIZE 40 ,9 Of oDlg 				 PIXEL
	@80,50  MSGET nTransf      																	SIZE 55 ,9 Of oDlg 				 PIXEL Valid OGA500VT(nTransf) Picture "@E 99,999,999.99"
	 
	@95,4   Say OemToAnsi(XTITULO("NJA_OBS")) 											SIZE 40 ,9  Of oDlg           PIXEL
	@95,50  GET oMsg Var cOBS                                   					SIZE 240,50 Of oDlg Multiline PIXEL
		
Activate MsDialog oDlg On Init EnchoiceBar(oDlg,{||nOpc := 1,If(!AGROBRICAMP({cCliente,cLoja,nTransf}),nOpc := 0,oDlg:End())},{||oDlg:End()}) CENTERED

If nOpc = 1
	cNumNJA	:= GETSXENUM("NJA","NJA_CODCET")
	ConfirmSX8()
	aMatD := {{"NJA_CODCET",cNumNJA},{"NJA_DEPOSI",cCliente},{"NJA_LOJA",cLoja},{"NJA_LOJDES",cLoDes},{"NJA_PESOBR",nTransf},{"NJA_DESORI",0},;
					{"NJA_DESUMI",0},{"NJA_DESSEC",0},{"NJA_DESOUT",0},{"NJA_LIQUID",nTransf},{"NJA_TRANSF",0},{"NJA_LIQDAD",0},;
					{"NJA_SALDO",nTransf},{"NJA_TIPO","2"},{"NJA_CETORI",NJA->NJA_CODCET},{"NJA_OBS",cOBS}}
		  
	AGRGRAVAREG(vVetTRB[2],aMatD)
	
	AGRGRAVA2T("NJA",vVetTRB[2],.T.)
	DbSelectArea("NJA")
	nRecax := Recno()
	DbGoto(nRecno)
	RecLock("NJA",.f.)
	NJA->NJA_TRANSF += nTransf
	NJA->NJA_SALDO  -= nTransf
	If Empty(NJA->NJA_SALDO)
		NJA->NJA_STACER := "6"
	EndIf
	MsUnlock()
EndIf
DbSelectArea(vVetTRB[2])
DbCloseArea()
DbSelectArea("NJA")
DbGoto(nRecax)
Return

/*
+=================================================================================================+
| Função    : OGA500VL                                                                            |
| Descrição : Validação do depositante                                                            |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 24/02/2016                                                                          |
+=================================================================================================+ 
*/ 
Static Function OGA500VL(cClien,cLoj)
cNomc := Space(Len(SA1->A1_NOME))
If !ExistCpo('NJ0',cClien+cLoj)
	Return .f.
EndIf
If cClien = NJA->NJA_DEPOSI .And. cLoj = NJA->NJA_LOJA
	Alert(XTITULO("NJA_DEPOSI")+" "+STR0034+" "+XTITULO("NJA_DEPOSI")+" "+STR0035)
	Return .f.
EndIf
cNomc := SA1->A1_NOME
Return .t.

/*
+=================================================================================================+
| Função    : OGA500VT                                                                            |
| Descrição : Validação do valor a transferir                                                     |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 24/02/2016                                                                          |
+=================================================================================================+ 
*/ 
Static Function OGA500VT(nTrans)
If nTrans > NJA->NJA_SALDO
	Alert(STR0036)
	Return .f.
EndIf
Return .t.

/*
+=================================================================================================+
| Função    : OGA500VLSS                                                                          |
| Descrição : Validação do valor do saldo                                                         |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 24/02/2016                                                                          |
+=================================================================================================+ 
*/ 
Function OGA500VLSS(cDesc)	 
If NJA->NJA_STACER <> "3" .Or. Empty(NJA->NJA_SALDO)
	Help(,,"HELP",,STR0037+" "+cDesc+" "+STR0038+" "+If(Empty(NJA->NJA_SALDO),STR0039,STR0040),1,0)
	Return .f.
Endif
Return .t.