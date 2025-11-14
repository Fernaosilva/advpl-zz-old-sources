#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³UPDPLSEZ() ³ Autor ³ Douglas Parreja       ³ Data ³ 23/12/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas do PLS - PTU 4.1                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function UPDPLSEZ()

Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0   := {}
Local lOpen       := .F.

Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd
Private cCadastro := STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLSEZ"
Private cFNC      := "TQWB07"
Private cRef      := "Ajuste BCT_EDI550 - PTU A550"

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)				//"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)				//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0004 + cRef)		//"   Referência: "
aadd(aSays," ")
aadd(aSays,STR0005)   			//"Atenção: efetuar backup dos dicionários e do banco de dados previamente "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro , aSays , aButtons ,, 230 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1
		Processa( {|| UpdEmp( aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) //"Processando", "Aguarde , processando preparação dos arquivos"
	Endif
Endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Microsiga				³ Data ³ 11/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSProc( lEnd , aRecnoSM0 , lOpen )

Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      := .T.
Local cCodigo:= ""

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
ProcessMessage()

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
		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Grupo Empresa: " + aRecnoSM0[nI][2] + CHR(13) + CHR(10)
		
		ProcRegua(8)
		
	
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()


		IncProc("Analisando Arquivo de Tabelas...")
		ProcessMessage()
		cTexto += PLSAtuSX5()


		cCodigo := SM0->M0_CODIGO
		__SetX31Mode(.F.)
		
		For nX := 1 To Len(aArqUpd)
			
			IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
			
			ProcessMessage()
			
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			
			X31UpdTable(aArqUpd[nx])
			
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atenção!", "Ocorreu um erro desconhecido durante a atualização da tabela: "+ aArqUpd[nx] + ". Verifique a integridade do dicionário e da tabela.",{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "+aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
			
			dbSelectArea(aArqUpd[nx])
			
		Next nX
		
		RpcClearEnv()
		
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
		
	Next nI
	
	If lOpen
		
		cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto
		
		if !lSel
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		
		DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
		
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		
		oMemo:bRClicked := {||AllwaysTrue() }
		
		oMemo:oFont:=oFont
		
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf

Return(.T.)     



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX5   ³ Autor ³ Douglas               ³ Data ³ 23.12.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteração SX5                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSAtuSX5()

Local cTexto := ''
Local aSx5
Local cALias := ''
Local I

aSX5:= {{xfilial("SX5"),"00","ZO","CODIDO DE MOTIVOS DE QUESTIONAMENTO",".","."},;
{xfilial("SX5"),"ZO","01","ACRESCIMO DE 30% INDEVIDO NOS VALORES DE HM         ",".","."},;
{xfilial("SX5"),"ZO","02" ,"ACRESC.INDEVIDO NOS VLR DE HM P/USUARIO COM PLANO BASIC",".","."},;
{xfilial("SX5"),"ZO","03" ,"APRESENT. ATEND.DE SAUDE OCUPAC.COM ATEND.DE MED.ASSIS.",".","."},;
{xfilial("SX5"),"ZO","04" ,"ASSINATURA DO CLIENTE",".","."},;
{xfilial("SX5"),"ZO","05" ,"ATENDIMENTO AO CLIENTE COM O CARTAO VENCIDO",".","."},;
{xfilial("SX5"),"ZO","06" ,"ATEND.CONTRARIO AS INF.CONSTANTES DO CARTAO DE IDENTIF.",".","."},;
{xfilial("SX5"),"ZO","07" ,"AUSENCIA DE CARIMBO E ASSINAT. DO MEDICO AUDITOR EM CTA",".","."},;
{xfilial("SX5"),"ZO","09" ,"AUSENCIA DO RELAT. DO MEDICO AUDITOR EM CTAS DE INTERN.",".","."},;
{xfilial("SX5"),"ZO","13" ,"COBR.DE AUX/ANEST.EM DISCORDANCIA COM O ROL DE PROC.UNIMED",".","."},;
{xfilial("SX5"),"ZO","14" ,"COBR.DE DIARIA DE ACOMP. P/CLIENTES COM DIREITO ACOMOD.COL.",".","."},;
{xfilial("SX5"),"ZO","16" ,"COBRANCA NAO CONFERE COM O INFORMADO NA GUIA",".","."},;
{xfilial("SX5"),"ZO","17" ,"GLOSA, CONFORME DESCRITO NO RELAT. DA AUDIT. DE ENFERMAGEM",".","."},;
{xfilial("SX5"),"ZO","18" ,"GLOSA, CONFORME DESCRITO NO RELAT.DA AUDITORIA",".","."},;
{xfilial("SX5"),"ZO","19" ,"CONSULTA RETORNO",".","."},;
{xfilial("SX5"),"ZO","20" ,"CTAS HOSPIT.PARC.(ABERTAS) OU EM DISCORDANCIA C/ REGRAS",".","."},;
{xfilial("SX5"),"ZO","21" ,"DIETOTERAPIA ORAL PRESCRITA PELO MeDICO ASSISTENTE",".","."},;
{xfilial("SX5"),"ZO","22" ,"DIVERGENCIA NO VALOR COBRADO",".","."},;
{xfilial("SX5"),"ZO","23" ,"DOC.ORIGINAL NAO ENVIADO OU EM DISCORD. COM AS REGRAS",".","."},;
{xfilial("SX5"),"ZO","24" ,"DUPLICIDADE NA COBRANCA",".","."},;
{xfilial("SX5"),"ZO","28" ,"FALTA DISCR.INDIVID.DO VLR DOS MAT MED.,HM,DIARIAS E TX",".","."},;
{xfilial("SX5"),"ZO","29" ,"FORA DO PRAZO PARA APRESENT.(180/150 DA DATA DO ATEND)",".","."},;
{xfilial("SX5"),"ZO","30" ,"FORA DO PRAZO PARA CONTESTACAO (60 DIAS DA DT. DO VENC)",".","."},;
{xfilial("SX5"),"ZO","31" ,"PROCEDIMENTO NAO AUTORIZADO, MAS QUE NECESSITA DE AUTOR.",".","."},;
{xfilial("SX5"),"ZO","32" ,"PROCEDIMENTO NAO COMPATIVEL COM O SEXO DA (O) CLIENTE",".","."},;
{xfilial("SX5"),"ZO","33" ,"QUANTIDADE DE SERVICO REALIZADO ACIMA DA AUTORIZADA",".","."},;
{xfilial("SX5"),"ZO","35" ,"COBR.INDEVIDA DE TX DE INSTRUM. E DE INSTRUM. CIRURGICA",".","."},;
{xfilial("SX5"),"ZO","36" ,"TAXA DE INTERCAMBIO A MAIOR PARA ATEND.DE SAUDE OCUPAC.",".","."},;
{xfilial("SX5"),"ZO","37" ,"TAXA DE INTERCAMBIO PARA APRESENTACAO SUPERIOR  90 DIAS",".","."},;
{xfilial("SX5"),"ZO","39" ,"USUARIO ESTA CUMPRINDO CPT(CARENCIA PARCIAL TEMPORARIA)",".","."},;
{xfilial("SX5"),"ZO","40" ,"USUARIO NAO IDENTIF.OU NAO PERTENCE UNIMED DE COBRANCA",".","."},;
{xfilial("SX5"),"ZO","41" ,"VLRS DOS HM CALC.EM DIVERG.COM A VIA DE ACESSO DO PROC.",".","."},;
{xfilial("SX5"),"ZO","42" ,"VISITA HOSPIT.(10102019) JA INC. NOS CUIDADOS PRE E POS.",".","."},;
{xfilial("SX5"),"ZO","44" ,"PROCEDIMENTO CONSIDERADO COMO EXPERIMENTAL",".","."},;
{xfilial("SX5"),"ZO","45" ,"COBR.DE PROCED.EM DISCORD.COM A CODIFIC. E AS INSTRUC.",".","."},;
{xfilial("SX5"),"ZO","46" ,"COBR.REF.AOS PROCED. COBERTOS PELO CONTR.PADRAO DE INT.",".","."},;
{xfilial("SX5"),"ZO","47" ,"CLIENTE SEM COBERTURA CONTRATUAL",".","."},;
{xfilial("SX5"),"ZO","48" ,"TAXA DE INTERC.A MAIOR QUE A NORMA DO MANUAL DO INTERC.",".","."},;
{xfilial("SX5"),"ZO","49" ,"PARTIC.DE CIRUGIAO NAO PREVISTA PARA ESTE PROCEDIMENTO.",".","."},;
{xfilial("SX5"),"ZO","50" ,"PART. DO 1. AUXILIAR NAO PREVISTA P/ ESTE PROCEDIMENTO",".","."},;
{xfilial("SX5"),"ZO","51" ,"PART. DO 2. AUXILIAR NAO PREVISTA P/ ESTE PROCEDIMENTO",".","."},;
{xfilial("SX5"),"ZO","52" ,"PART. DO 3. AUXILIAR NAO PREVISTA P/ ESTE PROCEDIMENTO",".","."},;
{xfilial("SX5"),"ZO","53" ,"PART. DO 4. AUXILIAR NAO PREVISTA P/ ESTE PROCEDIMENTO",".","."},;
{xfilial("SX5"),"ZO","54" ,"PART. DO ANESTISISTA NAO PREVISTA P/ ESTE PROCEDIMENTO",".","."},; 
{xfilial("SX5"),"ZO","55" ,"PART. DO AUX. DE ANEST. NaO PREVISTA PARA ESTE PROCED.",".","."},; 
{xfilial("SX5"),"ZO","56" ,"PART. DO CLINICO NAO PREVISTA PARA ESTE PROCEDIMENTO ",".","."},; 
{xfilial("SX5"),"ZO","57" ,"PART. DO PEDIATRA NAO PREVISTA PARA ESTE PROCEDIMENTO ",".","."},; 
{xfilial("SX5"),"ZO","58" ,"PART. DO PERFUSIONISTA NaO PREVISTA PARA ESTE PROCED.",".","."},; 
{xfilial("SX5"),"ZO","59" ,"PART. H - HOSP/LAB/CLI NAO PREVISTA PARA ESTE PROCED. ",".","."},; 
{xfilial("SX5"),"ZO","60" ,"PART. X - CUSTO OP.DO RAIO X (SEM HM) NAO PREVISTA ",".","."},; 
{xfilial("SX5"),"ZO","61" ,"NUMERO DE AUTORIZACAO INVALIDA ",".","."},;               
{xfilial("SX5"),"ZO","62" ,"Procedimento mutuamente excludente",".","."},;   
{xfilial("SX5"),"ZO","63" ,"Despesa de acompanhante em desacordo com as normas da ANS",".","."},;   
{xfilial("SX5"),"ZO","64" ,"Material/Medicamento com valor acima das tabelas de Intercambio",".","."},;   
{xfilial("SX5"),"ZO","65" ,"Taxa de comercializacao acima do acordado/autorizado",".","."},;   
{xfilial("SX5"),"ZO","66" ,"Cobranca em desacordo com as regras previstas no Manual Nacional de Consultas das Normas de Auditoria Medica e Enfermagem",".","."},;   
{xfilial("SX5"),"ZO","67" ,"Valor do pacote nao confere com o autorizado",".","."},;   
{xfilial("SX5"),"ZO","68" ,"Cobranca indevida de taxa de sala",".","."},;   
{xfilial("SX5"),"ZO","69" ,"Cobranca indevida de taxa de registro ambulatorial",".","."},;   
{xfilial("SX5"),"ZO","70" ,"Cobranca indevida de taxa de observacao",".","."},;   
{xfilial("SX5"),"ZO","71" ,"Cobranca indevida de taxa inclusa na Diaria Global",".","."},;   
{xfilial("SX5"),"ZO","72" ,"Procedimento incluso no ato principal",".","."},;   
{xfilial("SX5"),"ZO","73" ,"Cobranca a maior de visitas medicas, sem justificativa",".","."},;   
{xfilial("SX5"),"ZO","74" ,"HM de intensivista (plantonista ou nao) nao dobra com acomodacao apto, de acordo com rol de procedimen",".","."},;   
{xfilial("SX5"),"ZO","75" ,"Cobranca indevida de avaliacao enteral / parenteral",".","."},;   
{xfilial("SX5"),"ZO","76" ,"Honorarios inclusos no pacote",".","."},;   
{xfilial("SX5"),"ZO","77" ,"Relatorio medico de intercambio com informacoes divergentes",".","."},;   
{xfilial("SX5"),"ZO","78" ,"Relatorio de enfermagem sem identificacao do profissional (carimbo/assinatura)",".","."},;   
{xfilial("SX5"),"ZO","79" ,"Cobranca de diarias em desacordo com o periodo de internacao informado",".","."},;   
{xfilial("SX5"),"ZO","80" ,"Acomodacao/isolamento nao autorizados",".","."},;   
{xfilial("SX5"),"ZO","81" ,"Material com preco acima da SIMPRO",".","."},;   
{xfilial("SX5"),"ZO","82" ,"Material incluso na taxa de sala e/ou diaria hospitalar",".","."},;   
{xfilial("SX5"),"ZO","83" ,"Material incluso na taxa de uso de equipamento",".","."},;   
{xfilial("SX5"),"ZO","84" ,"Material/Medicamento/Diaria/Taxa incluso no pacote",".","."},;   
{xfilial("SX5"),"ZO","85" ,"Material reprocessado/permanente",".","."},;   
{xfilial("SX5"),"ZO","86" ,"OPME com valor ou quantidade diferente do autorizado e ou sem autorizacao previa",".","."},;   
{xfilial("SX5"),"ZO","87" ,"OPME em desacordo com relatorio medico",".","."},;   
{xfilial("SX5"),"ZO","88" ,"Medicamento com preco acima da tabela referenciada no Intercambio Nacional",".","."},;   
{xfilial("SX5"),"ZO","89" ,"Medicamento sem justificativa/indicacao",".","."},;   
{xfilial("SX5"),"ZO","90" ,"Medicamento em excesso",".","."},;   
{xfilial("SX5"),"ZO","91" ,"Falta de descricao de medicamento em conta hospitalar",".","."},;   
{xfilial("SX5"),"ZO","92" ,"Taxas / EPI / solucoes antissepticas / material / oleos e hidratantes: glosado conforme instrucoes do",".","."},;   
{xfilial("SX5"),"ZO","93" ,"Taxa nao prevista no Intercambio",".","."},;   
{xfilial("SX5"),"ZO","94" ,"Valor da Taxa superior ao autorizado",".","."},;   
{xfilial("SX5"),"ZO","95" ,"Taxa nao especificada",".","."},;   
{xfilial("SX5"),"ZO","96" ,"Oxigenio em excesso",".","."},;   
{xfilial("SX5"),"ZO","97" ,"Glosa de acordo com regra para cobranca de duas ou mais tomografias computadorizadas ou ressonancias ",".","."},;   
{xfilial("SX5"),"ZO","98" ,"OUTROS",".","."},; 
{xfilial("SX5"),"ZO","99" ,"ITEM NAO CONTESTADO",".","."},;       
{xfilial("SX5"),"ZO","100" ,"Taxa de gesso realizado procedimento nao gessado",".","."},; 
{xfilial("SX5"),"ZO","101" ,"Taxa de Obs. em P.S, paciente internado no mesmo dia",".","."},; 
{xfilial("SX5"),"ZO","102" ,"Taxa de obs. em P.S, sem justificativa e ou indicacao paciente apenas recebeu medicacao",".","."},; 
{xfilial("SX5"),"ZO","103" ,"Equipamento incluso no procedimento",".","."},; 
{xfilial("SX5"),"ZO","104" ,"Equipamento incluso em diarias",".","."},; 
{xfilial("SX5"),"ZO","105" ,"Cuidados de enfermagem inclusos em diarias e taxa",".","."},; 
{xfilial("SX5"),"ZO","106" ,"Procedimento cirúrgico inclui procedimento diagnostico",".","."},; 
{xfilial("SX5"),"ZO","107" ,"Honorario Medico incluso na visita",".","."},; 
{xfilial("SX5"),"ZO","108" ,"Detalhar origem e destino da remocao",".","."},; 
{xfilial("SX5"),"ZO","109" ,"Cobranca de procedimentos que englobam outros servicos",".","."},; 
{xfilial("SX5"),"ZO","110" ,"O processo de transacao do comunicado de prorrogacao possui irregularidades - solicitado evolucao medi",".","."},; 
{xfilial("SX5"),"ZO","111" ,"Procedimento cobrado nao confere com o solicitado/autorizado.",".","."},; 
{xfilial("SX5"),"ZO","112" ,"Cliente recebido em pre pagamento desta singular porem com o contrato excluido na data do atendimento.",".","."},; 
{xfilial("SX5"),"ZO","113" ,"Cliente atendido antes da data de inclusao",".","."},; 
{xfilial("SX5"),"ZO","114" ,"Sem descricao de material /medicamento / taxa / pacote",".","."},; 
{xfilial("SX5"),"ZO","115" ,"Cobranca de servicos com reexecucao excedida",".","."},; 
{xfilial("SX5"),"ZO","116" ,"Cobranca de pacote a maior",".","."},; 
{xfilial("SX5"),"ZO","117" ,"Glosa conforme camara tecnica",".","."},; 
{xfilial("SX5"),"ZO","118" ,"Cobranca a maior - diferenca de acomodacao",".","."},; 
{xfilial("SX5"),"ZO","119" ,"Cobranca incompativel com tipo de tratamento",".","."},; 
{xfilial("SX5"),"ZO","120" ,"Conta e/ou procedimento nao comporta a cobranca de material / medicamento / taxa",".","."},; 
{xfilial("SX5"),"ZO","121" ,"Material / medicamento / taxa / HM incluso no pacote",".","."},; 
{xfilial("SX5"),"ZO","122" ,"Data de atendimento informada no arquivo PTU a500 difere do documento comprobatorio",".","."},; 
{xfilial("SX5"),"ZO","123" ,"Cobranca a maior de plantoes 12hs em relacao a quantidade de diarias de U.T.I",".","."}} 



DBSelectArea("SX5")//X5_FILIAL+X5_TABELA+X5_CHAVE
SX5->(dbSetOrder(1))

For i:= 1 to Len(aSx5)
	
	If  !SX5->(dbSeek(aSx5[i,1]+aSx5[i,2]+aSx5[i,3]))
		SX5->(RecLock("SX5",.T.))
	Else
		SX5->(RecLock("SX5",.F.))
	EndIF
	SX5->X5_TABELA  := aSx5[i,2]
	SX5->X5_CHAVE   := aSx5[i,3]
	SX5->X5_DESCRI  := aSx5[i,4]
	SX5->X5_DESCSPA := aSx5[i,5]
	SX5->X5_DESCENG := aSx5[i,6]
	SX5->(MsUnlock())
	
	If !aSx5[i,2] $ cAlias
		cAlias += "/"+aSx5[i,2]
	EndIf
Next

cTexto := "Foram Incluidas/Alteradas as Tabelas Genéricas: "+cAlias+CHR(13)+CHR(10)

Return cTexto  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Microsiga		        ³ Data ³ 11/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX3                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()

Local aArea 		:= GetArea()
Local aSX3          := {}
Local aEstrut       := {}
Local i             := 0
Local j             := 0
Local cTexto        := ""
Local cAlias        := ""


aEstrut:= { 	"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"	, "X3_PYME", "X3_HELP"}


cFilRes := Chr(128)+Chr(128)
cFilNiv := 1
cFilUsa	:= '€€€€€€€€€€€€€€'
cReserv	:= 'þA'
nNivel  := 1
cObrRes := Chr(129)+Chr(128)
cObrUsa := Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176)
nObrNiv := 1

DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("BCT"+"ZZ",.T.))
SX3->(DbSkip(-1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BCT_EDI550                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BCT_EDI550"))
	aAdd(aSX3,{	"BCT",;							// Arquivo
			nil,;	   							// Ordem
			"BCT_EDI550",;						// Campo
			nil,;								// Tipo
			4,;									// Tamanho
			nil,;								// Decimal
			nil,;								// Titulo
			nil,;		   						// Titulo SPA
			nil,;								// Titulo ENG
			nil,;    							// Descricao
			nil,;	 							// Descricao SPA
			nil,;								// Descricao ENG
			nil,;								// Picture
			nil,;					  			// Valid
			nil,; 								// Usado
			nil,;  				           		// Relacao
			nil,;								// F3
			nil,;								// Nivel
	   		nil,;	     		   				// Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;			    				// PYME        
			{"Cod. EDI do PTU 550"}})			// HELP                     
EndIf			


ProcRegua( Len(aSX3) )
DBSelectArea("SX3")
SX3->( DBSetOrder(2) )

For i:= 1 To Len(aSX3)
	
	If !Empty(aSX3[i][1])
		
		If !dbSeek(aSX3[i,3])
			
			If Len(aSX3[i]) >= 37 .and. aSX3[i][Len(aSX3[i])] = NIL .And. aSX3[i][Len(aSX3[i])] == .T.
				loop
			Endif
			
			RecLock("SX3",.T.)
			
		Else
			
			RecLock("SX3",.F.)
			
		EndIf
		
		If !(aSX3[i,1]$cAlias)
			
			cAlias += CHR(13)+CHR(10)+aSX3[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX3[i,1])
			
		EndIf
		
		For j:=1 To Len(aSX3[i])
			
			If j <= 36
				
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
				
				If aEstrut[j] == "L_DELETED"
					
					If Len(aSX3[i]) == j .and. aSX3[i,j] != NIL .and. aSX3[i,j] == .T.
						DbDelete()
					Endif
					
				Endif
				
			Else
				
				If aSX3[i,j] != NIL
					
					// Grava Help
					cHelp1 := Iif(Len(aSX3[i])>36,aSX3[i,37],"")
					cHelp2 := Iif(Len(aSX3[i])>37,aSX3[i,38],"")
					cHelp3 := Iif(Len(aSX3[i])>38,aSX3[i,39],"")
					cHelp4 := Iif(Len(aSX3[i])>39,aSX3[i,40],"")
					cHelp5 := Iif(Len(aSX3[i])>40,aSX3[i,41],"")
					cHelp6 := Iif(Len(aSX3[i])>41,aSX3[i,42],"")
					cCampo := aSX3[i,3]
					
					PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
					{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
					{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
					
				Endif
				
			Endif
			
		Next j
		
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
		
	EndIf
	
next i

RestArea(aArea)

Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
LOCAL lOpen 	:= .F.
LOCAL nLoop 	:= 0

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
	Aviso("Atenção !", "Não foi possível a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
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

Static Function UpdEmp( aRecnoSM0 , lOpen )

Local cVar		:= Nil
Local oDlg		:= Nil
Local cTitulo	:= "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark		:= .F.
Local oOk		:= LoadBitmap( GetResources() , "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo		:= LoadBitmap( GetResources() , "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk		:= Nil
Local bCode		:= {|| oDlg:End() , Processa( {|lEnd| PLSProc( @lEnd , aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) }
Local nI		:=0
Local aRecSM0	:={}

Private lChk	:= .F.
Private oLbx	:= Nil


If ( lOpen := MyOpenSm0Ex() )
	
	dbSelectArea("SM0")
	dbGotop()
	
	aRecSM0:=FWLoadSM0()
	
	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI
	
	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, "Não existem bancos a consultar...", {"Ok"} )
		Return()
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10	LISTBOX oLbx VAR cVar FIELDS HEADER " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" SIZE 430,095 OF oDlg PIXEL ;
	ON dblClick( aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1] , oLbx:Refresh() )
	
	oLbx:SetArray( aRecnoSM0 )
	oLbx:bLine := {|| {Iif(	aRecnoSM0[oLbx:nAt,1],oOk,oNo)			,;
	aRecnoSM0[oLbx:nAt,2]					,;
	aRecnoSM0[oLbx:nAt,3]					,;
	aRecnoSM0[oLbx:nAt,4]					,;
	aRecnoSM0[oLbx:nAt,5]					,;
	aRecnoSM0[oLbx:nAt,6]					,;
	aRecnoSM0[oLbx:nAt,7]					,;
	aRecnoSM0[oLbx:nAt,8]					,;
	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))	}}
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ON CLICK( aEval( aRecnoSM0 , {|x| x[1] := lChk } ) , oLbx:Refresh() )
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER
	
Endif

Return()