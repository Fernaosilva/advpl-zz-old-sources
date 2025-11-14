#Include "FINA910A.ch"
#Include "PROTHEUS.CH"
#Include "FWMVCDEF.CH"

#DEFINE TOT_DATA		1
#DEFINE TOT_CONC		2
#DEFINE TOT_QTDCONC		3
#DEFINE TOT_CPAR		4
#DEFINE TOT_QTDCPAR		5
#DEFINE TOT_CMAN		6
#DEFINE TOT_QTDCMAN		7
#DEFINE TOT_CNAO		8
#DEFINE TOT_QTDCNAO		9
#DEFINE TOT_GERAL		10
#DEFINE _CRLF			Chr(13)+Chr(10)

#Define BMPCAMPO        "BMPCPO.PNG"
#Define BMPSAIR         "FINAL.PNG"
#Define BMPVISUAL       "BMPVISUAL.PNG"

Static nCodTimeOut		:= 90  

Static lPontoF			:= ExistBlock("FINA910F")		//Variavel que verifica se ponto de entrada esta' compilado no ambiente

Static __nThreads 
Static __nLoteThr 
Static __lProcDocTEF
Static __lDefTop		:= NIL
Static __lConoutR		:= FindFunction("CONOUTR")
Static __aBancos		:= {}
Static __cFilSA6		:= Nil
Static __lDocTef		:= FieldPos("FIF_DOCTEF") > 0

Static nTamBanco
Static nTamAgencia
Static nTamCC
Static nTamCheque
Static nTamNatureza

Static nTamParc
Static nTamParc2
Static nTamNSUTEF
Static nTamDOCTEF

Static lMEP
Static lTamParc
Static lA6MSBLQL

Static cAdmFinanIni		:= ""		//Codigo Inicial da Administradora Financeira que esta' efetuando o pagamento para a empresa
Static cAdmFinanFim		:= ""		//Codigo Final da Administradora Financeira que esta' efetuando o pagamento para a empresa
Static cConcilia		:= ""		//Tipos de Baixa: 1- Baixa individual / 2-Baixa por lote
Static nQtdDias			:= 0		//O numero de dias anteriores ao da data de crédito que sera' utilizada como referencia de pesquisa nos titulos
Static nMargem			:= 0		//Parametro utilizado para que titulos que estao com valores a menor no SITEF possam entrar na pasta de conciliados mediante tolerancia em percentual informada
Static dDataCredI		:= cTod("")	//Data de credito inicial que a administradora credita o valor para a empresa
Static dDataCredF		:= cTod("")	//Data de credito final que a administradora credita o valor para a empresa
Static lUseFIFDtCred	:= .F.
Static lFifRecSE1
Static lUsaMep        	:= SuperGetMv("MV_USAMEP",.T.,.F.)
Static _oFINA910A					//Objeto para receber comandos da classe FwTemporaryTable

//---------------------------------------------------------------------------
/*/{Protheus.doc} FINA910A
Rotina que efetua a conciliacao entre os dados recebidos pelo arquivo do 
SITFEF e os dados do Contas a Receber

@type Function
@author Rafael Rosa da Silva
@since 05/08/2009
@version 12   
/*/
//---------------------------------------------------------------------------
Function FINA910A()
Local aButtons			:= {}											//Variavel para a inclusao de botoes na EnchoiceBar
Local aHeadTot			:= {}											//Array que guarda os nomes dos campos que aparecerao no Folder Totais
Local aHeader    	 	:= {}											//Array que guarda os nomes dos campos que aparecerao nos Folders Conciliadas, Conc. Parcialmente e Não Conciliadas
Local aHeadIndic 		:= {}											//Array que guarda os nomes dos campos que aparecerao no Rodape Conciliados Parcialmente
Local aHeadMan			:= {}											//Array que guarda os nomes dos campos que aparecerao no Folder Conc. Manualmente
Local aHeadSE1			:= {}											//Array que guarda os campos padroes da tabela SE1
Local aColsAux			:= {}											//Array auxiliar que guarda os valores padroes
Local aConc				:= {}											//Array que contem todos os registros que estao disponiveis no Folder Conciliar
Local aConcPar			:= {}											//Array que contem todos os registros que estao disponiveis no Folder Conc. Parcialmente
Local aConcMan			:= {}											//Array que contem todos os registros que estao disponiveis no Folder Conc. Manualmente
Local aNaoConc			:= {}											//Array que contem todos os registros que estao disponiveis no Folder Nao Conciliadas
Local aTitulos			:= {}											//Array que contem todos os titulos que se assemelham aos registros do Folder Nao Conciliadas
Local aTotais			:= {}											//Array que contem todos os registros que estao disponiveis no Folder Totais
Local aFolder			:= {}											//Nome dos Folders
Local aIndic			:= {}											//Array que armazena os itens parecidos para Conciliacao Parcial
Local oSelec			:= LoadBitmap(GetResources(), "BR_VERDE"	)	//Objeto de tela para mostrar como marcado um registro
Local oNSelec			:= LoadBitmap(GetResources(), "BR_BRANCO"	)	//Objeto de tela para mostrar como desmarcado um registro
Local oRedSelec			:= LoadBitmap(GetResources(), "BR_VERMELHO"	)	//Objeto de tela para mostrar como desmarcado um registro
Local oAmaSelec			:= LoadBitmap(GetResources(), "BR_AMARELO"	)	//Objeto de tela para mostrar como Divergente um registro
Local oBlcSelec			:= LoadBitmap(GetResources(), "BR_PRETO"	)	//Objeto de tela para mostrar registro com BANCO/CONTA bloqueado
Local oConc				:= Nil											//Objeto da funcao TWBrowse usado no Folder Conciliar
Local oConcPar			:= Nil											//Objeto da funcao TWBrowse usado no Folder Conc. Parcialmente
Local oConcMan			:= Nil											//Objeto da funcao TWBrowse usado no Folder Conc. Manualmente
Local oNaoConc			:= Nil											//Objeto da funcao TWBrowse usado no Folder Nao Conciliadas (Registros a serem conciliados)
Local oTitulos			:= Nil											//Objeto da funcao TWBrowse usado no Folder Nao Conciliadas (Registros do Contas a Receber)
Local oIndic			:= Nil											//Objeto da funcao TWBrowse usado no Folder Nao Conciliados
Local oTotais			:= Nil											//Objeto da funcao TWBrowse usado no Folder Totais
Local oDlg				:= Nil											//Objeto da tela principal
Local oFolder			:= Nil											//Objeto que cria os Folders
Local lRet				:= .T.		 									//Variavel para tratamento dos retornos de funcoes
Local cPerg				:= "FINA910A"									//Grupo de Perguntas para filtro de informacoes para a Tela de Conciliacao do SITEF
Local aCampos			:= {}
Local bEncCan			:= {|| Iif( MsgNoYes( 'Deseja sair da conciliação?' ) ,oDlg:End(),.F.) }
Local aChave			:= {}
Local lWhenConc			:= .T.	

Private lMsErroAuto		:= .F.											//Variavel logica de retorno do MsExecAuto
Private nRandThread 	:= 0

//Inicializa o log de processamento
ProcLogIni( aButtons )
    
//Apresenta a tela de parametros para o usuario para delimitar
//os dados que serao apresentados em tela
If !Pergunte(cPerg,.T.)
    Return
EndIf

//Verifica o compartilhamento das tabelas SE1 e MEP
If AliasInDic("MEP") .and. (xFilial("SE1") <> xFilial("MEP"))
    MsgStop(STR0114)    //"Para utilizar o Conciliador SiTEF múltiplos cartões, faz-se necessário que as tabelas SE1 e MEP possuam mesma forma de compartilhamento."
    Return .F.
EndIf

//Atualiza o log de processamento
ProcLogAtu(STR0137)

A910aIniVar()

ProcLogAtu(STR0138,STR0139)
AADD(aCampos, {"SOURCE","C",10,0})
AADD(aCampos, { "RECNO","C",10,0})

AADD(aChave, "SOURCE")
AADD(aChave, "RECNO")

CreateTMP(aCampos,"TMP",aChave)

ProcLogAtu(STR0138,STR0140)

//Montagem do Header dos Folders Conciliadas, Conciliadas Parcialmente, Conciliadas Manualmente, Nao Conciliadas
aFolder		:= {STR0001,STR0002,STR0003,STR0004,STR0005}							 				//"Conciliadas"	### "Conc. Parcialmente"	### "Conc. Manualmente"	### "Nao Conciliadas"	### "Totais"
aHeadTot	:= {STR0006,STR0007,STR0008,STR0009,STR0010,STR0011,STR0012,STR0013,STR0014,STR0015}	//"  Data Credito"### "  Conciliados"			### "  Qtd.Conciliados"	### "  Conc. Parc."		### " Qtd.Conc.Parc."	### "  Conc.Man."	### " Qtd.Conc.Man."	### "  Nao Conc."	### " Qtd.Nao Conc." ###	"  Total Geral"
	
aHeader		:= { "", STR0016, STR0017, STR0018, STR0019, STR0020, STR0021, STR0022,;				//"Cod Estab"		### "Nome do Estab"	### "Adminis"		### "Prefixo"		### "Titulo"			### "Tipo"			### "Nro Parc"
				STR0023, STR0024, STR0025, STR0026, STR0027, STR0028, STR0029, STR0080,;			//"Nro Comp"		### "DT Emissao"	### "DT Credito"	### "Valor"			### "Valor Sitef"		### "NSU"			### "Parc Sitef"	### "DocTef E1"
				STR0081, STR0082, STR0079, STR0083, STR0084, STR0085, STR0086}						//"NSU E1"			### "Dt Crédito E1"	### "Bco/Ag/Conta"	### "Status Conta"	### "Origem Trans"		### "RECNO SE1"		### "RECNO FIF"

aHeadIndic	:= { STR0030,STR0031,STR0032,STR0033,STR0034,STR0035,STR0036,STR0029,;					//"Vl Protheus" 	### "Vl Sitef"		### "NSU Protheus"	### "NSU Sitef"		### "Emissão Protheus"	### "Emissão Sitef"	### "Parc Protheus"	### "Parc Sitef"
				STR0019,STR0020,STR0021}															//"Prefixo"		### "Titulo"		### "Tipo"
	
aHeadSE1	:= { "" , STR0024, STR0037, STR0030, STR0032, STR0038, STR0019, STR0020,;				//"DT Emissao"	### "Vcto Protheus"	### "Vl Protheus"	### "NSU Protheus"	### "Comp Protheus"		### "Prefixo"		### "Titulo"
				STR0036, STR0021, STR0018, STR0029, STR0039, STR0087, STR0088}						//"Parc Protheus"	### "Tipo"				### "Adminis"		### "Parc Sitef"    ### "Loja"			   ### "Filial"			### "RECNO"

aHeadMan   := aClone(aHeader)
	
aColsAux   := {{	"",;				//1-Status oNSelec
					"", ;				//2-Codigo do Estabelecimento Sitef
					"", ;				//3-Codigo da Loja Sitef
					"", ;				//4-Codigo do Cliente (Administradora)
					"", ;				//5-Prefixo do titulo Protheus
					"", ;				//6-Numero do titulo Protheus
					"", ;				//7-Tipo do titulo Protheus
					"", ;				//8-Numero da parcela Protheus
					"", ;				//9-Numero do Comprovante Sitef
					cTod("  /  /  "),;//10-Data da Venda Sitef
					cTod("  /  /  "),;//11-Data de Credito Sitef
					0,  ;				//12-Valor do titulo Protheus
					0,  ;				//13-Valor liquido Sitef
					"", ;				//14-Numero NSU Sitef
					"", ;				//15-Numero da parcela Sitef
					"", ;				//16-Documento TEF Protheus
					"", ;				//17-NSU Sitef Protheus
					cTod("  /  /  "),;//18-Vencimento real do titulo
					"", ;				//19-banco/agencia/conta
					"", ;				//20-Informação de conta não cadastrada ou cadastrada
					"", ;				//21 - (0,2 ou 3 - Transação Sitef),(1 ou 4 - Outros/POS)
					0,  ;				//22 - RECNO do SE1
					0,  ;				//23 - RECNO do FIF
					"", ;				//24 - Agencia
					"", ;				//25 - Conta
					"", ;				//26 - Banco
					"" }}				//27 - Codigo da Loja

dDataCredI		:= MV_PAR03
dDataCredF		:= If(Empty(MV_PAR04), MV_PAR03, MV_PAR04)
cConcilia		:= MV_PAR07
nQtdDias		:= MV_PAR09
cAdmFinanIni	:= MV_PAR11
cAdmFinanFim	:= MV_PAR12
lUseFIFDtCred	:= ( MV_PAR13 == 2 ) // "Credito SITEF"
		
If Empty(MV_PAR10)
	MsgInfo(STR0076)
	nMargem := 0
Else
	nMargem = MV_PAR10
EndIf
	
//Atualiza os dados de itens de acordo com os filtros
//mostrados inicialmente, onde caso nao exista dados,
//o retorno será Falso e sai da rotina                   
ProcLogAtu("MENSAGEM","INI -> Filtrando os Registros")
LjMsgRun(	STR0041,,{||lRet := A910AtuDados( @aConc, @aConcPar, @aNaoConc, @aConcMan,@aIndic, oNSelec, oRedSelec)}) //"Filtrando os Registros..."

If !lRet
	Return()
EndIf

//Atualiza o array totalizador
LjMsgRun(STR0042,,{|| A910Total( aConc, aConcPar, aNaoConc, aConcMan, @aTotais, aHeader, aHeadMan)}) //"Gerando os totalizadores..."

ProcLogAtu(STR0138,STR0141)

//Verifica se existem informacoes para cada um dos arrays
If Len(aConc) == 0
	aColsAux[1][1] := oSelec	 // BR_VERDE
	aConc := aClone(aColsAux)
EndIf
	
If Len(aConcPar) == 0
	aColsAux[1][1] := oSelec	 // BR_VERDE
	aConcPar := aClone(aColsAux)
EndIf
	
If Len(aConcMan) == 0
	aColsAux[1][1] := oNSelec	 // BR_BRANCO
	aConcMan := aClone(aColsAux)
EndIf
	
If Len(aNaoConc) == 0
	aColsAux[1][1] := oNSelec	 // BR_BRANCO
	aNaoConc := aClone(aColsAux)
EndIf
	
DEFINE MSDIALOG oDlg TITLE STR0043 FROM FA910ARES(170),FA910ARES(220) TO FA910ARES(665),FA910ARES(977) PIXEL //"Conciliador SITEF"
	
//Adiciona as barras dos botões
DEFINE BUTTONBAR oBaroDlg SIZE 10,10 3D TOP OF oDlg

oButtTree   := TBtnBmp():NewBar( BMPSAIR,BMPSAIR,,,,bEncCan,.T.,oBaroDlg,,,STR0142 )
oButtTree:cTitle := STR0142  
oButtTree:Align := CONTROL_ALIGN_RIGHT 

oButtTree   := TBtnBmp():NewBar( BMPVISUAL,BMPVISUAL,,,,{|| ProcLogView()  },.T.,oBaroDlg,,,STR0143 )
oButtTree:cTitle := STR0143
oButtTree:Align := CONTROL_ALIGN_RIGHT 

// Cria as Folders do Sistema
oFolder	:= TFolder():New( FA910ARES(012), FA910ARES(002), aFolder,{},oDlg,,,,.T.,.F., FA910ARES(386), FA910ARES(230), )
oFolder:Align := CONTROL_ALIGN_ALLCLIENT 
	
//Tratamento do Folder -> Totais
oTotais := TWBrowse():New( FA910ARES(000),FA910ARES(000),FA910ARES(000),FA910ARES(000),,aHeadTot,,oFolder:aDialogs[5],,,,,,,,,,,,,,,,,,, )
oTotais:Align := CONTROL_ALIGN_ALLCLIENT
oTotais:SetArray(aTotais)
oTotais:bLine := {||aEval( aTotais[oTotais:nAt],{|z,w|aTotais[oTotais:nAt,w]})}
oTotais:bHeaderClick := {|x,y,z|A910SelReg(@aTotais,@oTotais,oSelec,oNSelec,y,,.F.)}
	
	//Tratamento do Folder -> Conciliadas
oConc := TWBrowse():New( FA910ARES(000), FA910ARES(000), FA910ARES(380), FA910ARES(200),,aHeader,,oFolder:aDialogs[1],,,,,,,,,,,,,,,,,,, )
oConc:SetArray(aConc)
oConc:bLine :=	{||{	aConc[oConc:nAt,01],aConc[oConc:nAt,02],;
							aConc[oConc:nAt,03],aConc[oConc:nAt,04],aConc[oConc:nAt,05],aConc[oConc:nAt,06],aConc[oConc:nAt,07],;
							aConc[oConc:nAt,08],aConc[oConc:nAt,09],aConc[oConc:nAt,10],aConc[oConc:nAt,11],;
							aConc[oConc:nAt,12],aConc[oConc:nAt,13],aConc[oConc:nAt,14],aConc[oConc:nAt,15],;
							aConc[oConc:nAt,16],aConc[oConc:nAt,17],aConc[oConc:nAt,18],aConc[oConc:nAt,19],;
							aConc[oConc:nAt,20],Iif(aConc[oConc:nAt,21] == '1' .OR. aConc[oConc:nAt,21] == '4',STR0089,STR0090),;	//"OUTROS"	### "SITEF"
							aConc[oConc:nAt,22],aConc[oConc:nAt,23]}}
							
oConc:bHeaderClick := {|x,y,z|A910SelReg(@aConc,@oConc,oSelec,oNSelec,y)}
	
//Verifica se existem informacoes Conciliadas
If aConc[1][2] <> ""
	oConc:bLDblClick := {||A910SelReg(@aConc,@oConc,oSelec,oNSelec,1,oConc:nAt)}
EndIf
	
@ FA910ARES(205),FA910ARES(002) Button STR0044 Size FA910ARES(073),FA910ARES(012) Action A910Efetiva(@aConc, @oConc, oRedSelec, oAmaSelec,,,, @aTotais, @oTotais, 1,,oDlg) PIXEL OF oFolder:aDialogs[1]		//"&Efetiva Conciliação"
	
//Tratamento do Folder -> Conciliadas Parcialmente
oConcPar := TWBrowse():New( FA910ARES(000), FA910ARES(000), FA910ARES(380), FA910ARES(140),,aHeader,,oFolder:aDialogs[2],,,,,,,,,,,,,,,,,,, )
oConcPar:SetArray(aConcPar)
oConcPar:bLine :=	{||{	aConcPar[oConcPar:nAt,01],aConcPar[oConcPar:nAt,02],;
							aConcPar[oConcPar:nAt,03],aConcPar[oConcPar:nAt,04], aConcPar[oConcPar:nAt,05],aConcPar[oConcPar:nAt,06],aConcPar[oConcPar:nAt,07],;
							aConcPar[oConcPar:nAt,08],aConcPar[oConcPar:nAt,09],aConcPar[oConcPar:nAt,10],aConcPar[oConcPar:nAt,11],;
							aConcPar[oConcPar:nAt,12],aConcPar[oConcPar:nAt,13],aConcPar[oConcPar:nAt,14],aConcPar[oConcPar:nAt,15],;
							aConcPar[oConcPar:nAt,16],aConcPar[oConcPar:nAt,17],aConcPar[oConcPar:nAt,18],aConcPar[oConcPar:nAt,19],;
							aConcPar[oConcPar:nAt,20],Iif(aConcPar[oConcPar:nAt,21] == '1' .OR. aConcPar[oConcPar:nAt,21] == '4',STR0089,STR0090),;	//"OUTROS"	### "SITEF"
							aConcPar[oConcPar:nAt,22],aConcPar[oConcPar:nAt,23]}}

oConcPar:bHeaderClick := {|x,y,z|A910SelReg(@aConcPar,@oConcPar,oSelec,oNSelec,y)}
	
//Verifica se existem informacoes Conciliadas Parcialmente
If aConcPar[1][2] <> ""
	oConcPar:bLDblClick := {||A910SelReg(@aConcPar,@oConcPar,oSelec,oNSelec,1,oConcPar:nAt)}
EndIf
oConcPar:bChange := {||A910AtuDiv(aConcPar,@aIndic,oConcPar:nAt,oIndic)}

@ C(145),C(300) Button STR0135 Size C(073),C(012) Action Processa({||Fina910DX(aConcPar, aIndic, aHeader, aHeadIndic, 1)},STR0047) PIXEL OF oFolder:aDialogs[2] 	//"&Nao Conc Excel"###"Processando ..."
	
//Tratamento Divergencias
oIndic := TWBrowse():New(C(012),C(000),C(380),C(040),,aHeadIndic,,oFolder:aDialogs[2],,,,,,,,,,,,,,,,,,,)
oIndic:SetArray(aIndic)
oIndic:bLine := {||aEval(aIndic[oIndic:nAt],{|z,w| aIndic[oIndic:nAt,w]})}
	
@ C(205),C(002) Button STR0044 Size C(073),C(012) Action A910Efetiva(@aConcPar, @oConcPar,oRedSelec, oAmaSelec,,,, @aTotais, @oTotais, 2,,oDlg) PIXEL OF oFolder:aDialogs[2]		//"&Efetiva Conciliação"

@ C(205),C(300) Button STR0136 Size C(073),C(012) Action Processa({||Fina910DX(aConcPar, aIndic, aHeader, aHeadIndic, 2)},STR0047) PIXEL OF oFolder:aDialogs[2] 	//"&Nao Conc Excel"###"Processando ..."
	
//Tratamento do Folder -> Nao Conciliadas
oNaoConc := TWBrowse():New(C(000),C(000),C(380),C(090),,aHeader,,oFolder:aDialogs[4],,,,,,,,,,,,,,,,,,,)

oNaoConc:SetArray(aNaoConc)
oNaoConc:bLine :=	{||{	aNaoConc[oNaoConc:nAt,01],aNaoConc[oNaoConc:nAt,02],;
							aNaoConc[oNaoConc:nAt,03],aNaoConc[oNaoConc:nAt,04], aNaoConc[oNaoConc:nAt,05],aNaoConc[oNaoConc:nAt,06],aNaoConc[oNaoConc:nAt,07],;
							aNaoConc[oNaoConc:nAt,08],aNaoConc[oNaoConc:nAt,09],aNaoConc[oNaoConc:nAt,10],aNaoConc[oNaoConc:nAt,11],;
							aNaoConc[oNaoConc:nAt,12],aNaoConc[oNaoConc:nAt,13],aNaoConc[oNaoConc:nAt,14],aNaoConc[oNaoConc:nAt,15],;
							aNaoConc[oNaoConc:nAt,16],aNaoConc[oNaoConc:nAt,17],aNaoConc[oNaoConc:nAt,18],aNaoConc[oNaoConc:nAt,19],;
							aNaoConc[oNaoConc:nAt,20],Iif(aNaoConc[oNaoConc:nAt,21] == '1' .OR. aNaoConc[oNaoConc:nAt,21] == '4',STR0089,STR0090),;	//"OUTROS"	### "SITEF"
							aNaoConc[oNaoConc:nAt,22],aNaoConc[oNaoConc:nAt,23]}}
						
oNaoConc:bHeaderClick := {|x,y,z|A910SelReg(@aNaoConc,@oNaoConc,oSelec,oNSelec,y,,.F.)}

//"Selecionar item correspondente no Rodape'"
oNaoConc:bLDblClick	  := {||MsgInfo(STR0045)}
	
//tratamento Rodape Nao Conciliadas
oTitulos := TWBrowse():New(C(008),C(000),C(380),C(090),,aHeadSE1,,oFolder:aDialogs[4],,,,,,,,,,,,,,,,,,,)
	
LjMsgRun(STR0091,,{||A910Titulos( aNaoConc, oNaoConc:nAt, oSelec, @aTitulos, oTitulos, oNSelec, aConc, aConcPar, @lWhenConc )})			//"Carregando os Títulos..."
		
	//Verifica se existem informacoes Nao Conciliadas
If aTitulos[1][5] <> ""
	oTitulos:bLDblClick	:= {||A910SelReg(@aTitulos,@oTitulos,oSelec,oNSelec,1,oTitulos:nAt,.T.,@aNaoConc,oNaoConc:nAt,oNaoConc)}
EndIf
	
@ C(095),C(300) Button STR0046 Size C(073),C(012) Action Processa({||Fina910D(aNaoConc, aTitulos, aHeader, aHeadSE1, 1)},STR0047) PIXEL OF oFolder:aDialogs[4] 	//"&Nao Conc Excel"###"Processando ..."
	
@ C(205),C(002) Button STR0044 Size C(073),C(012) Action A910Efetiva(	@aNaoConc,	@oNaoConc,	oRedSelec,	oAmaSelec,;												//"&Efetiva Conciliação"
																				aTitulos,	@aConcMan,	oConcMan,	@aTotais,;
																				@oTotais, 	3,			@oTitulos,	oDlg) PIXEL OF oFolder:aDialogs[4] WHEN lWhenConc
	
@ C(205),C(300) Button STR0048 Size C(073),C(012) Action Processa({||Fina910D(aNaoConc, aTitulos, aHeader, aHeadSE1, 2)},STR0047) PIXEL OF oFolder:aDialogs[4] 	//"&Titulos Excel"###"Processando ..."
	
//Tratamento do Folder -> Conciliadas Manualmente
oConcMan := TWBrowse():New(C(000),C(000),C(000),C(000),,aHeader,,oFolder:aDialogs[3],,,,,,,,,,,,,,,,,,,)
oConcMan:Align := CONTROL_ALIGN_ALLCLIENT
oConcMan:SetArray(aConcMan)
oConcMan:bLine     := {|| A910Browse(aConcMan[oConcMan:nAt])}
	
oConc:Refresh()
oConcPar:Refresh()
oNaoConc:Refresh()
oTitulos:Refresh()
 
ACTIVATE MSDIALOG oDlg CENTERED //ON INIT Eval( bInitDlg )
                            
A910CLOSEAREA("TMP")

aConc		:= aSize(aConc,0)
aConcPar	:= aSize(aConcPar,0)
aNaoConc	:= aSize(aNaoConc,0)
aConcMan	:= aSize(aConcMan,0)
aIndic		:= aSize(aIndic,0)
	
aConc		:= {}
aConcPar	:= {}
aNaoConc	:= {}
aConcMan	:= {}
aIndic		:= {}
	
//Atualiza o log de processamento
ProcLogAtu("FIM")

Return(.T.)

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910AtuDados
Rotina que retorna os dados de conciliacao de acordo com o vinculo com o 
contas a receber                            

@type Function
@author Rafael Rosa da Silva
@since 05/08/2009
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910AtuDados( aConc, aConcPar, aNaoConc, aConcMan, aIndic, oNSelec, oRedSelec ) 
Local cQry			:= ""						//Instrucao de query no banco
Local cAliasSitef	:= GetNextAlias()         	//Variavel que recebe o proximo Alias disponivel
Local cSubstring	:= ""						//Variavel para tratar a comando "SUBSTRING" no banco de dados
Local cValConta		:= ""						//Informacao de conta nao cadastrada ou cadastrada
Local cFilSitef		:= ""						//Filial informada no Sitef
Local cIdioma		:= ""						//Verifica qual idioma esta' em uso (Portugues, Espanhol ou Ingles)
	
Local aColsAux		:= {}						//Array auxiliar para carregar arrays de trabalho
Local aArea			:= GetArea()				//Array que armazena a ultima area utilizada
	
Local lRet			:= .T.						//Retorno da funcao
Local lExclusivo	:= !Empty(xFilial("SE1"))	//Verifica se SE1 esta' compartilhada ou exclusiva
Local lExclusFIF	:= !Empty(xFilial("FIF"))	//Verifica se FIF esta' compartilhada ou exclusiva
Local lExclusMEP	:= !Empty(xFilial("MEP"))
Local aDados		:= {}
Local cMSFIL		:= ""
Local cCodBco		:= ""
Local cCodAge		:= ""
Local cNumCC		:= ""
Local lUsaMep		:= SuperGetMv("MV_USAMEP",.T.,.F.)
Local lLJGERTX		:= SuperGetMv( "MV_LJGERTX" , .T. , .F. )
Local lMsgTef		:= .T.	

//Zero as variaveis antes de atualizar
aConc		:= {}
aConcPar	:= {}
aNaoConc	:= {}
aConcMan	:= {}
aIndic		:= {}
	       
If ( AllTrim( Upper( TcGetDb() ) ) $ "ORACLE_INFORMIX" )
	cSubstring := "SUBSTR"
ElseIf ( AllTrim( Upper( TcGetDb() ) ) $ "DB2|DB2/400")
	cSubstring := "SUBSTR"
Else
	cSubstring := "SUBSTRING"
EndIf

If __lDefTop == Nil
	__lDefTop := FindFunction("IFDEFTOPCTB") .And. IfDefTopCTB() 
EndIf
	
If __lDefTop
    If !lMEP .or. !lUsaMep   //Não Existe a tabela MEP ou não usa.
        cQry := "SELECT FIF.FIF_CODEST, FIF.FIF_CODLOJ, SE1.E1_CLIENTE, FIF.FIF_NUCOMP, FIF.FIF_DTTEF, SE1.E1_VALOR,SE1.E1_SALDO, "
        cQry += "FIF.FIF_VLLIQ, FIF.FIF_NSUTEF, SE1.E1_PARCELA, FIF.FIF_PARCEL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_TIPO, SE1.E1_MSFIL,SE1.E1_FILORIG, "
        cQry += "FIF.FIF_DTCRED, SE1.E1_DOCTEF, E1_NSUTEF, SE1.E1_VENCREA, E1_EMISSAO,FIF.FIF_STATUS, FIF.FIF_PREFIX, FIF.FIF_NUM, "
		cQry += "FIF.FIF_CODRED ,FIF.FIF_PARC, FIF.FIF_TIPO, FIF.R_E_C_N_O_ RECNO_FIF,FIF_PARALF, FIF.FIF_CODBCO, FIF.FIF_CODAGE, FIF.FIF_NUMCC, FIF.FIF_CAPTUR, SE1.R_E_C_N_O_ RECNO_SE1, SE1.E1_LOJA, FIF.FIF_VLBRUT "
	
        cQry += ", '"+ Space(nTamParc) +"' AS MEP_PARTEF "
        cQry += "FROM " + AllTrim(RetSqlName("FIF")) + " FIF "
        cQry += "LEFT JOIN " + RetSqlName("SE1") + " SE1 "
        cQry += "ON ( SE1.E1_PARCELA = FIF.FIF_PARCEL OR SE1.E1_PARCELA = FIF_PARALF ) "
		
        cQry += "AND FIF.FIF_DTTEF = SE1.E1_EMISSAO "

        If !__lProcDocTEF
            cQry += "AND SE1.E1_NSUTEF = FIF.FIF_NSUTEF "
        ElseIf __lDocTef
            cQry += "AND SE1.E1_DOCTEF = FIF.FIF_DOCTEF "
        Endif

        cQry += "AND SE1.E1_SALDO > 0 "

        If MV_PAR08 == 1
            cQry += "AND SE1.E1_TIPO = 'CD' "
        ElseIf	MV_PAR08 == 2
            cQry += "AND SE1.E1_TIPO = 'CC' "
        Else
            cQry += "AND SE1.E1_TIPO IN ('CD','CC') "
        EndIf
			
        cQry += "AND SE1.E1_MSFIL = FIF.FIF_CODFIL "
			
        If lExclusivo
            cQry += "AND SE1.E1_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
        Else
            cQry += "AND SE1.E1_MSFIL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
        EndIf
			
        cQry += "AND SE1.D_E_L_E_T_ = ' ' "
			
        If lExclusFIF
            cQry += "WHERE FIF.FIF_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
        Else
            cQry += "WHERE FIF.FIF_CODFIL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
        EndIf
	
        cQry += "AND FIF.FIF_DTCRED BETWEEN '" + dTos(dDataCredI) + "' AND '" + dTos(dDataCredF) + "'"
	
        If !__lProcDocTEF
            cQry += "AND FIF.FIF_NSUTEF BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "
        ElseIf __lDocTef
            cQry += "AND FIF.FIF_DOCTEF BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "
        Endif

        cQry += "AND FIF.FIF_STATUS IN ('1','3','4','6') "
			
        If !Empty(cAdmFinanIni)
            cQry += "AND FIF.FIF_CODRED>='" + cAdmFinanIni + "' "
        EndIf
			
        If !Empty(cAdmFinanIni) .AND. !Empty(cAdmFinanFim)
            cQry += "AND FIF.FIF_CODRED<='" + cAdmFinanFim + "' "
        EndIf
			
        If MV_PAR08 == 1
            cQry += "AND FIF.FIF_TPPROD IN ('D','V') "
        ElseiF	MV_PAR08 == 2
            cQry += "AND FIF.FIF_TPPROD='C' "
        Else
            cQry += "AND FIF.FIF_TPPROD IN ('D','V','C') "
        EndIf
			
        cQry += "AND FIF.D_E_L_E_T_=' ' "
        cQry += "ORDER BY RECNO_SE1"
    Else //Caso exista a tabela MEP, rodo a seguinte query

        cQry := "SELECT FIF.FIF_CODEST,FIF.FIF_CODLOJ,FIF.FIF_NUCOMP,FIF.FIF_DTTEF,FIF.FIF_VLLIQ,FIF.FIF_NSUTEF,"
        cQry += "FIF.FIF_PARCEL,FIF.FIF_DTCRED,FIF.FIF_STATUS,FIF.FIF_PREFIX,FIF.FIF_NUM,FIF.FIF_CODRED,FIF.FIF_PARC,"
        cQry += "FIF.FIF_TIPO,FIF.FIF_PARALF,FIF.FIF_CODBCO,FIF.FIF_CODAGE,FIF.FIF_NUMCC,FIF.FIF_CAPTUR,FIF.R_E_C_N_O_ RECNO_FIF,"
        cQry += "SE1.E1_PREFIXO,SE1.E1_NUM,SE1.E1_PARCELA,SE1.E1_TIPO,SE1.E1_CLIENTE,SE1.E1_LOJA,SE1.E1_VALOR,SE1.E1_SALDO,"
        cQry += "SE1.E1_EMISSAO,SE1.E1_VENCREA,SE1.E1_DOCTEF,SE1.E1_NSUTEF,SE1.E1_MSFIL,SE1.E1_FILORIG,SE1.R_E_C_N_O_ RECNO_SE1,MEP.MEP_PARTEF, FIF.FIF_VLBRUT "
			
        cQry += " FROM " + RetSqlName("SE1") + " SE1 JOIN " + RetSqlName("FIF") + " FIF ON "
        If lExclusivo .and. lExclusFIF
        	cQry += " SE1.E1_FILIAL = FIF.FIF_FILIAL AND "
        Endif	

        If !__lProcDocTEF
            cQry += " SE1.E1_NSUTEF = FIF.FIF_NSUTEF AND "
        ElseIf __lDocTef
            cQry += " SE1.E1_DOCTEF = FIF.FIF_DOCTEF AND "
        Endif

        cQry += " SE1.E1_EMISSAO = FIF.FIF_DTTEF "
        If lExclusivo .and. lExclusFIF
        	cQry += " AND  SE1.E1_MSFIL = FIF.FIF_CODFIL "
		 Endif
			
        cQry += " JOIN " + RetSqlName("MEP") + " MEP ON "
        cQry += " SE1.E1_FILIAL = MEP.MEP_FILIAL AND "
        cQry += " SE1.E1_PREFIXO = MEP.MEP_PREFIX AND "
        cQry += " SE1.E1_NUM = MEP.MEP_NUM AND "
        cQry += " SE1.E1_PARCELA = MEP.MEP_PARCEL AND "
        cQry += " SE1.E1_TIPO = MEP.MEP_TIPO AND "
        cQry += " SE1.E1_MSFIL = MEP.MEP_MSFIL "
			
        cQry += " WHERE
        If !lExclusFif
            cQry += " FIF.FIF_FILIAL = '' AND "
        EndIf
			
        If !lExclusivo
            cQry += " SE1.E1_FILIAL = '' AND "
        EndIf

        If MV_PAR08 == 1
            cQry += " SE1.E1_TIPO = 'CD' AND "
        ElseIf	MV_PAR08 == 2
            cQry += " SE1.E1_TIPO = 'CC' AND "
        Else
            cQry += " SE1.E1_TIPO IN ('CD','CC') AND "
        EndIf

        cQry += " SE1.E1_SALDO > 0 AND "
			
        If lExclusivo
            cQry += " SE1.E1_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
        Else
            cQry += " SE1.E1_MSFIL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
        EndIf
			
        cQry += " SE1.D_E_L_E_T_ = ' ' AND "
			
        If lExclusMEP
            cQry += " MEP.MEP_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
            cQry += " MEP.MEP_FILIAL = FIF.FIF_CODFIL AND "
        Else
            cQry += " MEP.MEP_FILIAL = '  ' AND "
        EndIf
			
        If lExclusFIF
            cQry += " FIF.FIF_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
        Else
            cQry += " FIF.FIF_CODFIL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
        EndIf

        cQry += " FIF.FIF_PARCEL = MEP.MEP_PARTEF AND "
        cQry += " FIF.FIF_DTCRED BETWEEN '" + dTos(dDataCredI) + "' AND '" + dTos(dDataCredF) + "' AND "
        
        If !__lProcDocTEF
            cQry += " FIF.FIF_NSUTEF BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "
        ElseIf __lDocTef
            cQry += " FIF.FIF_DOCTEF BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "
        Endif
        
        cQry += " FIF.FIF_STATUS IN ('1','3','4','6') AND
			
        If !Empty(cAdmFinanIni)
            cQry += " FIF.FIF_CODRED >= '" + cAdmFinanIni + "' AND "
        EndIf
			
        If !Empty(cAdmFinanIni) .AND. !Empty(cAdmFinanFim)
            cQry += " FIF.FIF_CODRED <= '" + cAdmFinanFim + "' AND "
        EndIf
			
        If MV_PAR08 == 1
            cQry += " FIF.FIF_TPPROD IN ('D','V') AND "
        ElseiF	MV_PAR08 == 2
            cQry += " FIF.FIF_TPPROD = 'C' AND "
        Else
            cQry += " FIF.FIF_TPPROD IN ('D','V','C') AND "
        EndIf
		
        cQry += " MEP.D_E_L_E_T_ = ' ' AND "
        cQry += " FIF.D_E_L_E_T_ = ' ' "
			
        cQry += " UNION ALL "
			
        cQry += "SELECT  FIF.FIF_CODEST,FIF.FIF_CODLOJ,FIF.FIF_NUCOMP,FIF.FIF_DTTEF,FIF.FIF_VLLIQ,FIF.FIF_NSUTEF,FIF.FIF_PARCEL,
        cQry += "FIF.FIF_DTCRED,FIF.FIF_STATUS,FIF.FIF_PREFIX,FIF.FIF_NUM,FIF.FIF_CODRED,FIF.FIF_PARC,FIF.FIF_TIPO,FIF.FIF_PARALF,"
        cQry += "FIF.FIF_CODBCO,FIF.FIF_CODAGE,FIF.FIF_NUMCC,FIF.FIF_CAPTUR,FIF.R_E_C_N_O_ RECNO_FIF,'' E1_PREFIXO,'' E1_NUM,"
        cQry += "'' E1_PARCELA,'' E1_TIPO,'' E1_CLIENTE,'' E1_LOJA,0 E1_VALOR,0 E1_SALDO,'' E1_EMISSAO,'' E1_VENCREA,'' E1_DOCTEF,"
        cQry += "'' E1_NSUTEF,'' E1_FILORIG,'' E1_MSFIL,0 RECNO_SE1,'' MEP_PARTEF, FIF.FIF_VLBRUT "
			
        cQry += " FROM " + RetSqlName("FIF") + " FIF WHERE "
			
        If !lExclusFif
            cQry += " FIF.FIF_FILIAL = '' AND "
        EndIf
			
        If lExclusFIF
            cQry += " FIF.FIF_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
        Else
            cQry += " FIF.FIF_CODFIL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
        EndIf
		
        cQry += " FIF.FIF_DTCRED BETWEEN '" + dTos(dDataCredI) + "' AND '" + dTos(dDataCredF) + "' AND "

        If !__lProcDocTEF
            cQry += " FIF.FIF_NSUTEF BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "
        ElseIf __lDocTef
            cQry += " FIF.FIF_DOCTEF BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "
        EndIf
        cQry += " FIF.FIF_STATUS IN ('1','3','4','6') AND "
			
        If !Empty(cAdmFinanIni)
            cQry += " FIF.FIF_CODRED >= '" + cAdmFinanIni + "' AND "
        EndIf
			
        If !Empty(cAdmFinanIni) .AND. !Empty(cAdmFinanFim)
            cQry += " FIF.FIF_CODRED <= '" + cAdmFinanFim + "' AND "
        EndIf
			
        If MV_PAR08 == 1
            cQry += " FIF.FIF_TPPROD IN ('D','V') AND "
        ElseiF	MV_PAR08 == 2
            cQry += " FIF.FIF_TPPROD = 'C' AND "
        Else
            cQry += " FIF.FIF_TPPROD IN ('D','V','C') AND "
        EndIf

        cQry += " FIF.R_E_C_N_O_ NOT IN ( "
        cQry += " SELECT AUXFIF.R_E_C_N_O_ "
			
        cQry += " FROM " + RetSqlName("SE1") + " SE1 JOIN " + RetSqlName("FIF") + " AUXFIF ON "
        
        If lExclusivo .and. lExclusFIF
        	cQry += " SE1.E1_FILIAL = AUXFIF.FIF_FILIAL AND "
        Endif	

        If !__lProcDocTEF
            cQry += " SE1.E1_NSUTEF = AUXFIF.FIF_NSUTEF AND "
        ElseIf __lDocTef
            cQry += " SE1.E1_DOCTEF = AUXFIF.FIF_DOCTEF AND "
        Endif

        cQry += " SE1.E1_EMISSAO = AUXFIF.FIF_DTTEF AND "
        cQry += " SE1.E1_MSFIL = AUXFIF.FIF_CODFIL "
			
        cQry += " JOIN " + RetSqlName("MEP") + " MEP ON "
        cQry += " SE1.E1_FILIAL = MEP.MEP_FILIAL AND "
        cQry += " SE1.E1_PREFIXO = MEP.MEP_PREFIX AND "
        cQry += " SE1.E1_NUM = MEP.MEP_NUM AND "
        cQry += " SE1.E1_PARCELA = MEP.MEP_PARCEL AND "
        cQry += " SE1.E1_TIPO = MEP.MEP_TIPO AND "
        cQry += " SE1.E1_MSFIL = MEP.MEP_MSFIL "

        cQry += " WHERE "
        If !lExclusFif
            cQry += " AUXFIF.FIF_FILIAL = '' AND "
        EndIf
			
        If !lExclusivo
            cQry += " SE1.E1_FILIAL = '' AND "
        EndIf

        If MV_PAR08 == 1
            cQry += " SE1.E1_TIPO = 'CD' AND "
        ElseIf	MV_PAR08 == 2
            cQry += " SE1.E1_TIPO = 'CC' AND "
        Else
            cQry += " SE1.E1_TIPO IN ('CD','CC') AND "
        EndIf

        cQry += " SE1.E1_SALDO > 0 AND "
			
        If lExclusivo
            cQry += " SE1.E1_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
        Else
            cQry += " SE1.E1_MSFIL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
        EndIf
			
        cQry += " SE1.D_E_L_E_T_ = ' ' AND "
			
        If lExclusMEP
            cQry += " MEP.MEP_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
            cQry += " MEP.MEP_FILIAL = AUXFIF.FIF_CODFIL AND "
        Else
            cQry += " MEP.MEP_FILIAL = '  ' AND "
        EndIf
			
        If lExclusFIF
            cQry += " AUXFIF.FIF_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
        Else
            cQry += " AUXFIF.FIF_CODFIL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
        EndIf

        cQry += " AUXFIF.FIF_PARCEL = MEP.MEP_PARTEF AND "
        cQry += " AUXFIF.FIF_DTCRED BETWEEN '" + dTos(dDataCredI) + "' AND '" + dTos(dDataCredF) + "' AND "

        If !__lProcDocTEF
            cQry += " AUXFIF.FIF_NSUTEF BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "
        ElseIf __lDocTef
            cQry += " AUXFIF.FIF_DOCTEF BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "
        Endif

        cQry += " AUXFIF.FIF_STATUS IN ('1','3','4','6') AND "
			
        If !Empty(cAdmFinanIni)
            cQry += " AUXFIF.FIF_CODRED >= '" + cAdmFinanIni + "' AND "
        EndIf
			
        If !Empty(cAdmFinanIni) .AND. !Empty(cAdmFinanFim)
            cQry += " AUXFIF.FIF_CODRED <= '" + cAdmFinanFim + "' AND "
        EndIf
			
        If MV_PAR08 == 1
            cQry += " AUXFIF.FIF_TPPROD IN ('D','V') AND "
        ElseiF	MV_PAR08 == 2
            cQry += " AUXFIF.FIF_TPPROD = 'C' AND "
        Else
            cQry += " AUXFIF.FIF_TPPROD IN ('D','V','C') AND "
        EndIf
        cQry += " MEP.D_E_L_E_T_ = ' ' AND "
        cQry += " AUXFIF.D_E_L_E_T_ = ' ' "
        cQry += " ) AND "
        cQry += " FIF.D_E_L_E_T_ = '' "
			
        cQry += " ORDER BY "
        cQry += " RECNO_SE1 "
    EndIf

    cQry := ChangeQuery(cQry)
		
    dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQry),cAliasSitef,.F.,.T.)
				
    DbSelectArea("SX6")
    SX6->(DbSetOrder(1))
                       
    dbSelectArea("SA6")
    SA6->(dbSetOrder(1))

    dbSelectArea("FIF")
    FIF->(dbSetOrder(5))
		
    If !(cAliasSitef)->(Eof())
			
        While !(cAliasSitef)->(Eof())
			//Limpa o array auxiliar
            aColsAux := {}
				// somente verifica novamente na SX6 se MSFil mudar
            If cMSFIL <> (cAliasSitef)->E1_MSFIL
                cFilSitef := ""
                If SX6->(MSSeek( (cAliasSitef)->E1_MSFIL + "MV_EMPTEF" ))
                    cIdioma := Iif(__Language == "PORTUGUESE", "1",Iif(__Language == "SPANISH", "2", "3"))
                    cFilSitef := AllTrim(Iif(cIdioma == "1",SX6->X6_CONTEUD,Iif(cIdioma == "2",SX6->X6_CONTSPA,SX6->X6_CONTENG)))
                    cMSFIL := (cAliasSitef)->E1_MSFIL
                ElseIf lMsgTef
                	lMsgTef:= MsgYesNo(STR0162 + Alltrim((cAliasSitef)->E1_MSFIL) + STR0163) // "Não existe o parâmetro MV_EMPTEF para a Empresa/Filial " ## ". O movimento não será conciliado. Continua exibindo alerta?" 
                EndIf
            EndIf
				
            cValConta := ''

            If lPontoF
                aDados := ExecBlock('FINA910F', .F., .F., {(cAliasSitef)->FIF_CODBCO, (cAliasSitef)->FIF_CODAGE, (cAliasSitef)->FIF_NUMCC})
					
                If !(ValType(aDados) == 'A')
                    cValConta := STR0103      //"CONTA NAO CADASTRADA"
                    lPontoF := .f.
                Else
                    cValConta := STR0104	//"OK"
                EndIf
            Else
                If !Empty((cAliasSitef)->FIF_CODBCO) .And. !Empty((cAliasSitef)->FIF_CODAGE) .And. !Empty((cAliasSitef)->FIF_NUMCC)
                    If !A910VLDBCO(  Right(RTrim((cAliasSitef)->FIF_CODBCO), nTamBanco), Right(RTrim((cAliasSitef)->FIF_CODAGE), nTamAgencia), Right(RTrim(StrTran((cAliasSitef)->FIF_NUMCC,"-","")), nTamCC))
                        cValConta := STR0103     //'CONTA NAO CADASTRADA'
                    Else
                        cValConta := STR0104     //'OK'
                    EndIf
                EndIf
            EndIf
				
            aAdd(aColsAux,'')								//1-Status oNSelec
            aAdd(aColsAux,(cAliasSitef)->FIF_CODEST)		//2-Codigo do Estabelecimento Sitef
            aAdd(aColsAux,(cAliasSitef)->FIF_CODLOJ)		//3-Codigo da Loja Sitef
            aAdd(aColsAux,(cAliasSitef)->E1_CLIENTE)		//4-Codigo do Cliente (Administradora)
            aAdd(aColsAux,(cAliasSitef)->E1_PREFIXO)		//5-Prefixo do titulo Protheus
            aAdd(aColsAux,(cAliasSitef)->E1_NUM)			//6-Numero do titulo Protheus
            aAdd(aColsAux,(cAliasSitef)->E1_TIPO)			//7-Tipo do titulo Protheus
            aAdd(aColsAux,(cAliasSitef)->E1_PARCELA)		//8-Numero da parcela Protheus
            aAdd(aColsAux,(cAliasSitef)->FIF_NUCOMP)		//9-Numero do Comprovante Sitef
            aAdd(aColsAux,Stod((cAliasSitef)->FIF_DTTEF))	//10-Data da Venda Sitef
            aAdd(aColsAux,StoD((cAliasSitef)->FIF_DTCRED))	//11-Data de Credito Sitef
            aAdd(aColsAux,(cAliasSitef)->E1_SALDO)			//12-Valor do titulo Protheus
            If lLJGERTX 
            	aAdd(aColsAux,(cAliasSitef)->FIF_VLBRUT)	//13-Valor Bruto Sitef
            Else
            	aAdd(aColsAux,(cAliasSitef)->FIF_VLLIQ)		//13-Valor liquido Sitef
            EndIf
            aAdd(aColsAux,(cAliasSitef)->FIF_NSUTEF)		//14-Numero NSU Sitef
            aAdd(aColsAux,(cAliasSitef)->FIF_PARCEL)		//15-Numero da parcela Sitef
            aAdd(aColsAux,(cAliasSitef)->E1_DOCTEF)			//16-Documento TEF Protheus
            aAdd(aColsAux,(cAliasSitef)->E1_NSUTEF)			//17-NSU Sitef Protheus
            aAdd(aColsAux,(cAliasSitef)->E1_VENCREA)		//18-Vencimento real do titulo

            If !lPontoF
                aAdd(aColsAux,(cAliasSitef)->FIF_CODBCO +' / '+(cAliasSitef)->FIF_CODAGE+' / '+(cAliasSitef)->FIF_NUMCC)//19-banco/agencia/conta
                cCodBco := RTrim( (cAliasSitef)->FIF_CODBCO )
                cCodAge := RTrim( (cAliasSitef)->FIF_CODAGE )
                cNumCC  := RTrim( (cAliasSitef)->FIF_NUMCC )
            Else
                aAdd(aColsAux,aDados[1] +' / '+aDados[2]+' / '+aDados[3])//19-banco/agencia/conta
                cCodBco := RTrim( aDados[1] )
                cCodAge := RTrim( aDados[2] )
                cNumCC  := RTrim( aDados[3] )
            EndIF

            aAdd(aColsAux,cValConta)       //20-Informação de conta não cadastrada ou cadastrada
            aAdd(aColsAux,(cAliasSitef)->FIF_CAPTUR)       //21 - (0,2 ou 3 - Transação Sitef),(1 ou 4 - Outros/POS)
            aAdd(aColsAux,(cAliasSitef)->RECNO_SE1)        //22 - RECNO do SE1
            aAdd(aColsAux,(cAliasSitef)->RECNO_FIF)        //23 - RECNO do FIF
				
            If !lPontoF
                aAdd(aColsAux, Right(RTrim((cAliasSitef)->FIF_CODAGE), nTamAgencia) )      //24 - Agencia
                aAdd(aColsAux, Right(RTrim((cAliasSitef)->FIF_NUMCC), nTamCC)   )     //25 - Conta
                aAdd(aColsAux, Right(RTrim((cAliasSitef)->FIF_CODBCO), nTamBanco) )      //26 - Banco
            Else
                aAdd(aColsAux, aDados[2] )     //24 - Agencia
                aAdd(aColsAux, aDados[3] )     //25 - Conta
                aAdd(aColsAux, aDados[1] )     //26 - Banco 	aDados
            EndIf
				
            aAdd(aColsAux,(cAliasSitef)->E1_LOJA)          //27 - Codigo da Loja
            aAdd(aColsAux,(cAliasSitef)->E1_FILORIG)		  //28 - FILIAL
				
			//Tratamento para Conciliados Manualmente
            If (cAliasSitef)->FIF_STATUS == '4'
                If A910VLDBCO(cCodBco,cCodAge,cNumCC) .And.; //Valido se a conta está bloqueada, caso esteja (.F.), marco o flag como preto e mudo o status da conta para BLOQUEADA
                    AllTrim(Upper(cValConta)) == "OK"
                    aColsAux[1] := LoadBitmap(GetResources(), "BR_BRANCO") //"BR_BRANCO"
                Else
                    aColsAux[1] := LoadBitmap(GetResources(), "BR_PRETO") //"BR_PRETO"

                    If AllTrim(Upper(cValConta)) == "OK"
                        aColsAux[20] := STR0131
                    EndIf
                EndIf
				
                aColsAux[5] := (cAliasSitef)->FIF_PREFIX //Rastro Prefixo SE1
                aColsAux[6] := (cAliasSitef)->FIF_NUM    //Rastro Num SE1
                aColsAux[8] := (cAliasSitef)->FIF_PARC   //Rastro Parcela SE1
                aColsAux[7] := (cAliasSitef)->FIF_TIPO   //Rastro Tipo SE1
					
                aAdd(aConcMan,aColsAux)
                If RecLock("TMP",.T.)
                    TMP->SOURCE	:= PadR('CONCMAN',10,' ')
                    TMP->RECNO		:= StrZero((cAliasSitef)->RECNO_SE1, 10)
                    TMP->(MSUNLOCK())
                EndIf
					
            Else
				//Tratamento para os Nao Conciliados
                If Empty((cAliasSitef)->E1_NSUTEF)
						
                    aColsAux[22] := 0   //limpa o recno do se1
						
                    If A910VLDBCO(cCodBco,cCodAge,cNumCC) .And.; //Valido se a conta está bloqueada, caso esteja (.F.), marco o flag como preto e mudo o status da conta para BLOQUEADA
                        AllTrim(Upper(cValConta)) == "OK"
                        aColsAux[1] := LoadBitmap(GetResources(), "BR_BRANCO") //"BR_BRANCO"
                    Else
                        aColsAux[1]	 := LoadBitmap(GetResources(), "BR_PRETO") //"BR_PRETO"
                        If AllTrim(Upper(cValConta)) == "OK"
                            aColsAux[20] := STR0131
                        EndIf
                    EndIf

                    aAdd(aNaoConc,aColsAux)
						
				//Tratamento para os Conciliados
                ElseIf (cAliasSitef)->FIF_VLLIQ >= (cAliasSitef)->E1_SALDO - ((cAliasSitef)->E1_SALDO * (nMargem/100))  .AND.;
                        AllTrim((cAliasSitef)->FIF_NSUTEF) ==  AllTrim((cAliasSitef)->E1_NSUTEF)  .AND.; //NSU SITEF
                    AllTrim((cAliasSitef)->FIF_DTTEF)  ==  AllTrim((cAliasSitef)->E1_EMISSAO) .AND.; // Data emissão
                    AllTrim(cFilSitef) == AllTrim((cAliasSitef)->FIF_CODLOJ) .AND.; //Inserido por Carlos Queiroz em 10/02/11
                    ( AllTrim((cAliasSitef)->MEP_PARTEF) == AllTrim((cAliasSitef)->FIF_PARCEL ) .Or. ; // Fabiana 29/06/11 - Incluida a validacao para mep_parctf
                    ( Empty((cAliasSitef)->MEP_PARTEF)  .AND. ( Val((cAliasSitef)->FIF_PARCEL) ==  Val((cAliasSitef)->E1_PARCELA) .OR. ;
                        Val((cAliasSitef)->FIF_PARALF) == Val((cAliasSitef)->E1_PARCELA) ;
                        ) ;
                        );
                        )

					//-------------------------------------------------------------------------------------
					// Existe a possibilidade de existir um registro na FIF com os dados iguais
					// FIF_FILIAL / FIF_DTTEF / FIF_NSUTEF / FIF_PARCEL E FIF_CODLOJ
					// Isto ocorre por causa das transacoes feitas em POS, com isso, teremos
					// dois ou mais registros na FIF com referencia ao mesmo registro da SE1.
					// Neste caso, so iremos conciliar o primeiro que foi encontrado e o outro(s)
					// ira(ao) para a pasta de não conciliados.
					// Procura no array de conciliados o recno do SE1
					//-------------------------------------------------------------------------------------
                    If Empty(aConc) .or. (aConc[Len(aConc)][22] <> aColsAux[22])
						//Valido se a conta está bloqueada, caso esteja (.F.), marco o flag como preto e mudo o status da conta para BLOQUEADA
                        If A910VLDBCO(cCodBco,cCodAge,cNumCC) .And. AllTrim(Upper(cValConta)) == "OK"
                            aColsAux[1] := LoadBitmap(GetResources(), "BR_VERDE") //"BR_BRANCO"
                        Else
                            aColsAux[1]	 := LoadBitmap(GetResources(), "BR_PRETO") //"BR_PRETO"
                            If AllTrim(Upper(cValConta)) == "OK"
                                aColsAux[20] := STR0131
                            EndIf
                        EndIf
						
                        aAdd(aConc,aColsAux)
						
                        If RecLock("TMP",.T.)
                            TMP->SOURCE	:= PadR('CONC',10,' ')
                            TMP->RECNO		:= StrZero((cAliasSitef)->RECNO_SE1, 10)
                            TMP->(MSUNLOCK())
                        EndIf
                    Else
						//Valido se a conta está bloqueada, caso esteja (.F.), marco o flag como preto e mudo o status da conta para BLOQUEADA
                        If A910VLDBCO(cCodBco,cCodAge,cNumCC) .And. AllTrim(Upper(cValConta)) == "OK"
                            aColsAux[1] := LoadBitmap(GetResources(), "BR_BRANCO") //"BR_BRANCO"
                        Else
                            aColsAux[1]	 := LoadBitmap(GetResources(), "BR_PRETO") //"BR_PRETO"
							
                            If AllTrim(Upper(cValConta)) == "OK"
                                aColsAux[20] := STR0131
                            EndIf
                        EndIf
					
                        aAdd(aNaoConc,aColsAux)
                    EndIf
						
					//Tratamento para os Conciliados Parcialmente
                Else
					//Valido se a conta está bloqueada, caso esteja (.F.), marco o flag como preto e mudo o status da conta para BLOQUEADA
                    If A910VLDBCO(cCodBco,cCodAge,cNumCC) .And. AllTrim(Upper(cValConta)) == "OK"
                        aColsAux[1] := LoadBitmap(GetResources(), "BR_BRANCO") //"BR_BRANCO"
                    Else
                        aColsAux[1] := LoadBitmap(GetResources(), "BR_PRETO") //"BR_PRETO"
						
                        If AllTrim(Upper(cValConta)) == "OK"
                            aColsAux[20] := STR0131
                        EndIf
                    EndIf
					
                    	aAdd(aConcPar,aColsAux)  
					
                    If RecLock("TMP",.T.)
                        TMP->SOURCE	:= PadR('CONCPAR',10,' ')
                        TMP->RECNO		:= StrZero((cAliasSitef)->RECNO_SE1, 10)
                        TMP->(MSUNLOCK())
                    EndIf
						
					//Armazena os indicadores para exibir as divergencias (Rodape Conciliados Parcialmente)
                    aAdd(aIndic,{	(cAliasSitef)->E1_SALDO			,;
                        			(cAliasSitef)->FIF_VLLIQ		,;
                        			(cAliasSitef)->E1_NSUTEF		,;
                        			(cAliasSitef)->FIF_NSUTEF		,;
                        			StoD((cAliasSitef)->E1_EMISSAO)	,;
                        			StoD((cAliasSitef)->FIF_DTTEF)	,;
                        			(cAliasSitef)->E1_PARCELA		,;
                        			(cAliasSitef)->FIF_PARCEL		,;
                        			(cAliasSitef)->E1_PREFIXO		,;
                        			(cAliasSitef)->E1_NUM			,;
                        			(cAliasSitef)->E1_TIPO			})
                EndIf
            EndIf
            (cAliasSitef)->(dbSkip())
        EndDo
    EndIf

    (cAliasSitef)->(dbCloseArea())

    RestArea(aArea)
EndIf
		
//Carrega o array de Divergencias
If Len(aIndic) == 0
	aAdd(aIndic,{0,0,"","",cTod("  /  /  "),cTod("  /  /  "),"","","","",""})
EndIf
	
If Len(aConc) == 0 .AND. Len(aConcPar) == 0 .AND. Len(aNaoConc) == 0
	MsgInfo(STR0049) //"Não foram encontradas informacoes com os parametros repassados, favor verificar novamente"
	lRet := .F.
EndIf
	
Return(lRet)

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910Total
Atualiza o array com o valor total dos registros                            

@type Function
@author Rafael Rosa da Silva
@since 05/08/2009
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910Total( aConc, aConcPar, aNaoConc, aConcMan, aTotais, aHeader, aHeadMan )
Local nI   	:= 0						//Variavel para incrementar intervalo selecionado
Local nPos 	:= 0						//Variavel para verificar se existe valor no array aTotais
Local dData	:= CTOD("  /  /    ")

//Percorre o array aConc somando os registros de acordo com a data
For nI := 1 to Len(aConc)
	
	//Verifica se ja existe um registro para a data em questao
	If nPos == 0 .or. dData <> aConc[nI][11]
		dData := aConc[nI][11]
		nPos := aScan(aTotais,{|x| x[1] == aConc[nI][11] })
	EndIf
					
	If nPos == 0
		aAdd(aTotais,{	aConc[nI][11]	,;	//Data de Credito
						aConc[nI][13]	,;	//Valor Total da Coluna Conciliados
						1				,;	//Quantidade de registros da coluna Conciliados
						0				,;	//Valor Total da Coluna Conciliados Parcialmente
						0				,;	//Quantidade de registros da coluna Conciliados Parcialmente
						0				,;	//Valor Total da Coluna Conciliados Manualmente
						0				,;	//Quantidade de registros da coluna Conciliados Manualmente
						0				,;	//Valor Total da Coluna Nao Conciliados
						0				,;	//Quantidade de registros da coluna Nao Conciliados
						0})					//Total Geral
	Else
		aTotais[nPos][TOT_CONC] += aConc[nI][13] //Somatorio Conciliados
		aTotais[nPos][TOT_CONC] := Round(aTotais[nPos][TOT_CONC],2)
		aTotais[nPos][TOT_QTDCONC] += 1
	EndIf
Next nI
	
//Percorre o array aConcPar somando os registros de acordo com a data
dData	:= CTOD("  /  /    ")
nPos 	:= 0

For nI := 1 to Len(aConcPar)
	//Verifica se ja existe um registro para a data em questao
	If nPos == 0 .or. dData <> aConcPar[nI][11]
		dData := aConcPar[nI][11]
		nPos := aScan(aTotais,{|x| x[1] == aConcPar[nI][11] })
	EndIf

	If nPos == 0
		aAdd(aTotais,{	aConcPar[nI][11],;	//Data de Credito
						0				,;	//Valor Total da Coluna Conciliados
						0				,;	//Quantidade de registros da Coluna Conciliados
						aConcPar[nI][13],;	//Valor Total da Coluna Conciliados Parcialmente
						1				,;	//Quantidade de registros da coluna Conciliados Parcialmente
						0				,;	//Valor Total da Coluna Conciliados Manualmente
						0				,;	//Quantidade de registros da coluna Conciliados Manualmente
						0				,;	//Valor Total da Coluna Nao Conciliados
						0				,;	//Quantidade de registros da coluna Nao Conciliados
						0})					//Total Geral
	Else
		aTotais[nPos][TOT_CPAR] += aConcPar[nI][13] //Somatorio Conciliados Parcialmente
		aTotais[nPos][TOT_CPAR] := Round(aTotais[nPos][TOT_CPAR],2)
		aTotais[nPos][TOT_QTDCPAR] += 1
	EndIf
Next nI
		
//Percorre o array aNaoConc somando os registros de acordo com a data
dData	:= CTOD("  /  /    ")
nPos	:= 0

For nI := 1 to Len(aNaoConc)
	//Verifica se ja existe um registro para a data em questao       
	If nPos == 0 .or. dData <> aNaoConc[nI][11]
		dData := aNaoConc[nI][11]
		nPos := aScan(aTotais,{|x| x[1] == aNaoConc[nI][11] })
	EndIf

	If nPos == 0
		aAdd(aTotais,{	aNaoConc[nI][11],;	//Data de Credito
						0				,;	//Valor Total da Coluna Conciliados
						0				,;	//Quantidade de registros da Coluna Conciliados
						0				,;	//Valor Total da Coluna Conciliados Parcialmente
						0				,;	//Quantidade de registros da coluna Conciliados Parcialmente
						0				,;	//Valor Total da Coluna Conciliados Manualmente
						0				,;	//Quantidade de registros da coluna Conciliados Manualmente
						aNaoConc[nI][13],;	//Valor Total da Coluna Nao Conciliados
						1				,;	//Quantidade de registros da coluna Nao Conciliados
						0})					//Total Geral
	Else
		aTotais[nPos][TOT_CNAO] += aNaoConc[nI][13] //Somatorio Nao Conciliados
		aTotais[nPos][TOT_CNAO] := Round(aTotais[nPos][TOT_CNAO],2)
		aTotais[nPos][TOT_QTDCNAO] += 1
	EndIf
Next nI
	
dData	:= CTOD("  /  /    ")
nPos	:= 0

For nI := 1 to Len(aConcMan)
	//Verifica se ja existe um registro para a data em questao
	If nPos == 0 .or. dData <> aConcMan[nI][11]
		dData := aConcMan[nI][11]
		nPos := aScan(aTotais,{|x| x[1] == aConcMan[nI][11]})
	EndIf

	If nPos == 0
		aAdd(aTotais,{	aConcMan[nI][11],;	//Data de Credito
						0				,;	//Valor Total da Coluna Conciliados
						0				,;	//Quantidade de registros da Coluna Conciliados
						0				,;	//Valor Total da Coluna Conciliados Parcialmente
						0				,;	//Quantidade de registros da coluna Conciliados Parcialmente
						aConcMan[nI][13],;	//Valor Total da Coluna Conciliados Manualmente
						1				,;	//Quantidade de registros da coluna Conciliados Manualmente
						0				,;	//Valor Total da Coluna Nao Conciliados
						0				,;	//Quantidade de registros da coluna Nao Conciliados
						0})					//Total Geral
	Else
		aTotais[nPos][TOT_CMAN] += aConcMan[nI][13] //Somatorio Conciliados Manualmente
		aTotais[nPos][TOT_CMAN] := Round(aTotais[nPos][TOT_CMAN],2)
		aTotais[nPos][TOT_QTDCMAN] += 1
	EndIf
Next nI
		
//Percorre o array aConcMan somando os registros de acordo com a data
For nI := 1 to Len(aTotais)
	aTotais[nI][TOT_GERAL] := aTotais[nI][TOT_CONC]+aTotais[nI][TOT_CPAR]+aTotais[nI][TOT_CMAN]+aTotais[nI][TOT_CNAO]
	aTotais[nI][TOT_GERAL] := Round(aTotais[nI][TOT_GERAL],2)
Next nI
	
	//caso nao exista nenhum registro de somatoria, crio uma linha em branco para evitar erro
If Len(aTotais) == 0
	aAdd(aTotais,{cTod("  /  /  "),0,0,0,0,0,0,0,0,0})
EndIf
	
Return

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910Titulos
Funcao que retorna todos os titulos do contas a receber que possuam dados 
parecidos com os recebidos do arquivo de Conciliacao do SITEF                                       

@type Function
@author Rafael Rosa da Silva
@since 06/08/2009
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910Titulos( aDados, nLinha, oSelec, aTitulos, oTitulos, oNSelec, aConc, aConcPar, lWhenConc )
Local cQry	    		:= ""						//Instrucao de query no banco
Local cAliasSitef    	:= GetNextAlias()         	//Variavel que recebe o proximo Alias disponivel
Local nI				:= 0						//Variavel para incrementar intervalo selecionado
Local nNaoConc			:= 1						//Verificador se titulo possui vinculo com arquivos Sitef
Local nNaoConcPa		:= 1						//Verificador se titulo possui vinculo com arquivos Sitef
Local lExclusivo		:= !Empty(xFilial("SE1"))	//Verifica se SE1 esta' compartilhada ou exclusiva
Local lExclusFIF		:= !Empty(xFilial("FIF"))	//Verifica se FIF esta' compartilhada ou exclusiva
Local lExclusMEP		:= !Empty(xFilial("MEP"))	//Verifica se MEP esta' compartilhada ou exclusiva
Local cSubstring		:= ""
Local lUsaMep       	:= SuperGetMv("MV_USAMEP",.T.,.F.)

If __lDefTop == Nil
	__lDefTop := FindFunction("IFDEFTOPCTB") .And. IfDefTopCTB() 
EndIf
	
If !Empty(aDados[nLinha][2]) .AND. !Empty(aDados[nLinha][3])
    If __lDefTop
        If ( AllTrim( Upper( TcGetDb() ) ) $ "ORACLE_INFORMIX" )
            cSubstring := "SUBSTR"
        ElseIf ( AllTrim( Upper( TcGetDb() ) ) $ "DB2|DB2/400")
            cSubstring := "SUBSTR"
        Else
            cSubstring := "SUBSTRING"
        EndIf
			
		 //Query para buscar os titulos no financeiro semelhantes aos titulos Sitef
        If !lMEP .or. !lUsaMep
            cQry := "SELECT SE1.E1_EMISSAO, SE1.E1_VENCREA, SE1.E1_NSUTEF, SE1.E1_DOCTEF ,SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_FILORIG, "
            cQry += "SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_VALOR, SE1.E1_SALDO, SE1.E1_MSFIL, SE1.E1_FILIAL, SE1.R_E_C_N_O_ RECNOSE1, "

            cQry += " '"+ Space(nTamParc) +"' AS MEP_PARTEF "
            cQry += "FROM " + RetSqlName("SE1") + " SE1 "

            cQry += "WHERE SE1.D_E_L_E_T_=' ' "

            If lExclusivo
                cQry += "AND SE1.E1_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
            Else
                cQry += "AND SE1.E1_MSFIL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
            EndIf
				
            If	MV_PAR08 == 1
                cQry += "AND SE1.E1_TIPO = 'CD' "
            ElseIf	MV_PAR08 == 2
                cQry += "AND SE1.E1_TIPO = 'CC' "
            Else
                cQry += "AND SE1.E1_TIPO IN ('CC','CD') "
            EndIf
				
            cQry += "AND SE1.E1_VENCREA  BETWEEN '" + dTos(dDataCredI - nQtdDias) + "' AND '" + dTos(dDataCredF) + "' "
            cQry += "AND SE1.E1_SALDO > 0 "
            cQry += "ORDER BY SE1.E1_VALOR "
        Else
            cQry += " SELECT SE1.E1_EMISSAO, SE1.E1_VENCREA, SE1.E1_NSUTEF, SE1.E1_DOCTEF, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_FILORIG, "
            cQry += " SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_VALOR, SE1.E1_SALDO, SE1.E1_MSFIL, SE1.E1_FILIAL,	SE1.R_E_C_N_O_ RECNOSE1, MEP.MEP_PARTEF "
            cQry += " FROM " + RetSqlName("SE1") + " SE1 LEFT JOIN " + RetSqlName("MEP") + " MEP ON "
			
            If lExclusivo
                cQry += " SE1.E1_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
            Else
                cQry += " SE1.E1_FILIAL = '' "
                cQry += " AND SE1.E1_MSFIL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
            EndIf
			
            cQry += " AND SE1.E1_FILIAL = MEP.MEP_FILIAL "
            cQry += " AND SE1.E1_PREFIXO = MEP.MEP_PREFIX "
            cQry += " AND SE1.E1_NUM = MEP.MEP_NUM "
            cQry += " AND SE1.E1_PARCELA = MEP.MEP_PARCEL "
            cQry += " AND SE1.E1_TIPO = MEP.MEP_TIPO "
			
            If !lExclusMEP
                cQry += " AND MEP.MEP_FILIAL = '' "
            EndIf
			
            cQry += " AND MEP.D_E_L_E_T_ = ''  "

            If lExclusivo
                cQry += " WHERE SE1.E1_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
            Else
                cQry += " WHERE SE1.E1_FILIAL = '' "
                cQry += " AND SE1.E1_MSFIL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
            EndIf
            cQry += " AND SE1.E1_VENCREA BETWEEN '" + DtoS(dDataCredI - nQtdDias) + "' AND '" + DtoS(dDataCredF) + "' "
            cQry += " AND SE1.E1_TIPO IN ('CC','CD') "
            cQry += " AND SE1.E1_SALDO > 0 "

            If !__lProcDocTEF
                cQry += " AND SE1.E1_NSUTEF NOT IN ( "
                cQry += " SELECT AUXFIF.FIF_NSUTEF "
            ElseIf __lDocTef
                cQry += " AND SE1.E1_DOCTEF NOT IN ( "
                cQry += " SELECT AUXFIF.FIF_DOCTEF "
            Endif

            cQry += " FROM " + RetSqlName("SE1") + " SE1 "

            cQry += " JOIN " + RetSqlName("FIF") + " AUXFIF "
            cQry += " ON SE1.E1_FILIAL = AUXFIF.FIF_FILIAL "

            If !__lProcDocTEF
                cQry += " AND SE1.E1_NSUTEF = AUXFIF.FIF_NSUTEF "
            ElseIf __lDocTef
                cQry += " AND SE1.E1_DOCTEF = AUXFIF.FIF_DOCTEF "
            Endif

            cQry += " AND SE1.E1_EMISSAO = AUXFIF.FIF_DTTEF "
            cQry += " AND SE1.E1_MSFIL = AUXFIF.FIF_CODFIL "

            cQry += " JOIN " + RetSqlName("MEP") + " MEP "
            cQry += " ON SE1.E1_FILIAL = MEP.MEP_FILIAL "
            cQry += " AND SE1.E1_PREFIXO = MEP.MEP_PREFIX "
            cQry += " AND SE1.E1_NUM = MEP.MEP_NUM "
            cQry += " AND SE1.E1_PARCELA = MEP.MEP_PARCEL "
            cQry += " AND SE1.E1_TIPO = MEP.MEP_TIPO "
            cQry += " AND SE1.E1_MSFIL = MEP.MEP_MSFIL "

            cQry += " WHERE "
            If !lExclusFif
                cQry += " AUXFIF.FIF_FILIAL = '' AND "
            EndIf
				
            If !lExclusivo
                cQry += " SE1.E1_FILIAL = '' AND "
            EndIf
	
            If MV_PAR08 == 1
                cQry += " SE1.E1_TIPO = 'CD' AND "
            ElseIf	MV_PAR08 == 2
                cQry += " SE1.E1_TIPO = 'CC' AND "
            Else
                cQry += " SE1.E1_TIPO IN ('CD','CC') AND "
            EndIf
	
            cQry += " SE1.E1_SALDO > 0 AND "
				
            If lExclusivo
                cQry += " SE1.E1_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
            Else
                cQry += " SE1.E1_MSFIL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
            EndIf
				
            cQry += " SE1.D_E_L_E_T_ = ' ' AND "
				
            If lExclusMEP
                cQry += " MEP.MEP_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
                cQry += " MEP.MEP_FILIAL = AUXFIF.FIF_CODFIL AND "
            Else
                cQry += " MEP.MEP_FILIAL = '  ' AND "
            EndIf
				
            If lExclusFIF
                cQry += " AUXFIF.FIF_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
            Else
                cQry += " AUXFIF.FIF_CODFIL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
            EndIf
				
            cQry += " AUXFIF.FIF_PARCEL = MEP.MEP_PARTEF AND "
            cQry += " AUXFIF.FIF_DTCRED BETWEEN '" + dTos(dDataCredI) + "' AND '" + dTos(dDataCredF) + "' AND "

            If !__lProcDocTEF
                cQry += " AUXFIF.FIF_NSUTEF BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "
            ElseIf __lDocTef
                cQry += " AUXFIF.FIF_DOCTEF BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "
            Endif

            cQry += " AUXFIF.FIF_STATUS IN ('1','3','4','6') AND "
				
            If !Empty(cAdmFinanIni)
                cQry += " AUXFIF.FIF_CODRED >= '" + cAdmFinanIni + "' AND "
            EndIf
				
            If !Empty(cAdmFinanIni) .AND. !Empty(cAdmFinanFim)
                cQry += " AUXFIF.FIF_CODRED <= '" + cAdmFinanFim + "' AND "
            EndIf
				
            If MV_PAR08 == 1
                cQry += " AUXFIF.FIF_TPPROD IN ('D','V') AND "
            ElseiF	MV_PAR08 == 2
                cQry += " AUXFIF.FIF_TPPROD = 'C' AND "
            Else
                cQry += " AUXFIF.FIF_TPPROD IN ('D','V','C') AND "
            EndIf
			
            cQry += " MEP.D_E_L_E_T_ = ' ' AND "
            cQry += " AUXFIF.D_E_L_E_T_ = ' ' )"
            cQry += " AND SE1.D_E_L_E_T_ = ' ' "
                                         
            cQry += " ORDER BY SE1.E1_VALOR "
        EndIf

        cQry := ChangeQuery(cQry)
        dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQry),cAliasSitef,.F.,.T.)
			
        While !(cAliasSitef)->(Eof())
				
			//Verifica se o titulo retornado encontra-se na pasta de conciliados
			//Se existir, nao sera exibido na pasta de nao conciliados
            nNaoConc := If( TMP->(MSSeek(PadR('CONC',10)+STRZERO((cAliasSitef)->RECNOSE1,10))), 1, 0 )
				
			//Verifica se o titulo retornado encontra-se na pasta de conciliados
			//Se existir, nao sera exibido na pasta de conciliados parcialmente
            nNaoConcPa := If( TMP->(MSSeek(PadR('CONCPAR',10)+STRZERO((cAliasSitef)->RECNOSE1,10))), 1, 0 )
				
            If (nNaoConc + nNaoConcPa) = 0 //Se nao encontrar o item e Nao Conciliado
					
                aColsAux := {}
					
                aAdd(aColsAux,LoadBitmap(GetResources(), "BR_BRANCO"))	//1-Status
                aAdd(aColsAux,StoD((cAliasSitef)->E1_EMISSAO))		//2-Emissao do Titulo
                aAdd(aColsAux,StoD((cAliasSitef)->E1_VENCREA))		//3-Vencimento real do titulo
                aAdd(aColsAux,(cAliasSitef)->E1_SALDO)				//4-Valor do titulo
                aAdd(aColsAux,(cAliasSitef)->E1_NSUTEF)				//5-Numero NSU Sitef
                aAdd(aColsAux,(cAliasSitef)->E1_DOCTEF)				//6-Numero Documento Sitef
                aAdd(aColsAux,(cAliasSitef)->E1_PREFIXO)				//7-Prefixo do Titulo
                aAdd(aColsAux,(cAliasSitef)->E1_NUM)					//8-Numero do Titulo
                aAdd(aColsAux,(cAliasSitef)->E1_PARCELA)				//9-Parcela do titulo
                aAdd(aColsAux,(cAliasSitef)->E1_TIPO)				//10-Tipo do titulo
                aAdd(aColsAux,(cAliasSitef)->E1_CLIENTE)				//11-Cliente (Administradora)
                aAdd(aColsAux,(cAliasSitef)->MEP_PARTEF )           //12 Parcela Sitef
					
					
                aAdd(aColsAux,(cAliasSitef)->E1_LOJA)				//13-Loja da venda
                aAdd(aColsAux,(cAliasSitef)->E1_MSFIL)				//14-Loja da venda
                aAdd(aColsAux,(cAliasSitef)->RECNOSE1)				//15-RECNO DO TITULO
                aAdd(aColsAux,(cAliasSitef)->E1_VALOR)				//16-vALOR DO TITULO
                aAdd(aColsAux,(cAliasSitef)->E1_FILORIG)	            //17-FILIAL DA SE1
					
                If Len(aColsAux) > 1
                    aAdd(aTitulos,aColsAux)
                EndIf
            EndIf
				
            (cAliasSitef)->(dbSkip())
        EndDo

        (cAliasSitef)->(dbCloseArea())
    EndIf
EndIf
	
//Atualiza objeto oTitulos com as informacoes encontradas na consulta
If Len(aTitulos) > 0
    oTitulos:SetArray(aTitulos)
    oTitulos:bLine := {||aEval(aTitulos[oTitulos:nAt],{|z,w| aTitulos[oTitulos:nAt,w]})}
    oTitulos:Refresh()
    lWhenConc := .T.
Else //Se nao encontrar titulos carrega array para evitar erro no objeto
    aAdd(aTitulos,{"",cTod("  /  /  "),cTod("  /  /  "),0,"","","","","","","","","","",0})
    oTitulos:SetArray(aTitulos)
    oTitulos:bLine := {||aEval(aTitulos[oTitulos:nAt],{|z,w| aTitulos[oTitulos:nAt,w]})}
    oTitulos:Refresh()
    lWhenConc := .F.
EndIf
	
Return

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910Efetiva
Funcao que é executada a partir do botao de efetivar conciliacao dos Folders 
Conciliadas, Conc. Parcialmente e Não Conciliadas, tendo como funcionalidade 
baixar os titulos do Contas a Receber e alterar o status do mesmo na tabela 
FIF 

@type Function
@author Unknown
@since 28/04/2011
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910Efetiva( aDados, oObj, oRedSelec, oAmaSelec, aTitulos, aConcMan, oConcMan, aTotais, oTotais, nTpConc, oTitulos, oDlg )
Local cMensagem := ''	//Mensagem utilizada na funcao processa
	
If cConcilia == 2
    //Baixa por lote
	cMensagem := STR0093
Else
	//"Baixa de Títulos Individual..."
	cMensagem := STR0105
EndIf

ProcLogAtu("MENSAGEM","INI -> Efetivando registros")

Do Case
	//Efetivacao dos conciliados e conciliados parcial
	Case nTpConc == 1 .OR. nTpConc == 2
       ProcLogAtu(STR0138,STR0144)
		Processa(	{|| A910EfConc(aDados,oObj,oDlg,oRedSelec,oAmaSelec,aTotais,oTotais,nTpConc)},;
					STR0092,cMensagem)				//"Aguarde..."	### "Preparando Dados para Baixa..."

	//Efetivação dos não conciliados (Manualmente)					
	Case nTpConc == 3
       ProcLogAtu(STR0138,STR0145)
		Processa(	{|| A910EfNaoConc(aDados,oObj,aTitulos,oDlg,aConcMan,oConcMan,oRedSelec,oTitulos,aTotais,oTotais)},;
					STR0092, cMensagem)				//"Aguarde..."	### "Preparando Dados para Baixa..."
EndCase

ProcLogAtu(STR0138,STR0146)

Return Nil

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910EfNaoConc
Funcao que é executada a partir do botao de efetivar conciliacao dos Folders 
Não Conciliadas, tendo como funcionalidade baixar os titulos do Contas a 
Receber e alterar o status do mesmo na tabela FIF 

@type Function
@author Unknown
@since 06/08/2009
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910EfNaoConc( aNaoConc, oNaoConc, aTitulos, oDlg, aConcMan, oConcMan, oRedSelec, oTitulos, aTotais, oTotais )
Local nPos			:= 0		//Posicao do titulo selecionado
Local nCount		:= 0		//Contador utilizado para varrer o array da FIF
Local aLotes		:= {}		//Array com os lotes para baixa
Local lRet			:= .F.		//Retorno da função de baixa individual
Local cFilOri		:= cFilAnt  
Local aDadoBanco	:= {}		//Array com os dados de banco, agencia e conta
Local nLote			:= 0		//Posicao do lote no array
Local aTitInd		:= {}		//Dados do titulo individual  
	
//Verifica se algum item foi selecionado nos titulos
If (nPos := aScan(aTitulos,{|x| x[1]:cName == "BR_VERDE" })) == 0
	MsgInfo(STR0051) //"Nao ha' nenhum registro marcado"
	Return Nil
EndIf

ProcRegua(Len(aNaoConc))
	
DbSelectArea("SE1")
SE1->(DbSetOrder(1)) //E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO
	                                                                                   
For nCount := 1 To Len(aNaoConc)

	//Verifica se o item esta selecionado
	If AllTrim(oNaoConc:aArray[nCount][1]:cName) == "BR_VERDE"
		
		//Procura no array de titulos não conciliados o recno correspondente a FIF
		If (nPos := aScan(aTitulos,{|x| x[15] == oNaoConc:aArray[nCount][22] })) <> 0
			cFilAnt := aTitulos[nPos][17]
		
			//Verifica se existe o registro no SE1
			If !SE1->(dbSeek(xFilial("SE1")+aTitulos[nPos][7]+aTitulos[nPos][8]+aTitulos[nPos][9]+aTitulos[nPos][10]))
				MsgInfo(STR0050)			//"Arquivo não encontrado no Financeiro"
			Else
				//Lote - prepara os dados para baixa dos titulos em lote
				//Baixa Individual - prepara e ja executa a baixa do titulo.
				lRet := .F.

				//Busca banco / agencia / conta. Efetua atualização do SE1
				aDadoBanco := BuscarBanco(oNaoConc:aArray[nCount][26], oNaoConc:aArray[nCount][24],oNaoConc:aArray[nCount][25],oNaoConc:aArray[nCount][13])
					
				//Conciliacao por lote
				If cConcilia == 2
						
					//Verifica se ja existe um lote para este Banco, Agencia, Conta e Data do Credito
					If Len(aLotes) > 0 .AND. ;
						(nLote := AScan (aLotes, {|aX| aX[2] + aX[3] + aX[4] + DToS(aX[8]) == oNaoConc:aArray[nCount][26] + oNaoConc:aArray[nCount][24] + oNaoConc:aArray[nCount][25] + DToS(oNaoConc:aArray[nCount][11])})) > 0
							
						//Adiciona ao lote o recno de mais um titulo SE1
						AADD(aLotes[nLote ][9], oNaoConc:aArray[nCount][22])
					Else
						//Busca o numero do lote
						cLote := BuscarLote()
							
						//Cria um lote com o titulo SE1
						AADD(	aLotes, {cLote, oNaoConc:aArray[nCount][26], oNaoConc:aArray[nCount][24], oNaoConc:aArray[nCount][25], aDadoBanco[1], aDadoBanco[2], ;
								aDadoBanco[3], Iif (lUseFIFDtCred, oNaoConc:aArray[nCount][11],dDataBase), {oNaoConc:aArray[nCount][22]}})
					EndIf
						
					lRet := .T.
				Else
					//Array com os dados do titulo para baixa individual
					aTitInd	:= {{"E1_PREFIXO"	,oNaoConc:aArray[nCount][5]	 	 																				,NiL},;
								{"E1_NUM"		,oNaoConc:aArray[nCount][6]			 																			,NiL},;
								{"E1_PARCELA"	,oNaoConc:aArray[nCount][8]	     																				,NiL},;
								{"E1_TIPO"		,oNaoConc:aArray[nCount][7]       	 																			,NiL},;
								{"E1_CLIENTE"	,oNaoConc:aArray[nCount][4]     																				,NiL},;
								{"E1_LOJA"		,oNaoConc:aArray[nCount][27]       	 																			,NiL},;
								{"AUTMOTBX"		,"NOR"					     			 																		,Nil},;
								{"AUTBANCO"		,(PadR(aDadoBanco[1],Len(SE8->E8_BANCO)))   																	,Nil},;
								{"AUTAGENCIA"	,(PadR(aDadoBanco[2],Len(SE8->E8_AGENCIA)))																		,Nil},;
								{"AUTCONTA"		,If(lPontoF,(PadR(aDadoBanco[3],Len(SE8->E8_CONTA))),(PadR(StrTran(aDadoBanco[3],"-",""),Len(SE8->E8_CONTA))))	,Nil},;
								{"AUTDTBAIXA"	,Iif (lUseFIFDtCred, oNaoConc:aArray[nCount][11],dDataBase)														,Nil},;
								{"AUTDTCREDITO"	,Iif (lUseFIFDtCred, oNaoConc:aArray[nCount][11],dDataBase)														,Nil},;
								{"AUTHIST"		,STR0110			           			 																		,Nil},; //"Conciliador SITEF"
								{"AUTDESCONT"	,0					    	 			 																		,Nil},; //Valores de desconto
								{"AUTACRESC"	,0					 	    			 																		,Nil},; //Valores de acrescimo - deve estar cadastrado no titulo previamente
								{"AUTDECRESC"	,0					 		 			 																		,Nil},; //Valore de decrescimo - deve estar cadastrado no titulo previamente
								{"AUTMULTA"		,0					 		 			 																		,Nil},; //Valores de multa
								{"AUTJUROS"		,0					 				 	 																		,Nil},; //Valores de Juros
								{"AUTVALREC"	,oNaoConc:aArray[nCount][13]   	 																				,Nil}}  //Valor recebido
												
					//Efetua baixa individual
					A910EfetuaBX (aTitInd, oDlg, , @lRet)
				EndIf

				//TRECHO NOVO EXPERIMENTAL
				cFilAnt := cFilOri
				
				If lRet
					//Atualiza Folder Conciliados Manualmente Dinamicamente
					A910AtuMan(@aConcMan, @oConcMan, aTitulos, aNaoConc, nPos, nCount, oRedSelec, @oNaoConc, @oTitulos)
						
					//Atualizo folder de totais dinamicamente
					aTotais[01][TOT_CNAO] := aTotais[01][TOT_CNAO] - aNaoConc[nCount][13]
					aTotais[01][TOT_CMAN] := aTotais[01][TOT_CMAN] + aNaoConc[nCount][13]
						
					If Len(aConcMan) > 0
							
						//Atualizacao do Objeto na Aba Nao Conciliados	
						If Empty(aConcMan[1][2])
							aDel(aConcMan,1)
							aSize(aConcMan,Len(aConcMan)-1)
							oConcMan:SetArray(aConcMan)
							oConcMan:bLine := {||aEval(aConcMan[oConcMan:nAt],{|z,w| aConcMan[oConcMan:nAt,w]})}
							oConcMan:Refresh()
						EndIf
							
						aTotais[01][TOT_QTDCMAN] := Len(aConcMan)
					EndIf
	
					aTotais[01][TOT_GERAL] := aTotais[01][TOT_CONC]+aTotais[01][TOT_CPAR]+aTotais[01][TOT_CNAO]+aTotais[01][TOT_CMAN]
					aTotais[01][TOT_GERAL] := Round(aTotais[01][TOT_GERAL],2)
					//Inserir AtuTot
					aNaoConc[nCount][1]:cName := "BR_VERMELHO"
				Else
					aNaoConc[nCount][1]:cName := "BR_AMARELO"
				EndIf
					
			EndIf
		Else
			MsgInfo(STR0051)			//"Nao ha' nenhum registro marcado"
		EndIf
	EndIf
		
	IncProc()
Next
	
oNaoConc:Refresh()
	
	//Efetua a baixa por lote
If cConcilia == 2
	Processa({|| A910EfetuaBX (aLotes, oDlg, aNaoConc, @lRet)},STR0106,STR0107) //"Aguarde..."#"Efetuando Baixa de Títulos Lote..."

	If !lRet
		Aeval(aNaoConc, {|x| x[1]:cName := IIF(x[1]:cName == "BR_VERMELHO", "BR_AMARELO", x[1]:cName)})
		oNaoConc:Refresh()
	EndIf
EndIf

Processa({|| AtuTabFIF (aNaoConc)},STR0106,STR0108) //"Aguarde..."#"Atualizando Tabela FIF..."

If lRet
	MsgInfo(STR0109) //"Baixa efetuada com sucesso!!!"
EndIf
	
Return Nil

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910EfConc
Funcao que é executada a partir do botao de efetivar conciliacao dos Folders 
Conciliadas e Conc. Parcialmente, tendo como funcionalidade baixar os titulos
do Contas a Receber e alterar o status do mesmo na tabela FIF 

@type Function
@author Unknown
@since 06/08/2009
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910EfConc( aConc, oConc, oDlg, oRedSelec, oAmaSelec, aTotais, oTotais, nTpConc )
Local nPos			:= 0	//Variavel que verifica se item consta no array
Local nCount		:= 0	//Contador utilizado para varrer o array da FIF
Local aLotes		:= {}	//Array com os lotes para baixa
Local lRet			:= .F.	//Retorno de Execução da função de baixa individual
Local lMenorSitef	:= .F.	//Variavel para controlar a exibição de mensagem de valor menor sitef
Local lExist		:= .F.
Local aDadoBanco	:= {}	//Array com os dados de banco, agencia e conta
Local nLote			:= 0	//Posicao do lote no array
Local aTitInd		:= {}	//Dados do titulo individual

If Len(aConc) <= 1 .And. Empty(aConc[1][6])
	MsgInfo(STR0147)
	Return Nil
EndIf
	
ProcRegua(Len(aConc))
	
DbSelectArea("SE1")
SE1->(DbSetOrder(1)) //E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO
	
For nCount := 1 To Len(aConc)
    If cFilAnt<>aConc[nCount][28]
		cFilAnt := aConc[nCount][28]
	EndIf		
		//Verifica se o item esta selecionado
	If AllTrim(oConc:aArray[nCount][1]:cName) == "BR_VERDE"

		//Verifica se existe o registro no SE1
		If !SE1->(DbSeek(xFilial("SE1")+aConc[nCount][5]+aConc[nCount][6]+aConc[nCount][8]+aConc[nCount][7]))
			MsgInfo(STR0050)		//"Arquivo nao encontrado no Financeiro"
		Else
			lExist := .T.
			//Tratamento Valor Sitef deve ser maior ou igual ao Valor no Financeiro
			If !(aConc[nCount][13] >= SE1->E1_SALDO - (SE1->E1_SALDO * (nMargem/100))) .and. nTpConc == 1
				lMenorSitef := .T.
				aConc[nCount][01] := oAmaSelec
				Loop
			Else
				//Lote - prepara os dados para baixa dos titulos em lote
				//Baixa Individual - prepara e ja executa a baixa do titulo.
				lRet := .F.
				
				//Busca banco / agencia / conta. Efetua atualização do SE1
				aDadoBanco := BuscarBanco(oConc:aArray[nCount][26], oConc:aArray[nCount][24],oConc:aArray[nCount][25],oConc:aArray[nCount][13])
				
				//Conciliacao por lote
				If cConcilia == 2
						
					//Verifica se ja existe um lote para este Banco, Agencia, Conta e Data do Credito
					If Len(aLotes) > 0 .AND. (nLote := AScan (aLotes, {|aX| aX[2] + aX[3] + aX[4] + DToS(aX[8]) == oConc:aArray[nCount][26] + oConc:aArray[nCount][24] + oConc:aArray[nCount][25] + DToS(oConc:aArray[nCount][11])})) > 0
						//Adiciona ao lote o recno de mais um titulo SE1
						AADD(aLotes[nLote ][9], oConc:aArray[nCount][22])
					Else
						//Busca o numero do lote
						cLote := BuscarLote()

						//Cria um lote com o titulo SE1
						AADD(aLotes, {cLote, oConc:aArray[nCount][26], oConc:aArray[nCount][24], oConc:aArray[nCount][25], aDadoBanco[1], aDadoBanco[2], ;
										aDadoBanco[3], Iif (lUseFIFDtCred, oConc:aArray[nCount][11],dDataBase), {oConc:aArray[nCount][22]}})
					EndIf
						
					lRet := .T.
				Else
						
					//Array com os dados do titulo para baixa individual
					aTitInd	:=	{	{"E1_PREFIXO"			,oConc:aArray[nCount][5]	 	 							,NiL},;
										{"E1_NUM"			,oConc:aArray[nCount][6]			 						,NiL},;
										{"E1_PARCELA"		,oConc:aArray[nCount][8]	     							,NiL},;
										{"E1_TIPO"			,oConc:aArray[nCount][7]       	 							,NiL},;
										{"E1_CLIENTE"		,oConc:aArray[nCount][4]     								,NiL},;
										{"E1_LOJA"			,oConc:aArray[nCount][27]       	 						,NiL},;
										{"AUTMOTBX"			,"NOR"					     			 					,Nil},;
										{"AUTBANCO"			,(PadR(aDadoBanco[1],Len(SE8->E8_BANCO)))   				,Nil},;
										{"AUTAGENCIA"		,(PadR(aDadoBanco[2],Len(SE8->E8_AGENCIA)))					,Nil},;
										{"AUTCONTA"			,If(lPontoF,(PadR(aDadoBanco[3],Len(SE8->E8_CONTA))),(PadR(StrTran(aDadoBanco[3],"-",""),Len(SE8->E8_CONTA)))),Nil},;
										{"AUTDTBAIXA"		,Iif (lUseFIFDtCred, oConc:aArray[nCount][11],dDataBase)	,Nil},;
										{"AUTDTCREDITO"		,Iif (lUseFIFDtCred, oConc:aArray[nCount][11],dDataBase)	,Nil},;
										{"AUTHIST"			,STR0110			           			 					,Nil},; //"Conciliador SITEF"
										{"AUTDESCONT"		,0					    	 			 					,Nil},; //Valores de desconto
										{"AUTACRESC"		,0					 	    			 					,Nil},; //Valores de acrescimo - deve estar cadastrado no titulo previamente
										{"AUTDECRESC"		,0					 		 			 					,Nil},; //Valore de decrescimo - deve estar cadastrado no titulo previamente
										{"AUTMULTA"			,0					 		 			 					,Nil},; //Valores de multa
										{"AUTJUROS"			,0					 				 	 					,Nil},; //Valores de Juros
										{"AUTVALREC"		,oConc:aArray[nCount][13]   	 							,Nil}}  //Valor recebido
								
						//Efetua baixa individual
					A910EfetuaBX (aTitInd, oDlg, , @lRet)

					If !lRet //Erro na Baixa do Título
						aConc[nCount][1] := LoadBitmap(GetResources(), "BR_AMARELO") //"BR_AMARELO"
						Loop
					Else
						aConc[nCount][1] := LoadBitmap(GetResources(), "BR_VERMELHO") //"BR_VERMELHO"
					EndIf
				EndIf
									
				//Atualiza Folder Totais Dinamicamente
				aTotais[01][TOT_CONC]	:= aTotais[01][TOT_CONC] - aConc[nCount][13]
				aTotais[01][TOT_GERAL]	:= aTotais[01][TOT_CONC] + aTotais[01][TOT_CPAR]+aTotais[01][TOT_CNAO]+aTotais[01][TOT_CMAN]
				aTotais[01][TOT_GERAL]	:= Round(aTotais[01][TOT_GERAL],2)
			EndIf
		EndIf
	EndIf
		
	IncProc()
Next

//Verifica se algum item foi selecionado
If !lExist
	MsgInfo(STR0051)		//"Nao ha' nenhum registro marcado"
	Return Nil
EndIf
	
If lMenorSitef
	Conout(STR0052)		//"Valor Sitef menor que o Valor Protheus, necessário corrigir no Financeiro"
EndIf

oConc:Refresh()
	
//Atualizacao do Objeto na Aba Totais
oTotais:SetArray(aTotais)
oTotais:bLine := {||aEval(aTotais[oTotais:nAt],{|z,w| aTotais[oTotais:nAt,w]})}
oTotais:Refresh()

//Efetua a baixa por lote
If cConcilia == 2
    ProcLogAtu(STR0138,STR0148)
    Processa({|| A910EfetuaBX(aLotes, oDlg, aConc, @lRet)},STR0106,STR0107) //"Aguarde..."#"Efetuando Baixa de Títulos Lote..."

    If !lRet
        ProcLogAtu(STR0149,STR0150)
        Aeval(aConc, {|x| x[1]:cName := IIF(x[1]:cName == "BR_VERDE", "BR_AMARELO", x[1]:cName)})
    Else
        Aeval(aConc, {|x| x[1]:cName := IIF(x[1]:cName == "BR_VERDE", "BR_VERMELHO", x[1]:cName)})
    EndIf

    ProcLogAtu(STR0138,STR0151)
    oConc:Refresh()
EndIf

Processa({|| AtuTabFIF (aConc)},STR0106,STR0108) //"Aguarde..."#"Atualizando Tabela FIF..."
	
If lRet
	MsgInfo(STR0109) //"Baixa efetuada com sucesso!!!"
EndIf
	
Return Nil

//---------------------------------------------------------------------------
/*/{Protheus.doc} BuscarBanco
Busca os dados de banco, agencia e conta (Ponto de entrada), se nao existir, 
matem os parametros que foram passados para a função.                                                     
Atualiza informacoes do SE1                                 

@type Function
@author Unknown
@since 06/08/2009
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function BuscarBanco(cBancoFIF,cAgFIF,cContaFIF,nVlLiqFIF)
Local aDados	:= {}				//Dados do retorno banco/agencia/conta
Local aArea		:= GetArea()		//Salva area local
Local aAliasSE1	:= SE1->(GetArea()) //Salva area SE1
Local aAliasFIF	:= FIF->(GetArea()) //Salva area FIF
Local nACRESC	:= 0
Local nDECRESC	:= 0

If !lPontoF
	aDados := {cBancoFIF, cAgFIF, cContaFIF}
Else
	aDados := ExecBlock('FINA910F', .F., .F., {cBancoFIF, cAgFIF, cContaFIF})
	
	If !(ValType(aDados) == 'A' .AND. Len(aDados) == 3)
		aDados := {cBancoFIF, cAgFIF, cContaFIF}
	EndIf
EndIf

If nVlLiqFIF > SE1->E1_SALDO
	nACRESC 	:= nVlLiqFIF - SE1->E1_SALDO
EndIf

If nVlLiqFIF < SE1->E1_SALDO
	nDECRESC := (nVlLiqFIF - SE1->E1_SALDO) * (-1)
EndIf

RecLock("SE1",.F.)
		
SE1->E1_PORTADO	:= aDados[1]
SE1->E1_AGEDEP	:= aDados[2]
SE1->E1_CONTA	:= aDados[3]
	
If nAcresc <> 0
	SE1->E1_ACRESC	:= nAcresc
	SE1->E1_SDACRES	:= nAcresc
EndIf
	
If nDECRESC <> 0
	SE1->E1_DECRESC	:= nDECRESC
	SE1->E1_SDDECRE	:= nDECRESC
EndIf
	
SE1->(MsUnlock())

//Restaura areas
RestArea(aAliasSE1)
RestArea(aAliasFIF)
RestArea(aArea)

Return aDados

//---------------------------------------------------------------------------
/*/{Protheus.doc} BuscarLote
Busca o numero do proximo lote para baixa dos titulos

@type Function
@author Unknown
@since 28/04/2011
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function BuscarLote()
Local aArea		:= GetArea()		//Salva area local
Local aOrdSE5 	:= SE5->(GetArea())	//Salva area SE5
Local cLoteFin	:= ''				//Numero do lote
	
cLoteFin := GetSxENum("SE5","E5_LOTE","E5_LOTE"+cEmpAnt,5)
	
DbSelectArea("SE5")
DbSetOrder(5)
	
While SE5->(MsSeek(xFilial("SE5")+cLoteFin))
	If (__lSx8)
		ConfirmSX8()
	EndIf
		
	cLoteFin := GetSxENum("SE5","E5_LOTE","E5_LOTE"+cEmpAnt,5)
EndDo
	
ConfirmSX8()
	
//Restaura areas
RestArea(aArea)
RestArea(aOrdSE5)
	
Return cLoteFin

//---------------------------------------------------------------------------
/*/{Protheus.doc} AtuTabFIF
Atualiza os dados da FIF apos a baixa dos titulos

@type Function
@author Unknown
@since 28/04/2011
@version 12   
/*/
//---------------------------------------------------------------------------
Function AtuTabFIF(aRegConc,cIsThread)
Local nCount	:= 0				//Utilizada para ler todos os registros baixados
Local aArea		:= GetArea()		//Salva area local
Local aAliasFIF	:= FIF->(GetArea()) //Salva area FIF

DEFAULT cIsThread := ""
	
ProcRegua(Len(aRegConc))
IncProc(STR0108) //"Atualizando tabela FIF..."
	
DbSelectArea("FIF")
DbSetOrder(5)
	
//FIF_FILIAL + FIF_DTTEF + FIF_NSUTEF + FIF_PARCEL
For nCount := 1 To Len( aRegConc )

	//Os registros que estiverem marcados como vermelho, são aqueles que foram conciliados e baixados
	If (cIsThread == "THREAD") .or. ( AllTrim(aRegConc[nCount][1]:cName) == "BR_VERMELHO" )

		If FIF->(DbSeek(xFilial("FIF", aRegConc[nCount,28]) + DTOS(aRegConc[nCount][10]) + aRegConc[nCount][14] + aRegConc[nCount][15]))

			IncProc()
			While !FIF->(Eof()) .AND. (FIF->FIF_FILIAL + DTOS(FIF->FIF_DTTEF) + FIF->FIF_NSUTEF + FIF->FIF_PARCEL == xFilial("FIF") + DTOS(aRegConc[nCount][10]) + aRegConc[nCount][14] + aRegConc[nCount][15])
				If AllTrim(Upper(FIF->FIF_CODLOJ)) == AllTrim(Upper(aRegConc[nCount][3])) .AND. FIF->(Recno()) == aRegConc[nCount][23]
					Exit
				EndIf
				FIF->(DbSkip())
			EndDo
			
			RecLock("FIF",.F.)
			
			FIF->FIF_STATUS := IIf( FIF->FIF_STATUS == '6', '7', '2' )	//'2' - Conciliado / '7' - Antecipado
			FIF->FIF_PREFIX := aRegConc[nCount][5]						//Rastro Prefixo SE1
			FIF->FIF_NUM    := aRegConc[nCount][6]						//Rastro Num SE1
			FIF->FIF_PARC   := aRegConc[nCount][8]						//Rastro Parcela SE1
			FIF->FIF_TIPO   := aRegConc[nCount][7]						//Rastro Tipo SE1
			
			FIF->(MsUnlock())
		EndIf
	EndIf
	
	If Empty(cIsThread)
		IncProc()
	EndIf
		
Next nCount

//Restaura areas
RestArea(aAliasFIF)
RestArea(aArea)
	
Return Nil

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910SelReg
Funcao usada para atualizar a selecao do registro que esta posicionado ou de 
todos do array ou ordenar os registros  

@type Function
@author Rafael Rosa da Silva
@since 08/06/2009
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910SelReg( aDados, oObj, oSelec, oNSelec, nColPos, nPos, lCheck, aNaoConc, nPosNConc, oNaoConc, oBlcSelec )
Local nI		:= 0	//Variavel contadora
	
Default nPos	:= 0
Default nColPos	:= 1
Default lCheck	:= .T.
	
oSelec		:= LoadBitmap(GetResources(), "BR_VERDE")	//Objeto de tela para mostrar como marcado um registro
oNSelec		:= LoadBitmap(GetResources(), "BR_BRANCO")	//Objeto de tela para mostrar como desmarcado um registro
oBlcSelec	:= LoadBitmap(GetResources(), "BR_PRETO")	//Objeto de tela para mostrar como desmarcado um registro

//Itens baixados
If nPos <> 0 .And. ValType(nPosNConc) <> "U"
	If Alltrim(oObj:aArray[nPos][5]) <> Alltrim(aNaoConc[nPosNConc][14]) .And. MV_PAR14 == 1
		MsgStop(STR0116)			//"NSU e Nº Comprovante selecionados estão divergentes"
		Return()
	ElseIf aNaoConc[nPosNConc][1]:cName == "BR_PRETO"
		MsgStop(STR0132)
		Return()
	Endif

	If Alltrim(oObj:aArray[nPos][1]:cName) == "BR_VERMELHO"
		Return()
	Else
		If !Empty(aNaoConc)
			If (Alltrim(oObj:aArray[nPos][1]:cName) == "BR_BRANCO" .AND. (aNaoConc[nPosNConc][1]:cname == "BR_VERDE" .OR. ;
					aNaoConc[nPosNConc][1]:cname == "BR_VERMELHO"))
				Return()
			EndIf
		EndIf
	EndIf
EndIf
	
If nColPos == 1 .AND. lCheck //Atualiza selecao do registro posicionado
	If nPos > 0
		If Alltrim(oObj:aArray[nPos][1]:cName) == "BR_BRANCO"
			If Empty(aNaoConc)
				If aDados[nPos][20] = STR0104 //"OK"
					oObj:aArray[nPos][1] := oSelec
				Else
					MsgStop(STR0101)			//"Este registro não pode ser selecionado, pois não existe a conta cadastrada."
					Return()
				EndIf
			Else
				If aNaoConc[nPosNConc][20] = STR0104 //"OK"
					oObj:aArray[nPos][1]:cName := "BR_VERDE"
				Else
					MsgStop(STR0101) 			//"Este registro não pode ser selecionado, pois não existe a conta cadastrada."
					Return()
				EndIf
			EndIf
		ElseIf Alltrim(oObj:aArray[nPos][1]:cName) == "BR_PRETO"
			MsgStop(STR0133)			//"Este registro não pode ser selecionado, pois não existe a conta cadastrada."
			Return()
		ElseIf Alltrim(oObj:aArray[nPos][1]:cName) == "BR_VERMELHO"
			MsgStop(STR0134)
			Return()
		ElseIf Alltrim(oObj:aArray[nPos][1]:cName) == "BR_AMARELO"
			MsgStop(STR0052)
			Return()
		Else
			If Empty(aNaoConc)
				//aDados[nPos][1] := oNSelec
				oObj:aArray[nPos][1] := oNSelec
			Else
				//Desmarca selecao dos nao conciliados
				//Verifica se o registro selecionado da FIF eh o mesmo do momento da selecao.
				If oNaoConc:aArray[nPosNConc][22] <> oObj:aArray[nPos][15] .and. (MV_PAR14 == 1) .OR. oNaoConc:aArray[nPosNConc][1]:cName <> "BR_VERDE" .and. (MV_PAR14 == 1)
					MsgStop(STR0113)  //"Não é possível desfazer a seleção, porque o registro selecionado da FIF não corresponde ao da SE1."
					Return()
				Else
					oObj:aArray[nPos][1] := oNSelec
				EndIf
					
			EndIf
		EndIf
	Else
		If Len(aDados) == 1
			MsgStop(STR0102)					//"Não existe registro para selecionar"
			Return()
		EndIf
		For nI := 1 to Len(aDados)
			If Alltrim(oObj:aArray[nI][1]:cName) <> "BR_VERMELHO"
				If Alltrim(oObj:aArray[nI][1]:cName) == "BR_BRANCO"
					//aDados[nI][1] := oSelec
					oObj:aArray[nI][1] := oSelec
				ElseIf Alltrim(oObj:aArray[nI][1]:cName) == "BR_PRETO"
					oObj:aArray[nI][1] := oBlcSelec
				Else
					//aDados[nI][1] := oNSelec
					oObj:aArray[nI][1] := oNSelec
				EndIf
			EndIf
		Next nI
	EndIf
Else //Ordena registros
	aDados := aSort(aDados,,,{|x,y| x[nColPos] <= y[nColPos] })
EndIf
	
	//Atualiza Objeto oNaoConc
If (ValType(aNaoConc) <> "U" .AND. Len(aNaoConc) > 0)
	If Alltrim(oObj:aArray[nPos][1]:cName) == "BR_BRANCO"
		oNaoConc:aArray[nPosNConc][1] := oNSelec
		
		//Limpa os dados quando registro for desmarcado
		oNaoConc:aArray[nPosNConc][22] 	:= 0 							//recno SE1
		oNaoConc:aArray[nPosNConc][5] 	:= ""							//prefixo SE1
		oNaoConc:aArray[nPosNConc][7] 	:= ""							//tipo SE1
		oNaoConc:aArray[nPosNConc][8] 	:= ""							//parcela SE1
		oNaoConc:aArray[nPosNConc][6] 	:= ""							//num SE1
		oNaoConc:aArray[nPosNConc][27] 	:= ""							//loja SE1
	ElseIf Alltrim(oObj:aArray[nPos][1]:cName) == "BR_PRETO"
		oNaoConc:aArray[nPosNConc][1] := oBlcSelec
	Else
		oNaoConc:aArray[nPosNConc][1]:cName := "BR_VERDE"
		//Atribui os valores do se1 no array da fif
		oNaoConc:aArray[nPosNConc][22] 	:= oObj:aArray[nPos][15]		//recno se1
		oNaoConc:aArray[nPosNConc][5] 	:= oObj:aArray[nPos][7]		//prefixo se1
		oNaoConc:aArray[nPosNConc][7] 	:= oObj:aArray[nPos][10]		//tipo se1
		oNaoConc:aArray[nPosNConc][8] 	:= oObj:aArray[nPos][9]		//parcela se1
		oNaoConc:aArray[nPosNConc][6] 	:= oObj:aArray[nPos][8]		//num se1
		oNaoConc:aArray[nPosNConc][27] 	:= oObj:aArray[nPos][12]		//loja se1
	EndIf

	oNaoConc:Refresh()
EndIf
	
oObj:Refresh()
	
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} FA910RES
Função responsável por manter o layout da janela, indepedentemente da resolução
horizontal de tela onde o client está sendo executado

@type Function
@author Norbert, Ernani e Mansano
@since 10/05/2005
@version 12
/*/
//-------------------------------------------------------------------------------------
Static Function FA910ARES( nTam )
Local nHRes := oMainWnd:nClientWidth // Resolucao horizontal do monitor
	
If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
	nTam *= 0.8
ElseIf (nHRes == 798) .OR. (nHRes == 800)		// Resolucao 800x600
	nTam *= 1
Else	// Resolucao 1024x768 e acima
	nTam *= 1.28
EndIf

Return Int(nTam)

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910AtuDiv
Localiza as divergencias em Conciliados Parcialmente para exibir no Rodape                                        

@type Function
@author Alessandro Santos
@since 17/11/2009
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910AtuDiv( aConcPar, aIndic, oConcPar, oIndic )
Local nPos	:= oConcPar	//Posicao Titulo Conciliado Parcialmente
Local aAux	:= {}		//Array auxiliar
Local nI	:= 0		//Variavel para contador
	
//Verifica se arrays nao estao vazios
If aConcPar[1][14] <> ""
		
	//Compara item do Rodape com itens Sitef Conciliados Parcialmente para encontrar referencia
	For nI := 1 To Len(aIndic)
		If (aIndic[nI][9] == aConcPar[nPos][5] .AND. aIndic[nI][10] == aConcPar[nPos][6];
			.AND. aIndic[nI][11] == aConcPar[nPos][7] .AND. aIndic[nI][7] == aConcPar[nPos][8];
			.AND. aIndic[nI][8] == aConcPar[nPos][15])
			
			aAdd(aAux,aIndic[nI])
		EndIf
	Next nI
		
		//Atualiza Objeto oIndic
	If Len(aAux) > 0
		oIndic:SetArray(aAux)
		oIndic:bLine := {||aEval(aAux[oIndic:nAt],{|z,w| aAux[oIndic:nAt,w]})}
		oIndic:Refresh()
	EndIf
		
EndIf

Return

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910AtuMan
Atualizacao Dinamica da Aba Conciliados Manualmente apos a Conciliacao de 
item Nao Conciliado                                                               

@type Function
@author Alessandro Santos
@since 11/12/2009
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910AtuMan( aConcMan, oConcMan, aTitulos, aDados, nPos, nPosCol, oRedSelec, oObj, oTitulos )
Local aArea		:= GetArea()		//Salva area atual
Local aAliasSE1	:= SE1->(GetArea())	//Salva area SE1
Local aAliasFIF	:= FIF->(GetArea())	//Salva area FIF
Local aColsAux	:= {}				//Array auxiliar na montagem do Array Conciliados manualmente
	
//Posiciona Titulo baixado no SE1
dbSelectArea("SE1")
SE1->(dbSetOrder(1))
SE1->(dbSeek(xFilial("SE1")+aTitulos[nPos][7]+aTitulos[nPos][8]+aTitulos[nPos][9]+aTitulos[nPos][10]))
	
//Posiciona arquivo SITEF Conciliado
dbSelectArea("FIF")
FIF->(dbSetOrder(5))
FIF->(dbSeek(xFilial("FIF")+DtoS(aDados[nPosCol][10])+aDados[nPosCol][14]+aDados[nPosCol][15]))
	
//Atualizacao do Array Conciliados Manualmente
aAdd(aColsAux,"")					//Status
aAdd(aColsAux, aDados[nPosCol][2])	//Codigo do Estabelecimento Sitef
aAdd(aColsAux, aDados[nPosCol][3])	//Codigo da Loja Sitef
aAdd(aColsAux, aDados[nPosCol][4])	//Codigo do Cliente (Administradora)
aAdd(aColsAux, aTitulos[nPos][7])	//Prefixo do titulo Protheus
aAdd(aColsAux, aTitulos[nPos][8])	//Numero do titulo Protheus
aAdd(aColsAux, aTitulos[nPos][10])	//Tipo do titulo Protheus
aAdd(aColsAux, aTitulos[nPos][9])	//Numero da parcela Protheus
aAdd(aColsAux, aDados[nPosCol][9])	//Numero do Comprovante Sitef
aAdd(aColsAux, aDados[nPosCol][10])	//Data da Venda Sitef
aAdd(aColsAux, aDados[nPosCol][11])	//Data de Credito Sitef
aAdd(aColsAux, aDados[nPosCol][12])	//Valor do titulo Protheus
aAdd(aColsAux, aDados[nPosCol][13])	//Valor liquido Sitef
aAdd(aColsAux, aDados[nPosCol][14])	//Numero NSU Sitef
aAdd(aColsAux, aDados[nPosCol][15])	//Numero da parcela Sitef
aAdd(aColsAux, aDados[nPosCol][16])	//Documento TEF Protheus
aAdd(aColsAux, aDados[nPosCol][17])	//NSU Sitef Protheus
aAdd(aColsAux, aDados[nPosCol][18])	//Vencimento real do titulo
	
aAdd(aConcMan,aColsAux)
	
//Atualizacao do Objeto na Aba Conciliados Manualmente
oConcMan:SetArray(aConcMan)
oConcMan:bLine := {||aEval(aConcMan[oConcMan:nAt],{|z,w| aConcMan[oConcMan:nAt,w]})}
oConcMan:Refresh()
	
//Atualizacao do Objeto na Aba Nao Conciliados (Rodape)
aDel(aTitulos,nPos)
aSize(aTitulos,Len(aTitulos)-1)
oTitulos:SetArray(aTitulos)
oTitulos:bLine := {||aEval(aTitulos[oTitulos:nAt],{|z,w| aTitulos[oTitulos:nAt,w]})}
oTitulos:Refresh()
	
//Restaura Areas
RestArea(aAliasSE1)
RestArea(aAliasFIF)
RestArea(aArea)
	
Return(.T.)

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910Browse
Tela com o browse dos lotes para selecionar quais lotes serao selecionados 
para o processo manual                       

@type Function
@author Unknown
@since 06/01/2011
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910Browse( aBrowse )
Local nX := 0	//Variavel Contadora
Local aX := {}	//Array de Retorno
	
Default aBrowse := {}
	
For nX := 1 To Len( aBrowse )
	aAdd( aX, aBrowse[nX] )
Next

Return aX

//---------------------------------------------------------------------------
/*/{Protheus.doc} CreateTMP
Cria tabela temporaria para armazenar registro conciliados, não conciliadas 
evitando ascan em array                    

@type Function
@author Unknown
@since 07/08/2013
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function CreateTMP( aCampos, cAliasSitef, aChave )
Local aSaveArea	:= GetArea()

If Select(cAliasSitef) > 0
	A910CLOSEAREA(cAliasSitef)
EndIf

//Cria tabela temporária no banco de dados 
_oFINA910A := FwTemporaryTable():New(cAliasSitef)
_oFINA910A:SetFields(aCampos)
_oFINA910A:AddIndex("1", aChave)
_oFINA910A:Create()

RestArea( aSaveArea )

Return nil

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910CLOSEAREA
Fechamento da tabela temporaria                    

@type Function
@author Unknown
@since 07/08/2013
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910CLOSEAREA( cAliasSitef )

If Select(cAliasSitef) > 0 
	(cAliasSitef)->(DbCloseArea())
Endif

//Deleta a tabela temporária no banco, caso já exista
If(_oFINA910A <> NIL)
	_oFINA910A:Delete()
	_oFINA910A := NIL
EndIf

Return Nil

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910VLDBCO
Validação do banco               

@type Function
@author Pedro Pereira Lima
@since 07/08/2013
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910VLDBCO( cBanco, cAgencia, cConta )                                                   
Local lRet		:= .T.
Local nSubBco	:= IIf(Len(cBanco)   - nTamBanco   <= 0, 1, (Len(cBanco)   - nTamBanco  ) + 1)
Local nSubAge	:= IIf(Len(cAgencia) - nTamAgencia <= 0, 1, (Len(cAgencia) - nTamAgencia) + 1)
Local nSubCC	:= IIf(Len(cConta)   - nTamCC      <= 0, 1, (Len(cConta)   - nTamCC     ) + 1)
Local nPos		:= 0

If __cFilSA6 == Nil
	__cFilSA6	:= xFilial( 'SA6' )
Endif

cBanco		:= padr(SubStr(cBanco,nSubBco,nTamBanco),nTamBanco)
cAgencia	:= padr(SubStr(cAgencia,nSubAge,nTamAgencia),nTamAgencia)
cConta		:= padr(SubStr(cConta,nSubCC,nTamCC),nTamCC)

nPos := Ascan( __aBancos, {|x| x[1] == __cFilSA6 .And. x[2] == cBanco .And. x[3] == cAgencia .And. x[5] == cConta } )
lRet := ( nPos > 0 ) 

If lRet
	If __aBancos[nPos,7] == '1'
		lRet := .F.
	ElseIf !Empty( __aBancos[nPos,8] ) .And. __aBancos[nPos,8] == '1'
		lRet := .F.
	Endif 
Endif

Return lRet

//---------------------------------------------------------------------------
/*/{Protheus.doc} GenRandThread
Controle de numeração das threads               

@type Function
@author Pedro Pereira Lima
@since 30/10/2013
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function GenRandThread()
Local nThreadId := nRandThread

While nRandThread == nThreadId .Or. nRandThread == 0
	nRandThread := Randomize(10000,29999)
EndDo

nThreadId := nRandThread

Return nThreadId

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910aIniVar
Inicia as variaveis staticas utilizadas no fonte               

@type Function
@author Unknown
@since 21/01/2014
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910aIniVar()
 
If __nThreads == Nil 
	__nThreads	:= SuperGetMv( "MV_BLATHD" , .T. , 1 )	// Limite de 20 Threads permitidas
EndIf

If __nLoteThr == Nil
	__nLoteThr	:= SuperGetMv( "MV_BLALOT" , .T. , 50 )	// Quantidade de registros por lote
Endif

__nThreads := If( (__nThreads > 20) , 20 , __nThreads )

If __lProcDocTEF == Nil
    __lProcDocTEF  := SuperGetMv( "MV_BLADOC" , .T. , .F. ) // Verifica se irá processar pelo DOCTEF ou pelo NSUTEF. Padrão é pelo NSUTEF
Endif

If nTamBanco == Nil
	nTamBanco		:= TAMSX3("A6_COD")[1]
Endif

If nTamAgencia == Nil 
	nTamAgencia	:= TamSX3("A6_AGENCIA")[1]
Endif

If nTamCC == Nil
	nTamCC		:= TAMSX3("A6_NUMCON")[1]
Endif

If nTamCheque == Nil
	nTamCheque		:= TAMSX3("EF_NUM")[1]
Endif

If nTamNatureza == Nil
	nTamNatureza	:= TAMSX3("ED_CODIGO")[1]
Endif

If lMEP == Nil 
	lMEP		:= AliasInDic("MEP")
Endif

If nTamParc == Nil
	nTamParc		:= TamSX3("FIF_PARCEL")[1]
Endif

If nTamParc2 == Nil
	nTamParc2		:= TamSX3("FIF_PARALF")[1]
Endif

If lTamParc == Nil
	lTamParc	:= TamSX3("E1_PARCELA")[1] == TamSX3("FIF_PARCEL")[1]
Endif

If lA6MSBLQL == Nil
	lA6MSBLQL := ( SA6->(FieldPos( 'A6_MSBLQL') ) > 0 )
Endif

If lFifRecSE1 == Nil
    lFifRecSE1 := ( FIF->(FieldPos( 'FIF_RECSE1' ) ) > 0 )
Endif

If nTamNSUTEF == Nil 
    nTamNSUTEF := TamSX3("FIF_NSUTEF")[1]
Endif

If nTamDOCTEF == Nil .And. __lDocTef 
    nTamDOCTEF := TamSX3("FIF_DOCTEF")[1]
Endif

ProcLogAtu(STR0138,STR0152)

// Efetua a carga dos bancos
LoadBanco()

ProcLogAtu(STR0138,STR0153)

Return

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910EfetuaBX
Efetua a baixa do titulo por lote ou individual               

@type Function
@author Unknown
@since 29/04/2011
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910EfetuaBX( aLotes, oDlg, aRegConc, lRet )
Local aTitulosBx	:= {}
Local lMsErroAuto
Local nCount		:= 0									//Contador utilizado para varrer o array da FIF
Local lOk			:= .F.									//Controla se a baixa por lote foi realizada com sucesso
Local cChave		:= "A910EFETUABX_THRD"
Local nCont			:= 0
Local aRecnosAux	:= {}	
Default lRet		:= lOk

If cConcilia == 2 //Baixa por lote

	If __nThreads > 1
		lRet := A910ThrLote( aLotes, aRegConc, oDlg, lRet )
	Else
		For nCount := 1 To Len( aLotes )
				
			lOk	:= .F.            
			
			aTitulosBX := aLotes[nCount][9]
			
			IncProc(STR0106 + ", " + STR0111 + aLotes[nCount][1] + STR0112 + AllTrim( Str( Len( aTitulosBX ) ) ) + ")") //"Aguarde..."#(Lote: "#" / Qtde Títulos: "
			
			If FBxLotAut("SE1", aTitulosBX, aLotes[nCount][5], aLotes[nCount][6], aLotes[nCount][7],,aLotes[nCount][1],, aLotes[nCount][8])
				lOk	:= .T.
			Else 
			    lOk := .F.
				MsgStop (STR0056,STR0057) //"Inconsistencia encontradas no processo de Baixas por Lote. esta interface será encerrada para garantir a integridade dos dados na situação de baixa por lote."###"Operação Cancelada"
				Exit
			EndIf
		Next nCount			
	EndIf
	
Else  
	//Baixa individual
	lMsErroAuto	:= .F.
	
	aTitulosBX := aLotes
	
	MSExecAuto({|x, y| FINA070(x, y)}, aTitulosBX, 3)
	
	//Verifica se ExecAuto deu erro
	lRet := !lMsErroAuto

	If !lRet
		MostraErro()
		DisarmTransaction()
	EndIf
EndIf

If !lRet
   MsgStop(STR0056,STR0057) //"Inconsistencia encontradas no processo de Baixas por Lote. esta interface será encerrada para garantir a integridade dos dados na situação de baixa por lote."###"Operação Cancelada"
   ProcLogAtu(STR0149,STR0056)
   oDlg:End()
Endif

Return lRet

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910ThrLote
Efetua o controle das threads da conciliação               

@type Function
@author Unknown
@since 21/01/2014
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910ThrLote( aLotes, aRegConc, oDlg, lRet )
Local oModelBxR
Local oSubFKA
Local oSubFK5
Local aTitulosBX	:= {}
Local lOk			:= .T.
Local lFa110Tot		:= ExistBlock( 'FA110TOT' )
Local nIx			:= 0
Local lBxCnab		:= GetMv('MV_BXCNAB') == 'S'
Local cLog			:= ''
Local cCamposE5		:= ''
Local cBco110		:= '' 
Local cAge110		:= ''
Local cCta110		:= ''
Local cLoteFin		:= ''
Local cNatLote		:= FINNATMOV( 'R' )
Local cMyUId		:= 'F910_THREAD_ID' //Definição do nome da seção para controle de variáveis "globais"
Local cKeyId		:= 'F910_KEY'		//Definição da chave para controle de variáveis "globais"
Local aValor		:= {}				//Array que armazenará os valores "globais"
Local nX			:= 0
Local lSpbInUse 	:= SpbInUse()

Private oThredSE1	:= Nil	//Objeto controlador de MultThreads
Private nValorTef	:= 0

ProcRegua(Len(aLotes))

For nIx := 1 TO Len( aLotes )

	lOk := A910VldLote( aLotes[nIx] )

	If !lOk
		Exit	
	EndIf
Next nIx

If lOk
	//Defino a seção, disponibilizando variáveis globais que podem ser enxergadas nas threads que serão abertas
	VarSetUID( cMyUId )
	
	//Atribuo o valor inicial do array (em branco) para uso dentro das threads
	VarSetA( cMyUId, cKeyId, aValor )
	
	For nIx := 1 TO Len( aLotes )

		// Objeto controlador de Threads
		oThredSE1 := FWIPCWait():New( SubStr( 'FA110_' + AllTrim(Str(GenRandThread())),1,15) , 10000 )
		
		oThredSE1:SetThreads(__nThreads)
		oThredSE1:SetEnvironment(cEmpAnt,cFilAnt)
		
		oThredSE1:Start( 'A910ATHRBX' )
		
		aTitulosBX := AClone( aLotes[nIx] )
		
		If __lConoutR
			ConoutR( STR0106 + ', '+ STR0111 + aTitulosBX[1] + STR0112 + AllTrim( Str( Len( aTitulosBX[9] ) ) ) + ')' )
		EndIf 
		
		IncProc( STR0106 + ', ' + STR0111 + aTitulosBX[1] + STR0112 + AllTrim( Str( Len( aTitulosBX[9] ) ) ) + ')') //"Aguarde..."#(Lote: "#" / Qtde Títulos: "
       
		ProcLogAtu( STR0138, StrZero( ThreadId(),10) + ' ' + STR0111 + aTitulosBX[1] + STR0112 + AllTrim( Str( Len( aTitulosBX[9] ) ) ) + ')')
	
		lOk := A910APreBx( oThredSE1, aTitulosBX, aRegConc )
		
		If !lOk
			lRet := .F.
			Exit
			
			oThredSE1:Stop() //Metodo aguarda o encerramento de todas as threads antes de retornar o controle.			
		Else

			oThredSE1:Stop() //Metodo aguarda o encerramento de todas as threads antes de retornar o controle.

			//Obtenho o array que foi alimentado pelas threads
			VarGetA( cMyUId, cKeyId, @aValor )
			
			//Varro o array atrás dos valores totais gravados pelas threads que foram executadas
			For nX := 1 To Len( aValor )
				nValorTef += aValor[nX]
			Next nX
	
			//Gera registro totalizador no SE5, caso baixa seja
			//aglutinada (BX_CNAB=S)
			If nValorTef > 0 .And. lBxCnab
				cBco110		:= PadR( aTitulosBX[5], nTamBanco	)
				cAge110		:= PadR( aTitulosBX[6], nTamAgencia	)
				cCta110		:= PadR( aTitulosBX[7], nTamCC		)
				cLoteFin	:= aTitulosBX[1]
				dBaixa		:= aTitulosBX[8]
	
				SE1->( DbSetOrder(1) )
				SE1->( DbSeek( xFilial('SE1') + aTitulosBX[1] + aTitulosBX[2] + aTitulosBX[3] + aTitulosBX[4] + aTitulosBX[5] + aTitulosBX[7] ) )
				
				//Define os campos que não existem nas FKs e que serão gravados apenas na E5, para que a gravação da E5 continue igual
				//Estrutura para o E5_CAMPOS: "{{'SE5->CAMPO', Valor}, {'SE5->CAMPO', Valor}}|{{'SE5->CAMPO', Valor}, {'SE5->CAMPO', Valor}}"
				cCamposE5 := "{"
			
			   	oModelBxR := FWLoadModel( 'FINM030' )
				oModelBxR:SetOperation( MODEL_OPERATION_INSERT ) //Inclusão
				oModelBxR:Activate()
				oModelBxR:SetValue( 'MASTER', 'E5_GRV'	, .T.	) //Informa se vai gravar SE5 ou não 
				oModelBxR:SetValue( 'MASTER', 'NOVOPROC', .T.	) //Informa que a inclusão será feita com um novo número de processo
				
				//Dados do Processo
				oSubFKA := oModelBxR:GetModel( 'FKADETAIL' )
				oSubFKA:SetValue( 'FKA_IDORIG', FWUUIDV4()	)
				oSubFKA:SetValue( 'FKA_TABORI', 'FK5'		)
				
				//Informacoes do movimento
				oSubFK5 := oModelBxR:GetModel( 'FK5DETAIL' )
				oSubFK5:SetValue( 'FK5_VALOR'	, nValorTef										)
				oSubFK5:SetValue( 'FK5_TPDOC'	, 'VL'											)
				oSubFK5:SetValue( 'FK5_BANCO'	, cBco110										)
				oSubFK5:SetValue( 'FK5_AGENCI'	, cAge110										)
				oSubFK5:SetValue( 'FK5_CONTA'	, cCta110										)
				oSubFK5:SetValue( 'FK5_RECPAG'	, 'R'											)
				oSubFK5:SetValue( 'FK5_HISTOR'	, STR0164 + " / " + STR0165 + ": " + cLoteFin	) // "Baixa Automatica / Lote: "	
				oSubFK5:SetValue( 'FK5_DTDISP'	, dDataBase										)
				oSubFK5:SetValue( 'FK5_FILORI'	, FilBxLote()									)
				oSubFK5:SetValue( 'FK5_ORIGEM'	, FunName()										)
				oSubFK5:SetValue( 'FK5_LOTE'	, cLoteFin										)
				oSubFK5:SetValue( 'FK5_NATURE'	, cNatLote										) 
				oSubFK5:SetValue( 'FK5_MOEDA'	, StrZero( SE1->E1_MOEDA, 2 )					)
				
				oSubFK5:SetValue( 'FK5_DATA', dBaixa )
				cCamposE5 += '{"E5_DTDIGIT",STOD("' + DtoS( dDataBase ) + '")}'
				cCamposE5 += ',{"E5_DTDISPO",STOD("' + DtoS( dBaixa ) + '")}'
				
				If lSpbInUse
					cCamposE5 += ',{"E5_MODSPB","1"}'
				Endif
				
				cCamposE5 += ',{"E5_LOTE","' + cLoteFin + '"}'
				cCamposE5 += '}'
				
				oModelBxR:SetValue( 'MASTER', 'E5_CAMPOS', cCamposE5 ) //Informa os campos da SE5 que serão gravados indepentes de FK5
			
				If oModelBxR:VldData()		
					oModelBxR:CommitData()
					SE5->( dbGoto( oModelBxR:GetValue( 'MASTER', 'E5_RECNO' ) ) )
				Else
					lRet := .F.
					cLog := cValToChar(oModelBxR:GetErrorMessage()[MODEL_MSGERR_IDFIELDERR]) + ' - '
				    cLog += cValToChar(oModelBxR:GetErrorMessage()[MODEL_MSGERR_ID]) + ' - '
				    cLog += cValToChar(oModelBxR:GetErrorMessage()[MODEL_MSGERR_MESSAGE])        	
				    
				    Help( ,,'M030VALID',,cLog, 1, 0 )	            
				EndIf
				
				oModelBxR:DeActivate()
				oModelBxR:Destroy()
				
				// PONTO DE ENTRADA FA110TOT
				// ExecBlock para gravar dados complementares ao registro totalizador
				If lFa110Tot
					Execblock( 'FA110TOT', .F., .F. )
				EndIf
			
				// Atualiza saldo bancario
				AtuSalBco( cBco110, cAge110, cCta110, SE5->E5_DATA, SE5->E5_VALOR, '+' )
			EndIf	

			aValor := {}

			//Atribuo o valor inicial do array (em branco) para uso dentro das threads
			VarSetA( cMyUId, cKeyId, aValor )

			//Zero o valor da variável, evitando que ocorra somatória incorreta dos totais
			nValorTef := 0
					
		EndIf

		FreeObj( oThredSE1 )
		
	Next nIx 
	
	IncProc( STR0154 )

	oThredSE1 := Nil

	//Deleto a seção após sua utilização
	VarClean( cMyUId )
EndIf

Return lOk

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910VldLote
Efetua a valiação do lote de processamento dos lotes               

@type Function
@author Unknown
@since 21/01/2014
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910VldLote( aLotes )
Local lOk		:= .T.
Local cBanco	:= PADR(aLotes[5],nTamBanco  )
Local cAgencia	:= PADR(aLotes[6],nTamAgencia)
Local cConta	:= PADR(aLotes[7],nTamCC     )

//Verifico informacoes para processo
If Empty(cBanco) .or. Empty(cAgencia) .or. Empty(cConta) 
	Help(" ",1,"BXLTAUT1",,STR0049, 1, 0 )		//"Informações incorretas não permitem a baixa automática em lote. Verifique as informações passadas para a função FBXLOTAUT()"
	lOk		:= .F.
ElseIf !CarregaSa6(@cBanco,@cAgencia,@cConta,.T.,,.F.)
	lOk		:= .F.
ElseIf Empty(aLotes[9])
	Help(" ",1,"RECNO")
	lOk		:= .F.
Endif

Return lOk

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910APreBx
Inicia a preparação das baixas dos cartões               

@type Function
@author Unknown
@since 21/01/2014
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function A910APreBx( oThread, aTitulosBX, aRegConc )
Local aRecnosAux    := {}
Local cChave        := "FA110BXAUT_THRD"
Local cBanco        := PADR(aTitulosBX[5],nTamBanco  )
Local cAgencia      := PADR(aTitulosBX[6],nTamAgencia)
Local cConta        := PADR(aTitulosBX[7],nTamCC     )
Local cCheque       := ''
Local cLoteFin      := aTitulosBX[1]
Local cNatureza     := Nil
Local aRecnos       := aTitulosBX[9]
Local lOk           := .T.
Local lBaixaVenc    := lUseFIFDtCred	//se deve gravar a data de credito na E1_BAIXA
Local nIx           := 0
Local nCont         := 0
Local nContAux		:= 0
Local nQtLote		:= 0

Private dBaixa      := aTitulosBX[8]

If ( Len( aRecnos ) % __nThreads ) > 0 //Possui resto de divisão 
	nQtLote := Int( Len( aRecnos ) / __nThreads ) + 1
Else
	nQtLote := Int( Len( aRecnos ) / __nThreads )
EndIf

If !LockByName( cChave, .F. , .F. )
	Help( " " ,1, cChave ,,STR0155,1, 0 )
Else
	// Abertura de Threads
	ProcRegua( Len( aRecnos ) )
					
	For nIx := 1 To Len( aRecnos )
		IncProc()
		nCont++
		nContAux++
		aAdd( aRecnosAux, aRecnos[nIx] )
	
		If nCont == nQtLote .Or. nContAux == Len( aRecnos )
           // Chamada da função A910ATHRBX( aTitulos, aRegConc )
           oThread:Go( {aRecnosAux,cBanco,cAgencia,cConta,cCheque,cLoteFin,cNatureza,dBaixa,lBaixaVenc}, aRegConc, .T. /*lThread*/ )
           Sleep(500)
           aRecnosAux	:= {}
           nCont		:= 0
		EndIf
	Next nIx

	// Fechamento das Threads   
	UnLockByName( cChave, .F. , .F. )
EndIf	

Return lOk

//---------------------------------------------------------------------------
/*/{Protheus.doc} A910ATHRBX
Rotina de controle das baixas. Inicializa uma trasação porpor thread. Caso 
caia, somente aquela thread é afetada.   

@type Function
@author Unknown
@since 21/01/2014
@version 12   
/*/
//---------------------------------------------------------------------------
Function A910ATHRBX( aTitulos, aRegConc, lThread )
Local lOk		:= .F.

Default lThread	:= .T.

lMsErroAuto := .F.

Conout( StrZero(ThreadId(),10) + STR0156 )
Fina110( 3, aTitulos, lThread )

//Verifica se ExecAuto deu erro
lOk := !lMsErroAuto

If lOk
    // se conseguiu efetuar a baixa, atualizo o registro da FIF
    lOk := AtualizaFIF( aTitulos, aRegConc )
Endif

If !lOk
   Conout( StrZero(ThreadId(),10) + STR0157 )
   Conout( MostraErro() )
   DisarmTransaction()
Endif

Conout( StrZero(ThreadId(),10) + STR0158 )

Return lOk

//---------------------------------------------------------------------------
/*/{Protheus.doc} AtualizaFIF
Efetua a baixa dos registros da FIF. Está na mesma transação da baixa por 
lote.                                          

@type Function
@author Unknown
@since 21/01/2014
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function AtualizaFIF( aTitulos, aRegConc )
Local aArea		:= GetArea()
Local lOk		:= .T.
Local nIx		:= 0
Local nPosFIF	:= 0
Local aTitAux	:= aTitulos[1]

For nIx := 1 TO Len( aTitAux )

	nPosFIF := aScan( aRegConc , {|x| x[22] == aTitAux[nIx] } )
	
	// se localizei o registro da FIF dentro do aTitulos e o recno da FIF não está em branco
	If nPosFIF > 0 .And. !Empty( aRegConc[nPosFIF][23] )
		DbSelectArea( 'FIF' )
		FIF->( DbGoTo( aRegConc[nPosFIF][23] ) )
			
		If FIF->( !Eof() ) .And. FIF->( Recno() ) == aRegConc[nPosFIF][23]
			RecLock("FIF",.F.)
			
			FIF->FIF_STATUS := "2"				    	//Conciliado
			FIF->FIF_PREFIX := aRegConc[nPosFIF][5]   	//Rastro Prefixo SE1
			FIF->FIF_NUM    := aRegConc[nPosFIF][6]   	//Rastro Num SE1
			FIF->FIF_PARC   := aRegConc[nPosFIF][8]   	//Rastro Parcela SE1
			FIF->FIF_TIPO   := aRegConc[nPosFIF][7]   	//Rastro Tipo SE1

			If lFifRecSE1
				FIF->FIF_RECSE1 := aRegConc[nPosFIF][22]    //Rastro Recno SE1
			EndIf			

			FIF->(MsUnlock())
		Else
			lOk := .F.
         
			ProcLogAtu(STR0149,STR0159 + Alltrim( Str( aRegConc[nPosFIF][23] ) ) + STR0160)         
		EndIf

	EndIf
Next nIx

RestArea( aArea )

Return lOk

//---------------------------------------------------------------------------
/*/{Protheus.doc} LoadBanco
Carrega todos os bancos utiliados na conciliação para a memoria. Evitando a 
busca repetida de dados no banco de dados

@type Function
@author Unknown
@since 21/01/2014
@version 12   
/*/
//---------------------------------------------------------------------------
Static Function LoadBanco()
Local aArea			:= GetArea()
Local bCondWhile	:= {|| .T. }
Local cQuery
Local cAliasSA6		:= "SA6"
Local cFilSA6		:= xFilial( 'SA6' )

// garanto que a variavel está limpa para o carregamento
__aBancos := {}

If __lDefTop == Nil
	__lDefTop := FindFunction("IFDEFTOPCTB") .And. IfDefTopCTB() 
EndIf

If __lDefTop
	cAliasSA6 := GetNextAlias()
	
	cQuery := "SELECT A6_FILIAL, A6_COD, A6_AGENCIA, A6_DVAGE, A6_NUMCON, A6_DVCTA, A6_BLOCKED"
	
	If lA6MSBLQL
		cQuery += ", A6_MSBLQL"
	Endif
	
	cQuery += "  FROM " + RetSqlName("SA6") + " SA6"
	cQuery += " WHERE SA6.A6_FILIAL = '" + cFilSA6 + "'"
	cQuery += "   AND SA6.D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery( cQuery )

	// verifica se temporario está aberto e tenta fechalo
	If Select( cAliasSA6 ) > 0
		DbSelectArea( cAliasSA6 )
		( cAliasSA6 )->( DbCloseArea() )
	Endif

	dbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQuery) , cAliasSA6 )
Else
	bCondWhile := {|| A6_FILIAL == cFilSA6 }
	(cAliasSA6)->( DbSetOrder(1) )
Endif

If Select( cAliasSA6 ) > 0
	DbSelectArea( cAliasSA6 )
	(cAliasSA6)->(DbGoTop())

	nCont := 0
	While (cAliasSA6)->(!Eof()) .And. Eval( bCondWhile )
		// adiciono os bancos a serem utilizados na busca, otimização do carregamento dos dados
		Aadd( __aBancos,	{	(cAliasSA6)->A6_FILIAL;
							,	(cAliasSA6)->A6_COD;
						 	,	(cAliasSA6)->A6_AGENCIA;
							,	(cAliasSA6)->A6_DVAGE;
							,	(cAliasSA6)->A6_NUMCON;
							,	(cAliasSA6)->A6_DVCTA;
							,	(cAliasSA6)->A6_BLOCKED;
							,	Iif( lA6MSBLQL, (cAliasSA6)->A6_MSBLQL, Nil );
							})
		(cAliasSA6)->( DbSkip() )
	EndDo
Endif

If __lDefTop
	// verifica se temporario está aberto e tenta fechalo
	If Select( cAliasSA6 ) > 0
		DbSelectArea( cAliasSA6 )
		( cAliasSA6 )->( DbCloseArea() )
	Endif
Endif

RestArea( aArea )

Return