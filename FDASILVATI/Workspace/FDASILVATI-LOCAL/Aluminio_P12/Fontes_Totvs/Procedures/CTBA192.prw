#INCLUDE "PROTHEUS.CH"
#INCLUDE "CTBA192.CH"

// 17/08/2009 -- Filial com mais de 2 caracteres
Static nJOBS
Static lFWCodFil := FindFunction("FWCodFil")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBA192   บAutor  ณMicrosiga           บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Reprocessamento de saldos por conta.                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8 - Controladoria - CTB                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTBA192(aParams)                     
Local aSays 	  := {}                        		
Local aButtons    := {}
Local nOpcA		  := 0
Local cPerg		  := "CTB192"
Local dDataIni
Local dDataFim                            		
Local cFilDe
Local cFilAte
Local cTpSald
Local lMoedaEsp	
Local cMoeda	
Local cContaDe
Local cContaAte
Local aCtbMoeda
Local nMoedaIni
Local nMoedaFim
Local cArquivo
Local cArqLog
Local aEstrut := {}
Local nX	:=	0
Local lRet	:=	.T.
Local lCT192Pos  := (ExistBlock("CT192POS"))
Local lCtbJob	 := FindFunction("CTBJobIsOn") .And. CTBJobIsOn("JOB_CTB_SALDO2_" + cEmpAnt + cFilAnt)
Local lDelFisico :=	GetNewPar('MV_CTB190D',.T.)

Private cCadastro := STR0001 //"Reprocessamento"
Private aListaJob :={}  // lista de jobs carregados
Private lAuto		:=	Nil
Private nTipoLog	:=	1
Private lEnded192	:=	.F.

Default	aParams := {}

If !( Alltrim(Upper(TcSrvType())) != "AS/400" .and.  Alltrim(Upper(TCGetDb())) $ "MSSQL|MSSQL7|ORACLE|DB2|DB2/400|INFORMIX")
	MsgAlert(STR0063)  //"DataBase nใo homologado para procedure"
	Return()
Endif 

lAuto := IsBlind() .OR. Len(aParams) > 0

// seta o numero de jobs para a Rotina
nJOBS :=  GetNewPar( 'MV_CTB192J' , 2 )

Ctb192SX1()
AjtSx1_192()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a tela de abertura/parametros							 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte(cPerg,.F.)

ProcLogIni({} ,'CTBA192')
If !lAuto
	aAdd(aSays,STR0002 )   //"Este programa tem como objetivo recalcular os saldos de um determinado periodo."
	aAdd(aSays,STR0003 )   //"Devera ser utilizado caso haja necessidade de se recalcular os saldos das entidades contabeis."
//	aAdd(aSays,STR0004 )   //"O Reprocessamento podera ser efetuado a partir da data do ultimo fechamento contabil ou a partir"
//	aAdd(aSays,STR0005 )   //"de uma data informada."
	aAdd(aSays,STR0006 )   //"Aten็ใo: Esta rotina nใo efetua o recalculo de saldos compostos."
		
	aAdd(aButtons, { 15,.T.,{|| ProcLogView(cFilAnt, "CTBA192")} } )
	aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	aAdd(aButtons, { 1,.T.,{|| nOpca:= 1, If( CTBOk(), FechaBatch(), nOpca:=0 ) }} )
	aAdd(aButtons, { 2,.T.,{|| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons,, 220, 560 )
Else
	If aParams <> Nil
		For nX:=1 To Len(aParams)
			&("mv_par"+Strzero(nX,2))	:=	aParams[nX]
		Next
	Endif
	nOpcA :=	1
Endif

If nOpcA == 1        
	nTipoLog	:=	mv_par11
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Atualiza o log de processamento   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lAuto
		ConOut( STR0007+ Dtoc(Date())+"-"+Time() )   //"INICIO CTBA192 : "
	Endif
	CTB192Proc( nTipoLog, STR0008 )  //"INICIO"

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Faz primeiro as validacoes									 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	// Nova opcao
	If mv_par01 == 2
		MsgAlert(STR0009)  // "Reprocessa a partir do ๚ltimo fechamento nใo estแ disponํvel."
		CTB192Proc( nTipoLog, STR0010,STR0009 )	//"ERRO" ,"Reprocessa a partir do ๚ltimo fechamento nใo estแ disponํvel." 
		lRet	:=	 .F.
	EndIf
	
	// Verifica se as datas foram preenchidas
	If lRet	.And. (Empty(mv_par02) .Or. Empty(mv_par03))
		CTB192Proc( nTipoLog, STR0010,STR0011)   //"ERRO","Campos de data nao preenchidos." 
		Help(" ",1,"CTB190DATA")
		lRet	:=	 .F.
	EndIf     
	
	// Valida calendario
	If lRet .and. !VlDtCal(mv_par02,mv_par03,mv_par07,mv_par08)	               
		CTB192Proc( nTipoLog, STR0010,STR0012) //"ERRO","Configuracoes invalidas para os calendarios disponiveis"
		lRet	:=	 .F.
	Endif
                  
    // Valida tipo de saldo
	If lRet	.And. Empty(mv_par06)	
		CTB192Proc( nTipoLog, STR0010,STR0013)  //"ERRO", "Tipo de saldo vazio"
		Help(" ",1,"CT2_TPSALD")
		lRet	:=	 .F.
	EndIf

    // Valida tipo de saldo (somente 192)
	If lRet	.And. (mv_par06 == "*" .And. mv_par06 == "0")
		CTB192Proc( nTipoLog, STR0010,STR0014) // "ERRO","Tipo de saldo nao permitido nesta rotina."
		MsgAlert(STR0014) //"Tipo de saldo nao permitido nesta rotina."
		lRet :=	.F.
	EndIf

	If lRet
		cFilDe		:= mv_par04
		cFilAte		:= mv_par05
		//Se CT2 e compartilhado, so procesar a filial atual.
		If Empty(xFilial('CT2'))
			cFilDe	:=	IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
			cFilAte	:=	IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
		Endif		
	
		dDataIni	:= mv_par02
		dDataFim	:= mv_par03
		cTpSald		:= mv_par06
		lMoedaEsp	:= Iif(mv_par07 == 1, .F., .T.)
		cMoeda		:= mv_par08
		cContaDe    := MV_PAR09
		cContaAte	:= MV_PAR10    
	
		// Tratamento da moeda especifica
		If lMoedaEsp					
			
			aCtbMoeda := CtbMoeda(cMoeda)
			If Empty(aCtbMoeda[1])
				Help(" ",1,"NOMOEDA")
				Return Nil
			EndIf                  
			
			nMoedaIni := val(cMoeda)
			nMoedaFim := val(cMoeda)
		Else
			nMoedaIni	:= 1
			nMoedaFim	:= __nQuantas
		EndIf

		If lRet	.And. Ctba192Lock()
		// Verifico se a thread estแ ativa e limpo a CVO
			If lCtbJob
			CTB192Proc( 3, "MENSAGEM","LIMPANDO FILA DE SALDOS (CVO)")
			MsAguarde({|| DeleteCVO(cFilDe,dDataIni,dDataFim,cTpSald,cMoeda,str(mv_par07),FKInUse(),lDelFisico)},'Fila de Atualiza็ใo de Saldos',"CTBA192: Job de atualiza็ใo de saldos ativo. Parando o processo de atualiza็ใo via MV_CTBJOB")
			CTB192Proc( 3, "MENSAGEM","LIMPANDO FILA DE SALDOS (CVO) - CONCLUIDO")
		
			nAtt := 0
			While CTBJobIsOn("JOB_CTB_SALDO2_" + cEmpAnt + cFilAnt)
				nAtt++
				Conout("Aguardando a queda das threads de atualiza็ใo de saldo")
				Sleep(2000)
				
				If nAtt > 30
					lRet := .F.
					Exit
				Endif
			EndDo
		EndIf

		// se estiver tudo ok e conseguir acesso exclusivo na rotina para a empresa, eu inicio o processamento
		If lRet
			//garantizar qeu as tabelas existam para nao dar erro na procedure
			DbSelectArea('CT7')
			DbSelectArea('CT3')
			DbSelectArea('CT4')
			DbSelectArea('CTI')
			DbSelectArea('CTZ')
			DbSelectArea('CTC')
			DbSelectArea('CT6')
		
				// atualiza saldos de lote e sublote - CT6 - CT6_FILIAL+DTOS(CT6_DATA)+CT6_LOTE+CT6_SBLOTE+CT6_MOEDA+CT6_TPSALD
			If MV_PAR12 == 1
				CTB192Proc( 3, "MENSAGEM","ATUALIZANDO SALDOS DO LOTE E DOCUMENTO")
				MsAguarde( {|| lRet := CTBA192A(lAuto,cFilDe,cFilAte,dDataIni,dDataFim,nMoedaIni,nMoedaFim,cMoeda,cTpSald)}, "Aguarde...","Atualizando saldos do lote/doc - CT6/CTC")
				CTB192Proc( 3, "MENSAGEM","ATUALIZANDO SALDOS DO LOTE E DOCUMENTO - CONCLUIDO")
			Endif
		
			If lRet
				cQryCta	:=	" SELECT DISTINCT FILIAL, CONTA  FROM ( "
				cQryCta	+=	"    SELECT DISTINCT CT7_FILIAL FILIAL, CT7_CONTA CONTA  FROM "+RetSqlName("CT7")+" CT7 " 
				If Empty(xFilial('CT7'))
					cQryCta	+=	"       WHERE CT7.CT7_FILIAL = ' '"
				Else
					cQryCta	+=	"       WHERE CT7.CT7_FILIAL BETWEEN '"+XFilial("CT7",cFilDe) +"' AND '"+XFilial("CT7",cFilAte)+"' "
				Endif
				cQryCta	+=	"         AND CT7.CT7_CONTA BETWEEN '"+cContaDe+"' AND '"+cContaAte+"' "
				cQryCta	+=	"         AND CT7.CT7_DATA BETWEEN   '"+Dtos(dDataIni)+"' AND '"+Dtos(dDataFim)+"' "
				cQryCta	+=	"         AND CT7.D_E_L_E_T_ = ' ' "                     
				cQryCta	+=	"    UNION "
				cQryCta	+=	"    SELECT DISTINCT  CT2_FILIAL FILIAL, CT2_DEBITO CONTA  FROM "+RetSqlName("CT2")+" CT2 " 
				
				If Empty(xFilial('CT2'))
					cQryCta	+=	"       WHERE CT2.CT2_FILIAL = ' '"
				Else
					cQryCta	+=	"       WHERE CT2.CT2_FILIAL BETWEEN '"+XFilial("CT2",cFilDe) +"' AND '"+XFilial("CT2",cFilAte)+"' "
				Endif
				
				cQryCta	+=	"         AND CT2.CT2_DEBITO BETWEEN '"+cContaDe+"' AND '"+cContaAte+"' "
				cQryCta	+=	"         AND CT2.CT2_DATA   BETWEEN '"+Dtos(dDataIni)+"' AND '"+Dtos(dDataFim)+"' "
				cQryCta	+=	"         AND CT2.CT2_DC IN ('1','3') "
				cQryCta	+=	"         AND CT2.D_E_L_E_T_ = ' ' "                     
				cQryCta	+=	"    UNION "
				cQryCta	+=	"    SELECT DISTINCT CT2_FILIAL FILIAL, CT2_CREDIT CONTA  FROM "+RetSqlName("CT2")+" CT2 " 
		
				If Empty(xFilial('CT2'))
					cQryCta	+=	"       WHERE CT2.CT2_FILIAL = ' '"
				Else
					cQryCta	+=	"       WHERE CT2.CT2_FILIAL BETWEEN '"+XFilial("CT2",cFilDe) +"' AND '"+XFilial("CT2",cFilAte)+"' "
				Endif
		
				cQryCta	+=	"         AND CT2.CT2_CREDIT BETWEEN '"+cContaDe+"' AND '"+cContaAte+"' "
				cQryCta	+=	"         AND CT2.CT2_DATA   BETWEEN '"+Dtos(dDataIni)+"' AND '"+Dtos(dDataFim)+"' "
				cQryCta	+=	"         AND CT2.CT2_DC IN ('2','3') "
				cQryCta	+=	"         AND CT2.D_E_L_E_T_ = ' ' "                     
				cQryCta	+=	" ) A "                     
				cQryCta	+=	" ORDER BY FILIAL, CONTA "   
		            
				cQryCta	:=	ChangeQuery(cQryCta)                     
				cNextAlias	:=	CriaTrab(,.F.)
		
				If Select( cNextAlias ) > 0
					(cNextAlias)->( dbCloseArea() )
				EndIf
		
				MsAguarde({|| dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryCta), cNextAlias, .F., .T.)},'Executando query','Selecionando contas a processar...')
		
				DbSelectArea(cNextAlias)
				aFils	:=	{}
				While !Eof()
					If (nPosFil:=Ascan(aFils,{|x| x[1]==FILIAL})) > 0
						Aadd(aFils[nPosFil,2], CONTA)
					Else
						Aadd(aFils,{FILIAL,{CONTA}})
					Endif
		
					(cNextAlias)->(DbSkip())
				Enddo			
				(cNextAlias)->(dbCloseArea())
		
				lAbortou	:=	.F.	           
				aDados1	:= Array(Len(aFils))
				// Processa todo o arquivo de filiais ou apenas a filial atual
				If Len(aFils) > 0
					SM0->( MsSeek( cEmpAnt + RTrim(aFils[1,1]) , .T. ) )
					lAbortou	:=	AguardJOB(@aDados1,cArquivo,cArqLog,dDataIni,dDataFim,cTpSald,lMoedaEsp,cMoeda,nMoedaIni,nMoedaFim,aFils,Nil,cContaDe,cContaAte,cFilAte,mv_par11	)
				Endif
		
				If lCT192Pos
					CTB192Proc( nTipoLog, STR0027,"Executando ponto de entrada CT192POS.")
					ExecBlock("CT192POS",.F.,.F.,{cFilDe,cFilAte,dDataIni,dDataFim,lMoedaEsp,cMoeda,cTpSald})
				Endif
			Endif
			Endif
		
			// efetuo a libera็ใo da rotina para outras execu็๕es
			Ctba192UnLock()
		EndIf
	Endif
Endif

aListaJob :={}  // zera a quantidade de jobs startados

Return Nil      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCriaTMP   บAutor  ณMicrosiga           บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria um arquivo temporario com as contas que serao lidas   บฑฑ
ฑฑบ          ณ pelo JOB.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8 - Controladoria - CTB                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaTMP(aFils)
Local aEstrut  := {}
Local cArquivo
Local nTamFil	:=	TamSX3('CT1_FILIAL')[1]
Local nTamCTA	:=	TamSX3('CT1_CONTA')[1]
Local nPosFil	:=	0
Local nX	:=	0
// Define a estrutura da tabela temporaria de contas	 	     
aAdd(aEstrut ,{"FILPROC"   ,"C", nTamFil, 00})
aAdd(aEstrut ,{"CONTA" 	   ,"C", nTamCTA, 00})
aAdd(aEstrut ,{"SITUAC"    ,"C", 01, 00})
aAdd(aEstrut ,{"VEZES" 	   ,"N", 01, 00})
aAdd(aEstrut ,{"JOB" 	   ,"C", 16, 00})
aAdd(aEstrut ,{"INICIO"    ,"C", 08, 00})
aAdd(aEstrut ,{"DATAINI"   ,"D", 08, 00})
aAdd(aEstrut ,{"FIM" 	   ,"C", 08, 00})
aAdd(aEstrut ,{"DURACAO"   ,"C", 08, 00})

cArquivo  := CriaTrab( , .F.)

If File(cArquivo)
	// Cria a tabela temporia direto no banco de dados	                					
	//FErase(cArqTmp + GetDbExtension())  // Deletando o arquivo
	cArquivo  := CriaTrab( , .F.)
Endif

MSCreate(cArquivo,aEstrut)
dbUseArea(.T. ,'TOPCONN' , cArquivo , "TMPCTA" , .T. , .F. )

For nPosFil := 1 To Len(aFils)
	For nX := 1 To Len(aFils[nPosFil,2])
		dbSelectArea("TMPCTA")
		RecLock("TMPCTA",.T.)
		REPLACE TMPCTA->FILPROC  WITH aFils[nPosFil,1]
		REPLACE TMPCTA->CONTA  	 WITH aFils[nPosFil,2,nX]
		REPLACE TMPCTA->SITUAC	 WITH "1" //1 = PENDENTE, 2=PROCESSAMENTO OK, 3=ERRO NA EXECUCAO
		REPLACE TMPCTA->VEZES  	 WITH 0
		MsUnLock()
	Next
Next nPosFil

dbSelectArea("TMPCTA")

Return cArquivo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณChamaJOB  บAutor  ณMicrosiga           บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de chamada e controle de execucao dos JOBS.         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8 - Controladoria - CTB                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ChamaJOB(cArquivo,cArqLog,dDataIni,dDataFim,cFilProc,cTpSald,lMoedaEsp,cMoeda,nMoedaIni,nMoedaFim,cMoedaEsp)
Local nX
Local cNomeJob   := ""

// Variaveis passadas como parametro para a chamada da procedure
Local lCusto	 := CtbMovSaldo("CTT")
Local lItem		 := CtbMovSaldo("CTD")
Local lCLVL		 := CtbMovSaldo("CTH")				
Local lDelFisico :=	GetNewPar('MV_CTB190D',.T.) 
Local nFKInUse	 := 0
Local cQuery	 := ""

ProcRegua(nJOBS+1)

aListaJob	:=	{}

If lMoedaEsp
	cMoedaEsp := '1'
	cMoeda := cMoeda
Else
	cMoedaEsp := '0'
	cMoeda := '00'
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Executa os JOBS de processamento							 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TMPCTA->( dbGotop() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Le o arquivo temporario de contas para processamento         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

For nX := 1 TO nJOBS        			

	cNomeJob := Upper("JobCTB" + AllTrim( Str(nX) ) + "_" + cArquivo)
	IncProc(STR0015+cNomeJob)     //"Iniciando Job "
	If !IsThreadOn(Val(GetGlbValue(cNomeJob+"_ID")) )

		// Inicializa variavel global de controle do Job
		// 0 = nao subiu ainda
		PutGlbValue( cNomeJob , "0" )
			
		aAdd(aListaJob,{cNomeJob,'0'})   						

		StartJob( "JOB192", GetEnvServer(), .F., { {.F., cEmpAnt , cFilProc , cNomeJob, cArquivo, cArqLog,dDataIni,dDataFim,cTpSald,cMoeda,cMoedaEsp,lCusto,lItem,lCLVL,FKInUse(),lDelFisico,nX,nJOBS,cUserName,nTipoLog }} )
		Sleep(1000)
//     habilitar as 2 linhas abaixo para debugar e comentar a de cima
//     JOB192({                                  {.T., cEmpAnt , cFilProc , cNomeJob, cArquivo, cArqLog,dDataIni,dDataFim,cTpSald,cMoeda,cMoedaEsp,lCusto,lItem,lCLVL,nFKInUse,lDelFisico,nX,nJOBS,cUserName ,nTipoLog }})  //1
//		Exit
	Else
		aAdd(aListaJob,{cNomeJob,"2"})   						
	EndIf			
Next

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o JOB esta no "ar" 							           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Sleep( 500 * Len( aListaJob ))

IncProc( STR0016 ) //"Verificando status dos Jobs..."
// verifica o status dos jobs

RETURN JOBSTATUS()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณJobStatus บAutor  ณMicrosiga           บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ														      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8 - Controladoria - CTB                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION JOBSTATUS(nQuantos)
LOCAL nX
Local lCont      := .T.
Local nVezesAbre := 0
Local nVezesCon	 := 0
Local aJobOk	 := {}
Local aJOBAB	 := {}
Local nJobCaidos	:=	0
DEFAULT nQuantos	:=	1
If !lEnded192
	For nX := 1 To Len( aListaJob )
		lCont 		:= .T.
		nVezesAbre  := 1
		nVezesCon	:= 1
		
		While lCont
			Do Case
				// Verifica se o Job subiu
				Case GetGlbValue(aListaJob[nX][1]) == '0'
					If nVezesAbre >= 50
							CTB192Proc( nTipoLog,STR0017,STR0018+aListaJob[nX][1])  //"ALERTA","Nao foi possivel subir: "
						lCont := .F.
					Else
						nVezesAbre++
					EndIf
					
					// Verifica se conseguiu se conectar
				Case GetGlbValue(aListaJob[nX][1]) == '1'
	
					If nVezesCon >= 10
						CTB192Proc( nTipoLog,STR0010,STR0019+aListaJob[nX][1]+STR0020)  //"ERRO","Erro de conexao: ",". Numero de tentativas excedido."
						lCont := .F.
					Else
						// Inicializa variavel global de controle de Job
						PutGlbValue(aListaJob[nX][1],"0")
			
						// Reinicia o JOB para tentar conectar novamente
							CTB192Proc( nTipoLog,STR0017,STR0021+aListaJob[nx][1]+STR0022+StrZero(nVezesCon,2)+STR0023)  //"ALERTA","Erro de conexao: ",". Tentativa numero: ",". Nova tentativa sera realizada."
					EndIf
					nVezesCon++
					Sleep(1000)
					
				// Verifica se o Job estแ no ar
				Case GetGlbValue(aListaJob[nX][1]) == '2'
					If !IsThreadOn(Val(GetGlbValue(aListaJob[nX][1]+"_ID")) )
							CTB192Proc( nTipoLog,STR0010,STR0024+aListaJob[nX][1]+ STR0025)  //"ERRO","O JOB "," caiu."
						nJobCaidos++  
						lCont := .F.
	   			Else
						aAdd(aJOBAB ,aListaJob[nX][1])
						lCont := .F.
	   			Endif		
				// Verifica se o Job foi finalizado com sucesso
				Case GetGlbValue(aListaJob[nX][1]) == '3'
					aAdd(aJOBOK ,aListaJob[nX][1])
					lCont := .F.
				Otherwise
					CTB192Proc( nTipoLog,STR0010,STR0026+aListaJob[nX][1]+" = ["+GetGlbValue(aListaJob[nX][1])+"]")  //"ERRO","Status Inesperado: "
					lCont := .F.
			EndCase
		EndDo
	Next
	
	CTB192Proc( nTipoLog,STR0027,STR0028 + StrZero( Len( aJOBAB ),2 )+"/"+StrZero( Len( aJOBOK ),2  )+"/"+StrZero( nJobcaidos,2  )+"..."  ) //"MENSAGEM","Verificao de status de JOBS - NO AR/FINALIZADOS/QUEDAS.: "
	
	ConOut( STR0028 + StrZero( Len( aJOBAB ),2 )+"/"+StrZero( Len( aJOBOK ),2  )+"/"+StrZero( nJobcaidos,2  )+"..."  )  //"Verificao de status de JOBS - NO AR/FINALIZADOS/QUEDAS.: "
	
EndIf

Return ( lEnded192 .Or. Len( aJOBAB ) >= nQuantos )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณAguardJob บAutor  ณMicrosiga           บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ														      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8 - Controladoria - CTB                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AguardJOB(aDados1,cArquivo,cArqLog,dDataIni,dDataFim,cTpSald,lMoedaEsp,cMoeda,nMoedaIni,nMoedaFim,aFils,aParams,cContaDe,cContaAte,cFilAte	)
Local oTimer
Local nTimeOut := GetNewPar( 'MV_CTB192T' , 3000 )

Local oBrowse1
Local aCpoTit1  := { STR0029, STR0030, STR0031, STR0032, STR0033, STR0034, STR0035, STR0036, STR0037}
 //"Filial","Data Inicio", "Hora Inicio","Total","Processadas","% Realizado","Tempo","Restante","Estimativa"
Local aCampos1	:= {}
Local aCpoCols1	:= { 040, 040, 040,040,040,040,040,040,040}

Local oBrowse2
Local aDados2 := {}
Local aCpoTit2  := { STR0038, STR0029, STR0039, STR0040, STR0041} //"Job", "Filial","Conta","Hora Inicio","Status processamento"
Local aCampos2  := {}
Local aCpoCols2 := {   080,     040,     040,           040,060 }
Local nX
Local oDlg	
Local lFinal	:=	.F.
Local lNextFil	:=	.F.
Local nQtdCta	:=	0
Local cFilAtu  := IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
Local cFil  := xFilial("CT2",cFilAtu)
	
Local oMeter1,oMeter2
Local nPosFilAtu	:=	0

// Cria o arquivo temporario de contas para ser usado pelos JOBS
MsAguarde({|| cArquivo := CriaTMP(aFils)},STR0042, STR0043)   //"Aguarde","Criando arquivo com as contas a processar..."

//Inicia a primeira filial
//IniProcFil(SM0->M0_CODFIL,@cArquivo,@cArqLog,dDataIni,dDataFim,cTpSald,lMoedaEsp,cMoeda,nMoedaIni,nMoedaFim,cContaDe,cContaAte,aFils)

Processa({|| ChamaJOB( cArquivo,cArqLog,dDataIni,dDataFim,cFil,cTpSald,lMoedaEsp,cMoeda,nMoedaIni,nMoedaFim)},STR0044)   //"Iniciando Jobs de processamento ..."

nQtdCta	:=	Len(aFils[1,2])
nTotCta	:=	TMPCTA->(RecCount())

If !lAuto
	//Abre a tela para controle
	DEFINE MSDIALOG oDlg TITLE STR0045 From 1,1 To 25,95 OF oMainWnd //"Monitor do Processamento"
	
	aDados1 := aClone(CarregDad1(cArquivo, aFils,aDados1))
	//aDados2 := aClone(CarregDad2(cArquivo))
	If Len(aDados1) == 0
		Aadd(aDados1,{"","", "","","","","","",""})	
	Endif
	oBrowse1 := TWBrowse():New( 010, 005, 362, 050 , {|| { aCampos1 } }, aCpoTit1, aCpoCols1, oDlg, , , ,,,,,,,,,,"CT1", .T. )
	oBrowse1:SetArray(aDados1)
	//Filiais
	@ 065,08  METER oMeter1 VAR nTotCta TOTAL 10 SIZE 350, 10 OF oDlg BARCOLOR GetSysColor(13),GetSysColor() PIXEL
	oMeter1:nTotal := nTotCta
	oMeter1:Set(0)
	//Contas
	@ 080,08  METER oMeter2 VAR nQtdCta TOTAL 10 SIZE 350, 10 OF oDlg BARCOLOR GetSysColor(13),GetSysColor() PIXEL                                                                                                            
	oMeter2:nTotal := nQtdCta
	oMeter2:Set(0)
	
	oBrowse1:bLine := { || {aDados1[oBrowse1:nAt,1],aDados1[oBrowse1:nAt,2],aDados1[oBrowse1:nAt,3],aDados1[oBrowse1:nAt,4],aDados1[oBrowse1:nAt,5],aDados1[oBrowse1:nAt,6],aDados1[oBrowse1:nAt,7],aDados1[oBrowse1:nAt,8],aDados1[oBrowse1:nAt,9]}}
	oBrowse1:LHSCROLL := .F. 
	
	oBrowse2 := TWBrowse():New( 095, 005, 362, 065 , {|| { aCampos2 } }, aCpoTit2, aCpoCols2, oDlg, , , ,,,,,,,,,,"TMPCTA", .T. )
	For nX:= 1 To Len(aListaJob)
//		Aadd(aDados2,{aListaJob[nX,1],If(Empty(xFilial("CT2",cFilAtu)),"  ", IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )),'','',''})
		Aadd(aDados2,{aListaJob[nX,1],If(Empty(xFilial("CT2",cFilAtu)),Space(Len(xFilial("CT2"))), IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )),' ',' ',' '})
	Next                          
	oBrowse2:SetArray(aDados2)
	oBrowse2:bLine := { || {aDados2[oBrowse2:nAt,1],aDados2[oBrowse2:nAt,2],aDados2[oBrowse2:nAt,3],aDados2[oBrowse2:nAt,4],aDados2[oBrowse2:nAt,5]}}
	oBrowse2:LHSCROLL := .F. 
	
	//O timer atualiza a tela e controla se acabou a filial atual.
	//Se acabou e tem mais uma, fecha o dialog para porcessar a proxima filial
	//Se acabou e era a ultima, deixa o DIALOG aberto para o usuario confirmar.
	oTimer:= TTimer():New(nTimeOut,{|| If(!lEnded192,CheckProc(@cArquivo, oBrowse1,oBrowse2,aDados1,aDados2,aFils,cContaDe,cContaAte,cFilAte,@cArqLog,dDataIni,dDataFim,cTpSald,lMoedaEsp,cMoeda,nMoedaIni,nMoedaFim,oMeter1,oMeter2),Nil)  },oDlg)
	oTimer:Activate()
	DEFINE SBUTTON oBtn1 From 165, 260 TYPE 15 ACTION (ProcLogView(cFilAnt, "CTBA192")) Enable Of oDlg
	DEFINE SBUTTON oBtn2 From 165, 295 TYPE 02 ACTION (oTimer:End(),MsAguarde({|| CancelJobs()},STR0046) ,lFinal:=.T.,oDlg:End()) Enable Of oDlg  //'Cancelando processamento..'
	DEFINE SBUTTON oBtn3 From 165, 330 TYPE 01 ACTION Iif(lEnded192,(oTimer:End(),MsAguarde({|| CancelJobs()},STR0046) ,lFinal:=.T.,oDlg:End()),Help("  ",1,"CTB192PRC",,STR0067,1,0)) Enable Of oDlg
	ACTIVATE MSDIALOG oDlg CENTERED VALID (oTimer:End(),MsAguarde({|| CancelJobs(lFinal)},STR0046) , lFinal:=.T.)
Else                                   
	While !CheckProc(@cArquivo, ,,aDados1,aDados2,aFils,cContaDe,cContaAte,cFilAte,@cArqLog,dDataIni,dDataFim,cTpSald,lMoedaEsp,cMoeda,nMoedaIni,nMoedaFim,,) 
		Sleep(nTimeOut)
	Enddo	
	lFinal:=.T.
	CancelJobs(.T.)
Endif

If Select( "TMPCTA" ) > 0
	TMPCTA->( dbCloseArea() )
	If cArquivo <> Nil
		MsErase( cArquivo )
	Endif
Endif         


Return lFinal

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCheckProc  ณMicrosiga                  บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Checa o processamento das procedures e threads             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTBA192                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CheckProc(cArquivo, oBrowse1,oBrowse2,aDados1,aDados2,aFils,cContaDe,cContaAte,cFilAte,cArqLog,dDataIni,dDataFim,cTpSald,lMoedaEsp,cMoeda,nMoedaIni,nMoedaFim,oMeter1,oMeter2,lFinal)
Local nX
Local nPosFilAtu   := If(Empty(xFilial("CT2")),1, Ascan(aFils,{|x| x[1] == IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )}))
//Local cFil  := If(Empty(xFilial("CT2")),"  ",IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ))
Local cFil  := If(Empty(xFilial("CT2")),Space(Len(xFilial("CT2"))),IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ))
Local nPend	:=	CheckPend(cFil,cArquivo)  //-- aqui
DEFAULT lFinal	:=	.F.

If nPend > 0 //!lCancelando
	//Os JOBS cairam e ainda tem contas a processar, levantar novamente                                    
	//Verifica se tem contas para processar
	If !JobStatus(nJOBS)
		Processa({|| ChamaJOB( cArquivo,cArqLog,dDataIni,dDataFim,cFil,cTpSald,lMoedaEsp,cMoeda,nMoedaIni,nMoedaFim)},STR0047) //  	"Re-Iniciando Jobs de processamento ..."
	Endif
	//Faz todas as atualizacoes da interface
	If !lAuto
		//Se ainda tiver pendencias para a filial atual, so atualiza os dados dos jobs
		If CheckPend(cFil,cArquivo) > 0
			aDados2 := aClone(CarregDad2(cArquivo,aDados2))
			//Atualizado o progreso por filial
			aDados1 := aClone(CarregDad1(cArquivo,aFils,aDados1))
		Else 
			//Acerta o poscionamento dos dados por filialm para sempre visualizar a que esta sendo processada
			//Se nao tem pendencias para a filial atual, vai para a proxima filial do aDados1
			If nPosFilAtu > 0 .And. Len(aFils) >= nPosFilAtu
				SM0->( DbSetOrder(1))
				If nPosFilAtu > 1
					nPosFilAtu --				
					SM0->(DbSeek(cEmpAnt+aFils[nPosFilAtu,1]),.T.)
				Endif
	         	lProxFil	:=	.T.
				//Enquanto nao achar uma filial com pendenciasm continua atualizando o saldo das filial que ja foram proesadas no array
				While lProxFil
					oMeter2:Set(0)       
					oMeter1:Set( TMPCTA->(Reccount())-nPend )
	
					aDados2 := aClone(CarregDad2(cArquivo,aDados2))
					aDados1 := aClone(CarregDad1(cArquivo,aFils,aDados1))    
					
					oMeter2:nTotal	:=	Val(aDados1[nPosFilAtu][4])
					oMeter2:Set(0)        
					
					//Se a quantidade processada e menor que a total da filial atual, nao preciso atualizar mais nada na tela
					If aDados1[nPosFilAtu][4] > aDados1[nPosFilAtu][5]
						lProxFil	:=	.F.
					//Se a quantidade processada e maior ou igual que o total da filial atual, preciso atualizar com os dados da proxima filial
					Else  
						nPosFilAtu++ 
						If Len(aFils) >= nPosFilAtu
							SM0->(DbSeek(cEmpAnt+aFils[nPosFilAtu,1]),.T.)
						Else           
							lProxFil	:=	.F.						
						Endif
					Endif
				Enddo
				nPend	:=	CheckPend(,cArquivo)
			Endif
		Endif
	Else
		//Se ainda tiver pendencias para a filial atual, so atualiza os dados dos jobs
		If CheckPend(cFil,cArquivo) > 0
			aDados2 := aClone(CarregDad2(cArquivo,aDados2))
			//Atualizado o progreso por filial
			aDados1 := aClone(CarregDad1(cArquivo,aFils,aDados1))
		Else 
			//Acerta o poscionamento dos dados por filialm para sempre visualizar a que esta sendo processada
			//Se nao tem pendencias para a filial atual, vai para a proxima filial do aDados1
			If nPosFilAtu > 0 .And. Len(aFils) >= nPosFilAtu
				SM0->( DbSetOrder(1))
				If nPosFilAtu > 1
					nPosFilAtu --				
					SM0->(DbSeek(cEmpAnt+aFils[nPosFilAtu,1]),.T.)
				Endif
	         	lProxFil	:=	.T.
				//Enquanto nao achar uma filial com pendenciasm continua atualizando o saldo das filial que ja foram proesadas no array
				While lProxFil
					//oMeter2:Set(0)       
					//oMeter1:Set( TMPCTA->(Reccount())-nPend )
	
					aDados2 := aClone(CarregDad2(cArquivo,aDados2))
					aDados1 := aClone(CarregDad1(cArquivo,aFils,aDados1))    
					
					//oMeter2:nTotal	:=	Val(aDados1[nPosFilAtu][4])
					//oMeter2:Set(0)        
					
					//Se a quantidade processada e menor que a total da filial atual, nao preciso atualizar mais nada na tela
					If aDados1[nPosFilAtu][4] > aDados1[nPosFilAtu][5]
						lProxFil	:=	.F.
					//Se a quantidade processada e maior ou igual que o total da filial atual, preciso atualizar com os dados da proxima filial
					Else  
						nPosFilAtu++ 
						If Len(aFils) >= nPosFilAtu
							SM0->(DbSeek(cEmpAnt+aFils[nPosFilAtu,1]),.T.)
						Else           
							lProxFil	:=	.F.						
						Endif
					Endif
				Enddo
				nPend	:=	CheckPend(,cArquivo)
			Endif
		Endif	
	Endif
Endif   
If nPend == 0
	If !lAuto
		For nX:= 1 To Len(aDados2)
			aDados2[nX,2]	:=	''
			aDados2[nX,3]	:=	''
			aDados2[nX,4]	:=	''
			aDados2[nX,5]	:=	STR0048  //'Finalizado'
		Next
		For nPosFilAtu:=1 To Len(aFils)
			SM0->(DbSeek(cEmpAnt+aFils[nPosFilAtu,1]),.T.)
			//Atualizado o progreso por filial
			aDados1 := aClone(CarregDad1(cArquivo,aFils,aDados1))
		Next
		nPosFilAtu--
		oMeter2:nTotal	:=	1
		oMeter2:Set( 1 )       
	Else
		For nX:= 1 To Len(aDados2)
			aDados2[nX,2]	:=	''
			aDados2[nX,3]	:=	''
			aDados2[nX,4]	:=	''
			aDados2[nX,5]	:=	STR0048  //'Finalizado'
		Next
		For nPosFilAtu:=1 To Len(aFils)
			SM0->(DbSeek(cEmpAnt+aFils[nPosFilAtu,1]),.T.)
			//Atualizado o progreso por filial
			aDados1 := aClone(CarregDad1(cArquivo,aFils,aDados1))
		Next
		nPosFilAtu--
		//oMeter2:nTotal	:=	1
		//oMeter2:Set( 1 )       
		
		ConOut( STR0049+ Dtos(Date())+"-"+Time() )  //"Fim CTBA192 : "
	Endif
	CTB192Proc( nTipoLog, STR0050 )  //"FIM"
	CancelJobs()
Endif
If !lAuto
	If nPosFilAtu	 > 0
		If nPosFilAtu > 3
			oBrowse1:nAt	:= nPosFilAtu -2
		Endif		
		If Len(aDados1) >= nPosFilAtu
			oMeter2:Set(Val(aDados1[nPosFilAtu][5]))
		Endif
	Endif
	oMeter1:Set( TMPCTA->(Reccount())-nPend )       
	oBrowse1:Refresh()
	oBrowse2:Refresh()                                            
	SysRefresh()

	nPend     := CheckPend( Nil , cArquivo )
 Else
	If nPosFilAtu	 > 0
		If nPosFilAtu > 3
			//oBrowse1:nAt	:= nPosFilAtu -2
		Endif		
		If Len(aDados1) >= nPosFilAtu
			//oMeter2:Set(Val(aDados1[nPosFilAtu][5]))
		Endif
	Endif
	//oMeter1:Set( TMPCTA->(Reccount())-nPend )       
	//oBrowse1:Refresh()
	//oBrowse2:Refresh()                                            
	//SysRefresh()

	nPend     := CheckPend( Nil , cArquivo ) 	

Endif

lEnded192 := (nPend == 0)

Return ( nPend == 0 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCarregDad1บAutor  ณMicrosiga           บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ														      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8 - Controladoria - CTB                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarregDad1(cArquivo,aFils,aDados1)
Local aRet 		:= aClone(aDados1)
Local nQtdProc  := 0
Local nX
Local cFilAtu 	:= IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ) 
Local nPosFil	:=	If(Empty(xFilial("CT2")),Ascan(aFils,{|x| Alltrim(x[1]) == "" }),Ascan(aFils,{|x| x[1] == xFilial("CT2",cFilAtu) }))
Local nQtdCta	:=	If(nPosFil > 0,Len(aFils[nPosFil,2]),0)
Local cQuery
Local cFil      := xFilial("CT2",cFilAtu)

If nPosFil > 0
	nQtdProc := nQtdCta-CheckPend(cFil,cArquivo) 
	
	nPercUtil := If(nQtdCta > 0,(nQtdProc * 100 ) / nQtdCta,0)
	
	cQuery := " SELECT MIN(INICIO) INICIO, MIN(DATAINI) DATAINI  "
	cQuery += " FROM "+cArquivo+" "
	cQuery += " WHERE SITUAC  IN ('0','2') "
	cQuery += " 		AND FILPROC = '"+cFil+"' "
	cQuery += " 		AND INICIO  <> '' "
	cQuery += " 		AND DATAINI = ( "
	cQuery += " 			SELECT MIN(DATAINI)  "
	cQuery += " 			FROM "+cArquivo+" "
	cQuery += " 			WHERE SITUAC  IN ('0','2') "
	cQuery += " 		   AND FILPROC = '"+cFil+"' "
	cQuery += " 		   AND DATAINI <> ' ' "
	cQuery += " 		   AND INICIO  <> ' ' "
	cQuery += " 		   ) "
	
	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPQRY",.T.,.F.)
	dbSelectArea("TMPQRY")
	If !Eof()
		cHrIni	:=	INICIO
		dDtIni	:=	STOD(DATAINI)
	Else
		cHrIni	:= Time()
		dDtIni	:=	date()
	Endif	                     
	DbCloseArea()
   	If Empty(cHrIni)
		cHrIni	:= Time()
	Endif   
   	If Empty(dDtIni)
		dDtIni	:= Date()
	Endif   
	cTempoUtil := ElapTime( cHrIni, Time() )                
		
	nQtdRest   := nQtdCta-nQtdProc
	nAux := (nQtdRest * Secs(cTempoUtil) / nQtdProc)
	
	nHora := int(nAux/3600)
	nMinu := int(mod(nAux,3600)/60)
	nSeg  := Int(nAux - ((nHora*3600)+(nMinu*60)))
	
	cTempoRest := StrZero(nHora,2)+":"+StrZero(nMinu,2)+":"+StrZero(nSeg,2)
	For nX := 1 To Len(aFils)
		If aFils[nX,1] == If(Empty(xFilial("CT2")),Space(Len(xFilial("CT2"))), IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ))
			aRet[nX]:= {If(Empty(xFilial("CT2")),Space(Len(xFilial("CT2"))), IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )),DToC(dDtIni),cHrIni,AllTrim(Str(nQtdCta)),AllTrim(Str(nQtdProc)),AllTrim(Transform(nPercUtil,"@E 999.99 %")),cTempoUtil,AllTrim(Str(nQtdRest)),cTempoRest}
		ElseIf aFils[nX,1] > IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
//			aRet[nX]:= {aFils[nX,1],'','',AllTrim(Str(Len(aFils[nX,2]))),AllTrim(Str(0)),AllTrim(Transform(0,"@E 999.99 %")),'',AllTrim(Str(Len(aFils[nX,2]))),''}
			aRet[nX]:= {aFils[nX,1],DToC(dDtIni),cHrIni,AllTrim(Str(Len(aFils[nX,2]))),AllTrim(Str(0)),AllTrim(Transform(0,"@E 999.99 %")),'',AllTrim(Str(Len(aFils[nX,2]))),''}
		Endif
	NExt	
//	TMPCTA->(dbGotop())
Endif	
Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCarregDad2บAutor  ณMicrosiga           บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ														      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8 - Controladoria - CTB                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarregDad2(cArquivo,aDados2,cFil)
Local cQuery
Local nX
For nX := 1 To Len(aDados2)
	cQuery := " SELECT JOB, CONTA,FILPROC,INICIO, SITUAC "
	cQuery += " FROM "+cArquivo+" "
	cQuery += " WHERE "
	cQuery += " R_E_C_N_O_ = "
	cQuery += " 	 ( SELECT MAX(R_E_C_N_O_)"
	cQuery += " 		FROM "+cArquivo+" "
	cQuery += " 		WHERE SITUAC  IN ('0','2') "
	cQuery += " 		AND JOB = '"+aDados2[nX,1]+"' ) "

	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPQRY",.T.,.F.)
	dbSelectArea("TMPQRY")
	If !TMPQRY->(EOF())
 		aDados2[nX][2]	:=	TMPQRY->FILPROC
 		aDados2[nX][3]	:=	TMPQRY->CONTA
 		aDados2[nX][4]	:=	TMPQRY->INICIO
 		If TMPQRY->SITUAC == "0"
 			aDados2[nX][5]	:= STR0051  //"Processando"
		Else
 			aDados2[nX][5]	:= STR0052   //"Ultima processada... Preparando proxima..."
		Endif
	Endif
	dbCloseArea()
Next 

Return aDados2

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณCtb192SX1   ณ Autor ณ Alice Yaeko Yamamoto ณ Data ณ 16.07.2007        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณCria as perguntas as pergunta para o reprocessamento por conta        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณCtb192SX1                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณSigaCtb 			                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Ctb192SX1()                      
Local aSaveArea := GetArea()
Local nTamCta	 := TAMSX3("CT1_CONTA")[1]
Local aPergs    := {}
Local aHelpPor  := {}
Local aHelpEng  := {}
Local aHelpSpa  := {}

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd(aHelpPor,"Informe a data inicial a ser ")		
Aadd(aHelpPor,"considerada.")
Aadd(aHelpSpa,"Informe la fecha inicial que")
Aadd(aHelpSpa,"se considerarแ.")
Aadd(aHelpEng,"Enter the initial date to be  ")
AAdd(aHelpEng,"considered.")
aAdd(aPergs,{ "Reprocessa a partir ?","จReprocesa a partir ?","Reprocess from ?","mv_ch1","N",1,0,0,"C","","mv_par01","Da data ","De fecha ","From date","","","Ultimo Fecham.","Ultimo cierre","Last Closing","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe a data inicial a re- ")
Aadd(aHelpPor,"processar.")
Aadd(aHelpSpa,"Informe la fecha inicial que")
Aadd(aHelpSpa,"se Reprocesar.")
Aadd(aHelpEng,"Enter the initial date to ")
AAdd(aHelpEng,"Reprocess. ")
aAdd(aPergs,{	"Data Inicial        ?","จFecha Inicial       ?","Initial Date    ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe a data final a re- ")		
Aadd(aHelpPor,"processar.")
Aadd(aHelpSpa,"Informe la fecha final a")
Aadd(aHelpSpa,"Reprocesar.")
Aadd(aHelpEng,"Enter the final date to be")
AAdd(aHelpEng,"Reprocessed.")
aAdd(aPergs,{	"Ate a Data            ?","จA Fecha           ?","To Date         ?","mv_ch3","D",8,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

dbSelectArea("SX1")
dbSetOrder(1)
If dbSeek(PadR('CTB192', Len(SX1->X1_GRUPO))+'04') .And. Empty(X1_F3)
    Reclock('SX1',.F.)
	SX1->(DbDelete())
	SX1->(MsUnlock())
EndIf

If dbSeek(PadR('CTB192', Len(SX1->X1_GRUPO))+'05') .And. Empty(X1_F3)
    Reclock('SX1',.F.)
	SX1->(DbDelete())
	SX1->(MsUnlock())
EndIf

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}  
Aadd(aHelpPor,"Informe a Filial Inicial ")
Aadd(aHelpSpa,"Informe la Sucursal inicial ")
Aadd(aHelpEng,"Enter the initial Branch")
aAdd(aPergs,{	"Filial De         ?","จDe Sucursal             ?","From Branch    ?","mv_ch4","C",TamSX3("E1_FILIAL")[1],0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","XM0","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe a filial final ")		
Aadd(aHelpSpa,"Informe la Sucursal final")
Aadd(aHelpEng,"Enter the final branch")
aAdd(aPergs,{	"Filial Ate       ?","จA Sucursal               ?","To Branch     ?","mv_ch5","C",TamSX3("E1_FILIAL")[1],0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","XM0","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Tipo de saldo ")
Aadd(aHelpPor,"a Reprocessar")
Aadd(aHelpSpa,"Tipo de saldo a ")
Aadd(aHelpSpa," Reprocesar.")
Aadd(aHelpEng,"Balance type to be")
AAdd(aHelpEng,"Reprocessed.")
aAdd(aPergs,{ "Tipo de Saldo      ?","จTipo de Sald      ?","Balance Type     ?","mv_ch6","C",1,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SLD","","S",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe se deseja reprocessar")
Aadd(aHelpPor,"todas as moedas ou uma moeda ")
Aadd(aHelpPor,"especifica.                  ")
Aadd(aHelpSpa,"Informe si desea procesar    ")
Aadd(aHelpSpa,"todas las monedas o una      ")
Aadd(aHelpSpa,"moneda especifica.           ")
Aadd(aHelpEng,"Enter if you want to         ")
Aadd(aHelpEng,"reprocess all the coins or a ")
Aadd(aHelpEng,"coin specify.")
Aadd(aPergs,{ "Moedas             ?","จMonedas           ?","Currencies			?","mv_ch7","N",1,0,0,"C","","mv_par07","Todas","Todas","All","","","Especํfica","Especํfica","Specific","","","","","","","","","","","","","","","","","","","S",""})
PutHelp("P.CTB19207.",aHelpPor,aHelpSpa,aHelpEng,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Caso tenha escolhido         ")
Aadd(aHelpPor,"reprocessar uma moeda        ")
Aadd(aHelpPor,"especifica na pergunta       ")
Aadd(aHelpPor,"anterior, informe o c๓digo da")
Aadd(aHelpPor,"moeda a reprocessar.         ")
Aadd(aHelpPor,"Utilize <F3> para  escolher. ")
Aadd(aHelpSpa,"Si decide procesar una moneda")
Aadd(aHelpSpa,"especifica en la pregunta    ")
Aadd(aHelpSpa,"anterior, informe el c๓digo  ")
Aadd(aHelpSpa,"de moneda de reprocesar.     ")
Aadd(aHelpSpa,"Utilice F3 para elegir.      ")
Aadd(aHelpEng,"If you choose to reprocess a ")
AAdd(aHelpEng,"currency specified in the    ")
AAdd(aHelpEng,"previous question, enter the ")
AAdd(aHelpEng,"currency code to reprocess.  ")
AAdd(aHelpEng,"Use F3 to choose from.       ")
aAdd(aPergs,{ "Qual Moeda         ?","จQue Moneda        ?","Which Currency   ?","mv_ch8","C",2,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","CTO","","S",""})
PutHelp("P.CTB19208.",aHelpPor,aHelpSpa,aHelpEng,.T. )


aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}	
Aadd(aHelpPor,"Informe a Conta Inicial")
Aadd(aHelpPor,"a reprocessar")
Aadd(aHelpSpa,"Informe la Cuenta Inicial")
Aadd(aHelpSpa,"a reprocesar")
Aadd(aHelpEng,"Enter the Initial Account")
Aadd(aHelpEng,"to be reprocessed.")
Aadd(aPergs,{ "Da Conta           ?","จฟDe Cuenta        ?","From Account       ?","mv_ch9","C",nTamCta,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","CT1","S","S",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}	
Aadd(aHelpPor,"Informe a Conta Final")
Aadd(aHelpPor,"a reprocessar")
Aadd(aHelpSpa,"Informe la Cuenta Final")
Aadd(aHelpSpa,"a reprocesar")
Aadd(aHelpEng,"Enter the Final Account")
Aadd(aHelpEng,"to be reprocessed.")
Aadd(aPergs,{ "Ate a Conta        ?","จฟA Cuenta         ?","To Account         ?","mv_cha","C",nTamCta,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","CT1","S","S",aHelpPor,aHelpEng,aHelpSpa})


aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}	
Aadd(aHelpPor,"Informe os tipos de logs")
Aadd(aHelpPor,"que devem ser registrados.")
Aadd(aHelpSpa,"Informe los tipos de logs")
Aadd(aHelpSpa,"que devem ser registrados.")
Aadd(aHelpEng,"Type the log types to be")
Aadd(aHelpEng,"registered.      .")
Aadd(aPergs,{ "Registrar      ?","จฟRegistrar    ?","Register        ?","mv_chb","N",1,0,1,"C","","mv_par11","Inicio e fim","Inicio y final","Start and end","","","+Erros","+Errores","+Errors","","","+Alertas","+Avisos","+Warnings","","","+Mensagens","+Mensajes","+Messages","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

AjustaSx1("CTB192", aPergs)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}	
Aadd(aHelpPor,"Informe se irแ efetuar a atualiza็ใo")
Aadd(aHelpPor,"dos saldos de lote/documento?")
Aadd(aHelpSpa,"ฟInforme se ira efetuar un atualiza็ใo")
Aadd(aHelpSpa,"dos saldos de lote / documento?")
Aadd(aHelpEng,"Tell whether to perform the update")
Aadd(aHelpEng," of batch balances / document?")
Aadd(aPergs,{ "Atualizar Saldo Lote/DOC?","จฟAtualizar Saldo Lote/DOC?","Update Lote/DOC ?","mv_chc","N",1,0,1,"C","","mv_par12","Sim","Si","Yes","","","Nใo","No","No","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

AjustaSx1("CTB192", aPergs)

RestArea(aSaveArea)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCancelJobs   บAutor  ณMicrosiga        บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cancelamento dos jobs                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTBA192                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CancelJobs(lFinal)
Local nJaProc:= nNaoProc:=nEmProc:=nErro:=0
Local nOpca	:=	0
nEmProc := 1
If !lFinal
	While nEmProc > 0	
		nEmProc  := 0
		dbSelectArea("TMPCTA")
		DbGoTop()
		While !Eof()            
			If RLock()
				If SITUAC == '2'
					nJaProc++
				ElseIf SITUAC == '1' .Or. SITUAC == '5'
					nNaoProc++
				ElseIf SITUAC == '3'
					nErro++
				Endif			
				Replace SITUAC	With '5'
			Else
				nEmProc++
			Endif
			DbSkip()
		Enddo
		If nEmProc > 0
			MsProcTxt(STR0053+StrZero(nEmProc,4)+STR0054)   //'Aguardando ',' em processamento...'
			Sleep(1000)
		Endif	
	Enddo	
	lEnded192	:=	.T.
	
	If !lAuto
		nOpca	:= Aviso(STR0055,STR0056+CRLF+StrZero(nJaProc,4)+STR0057+;  //'Processamento finalizado ','Resumo:',' processadas'
									CRLF+StrZero(nNaoProc,4)+STR0058+;       //' canceladas'
									CRLF+StrZero(nErro,4)   +STR0059+;        //' com erro '
									CRLF+CRLF+STR0060,{STR0061,STR0062},3)  //'Verifique o log para detalhes do processamento.','Ver Log','Fechar'
		If nOpca == 1
			ProcLogView(cFilAnt, "CTBA192")
		Endif
	Endif
Endif
Return .T.
                                    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIsThreadOn   บAutor  ณMicrosiga        บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica็ใo de threads ativas                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTBA192                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function IsThreadOn(nThread)
Local aList	:=GetUserInfoArray()

Return (Ascan(aList,{|x| x[3] == nThread }) > 0)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTB192Proc   บAutor  ณMicrosiga         บ Data ณ  01/06/07  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mensagens de processamento                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTBA192                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTB192Proc(nNivel,cTipo,cMsg,cDet,cUser)
Local cNaoValidos	:=	""
Do Case
Case nNivel == 3
	cNaoValidos	+=	"MENSAGEM"	
Case nNivel	== 2
	cNaoValidos	+=	"MENSAGEM|ALERTA"	
Case nNivel	== 1
	cNaoValidos	+=	"MENSAGEM|ALERTA|ERRO"	
EndCase

If !(cTipo $ cNaoValidos)
	ProcLogAtu(cTipo,cMsg,cDet,'CTBA192',cUser)
Endif            
If cMsg <> Nil
	PtInternal(1,cMsg)
Endif
Return	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCheckPend   บAutor  ณMicrosiga         บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica็ใo de processamento no banco de dados             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTBA192                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CheckPend( cFil , cArquivo )
Local cQryCta    := ""
Local cNextAlias := CriaTrab(,.F.)
Local nRet       := 0

cQryCta := " SELECT COUNT(*) CONTA  FROM " + cArquivo
cQryCta += "  WHERE SITUAC IN ( '0' , '1' ) "

If cFil <> Nil
	cQryCta += " AND FILPROC = '" + cFil + "' "
EndIf

cQryCta += "   AND D_E_L_E_T_ =' ' "

If Select( cNextAlias ) > 0
	(cNextAlias)->( dbCloseArea() )
EndIf

dbUseArea( .T. , "TOPCONN" , TCGenQry(,,cQryCta) , cNextAlias , .F. , .T. )

If !Eof()
	nRet := CONTA
EndIf

(cNextAlias)->( DbCloseArea() ) 

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjtSx1_192   บAutor  ณMicrosiga        บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inclusใo de pergunte                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTBA192                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjtSx1_192()
Local cPergunta := "CTB192"	
Local aArea := GetArea()

dbSelectArea("SX1")
dbSetOrder(1)
If dbSeek(Padr(cPergunta,Len(SX1->X1_GRUPO))+"01")
	If !Empty(SX1->X1_DEF02 ) .or.  !Empty(SX1->X1_DEFSPA2 ) .or.  !Empty(SX1->X1_DEFENG2 )
		Reclock("SX1", .F.)
		SX1->X1_DEF02    := ""
		SX1->X1_DEFSPA2 := ""
		SX1->X1_DEFENG2 := ""
		MsUnlock()
	EndIf
EndIf

RestArea(aArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFKInUse   บAutor  ณMicrosiga        บ Data ณ  01/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inclusใo de pergunte                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTBA192                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FKInUse()
Local nFKInUse := 0

// Verifica se a integridade referencial esta ativa                          
If TcSrvType() != "AS/400"
	cQuery := "SELECT count(*) TOTAL FROM TOP_PARAM WHERE PARAM_NAME = 'FKINUSE" +  SM0->M0_CODIGO + "'"
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'INTEGR', .F., .T.)
	nFKInUse := INTEGR->TOTAL
	INTEGR->( dbCloseArea() )
EndIf

Return nFKInUse
/*-------------------------------------------------------------------------
Funcao		  : Ctba192Lock
Autor         : Renato Campos
Data          : 01/11/2016
Uso           : Efetua a trava da excu็ใo da atualiza็ใo via multi-thread
-------------------------------------------------------------------------*/
Static Function Ctba192Lock(nThread)
Local nAtt := 0
Local lRet := .T.

Default nThread := 0

//While !LockByName('CTBA192_'+cEmpresa ,.T., .F., .T. )
While !LockByName('CTBA192_'+cEmpAnt ,.T., .F., .T. )
	nAtt++
	Conout("Tentando travar a execu็ใo da rotina de atualiza็ใo de saldos via multi-thread")
	Sleep(2000)
	
	If nAtt > 10
		lRet := .F.
		Exit
	Endif	
EndDo

If !lRet
	//CTB192Proc( 3, "MENSAGEM","Nใo foi possivel o acesso exclusivo da rotina de atualiza็ใo de saldos via multi-thread para a empresa " + cEmpresa)
	CTB192Proc( 3, "MENSAGEM","Nใo foi possivel o acesso exclusivo da rotina de atualiza็ใo de saldos via multi-thread para a empresa " + cEmpAnt)
	//MsgAlert("Nใo foi possivel o acesso exclusivo da rotina de atualiza็ใo de saldos via multi-thread para a empresa " + cEmpresa)
	MsgAlert("Nใo foi possivel o acesso exclusivo da rotina de atualiza็ใo de saldos via multi-thread para a empresa " + cEmpAnt)
Endif

Return lRet

/*-------------------------------------------------------------------------
Funcao		  : Ctba192UnLock
Autor         : Renato Campos
Data          : 01/11/2016
Uso           : Efetua a libera็ใo dos da rotina para execu็ใo
-------------------------------------------------------------------------*/
Static Function Ctba192UnLock(nThread)

Default nThread := 0

//UnLockByName('CTBA192_'+cEmpresa ,.T., .F., .T. )
UnLockByName('CTBA192_'+cEmpAnt ,.T., .F., .T. )

Return
