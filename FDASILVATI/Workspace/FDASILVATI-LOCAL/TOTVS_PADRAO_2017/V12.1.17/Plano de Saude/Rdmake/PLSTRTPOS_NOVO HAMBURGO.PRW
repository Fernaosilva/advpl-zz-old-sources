#INCLUDE "PROTHEUS.CH"

User Function PlsTrtPos()
Local aCab := {}
Local aIte := {}
Local aRet
Local nI
Local nPos
Local cCodPro
Local cCodInt
Local cUsuario
Local dData
Local cData
Local cCodRDA
Local cCodCID
Local cNumImp
Local cSql
Local cCodEsp
Local cIdTerminal := PadR(PlsPOSGet("IDTERMINAL",aDados),15)
Local cCodLoc     := ""
Local nPosItem

/*
   aCab
		OPEMOV		- Operadora responsavel pelo movimento
		USUARIO		- Matricula do usuario
		DATPRO		- Data do procedimento
		HORAPRO		- Hora do procedimento
		CIDPRI		- Cid principal
		CODRDA		- Codigo da Rede de Atendimento

	aItens

		SEQMOV		- Sequencia do item
		CODPAD		- Codigo tipo tabela padrao (geralmente "01")
		CODPRO		- Codigo do Procedimento
		QTD			- Qtd do procedimento


	Matriz na seguinte estrutura

		[1] - Autorizada (.T.) ou nao (.F.)
		[2] - Numero da autorizacao (se for autorizada)
		[3] - Senha da autorizacao (se for autorizada)
		[4] - Criticas (se nao foi autorizada)

		       [4] na seguinte estrutura

			4,x,1 -> Sequencia do item (SEQMOV)
			4,x,2 -> Codigo da critica
			4,x,3 -> Descricao da critica
			4,x,4 -> Informacao da critica

*/
AaDd(aCab, {"TP_CLIENTE","POS"}  ) //VARIAVEL PARA O PTU-ONLINE
PlsPosLog("Iniciando "+Time())
If PlsPOSGet("CODTRANS",aDados) == "0700" // Pedido de consulta
   cCodInt := SubStr(PlsPOSGet("TRILHACAR",aDados),1,4)
   cCodUsu := SubStr(PlsPOSGet("TRILHACAR",aDados),1,17)
   cData := PlsPOSGet("DATA",aDados)
   dData := CtoD(SubStr(cData,1,2)+"/"+SubStr(cData,3,2)+"/"+SubStr(cData,5,4))
   cCodRDA := StrZero(Val(SubStr(PlsPOSGet("IDPRESTADO",aDados),4,8)),16)
   cCodCid := ""  //PlsPOSGet("CID",aDados)
   cCodEsp := PlsPOSGet("CODESP",aDados)
   cSQL     := "SELECT R_E_C_N_O_ FROM "+RetSQLName("BAU")+" WHERE BAU_FILIAL = '"+xFilial("BAU")+"' AND D_E_L_E_T_ = ' ' AND BAU_CONREG = '"+StrZero(Val(cCodRDA),10)+"'"
   PLSQUERY(cSQL,"PLSTEMP")                
   BAU->(DbGoto(PLSTEMP->R_E_C_N_O_))
   PLSTEMP->(DbCloseArea())
   PlsPosLog("Cod.Int => "+cCodInt)
   PlsPosLog("Cod.Usu => "+cCodUsu)
   PlsPosLog("Data => "+DtoC(dData))
   PlsPosLog("Cod.RDA => "+cCodRDA+" ["+BAU->BAU_CODIGO+"]")
   PlsPosLog("RESERVADO => ["+PlsPOSGet("RESERVADO",aDados)+"]")
   PlsPosLog("Especialidade => ["+cCodEsp+"]")
   aadd(aCab,{"CODESP",cCodEsp })
   aadd(aCab,{"OPEMOV",cCodInt})
   aadd(aCab,{"USUARIO",cCodUsu})
   aadd(aCab,{"DATPRO",dData })
   aadd(aCab,{"HORAPRO",PlsPOSGet("HORAPRO",aDados)})
   aadd(aCab,{"CIDPRI",cCodCid })
   aadd(aCab,{"CODRDA",BAU->BAU_CODIGO})
   aadd(aCab,{"LREGPAGATO",.F.})
    aadd(aCab,{"ORIGEM","1"})
	Aadd(aCab, {"TPGRV", "3"} ) // 3=POS
	Aadd(aCab, {"LVALOR", .T.} )

   cIdTerminal := PadR(PlsPOSGet("IDTERMINAL",aDados),15)
   cCodLoc     := ""
   BSV->(DbSetOrder(1))
   If .f. .and. BSV->(DbSeek(xFilial()+cCodInt+cIdTerminal+BAU->BAU_CODIGO))
      Aadd(aCab, {"CODLOC", BSV->BSV_CODLOC} )
      PlsPosLog("Local ["+BSV->BSV_CODLOC+"/"+BSV->BSV_LOCRDA+"]")
      cCodLoc := BSV->BSV_CODLOC
   EndIf   
   PlsPosLog("Terminal ["+cIdTerminal+"]")

   cCodPro := GetNewPar("MV_PLSCDCO",'')
   aadd(aIte,{})
   aadd(aIte[Len(aIte)],{"SEQMOV","001" })
   aadd(aIte[Len(aIte)],{"CODPAD",SubStr(cCodPro,1,2)  })
   aadd(aIte[Len(aIte)],{"CODPRO",SubStr(cCodPro,3)  })
   aadd(aIte[Len(aIte)],{"QTD",1 })
   PlsPosLog("vou autorizar...")
   //cSQL     := "SELECT MAX(BD6_NUMIMP) MAIOR FROM "+RetSQLName("BD6")+" WHERE BD6_FILIAL = '"+xFilial("BD6")+"' AND D_E_L_E_T_ = ' ' AND SUBSTR(BD6_NUMIMP,1,3)='000' "
   //PLSQUERY(cSQL,"PLSTEMP")                
   //cNumImp := StrZero(Val(PLSTEMP->MAIOR)+1,9)
   //PLSTEMP->(DbCloseArea())
   cNumImp := ExecBlock("NUM_IMP",.f.,.f.)
   //aadd(aCab,{"NUMIMP",cNumImp})
   aadd(aCab,{"NUMIMP",StrZero(Val(cNumImp),16)})   
   aRet := PLSXAUTP(aCab,aIte)
   PlsPosLog("processado...ACABOU")
   If aRet[1]   // autorizou
      aRet[7] := RetFatMod()
      PlsPosLog("*** AUTORIZADO ***")
      PlsPosPut("CODRES","00",aDados)
      PlsPosPut("FLAGCONS","N",aDados)
      PlsPosPut("NUMDOC",SubStr(cNumImp,8,9),aDados)   // NUMERO DA AUTORIZACAO
      PlsPosPut("FATORMOD",StrZero(aRet[7]*100,6),aDados)   // NUMERO DA AUTORIZACAO
   Else  // nao autorizou
      PlsPosLog("*** NAO AUTORIZADO ***")
      PlsPosPut("NUMDOC","000000000",aDados)   // NUMERO DA AUTORIZACAO
      If Len(aRet[4]) > 0
         PlsPosLog("MOTIVO")
         PlsPosLog(aRet[4,1,3])
         PlsPosPut("CODRES",MsgErro(aRet[4,1,2]),aDados)
      Else
         PlsPosLog("desconhecido")
         PlsPosPut("CODRES","97",aDados)  // codigo de erro
      EndIf   
   EndIf
ElseIf PlsPOSGet("CODTRANS",aDados) == "0701" // Pedido de autorizacao de exames


   cCodInt := SubStr(PlsPOSGet("TRILHACAR",aDados),1,4)
   cCodUsu := SubStr(PlsPOSGet("TRILHACAR",aDados),1,17)
   cData := PlsPOSGet("DATA",aDados)
   dData := CtoD(SubStr(cData,1,2)+"/"+SubStr(cData,3,2)+"/"+SubStr(cData,5,4))
   cCodRDA := StrZero(Val(SubStr(PlsPOSGet("IDPRESTADO",aDados),4,8)),16)
   cCodCid := "I12" //PlsPOSGet("CID",aDados)
   cCodEsp := PlsPOSGet("CODESP",aDados)
   cMedSol := StrZero(val(SubStr(PlsPOSGet("IDREQUISIT",aDados),5,7)), 10)
   cSQL     := "SELECT R_E_C_N_O_ FROM "+RetSQLName("BAU")+" WHERE BAU_FILIAL = '"+xFilial("BAU")+"' AND D_E_L_E_T_ = ' ' AND BAU_CONREG = '"+StrZero(Val(cCodRDA),8)+"'"
   PLSQUERY(cSQL,"PLSTEMP")                
   BAU->(DbGoto(PLSTEMP->R_E_C_N_O_))
   BB0->(DbSetOrder(4))
   BB0->(DbSeek(xFilial("BB0")+"RS"+cMedSol))
   PLSTEMP->(DbCloseArea())
   PlsPosLog("Cod.Int => "+cCodInt)
   PlsPosLog("Cod.Usu => "+cCodUsu)
   PlsPosLog("Data => "+DtoC(dData))
   PlsPosLog("Cod.RDA => "+cCodRDA+" ["+BAU->BAU_CODIGO+"]")
   PlsPosLog("RESERVADO => ["+PlsPOSGet("RESERVADO",aDados)+"]")
   PlsPosLog("Especialidade => ["+cCodEsp+"]")
   PlsPosLog("MedSol => ["+cMedSol+"]")
   PlsPosLog("BB0_MedSol => ["+BB0->BB0_CODIGO+"]")
   aadd(aCab,{"CODESP",cCodEsp })
   aadd(aCab,{"OPEMOV",cCodInt})
   aadd(aCab,{"USUARIO",cCodUsu})
   aadd(aCab,{"DATPRO",dData })
   aadd(aCab,{"HORAPRO",PlsPOSGet("HORAPRO",aDados)})
   aadd(aCab,{"CIDPRI",cCodCid })
   aadd(aCab,{"CODRDA",BAU->BAU_CODIGO})
   aadd(aCab,{"OPESOL",PlsIntPad()})
   aadd(aCab,{"CDPFSO",BB0->BB0_CODIGO})
   aadd(aCab,{"LREGPAGATO",.F.})
    aadd(aCab,{"ORIGEM","1"})
	Aadd(aCab, {"TPGRV", "3"} ) // 3=POS
	Aadd(aCab, {"LVALOR", .T.} )

	For nI := 1 to Len(aItens)
		aadd(aIte,{})
		cCodPro := "01"+PlsPOSGet("CODSERV",aItens[nI])
        PlsPosLog("Procedimento ["+cCodPro+"]")
		aadd(aIte[Len(aIte)],{"SEQMOV",StrZero(nI,3) })
		aadd(aIte[Len(aIte)],{"CODPAD",SubStr(cCodPro,1,2)  })
		aadd(aIte[Len(aIte)],{"CODPRO",SubStr(cCodPro,3)  })
		aadd(aIte[Len(aIte)],{"QTD",Val(PlsPOSGet("QTDSOL",aItens[nI])) })
		PlsPosPut("CODAUT","00",aItens[nI])
   Next

   PlsPosLog("vou autorizar...")
   //cSQL     := "SELECT MAX(BD6_NUMIMP) MAIOR FROM "+RetSQLName("BD6")+" WHERE BD6_FILIAL = '"+xFilial("BD6")+"' AND D_E_L_E_T_ = ' ' AND SUBSTR(BD6_NUMIMP,1,3)='000' "
   //PLSQUERY(cSQL,"PLSTEMP")                
   //cNumImp := StrZero(Val(PLSTEMP->MAIOR)+1,9)
   //PLSTEMP->(DbCloseArea())
   //aadd(aCab,{"NUMIMP",StrZero(Val(cNumImp),16)})   
   cNumImp := ExecBlock("NUM_IMP",.f.,.f.)
   aadd(aCab,{"NUMIMP",cNumImp})
   aRet := PLSXAUTP(aCab,aIte)
   PlsPosLog("processado...ACABOU")
   If aRet[1]   // autorizou
      aRet[7] := RetFatMod()
      PlsPosLog("*** AUTORIZADO EXAME ***")
      PlsPosLog("Fator Moderador : "+StrZero(aRet[7]*100,6))
      PlsPosPut("CODRES","00",aDados)
      PlsPosPut("FLAGCONS","N",aDados)
      PlsPosPut("NUMDOC",SubStr(cNumImp,8,9),aDados)   // NUMERO DA AUTORIZACAO
      PlsPosPut("FATORMOD",StrZero(aRet[7]*100,6),aDados)   // NUMERO DA AUTORIZACAO
      If Len(aRet) >= 4
         For nI := 1 to Len(aRet[4])
            
            nPosItem := Val(aRet[4,nI,1])            
            PlsPosLog("**** "+StrZero(Val(aRet[4,nI,1]),2))
            PlsPosLog("Codigo da Critica "+aRet[4,nI,2])
            PlsPosLog("Descricao         "+aRet[4,nI,3])
            cCodErro := MsgErro(aRet[4,nI,2])
            PlsPosPut("CODAUT",cCodErro,aItens[nPosItem])
            PlsPosPut("QTDSOL","0",aItens[nPosItem])
         Next
      EndIf
   Else  // nao autorizou
      PlsPosLog("*** NAO AUTORIZADO EXAME ***")
      If Len(aRet[4]) # 0
         cCodErro := MsgErro(aRet[4,1,2])
         PlsPosPut("CODRES",MsgErro(aRet[4,1,2]),aDados)
         PlsPosLog("MOTIVO")
         PlsPosLog(aRet[4,1,3])
      Else
         cCodErro := "97"
         PlsPosPut("CODRES","97",aDados)
      EndIf   
      PlsPosLog("erro POS aDados : "+cCodErro)
      PlsPosPut("NUMDOC","000000000",aDados)   // NUMERO DA AUTORIZACAO
      For nI := 1 to Len(aItens)
         PlsPosPut("CODAUT",cCodErro,aItens[nI])
         PlsPosPut("QTDSOL","0",aItens[nI])
      Next
      If Len(aRet) >= 4
         For nI := 1 to Len(aRet[4])
            PlsPosLog("**** "+StrZero(Val(aRet[4,nI,1]),2))
            PlsPosLog("Codigo da Critica "+aRet[4,nI,2])
            PlsPosLog("Descricao         "+aRet[4,nI,3])
            nPosItem := Val(aRet[4,nI,1])
            cCodErro := MsgErro(aRet[4,nI,2])
            PlsPosPut("CODAUT",cCodErro,aItens[nPosItem])
            PlsPosPut("QTDSOL","0",aItens[nPosItem])
         Next
      EndIf
   EndIf
ElseIf PlsPOSGet("CODTRANS",aDados) == "0705" // Pedido de autorizacao de materiais
   cCodInt := SubStr(PlsPOSGet("TRILHACAR",aDados),1,4)
   cCodUsu := SubStr(PlsPOSGet("TRILHACAR",aDados),1,17)
   cData := PlsPOSGet("DATA",aDados)
   dData := CtoD(SubStr(cData,1,2)+"/"+SubStr(cData,3,2)+"/"+SubStr(cData,5,4))
   cCodCid := ""  //PlsPOSGet("CID",aDados)
   aadd(aCab,{"OPEMOV",cCodInt})
   aadd(aCab,{"USUARIO",cCodUsu})
   aadd(aCab,{"DATPRO",dData })
   aadd(aCab,{"HORAPRO",PlsPOSGet("HORAPRO",aDados)})
   aadd(aCab,{"CIDPRI",cCodCID })
   aadd(aCab,{"CODRDA",NIL })
   cCodPro := GetNewPar("MV_PLSCDMT",'')   // PARAMETRO QUE INFORMA CODIGO PARA AUTORIZACAO DE MATERIAIS/MEDICAMENTOS
   aadd(aIte,{})
   aadd(aIte[Len(aIte)],{"SEQMOV","001" })
   aadd(aIte[Len(aIte)],{"CODPAD",SubStr(cCodPro,1,2)  })
   aadd(aIte[Len(aIte)],{"CODPRO",SubStr(cCodPro,3)  })
   aadd(aIte[Len(aIte)],{"QTD",Val(PlsPOSGet("VALORMAT",aDados)) })
   aRet := PLSXAUTP(aCab,aIte)
   
   If aRet[1]   // autorizou
      PlsPosLog("*** AUTORIZADO ***")
      PlsPosPut("CODRES","00",aDados)
      PlsPosPut("FLAGCONS","N",aDados)
      PlsPosPut("NUMDOC",aRet[2],aDados)   // NUMERO DA AUTORIZACAO
   Else  // nao autorizou
      PlsPosLog("*** NAO AUTORIZADO ***")
      PlsPosPut("NUMDOC","000000000",aDados)   // NUMERO DA AUTORIZACAO
      PlsPosPut("CODRES",MsgErro(aRet[4,1,2]),aDados)
   EndIf
EndIf

Return

User Function PlsEndPos()
Local cDriveProc := ParamIxb[1]
Local cPathOut := "\pos_out\"//ParamIxb[2]
Local cPathIn  := ParamIxb[3]
Local aFilesP
Local nTotFiles
Local nI
Local aFiles2
Local cArqOut
Local nRet

 aFilesP := Directory(cDriveProc+cPathOut+'*.out')
 aFiles2 := Directory(cDriveProc+cPathOut+'o*.*')
 For nI := 1 to Len(aFiles2)
    aadd(aFilesP,aFiles2[nI])
 Next
 For nI := 1 to len(aFilesP)
    If Upper(SubStr(aFilesP[nI][1],1,1)) == "I"
       cArqOut := StrTran(Upper(cPathIn+"o"+SubStr(aFilesP[nI][1],2)),".OUT","")
       PlsPosLog("Arquivo Saida : "+cArqOut)
       fErase(cArqOut)
       nRet := fREname(cDriveProc+cPathOut+aFilesP[nI][1] , cArqOut )
       PlsPosLog("retorno : "+Str(nRet,6))
       If nRet #-1
          PlsPosLog("renomeado de "+cDriveProc+cPathOut+aFilesP[nI][1]+" para "+cArqOut)
       Else
          PlsPosLog("falha ao renomear "+cDriveProc+cPathOut+aFilesP[nI][1])
          PlsPosLog("para "+cArqOut)
       EndIf   
    Else
       fErase(cPathIn+aFilesP[nI][1])
       nRet := fREname(cDriveProc+cPathOut+aFilesP[nI][1] , StrTran(Upper(cPathIn+aFilesP[nI][1]),".in","") )
       PlsPosLog("retorno : "+Str(nRet,6))
       If nRet #-1
          PlsPosLog("renomeado de "+cDriveProc+cPathOut+aFilesP[nI][1]+" para "+StrTran(Upper(cPathIn+aFilesP[nI][1]),".in",""))
       Else
          PlsPosLog("falha ao renomear "+cDriveProc+cPathOut+aFilesP[nI][1])
          PlsPosLog("para "+StrTran(Upper(cPathIn+aFilesP[nI][1]),".in",""))
       EndIf   
    EndIf   
 Next

Return

User Function PlsArqPos()
Local cPathIn := ParamIxb[1]
Local aFiles
Local aFiles2
local nI
aFiles := Directory(cPathIn+'*.in')
aFiles2 := Directory(cPathIn+'i*.*')
For nI := 1 to Len(aFiles2)
   aadd(aFiles,aFiles2[nI])
   PlsPosLog("**ARQUIVO ENTRADA**: "+cPathIn+aFiles2[nI][1])
Next
Return aFiles


Static Function MsgErro(cCod)
Local aErro := {}
Local nPos
Local cRet

aadd(aErro,{"501","Usuario nao possui cobertura para este procedimento.","21"})
aadd(aErro,{"001","Idade do usuario incompativel com a idade limite para o procedimento.","14"})
aadd(aErro,{"002","Procedimento em carencia para este usuario.","18"})
aadd(aErro,{"003","Sexo invalido para este procedimento.","21"})
aadd(aErro,{"502","Unidade da Rede de atendimento bloqueada.","17"})
aadd(aErro,{"503","Local de atendimento X Rede de atendimento do produto: Invalido.","31"})
aadd(aErro,{"504","Local de atendimento invalido para o produto do usuario.","31"})
aadd(aErro,{"505","Familia bloqueada.","13"})
aadd(aErro,{"506","Usuario bloqueado.","13"})
aadd(aErro,{"507","Operadora invalida para este usuario.","31"})
aadd(aErro,{"508","Matricula do usuario: Invalida.","10"})
aadd(aErro,{"509","Operadora da Rede de atendimento: Invalida.","97"})
aadd(aErro,{"510","Matricula da Rede de atendimento: Invalida.","97"})
aadd(aErro,{"511","Rede de atendimento nao permitida para a operadora informada.","32"})
aadd(aErro,{"512","Rede de atendimento sem local de atendimento cadastrado.","31"})
aadd(aErro,{"513","Rede de atendimento sem especialidade cadastrada","31"})
aadd(aErro,{"004","Critica Financeira.","97"})
aadd(aErro,{"005","Procedimento em carencia para este usuario (PREEXISTENCIA).","18"})
aadd(aErro,{"514","Existe uma internacao para este usuario cuja data de alta encontra-se sem preenchimento.","97"})
aadd(aErro,{"006","Unidade da Rede de atendimento nao autorizada a executar o procedimento.","31"})
aadd(aErro,{"007","Procedimento bloqueado na especialidade de Rede de atendimento.","31"})
aadd(aErro,{"008","Idade do usuario incompativel com a idade limite para a especialidade.","21"})
aadd(aErro,{"009","Sexo invalido para a especialidade.","21"})
aadd(aErro,{"010","A data do evento e anterior a data de inclusao do usuario.","97"})
aadd(aErro,{"515","Nao existe calendario de pagamento para a data do evento informada.","97"})
aadd(aErro,{"516","O Valor do evento esta igual a zero.","23"})
aadd(aErro,{"517","Nao foi encontrada nenhuma ocorrencia para o Codigo da Tabela de Honorarios a ser utilizada.","23"})
aadd(aErro,{"518","Nao existe composicao para esse procedimento.","27"})
aadd(aErro,{"519","A expressao para o Calculo da US em Procedimentos Autorizados na Especialidade da RDA, nao foi informado corretamente.","23"})
aadd(aErro,{"520","A expressao para o Calculo da US em Especialidades na RDA, nao foi informado corretamente.","23"})
aadd(aErro,{"521","A expressao para o Calculo da US no Local de Atendimento na RDA, nao foi informado corretamente.","23"})
aadd(aErro,{"522","A expressao para o Calculo da US em Operadoras na RDA, nao foi informado corretamente.","23"})
aadd(aErro,{"523","A expressao para o Calculo da US em Pacote, nao foi informado corretamente.","23"})
aadd(aErro,{"524","Nao foi informado nenhum valor para a US.","23"})
aadd(aErro,{"525","Nao foi informado nenhum valor para o Filme.","23"})
aadd(aErro,{"526","Nao foi informado nenhum valor para o Porte Anestesico.","23"})
aadd(aErro,{"527","Nao foi informado nenhum valor para o auxiliar.","23"})
aadd(aErro,{"530","Digite verificador da matricula invalido","","23"})
aadd(aErro,{"012","livre p/ uso","98"})
aadd(aErro,{"013","livre p/ uso","98"})
aadd(aErro,{"014","livre p/ uso","98"})
aadd(aErro,{"015","livre p/ uso","98"})
aadd(aErro,{"016","livre p/ uso","98"})
aadd(aErro,{"528","O Procedimento foi negado para ser executado por este prestador no local da atendimento e especialidade.","31"})
aadd(aErro,{"529","A parametrizacao dos niveis de cobranca esta invalida.","98"})
aadd(aErro,{"017","Limite de Quantidade ultrapassada.","24"})
aadd(aErro,{"018","Limite de Periodicidade ultrapassada.","24"})
aadd(aErro,{"019","Limite de Grupo de Quantidade ultrapassada.","24"})
aadd(aErro,{"020","O valor contratato e diferente do valor informado.","23"})
aadd(aErro,{"021","Para este procedimento necessita Guia da Operadora.","14"})
aadd(aErro,{"021","Para este procedimento necessita Auditoria.","14"})
aadd(aErro,{"022","Para este procedimento necessita Guia da Empresa.","14"})
aadd(aErro,{"023","Para este procedimento necessita Guia da Operadora e Empresa.","14"})
aadd(aErro,{"024","Para este procedimento necessita Avaliacao Contratual.","14"})
nPos:=aScan(aErro,{|x|x[1]==cCod})
If nPos == 0
   cRet := "97"
Else
   cRet:= aErro[nPos,3]
EndIf
Return cRet


Static Function RetFatMod()
Local nVal := 0
Local cChave

BE2->(DbSetOrder(1))
cChave	:= xFilial("BE2")+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT )
BE2->(DbSeek( cChave ) )
While !BE2->(EOF()) .and. cChave==BE2->(BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT)
   BD6->(dbSetOrder(6))
   BD6->(dbSeek( xFilial("BD6") + BE2->BE2_OPEMOV+BEA->BEA_CODLDP+ BEA->BEA_CODPEG  + BE2->BE2_NUMERO+ BEA->BEA_ORIMOV+BE2->BE2_CODPAD + BE2->BE2_CODPRO  )     )
   nVal += BD6->BD6_VLRTPF
   BE2->(DbSkip())
EndDo

Return nVal
