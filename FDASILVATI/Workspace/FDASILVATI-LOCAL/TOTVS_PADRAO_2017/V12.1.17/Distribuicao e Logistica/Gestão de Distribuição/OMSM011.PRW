#INCLUDE "PROTHEUS.CH"
#INCLUDE "OMSM010.CH"	
#INCLUDE "FWMVCDEF.CH"

#DEFINE CRMARCA  1
#DEFINE CRCORBRW 2
#DEFINE CRALIAS  3
#DEFINE CRNOME   4
#DEFINE CRROTINA 5
#DEFINE CRMODEL  6
#DEFINE CRFILTRO 7

Static lUsaNewKey
Static lTmsRdpU  := SuperGetMV( 'MV_TMSRDPU',.F., 'N' ) <> 'N'  //F-Fechamento, S=Saida, C=Chegada, N=Não Utiliza o Romaneio unico por Lote de Redespacho

//-----------------------------------------------------
/*/ Idem OMSM010 restrio ao SIGAGFE
@author Felipe Machado de Oliveira
@version P11
@since 18/04/2013
/*/
//------------------------------------------------------
Function OMSM011()
Local aSize     := {}
Local aObjects  := {}
Local aListBox  := {}
Local aInfo     := {}
Local aPosObj   := {}
Local oOk       := LoadBitMap(GetResources(),"LBOK")
Local oNo       := LoadBitMap(GetResources(),"LBNO")
Local oBtn01
Local oBtn02
Local lIntAtiva := .T.
Local lIntGFE := SuperGetMv("MV_INTGFE",.F.,.F.)
Local cIntGFE2 := SuperGetMv("MV_INTGFE2",.F.,"2")
Local cIntNFS := SuperGetMv("MV_GFEI11",.F.,"2")
Local nPosi := 20

Private oVerde    := LoadBitmap( GetResources()	,	'BR_VERDE'		)
Private oAmarelo	:=	LoadBitmap( GetResources()	,	'BR_AMARELO'	)
Private oListBox	:= Nil
Private oDlg		:= Nil
Private oQtdDoc	:= Nil
Private oQtdMrk	:= Nil
Private nQtdDoc	:= 0
Private nQtdMrk	:= 0
Private lExecAuto	:= .F.
                             
//-- Checkbox
Private lAllMark:= .F.   // Usado para o controle da marca de todos os documentos
//-- Rotinas Marcadas
Private aRotMark:= {}

If lIntGFE <> .T. 
	Help( ,, STR0035,,STR0036, 1, 0) //"Atenção"##"ERP não possui integração com SIGAGFE (MV_INTGFE)."
	lIntAtiva := .F.
Else
	If !cIntGFE2 $ "1"
		Help( ,, STR0035,,STR0037, 1, 0) //"Atenção"##"A integração direta, sem o uso de EAI e TOTVSESB, não está ativa (MV_INTGFE2). Utilize o programa de Carga Inicial (OMSM010)."
		lIntAtiva := .F.
	EndIf
EndIf

If lIntAtiva

	CursorWait()

	//-- Array com as rotinas a serem integradas GFE x Protheus  
	Aadd(aListBox,{'2', oVerde, 'SA1',STR0001 ,'MATA030','MATA030_SA1', NIL }) //Cadastro de Clientes
	Aadd(aListBox,{'2', oVerde, 'SA2',STR0002 ,'MATA020','MATA020_SA2', NIL }) //Cadastro de Fornecedores
	Aadd(aListBox,{'2', oVerde, 'DA3',STR0003 ,'OMSA060','OMSA060_DA3', NIL }) //Cadastro de Veiculo
	Aadd(aListBox,{'2', oVerde, 'DA4',STR0004 ,'OMSA040','OMSA040_DA4', NIL }) //Cadastro de Motoristas
	Aadd(aListBox,{'2', oVerde, 'SA4',STR0005 ,'MATA050','MATA050_SA4', NIL }) //Cadastro de Transportadoras
	Aadd(aListBox,{'2', oVerde, 'CC2',STR0006 ,'FISA010','FISA010_CC2', NIL }) //Cadastro de Municipios
	Aadd(aListBox,{'2', oVerde, 'DUT',STR0007 ,'TMSA530','TMSA530_DUT', NIL }) //Cadastro de Tipos de Veículo
	Aadd(aListBox,{'2', oVerde, 'CTT',STR0025 ,'CTBA030','CTBA030_CTT', NIL }) //Cadastro de Centro de Custo
	Aadd(aListBox,{'2', oVerde, 'CT1',STR0026 ,'CTBA020','CTBA020_CT1', NIL }) //Cadastro de Plano de Contas
	Aadd(aListBox,{'2', oVerde, 'SF2',STR0033 ,'MATA461','MATA461_SF2', NIL }) //Nota Fiscal de Saída
	Aadd(aListBox,{'2', oVerde, 'SF1',STR0038 ,'MATA103','MATA103_SF1', NIL }) //Documentos de Entrada
	Aadd(aListBox,{'2', oVerde, 'DAK',STR0039 ,'OMSA200','OMSA200_DAK', NIL }) //Montagem de Cargas
	Aadd(aListBox,{'2', oVerde, 'DFT',STR0050 ,'TMSAR05','TMSAR05_DFT', NIL }) //Redespacho

	CursorArrow()
	
	aSize    := MsAdvSize(.F. )
	aObjects := {}
	
	AAdd( aObjects, { 100, 020, .T., .F., .T.  } )
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, { 100, 020, .F., .F. } )

	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3, .T.  }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )
	
	DEFINE MSDIALOG oDlg TITLE STR0040 From aSize[7],0 to aSize[6],aSize[5] OF oMainWnd PIXEL //"Carga Inicial GFE"
	
		oPanel := TPanel():New(aPosObj[1,1],aPosObj[1,2],"",oDlg,,,,,CLR_WHITE,(aPosObj[1,3]), (aPosObj[1,4]), .T.,.T.)
		
		@ 005,005 CHECKBOX oAllMark VAR lAllMark PROMPT STR0009 SIZE 168, 08; //-- Marca/Desmarca Todos
		ON CLICK(OsM011All(aListBox)) OF oPanel PIXEL              
		
		//-- Cabecalho dos campos do Monitor.                                                        
		@ aPosObj[2,1],aPosObj[2,2] LISTBOX oListBox Fields HEADER;
		  "","",STR0010,STR0011, STR0012 SIZE aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1] PIXEL 
		   
		oListBox:SetArray( aListBox )
		oListBox:bLDblClick := { || OsM011Mrk(aListBox) }                              
		oListBox:bLine      := { || {	Iif(aListBox[ oListBox:nAT,CRMARCA ] == '1',oOk,oNo),;	
												aListBox[ oListBox:nAT,CRCORBRW],;				
												aListBox[ oListBox:nAT,CRALIAS ],;
												aListBox[ oListBox:nAT,CRROTINA],;
												aListBox[ oListBox:nAT,CRNOME  ]}}
		                                                    
		//-- Botoes da tela do monitor.
		@ aPosObj[3,1],aPosObj[3,4] - 100 BUTTON oBtn01 PROMPT STR0013 ACTION OsM011Leg() OF oDlg PIXEL SIZE 035,011 //-- "Legenda"
		@ aPosObj[3,1],aPosObj[3,4] - 060 BUTTON oBtn02 PROMPT STR0014 ACTION Iif(MsgYesNo(STR0015,STR0008),;        //--"Confirma o Processamento",Carga Inicial
			Processa( { || OsM011Proc(aListBox) }, , STR0041, .T. ),'') OF oDlg PIXEL SIZE 035,011 //"Transmitindo para o SIGAGFE"
		@ aPosObj[3,1],aPosObj[3,4] - 020 BUTTON oBtn03 PROMPT STR0019 ACTION OsM011Fil(@aListBox) OF oDlg PIXEL SIZE 035,011 //-- "Filtro"
		
		If cIntNFS == "1"
			@ aPosObj[3,1],aPosObj[3,4] + 020 BUTTON oBtn04 PROMPT "NFS Pend" ACTION OMSM012() OF oDlg PIXEL SIZE 035,011 //-- "NFS Pend"
			nPosi := 60
		EndIf
		
		@ aPosObj[3,1],aPosObj[3,4] + nPosi BUTTON oBtn05 PROMPT STR0020 ACTION oDlg:End() OF oDlg PIXEL SIZE 035,011 //-- "Sair" 
		
	ACTIVATE MSDIALOG oDlg CENTERED
	
EndIf
	
Return ( Nil )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³OsM011Leg ³ Autor ³Leandro Paulino			³Data ³05.05.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina da Legenda do Filtro da Rotina                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OsM011Leg()

BrwLegenda( STR0023		, STR0019,;				//--	"Status do Doc." # "Status"
			{{'BR_AMARELO' , STR0021 },;  		//-- Não Transmitido
			{'BR_VERDE'    , STR0022 }})  		//-- Documento Aguardando

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OsM011Mrk³  Autor ³ Leandro Paulino      ³ Data ³05.05.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca as rotinas no listbox                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OsM011Mrk()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMSM011                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OsM011Mrk(aListBox,nItem,lRefresh,lUmItem,lRetMark)
Local   nPosMrk := 0
Local	  nDocMrk := 0		
Local cIntNFE := SuperGetMv("MV_GFEI10",.F.,"2")
Local cIntNFS := SuperGetMv("MV_GFEI11",.F.,"2")
Local lNumProp:= OMSEMITMP()

Default nItem   := oListBox:nAt
Default lRefresh:= .T.
Default lUmItem := .T.
Default lRetMark:= .F.

If lUmItem
	aListBox[nItem,CRMARCA] := Iif(aListBox[nItem,CRMARCA] == '1','2','1')
	If(aListBox[nItem,CRMARCA]) == '1'
		nQtdMrk += 1 
		If aListBox[nItem,CRALIAS] == "SF2" .And. cIntNFS == "2"
			MsgInfo("Integração com Documento de Saída não está ativa. (MV_GFEI10)")
		EndIf
		
		If aListBox[nItem,CRALIAS] == "SF1" .And. cIntNFE == "2"
			MsgInfo("Integração com Documento de Entrada não está ativa. (MV_GFEI11)")
		EndIf
		
		If lNumProp .And. aListBox[nItem,CRALIAS] == "SA4"
			MsgInfo("Com a opção 'Numeração própria' do parâmetro 'Código Emitente' (MV_EMITMP) o cadastro de Transportadores no GFE ficará unificado com o de Fornecedores. Se necessário, sincronize os Fornecedores selecionando a tabela SA2.")
			aListBox[nItem,CRMARCA] := '2'
		EndIf

	ElseIf(aListBox[nItem,CRMARCA]) == '2'		
		nQtdMrk -= 1
	EndIf	
Else
	If lAllMark
		aListBox[nItem,CRMARCA] := '1'
		nQtdMrk += 1
	Else
		aListBox[nItem,CRMARCA] := '2'
		nQtdMrk := 0
	EndIf                                                                      
EndIf
nPosMrk := Ascan(aRotMark,{ | e | e[1]+e[2] == aListBox[nItem,CRALIAS]+aListBox[nItem,CRROTINA] })
If nPosMrk == 0
	Aadd(aRotMark,{ aListBox[nItem,CRROTINA], aListBox[nItem,CRALIAS], '' })
	nPosMrk := Len(aRotMark)
EndIf
aRotMark[nPosMrk,3] := aListBox[nItem,CRMARCA]
If lRefresh
	oListBox:Refresh()
EndIf
	 
Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OsM011All³  Autor ³ Leandro Paulino     ³ Data ³05.05.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca/Desmarca todas as rotinas                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OsM011All()    		                                      ³±±           		
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMSM011                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OsM011All(aListBox)
Local nI      := 0
Local lRefresh:= .T.
Local lUmItem := .F.

CursorWait()
nQtdMrk := 0

For nI := 1 To Len(aListBox)
	OsM011Mrk(aListBox,nI,lRefresh,lUmItem)
Next nI	

CursorArrow()

oListBox:Refresh()

Return Nil
               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³OsM011Proc  ³ Autor ³Leandro Paulino      ³ Data ³15.04.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina responsavel por enviar as tabelas para MaEnvEAI      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Param[1] - Array contendo as rotinas da tela                ³±±
±±³         ³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/            
Static Function OsM011Proc(aListBox)
Local nI			:= 0                     
Local aCargaIni	:= {}
Local aGetArea	:= GetArea()
Local ArqvLog := GFELog():New(STR0042, STR0040+" - "+STR0043, SuperGetMV('MV_GFEEDIL',.F.,'1')) //"Carga_Inicial_GFE"##"Carga Inicial GFE - Relatório de Erros de Integração"
Local cDrtLog := SuperGetMv("MV_DRTLOG",.F.,"")
Local lNumProp := OMSEMITMP()
Local cFilialTab := ''
	
Default aListBox  := {}

aCargaIni := OsM011Rot(aListBox)

ArqvLog:Add("------------------------------------------------------------------------------------------------------------------------")
ArqvLog:Add("| "+STR0044+" |              "+STR0045+"              | "+STR0046+" |                          STATUS                         ")//"ROTINA"##"CAMPOS CHAVE"##"CAMPO GFE"##"PROBLEMA"
ArqvLog:Add("------------------------------------------------------------------------------------------------------------------------")

For nI := 1 To Len(aCargaIni)
	If lNumProp .And. aCargaIni[nI,CRALIAS] == "SA4"
		Loop
	EndIf
	
	dbSelectArea(aCargaIni[nI,CRALIAS])
	dbGoTop()
	
	cIndAlias := CriaTrab( Nil, .F. )
	
	IndRegua((aCargaIni[nI,CRALIAS]), cIndAlias, IndexKey(), , aCargaIni[nI,CRFILTRO],STR0024) //--"Selecionando Registros..."
	
	nIndAlias := RetIndex(aCargaIni[nI,CRALIAS])
	
	DbSetOrder( nIndAlias + 1 )
	ProcRegua( (aCargaIni[nI,CRALIAS])->( RecCount() ) )
  	While (!(aCargaIni[nI,CRALIAS])->(Eof()))
		cFilialTab := (aCargaIni[nI,CRALIAS])+"->"+IIF(SubStr((aCargaIni[nI,CRALIAS]),1,1) == 'S',SubStr((aCargaIni[nI,CRALIAS]),2,3),(aCargaIni[nI,CRALIAS]))+"_FILIAL"
		
		If aCargaIni[nI,CRALIAS] == "DFT"                        
			If IIF(!Empty(&cFilialTab), &cFilialTab == XFILIAL("DFT"), .T.)
				IncProc()
			
				OMSM011IPG(aCargaIni[nI,CRALIAS],ArqvLog)
			EndIf	
		ElseIf IIF(!Empty(&cFilialTab), &cFilialTab == xFilial(aCargaIni[nI,CRALIAS]), .T.)
		
			If aCargaIni[nI,CRALIAS] == "SF2"
				If Empty(SF2->F2_FILIAL) .OR. SF2->F2_FILIAL == XFILIAL("SF2")
					lFilial := .T.
				Else
					lFilial := .F.
					
				EndIf
			Else 
				lFilial := .T.
			EndIf

			If lFilial
				IncProc()
			
				OMSM011IPG(aCargaIni[nI,CRALIAS],ArqvLog)
			EndIf
			
		EndIf
		
		(aCargaIni[nI,CRALIAS])->(dbSkip())
		
  	EndDo
 
	If	File( cIndAlias + OrdBagExt() )
		DbSelectArea((aCargaIni[nI,CRALIAS]))
		DbClearFilter()
		Ferase( cIndAlias + OrdBagExt() )
	EndIf
	
	RetIndex((aCargaIni[nI,CRALIAS]))
	
Next nI
 

ArqvLog:EndLog()

If SuperGetMV('MV_GFEEDIL',.F.,"'1") <> "1"
	MsgInfo("Para detalhes do processamento, consultar o arquivo de log:" + CHR(13) + CHR(10) + CHR(13) + CHR(10) + ArqvLog:cFullFile)
EndIf
	
RestArea(aGetArea)
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³OsM011Rot ³ Autor ³ Leandro Paulino       ³ Data ³05.05.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preparar rotinas para processamento                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna as rotinas selecionadas.                           ³±±
±±³          ³ Array dos documentos                                       ³±±
±±³          ³ [1] - Marca/Desmarca                                       ³±±
±±³          ³ [2] - Cor Legenda    		                                ³±±
±±³          ³ [3] - Alias                                                ³±±
±±³          ³ [4] - Nome do Alias                                        ³±±
±±³          ³ [5] - Rotina                                               ³±±
±±³          ³ [6] - Model        			                                ³±±
±±³          ³ [7] - Filtro       			                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/            

Static Function OsM011Rot(aListBox)
Local   nI         := 0
Local   aRotProc 	 := {}

For nI := 1 To Len(aListBox)
	If aListBox[nI,CRMARCA] == '1'
		Aadd(aRotProc, {aListBox[nI,CRMARCA],aListBox[nI,CRCORBRW],aListBox[nI][CRALIAS],aListBox[nI][CRNOME], aListBox[nI][CRROTINA], aListBox[nI][CRMODEL], aListBox[nI][CRFILTRO]} )
	EndIf	
Next nI

Return ( aRotProc )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³OsM011Fil ³ Autor ³ Leandro Paulino       ³ Data ³18.04.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preparar rotinas para processamento                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Array dos documentos                                       ³±±
±±³          ³ [1] - Marca/Desmarca                                       ³±±
±±³          ³ [2] - Cor Legenda                                          ³±±
±±³          ³ [3] - Alias                                                ³±±
±±³          ³ [4] - Nome do Alias                                        ³±±
±±³          ³ [5] - Rotina                                               ³±±
±±³          ³ [6] - Model                                                ³±±
±±³          ³ [7] - Filtro                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
            
Static Function OsM011Fil(aListBox)                                              
Default aListBox := {}

aListBox[oListBox:nAT,CRFILTRO] := BuildExpr( aListBox[ oListBox:nAT,CRALIAS ], ,aListBox[oListBox:nAT,CRFILTRO])

If !Empty(aListBox[oListBox:nAT,CRFILTRO] )
	aListBox[ oListBox:nAT,CRCORBRW] := oAmarelo
	oListBox:Refresh()
Else	                                                                               
	aListBox[ oListBox:nAT,CRCORBRW] := oVerde
	oListBox:Refresh()
EndIf                                                                                     

Return ( Nil )

//-----------------------------------------------------
/*/	Integra as tabelas selecionadas do protheus no SIGAGFE
@author Felipe Machado de Oliveira
@version P11
@since 18/04/2013
/*/
//------------------------------------------------------
Function OMSM011IPG(cProTable,ArqvLog)
	Local nInd := 0
	Local cModelGFE := ""
	Local aCodeBloc := {}
	Local oModelGFE := Nil
	Local lInclui    := .T.
	Local cRotiProt  := ""
	Local nOperacao  := MODEL_OPERATION_INSERT
	Local cTransp    := {}
	Local cCgcTransp := ""
	Local cNome	   	 := "" 
	Local lNumProp   := OMSEMITMP()
	Local cCodMun	 := ""
	Local cTab		 := ""
	Local cChave	 := ""
	Local nIndice	 := 1
	Local lTMSGFE    := TmsIntGFE()
	Local lEAICodUnq := Iif(FindFunction("TMSCODUNQ"),TMSCODUNQ(),.F.)      //Codigo Unico
	Local cDesSit    := ""
	
	Default ArqvLog := ""
		
	//Define o Model do SIGAGFE utilizado e
	//seta os valores dos campos em bloco de código
	Do Case
		Case cProTable == "SA1"
			cModelGFE := "GFEA015"
			cRotiProt := "MATA030"
			
			If lNumProp
				If lEAICodUnq
					Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_CDEMIT', AllTrim(SA1->A1_COD) ) }")
				Else
					Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_CDEMIT', 'ZZZZZZZZZ' ) }")
				EndIf	
			Else	
				Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_CDEMIT', IIF(SA1->A1_TIPO <> 'X',SA1->A1_CGC,AllTrim(SA1->A1_COD)+AllTrim(SA1->A1_LOJA)) ) }")
			EndIf
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_FILIAL', SA1->A1_FILIAL ) }") 
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NMEMIT', SA1->A1_NOME ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NMFAN' , SA1->A1_NREDUZ ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NATUR' , IIF(SA1->A1_TIPO <> 'X',SA1->A1_PESSOA,'X') ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_DTNASC', SA1->A1_DTNASC ) }")
			If !Empty(SA1->A1_CGC)
				Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_EMFIL' , A030CLIFIL(SA1->A1_CGC) ) }")
			EndIf
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_CLIEN' , '1' ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_ENDER' , SA1->A1_END ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_COMPL' , SA1->A1_COMPLEM ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_BAIRRO', SA1->A1_BAIRRO ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_CEP'   , SA1->A1_CEP ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NRCID' , TMS120CDUF(SA1->A1_EST, '1') + SA1->A1_COD_MUN ) }")
	//		Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NMCID' , SubStr(SA1->A1_MUN,1,50) ) }")
	//		Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_UF'    , SA1->A1_EST ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_IDFED' , IIF(SA1->A1_TIPO <> 'X',SA1->A1_CGC, '') ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_IE'    , SA1->A1_INSCR ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_IM'    , SA1->A1_INSCRM ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_CXPOS' , SubStr(SA1->A1_CXPOSTA,1,10) ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_EMAIL' , SA1->A1_EMAIL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_FONE1' , SA1->A1_TEL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_FAX'   , SA1->A1_FAX ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_WSITE' , SA1->A1_HPAGE ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_ORIGEM', '2' ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_SIT'   , IIF(SA1->A1_MSBLQL == '1','2','1') ) }")
			
			If lNumProp
				Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_CDERP' , SA1->A1_COD ) }")
				Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_CDCERP', SA1->A1_LOJA ) }")
				//Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_TRANSP', IsPJouPF('1','SA1') ) }")
				//Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_AUTON', IsPJouPF('2','SA1') ) }")
				Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_CDTERP', '' ) }")
				Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_TRANSP', '2' ) }")
				Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_AUTON', '2' ) }")
			EndIf
			
		Case cProTable == "SA2"
			cModelGFE := "GFEA015" 
			cRotiProt := "MATA020"
			If lNumProp
				If lEAICodUnq
					Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_CDEMIT', AllTrim(SA2->A2_COD) ) }")
				Else
					Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_CDEMIT', 'ZZZZZZZZZ' ) }")
				EndIf	
			Else
				Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_CDEMIT', IIF(SA2->A2_TIPO <> 'X',SA2->A2_CGC,AllTrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA)) ) }")
			EndIf
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_FILIAL', SA2->A2_FILIAL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NMEMIT', SA2->A2_NOME ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NMFAN' , SA2->A2_NREDUZ ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NATUR' , SA2->A2_TIPO ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_FORN'  , '1' ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_EMFIL' , A030CLIFIL(SA2->A2_CGC) ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_ENDER' , SA2->A2_END ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_COMPL' , SA2->A2_COMPLEM ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_BAIRRO', SA2->A2_BAIRRO ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_CEP'   , SA2->A2_CEP ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NRCID' , TMS120CDUF(SA2->A2_EST, '1')+SA2->A2_COD_MUN ) }")
	//		Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NMCID' , SA2->A2_MUN ) }")
	//		Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_UF'    , SA2->A2_EST ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_IDFED' , IIF(SA2->A2_TIPO <> 'X',SA2->A2_CGC, '') ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_IE'    , SA2->A2_INSCR ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_IM'    , SA2->A2_INSCRM ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_CXPOS' , SubStr(SA2->A2_CX_POST,1,10) ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_EMAIL' , SA2->A2_EMAIL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_FONE1' , SubStr(SA2->A2_TEL,1,15) ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_FAX'   , SA2->A2_FAX ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_WSITE' , SA2->A2_HPAGE ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_ORIGEM', '2' ) } ")
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_SIT'   , IIF(SA2->A2_MSBLQL == '1','2','1') ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_CONICM' , SA2->A2_CONTRIB ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_TPTRIB' , Iif(SA2->A2_SIMPNAC=='1','2','1'))}")
			
			If lNumProp
				Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_CDERP' , SA2->A2_COD ) }")
				Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_CDCERP', SA2->A2_LOJA ) }")
				Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_CDTERP', OMSM011TRP(SA2->A2_CGC, SA2->A2_INSCR) ) }")
				Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_TRANSP', IsPJouPF('1','SA2') ) }")
				Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_AUTON' , IsPJouPF('2','SA2') ) }")
			EndIf
	
		Case cProTable == "DA3"
			cModelGFE := "GFEA046" 
			cRotiProt := "OMSA060"

			cTab 	:= "GU8"
			cChave 	:= DA3->DA3_FILIAL + DA3->DA3_COD
			nIndice := 1

			cDesSit := Iif(DA3->DA3_ATIVO == '1',STR0062,STR0063) // Veículo Ativo // Veículo Inativo

			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_FILIAL', DA3->DA3_FILIAL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_CDVEIC', DA3->DA3_COD ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_CDTPVC', DA3->DA3_TIPVEI ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_PLACA' , DA3->DA3_PLACA ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_UFPLAC', DA3->DA3_ESTPLA ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_TPPROP', IIF(DA3->DA3_FROVEI == '1','2','1') ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_ALTUR' , DA3->DA3_ALTEXT ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_LARGUR', DA3->DA3_LAREXT ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_COMPRI', DA3->DA3_COMEXT ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_VOLUT' , DA3->DA3_VOLMAX ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_CARGUT', DA3->DA3_CAPACM ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_PBT'   , DA3->DA3_CAPACN ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_TARA'  , DA3->DA3_TARA   ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_MMOD'  , DA3->DA3_DESC   ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_ANOFAB', DA3->DA3_ANOFAB ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_RENAVA', PadR(DA3->DA3_RENAVA,Len(GU8->GU8_RENAVA)))}")
			If GU8->(FieldPos('GU8_CIV')) > 0 .And. DA3->(FieldPos('DA3_CIV')) > 0
				Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_CIV'   , DA3->DA3_CIV    ) }")
				Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_CIPP'  , DA3->DA3_CIPP   ) }")
			EndIf
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA046_GU8', 'GU8_SIT'  , DA3->DA3_ATIVO  ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA046_GU8', 'GU8_DSSIT', cDesSit         ) }")

			If !Empty( DA3->(DA3_CODFOR + DA3_LOJFOR))
				SA2->(DbSetOrder(1))
				If SA2->(DbSeek(xFilial("SA2") + DA3->(DA3_CODFOR + DA3_LOJFOR)))
					GU3->( dbSetOrder(11) )
					If GU3->( dbSeek( xFilial("GU3")+SA2->A2_CGC  ) )
						Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA046_GU8', 'GU8_CDPROP', '"+GU3->GU3_CDEMIT+"' ) }")
					EndIf
				EndIf
			EndIf

		Case cProTable == "DA4"
			cModelGFE := "GFEA012" 
			cRotiProt := "OMSA040"
			
			cTab 	:= "GUU"
			cChave 	:= DA4->DA4_FILIAL + DA4->DA4_COD
			nIndice := 1
			
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_FILIAL', DA4->DA4_FILIAL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_CDMTR' , DA4->DA4_COD    ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_NMMTR' , DA4->DA4_NOME   ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_PSEUD' , DA4->DA4_NREDUZ ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_IDFED' , DA4->DA4_CGC    ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_RG'    , DA4->DA4_RG     ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_ORGEXP', DA4->DA4_RGORG  ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_NUMCNH', DA4->DA4_NUMCNH ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_REGCNH', DA4->DA4_REGCNH ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_DTECNH', DA4->DA4_DTECNH ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_DTVCNH', DA4->DA4_DTVCNH ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_MUNCNH', DA4->DA4_MUNCNH ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_ESTCNH', DA4->DA4_ESTCNH ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_CATCNH', DA4->DA4_CATCNH ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA012_GUU', 'GUU_MOPP'  , DA4->DA4_CARPER ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA012_GUU', 'GUU_SIT'  , IIF(DA4->DA4_BLQMOT == '1','2','1') ) }")
		
		Case cProTable == "SA4"
			cModelGFE := "GFEA015" 
			cRotiProt := "MATA050"
			
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_CDEMIT', SA4->A4_CGC ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_FILIAL', SA4->A4_FILIAL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NMEMIT', SA4->A4_NOME ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NMFAN' , SA4->A4_NREDUZ ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NATUR' , IIF(SA4->A4_TPTRANS == '3','F','J') ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_TRANSP', IIF(SA4->A4_TPTRANS == '3','2','1') ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_AUTON' , IIF(SA4->A4_TPTRANS == '3','1','2') ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_ENDER' , SA4->A4_END ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_COMPL' , SA4->A4_COMPLEM ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_BAIRRO', SA4->A4_BAIRRO ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_CEP'   , SA4->A4_CEP ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NRCID' , TMS120CDUF(SA4->A4_EST,'1')+SA4->A4_COD_MUN ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_NMCID' , SA4->A4_MUN ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_UF'    , SA4->A4_EST ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_IDFED' , SA4->A4_CGC ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_IE'    , SA4->A4_INSEST ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_EMAIL' , SA4->A4_EMAIL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_FONE1' , SA4->A4_TEL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA015_GU3', 'GU3_WSITE' , SA4->A4_HPAGE ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA015_GU3', 'GU3_ORIGEM', '2' ) } ")
			
		Case cProTable == "CC2"
			cModelGFE := "GFEA020" 
			cRotiProt := "FISA010"
			
			cCodMun := TMS120CDUF(CC2->CC2_EST,'1')+ CC2->CC2_CODMUN
			
			cTab 	:= "GU7"
			cChave 	:= CC2->CC2_FILIAL + cCodMun
			nIndice := 1
			
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA020_GU7', 'GU7_FILIAL', CC2->CC2_FILIAL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA020_GU7', 'GU7_NRCID' , cCodMun ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA020_GU7', 'GU7_NMCID' , SubStr(CC2->CC2_MUN,1,50) ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA020_GU7', 'GU7_CDUF'  , CC2->CC2_EST ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA020_GU7', 'GU7_CDPAIS', '105' ) }")
			
		Case cProTable == "DUT" 
			cModelGFE := "GFEA045" 
			cRotiProt := "TMSA530"

			cTab 	:= "GV3"
			cChave 	:= DUT->DUT_FILIAL + DUT->DUT_TIPVEI
			nIndice := 1
			
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA045_GV3', 'GV3_FILIAL', DUT->DUT_FILIAL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA045_GV3', 'GV3_CDTPVC', DUT->DUT_TIPVEI ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA045_GV3', 'GV3_DSTPVC', DUT->DUT_DESCRI ) }")
			
		Case cProTable == "CTT" 
			cModelGFE := "GFEA089" 
			cRotiProt := "CTBA030"
			
			cTab 	:= "GUH"
			cChave 	:= CTT->CTT_FILIAL + CTT->CTT_CUSTO
			nIndice := 1
			
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA089_GUH', 'GUH_FILIAL', CTT->CTT_FILIAL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA089_GUH', 'GUH_CCUSTO', CTT->CTT_CUSTO ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA089_GUH', 'GUH_DESC'  , CTT->CTT_DESC01 ) }")
			
		Case cProTable == "CT1"
			cModelGFE := "GFEA090" 
			cRotiProt := "CTBA020"

			cTab 	:= "GUE"
			cChave 	:= CT1->CT1_FILIAL + CT1->CT1_CONTA
			nIndice := 1
			
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA090_GUE', 'GUE_FILIAL', CT1->CT1_FILIAL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA090_GUE', 'GUE_CTACTB', CT1->CT1_CONTA ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA090_GUE', 'GUE_TITULO', CT1->CT1_DESC01 ) }")
			
		Case cProTable == "DAK"
			cModelGFE := "GFEA050" 
			cRotiProt := "OMSA200"
		
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA050_GWN', 'GWN_FILIAL' , DAK->DAK_FILIAL ) }")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA050_GWN', 'GWN_NRROM ' , DAK->DAK_COD+DAK->DAK_SEQCAR ) } ")
			Aadd(aCodeBloc, "{ || oModelGFE:LoadValue( 'GFEA050_GWN', 'GWN_ORI'    , '2' ) } ")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA050_GWN', 'GWN_CDMTR'  , DAK->DAK_MOTORI ) } ")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA050_GWN', 'GWN_CDTPVC' , Posicione('DA3',1,xFilial('DA3')+DAK->DAK_CAMINH,'DA3_TIPVEI') ) } ")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA050_GWN', 'GWN_PLACAD' , Posicione('DA3',1,xFilial('DA3')+DAK->DAK_CAMINH,'DA3_PLACA') ) } ")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA050_GWN', 'GWN_CDTPOP' , SuperGetMv('MV_CDTPOP',.F.,'') ) } ")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA050_GWN', 'GWN_CDTRP'  , cCGCTransp ) } ")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA050_GWN', 'GWN_DTIMPL' , DAK->DAK_DATA ) } ")
			Aadd(aCodeBloc, "{ || oModelGFE:SetValue( 'GFEA050_GWN', 'GWN_HRIMPL' , SubStr(DAK->DAK_HORA,1,5) ) } ")
			
		Case cProTable == "SF2"
			cRotiProt := "MATA461"
			OMSM011NFS("TODOS",,,cProTable,cRotiProt,ArqvLog)
			
		Case cProTable == "SF1"
			cRotiProt := "MATA103"
			OMSM011NFE("TODOS",,,cProTable,cRotiProt,ArqvLog,.T.)
			
		Case cProTable == "DFT"
			cRotiProt := "TMSAR05"
			OMSM011TMS("TODOS",,,,cProTable,cRotiProt,ArqvLog)
	EndCase
	
	//Carrega o model da rotina
	If !Empty(cModelGFE)
	
		oModelGFE := FWLoadModel(cModelGFE)
		
		If cProTable == "SA1" .Or. cProTable == "SA2" .Or. cProTable == "SA4"
			//Retorna operação de update caso ja esteja integrado
			nOperacao := GetOperGU3(cProTable)
		Else
			nOperacao := GetOpTab( cTab, cChave, nIndice )
		EndIf

		//Chama a opção de insert ou update do model
		oModelGFE:SetOperation( nOperacao )
		oModelGFE:Activate()
			
		For nInd := 1 to len(aCodeBloc)
			If cProTable == "SA1" .Or. cProTable == "SA2" .Or. cProTable == "SA4"
				//Caso operação setada for update não interage com a chave primária
				If nOperacao == MODEL_OPERATION_UPDATE
					If nInd == 1 //Posição onde GU3_CDEMIT é atribuido no aCodeBloc
						Loop
					EndIf
				EndIf
			EndIf
			
			If cProTable == "DAK"
				cTransp := Posicione('SC5',1,xFilial('SC5')+Posicione("DAI",1,xFilial("DAI")+DAK->DAK_COD+DAK->DAK_SEQCAR,"DAI_PEDIDO"),'C5_TRANSP')
				
				If lNumProp
					cCgcTransp := Posicione('GU3',13,xFilial('GU3')+cTransp,'GU3_CDEMIT')
				ELse
					cCgcTransp := Posicione('SA4',1,xFilial('SA4')+cTransp,'A4_CGC')
				EndIf
			EndIf
			
			//Executa os SetValues definidos
			Eval(&(aCodeBloc[nInd]))
					
		Next
		
		//Valida os dados informados
		If oModelGFE:VldData()
			//Confirma
			oModelGFE:CommitData()
		Else
			If !Empty( SuperGetMv("MV_DRTLOG",.F.,"") ) .And. !Empty(ArqvLog)
				//Criação do arquivo de erro
				CreatLog(@ArqvLog,oModelGFE,cProTable,cRotiProt)
			EndIf
		EndIf
			//Fecha para poder incluir um novo registro
		oModelGFE:Deactivate()
		oModelGFE:Destroy()
		
	EndIf
		
Return Nil

//---------------------------------------------------
/*/Verifica se Cliente/Transportador/Fornecedor altera a tabela GU3
@author Felipe Machado de Oliveira
@version P11
@since 11/06/2013
/*/
//---------------------------------------------------
Static Function GetOperGU3(cProTable)
	Local nOp := MODEL_OPERATION_INSERT
	Local cCdEmit := ""
	Local lNumProp := OMSEMITMP()
	Local aAreaGU3
	
	Do Case
		Case cProTable == "SA1"
			If !lNumProp
				cCdEmit := IIF(SA1->A1_TIPO <> 'X',SA1->A1_CGC,AllTrim(SA1->A1_COD)+AllTrim(SA1->A1_LOJA) )
			Else
				cCdEmit := OMSM011COD(SA1->A1_COD,SA1->A1_LOJA,1,,)
			EndIf
			
		Case cProTable == "SA2"
			If !lNumProp
				cCdEmit := IIF(SA2->A2_TIPO <> 'X',SA2->A2_CGC,AllTrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA) )
			Else
				cCdEmit := OMSM011COD(SA2->A2_COD,SA2->A2_LOJA,2,,)
			EndIf
			
		Case cProTable == "SA4"
			cCdEmit := SA4->A4_CGC
			
	EndCase
	
	If !lNumProp
		
		dbSelectArea("GU3")
		GU3->( dbSetOrder(1) )
		GU3->( dbSeek(xFilial("GU3")+cCdEmit) )
		If !GU3->( Eof() ) .And. GU3->GU3_FILIAL == xFilial("GU3");
						 	.And. AllTrim(GU3->GU3_CDEMIT) == AllTrim(cCdEmit)
						 
			nOp := MODEL_OPERATION_UPDATE
		EndIf
		
	Else
		If !Empty(cCdEmit)
			dbSelectArea("GU3")
			GU3->(dbSetOrder(1))
			GU3->(dbSeek(xFilial("GU3") + cCdEmit))
			nOp := MODEL_OPERATION_UPDATE
		EndIf
	EndIf
	
	cOpStr := "MODEL_OPERATION_INSERT"
	If nOp == MODEL_OPERATION_UPDATE
		cOpStr := "MODEL_OPERATION_UPDATE"
	EndIf
Return nOp

//---------------------------------------------------
/*/Criação do arquivo de erros da integração
@author Felipe Machado de Oliveira
@version P11
@since 11/06/2013
/*/
//---------------------------------------------------
Static Function CreatLog(ArqvLog,oModelGFE,cProTable,cRotiProt, aDadosSF1)
Local aPriKeys := {}

Default aDadosSF1 := {}

Do Case
	Case cProTable == "SA1"
		Aadd(aPriKeys, {SA1->A1_COD,"A1_COD     = "})			
		Aadd(aPriKeys, {SA1->A1_LOJA,"A1_LOJA    = "})
		
	Case cProTable == "SA2"
		Aadd(aPriKeys, {SA2->A2_COD,"A2_COD     = "})
		Aadd(aPriKeys, {SA2->A2_LOJA,"A2_LOJA    = "})
		
	Case cProTable == "DA3"
		Aadd(aPriKeys, {DA3->DA3_COD,"DA3_COD    = "})
		Aadd(aPriKeys, {"   ","             "})
		
	Case cProTable == "DA4"
		Aadd(aPriKeys, {DA4->DA4_COD,"DA4_COD    = "})
		Aadd(aPriKeys, {"   ","             "})
		
	Case cProTable == "SA4"
		Aadd(aPriKeys, {SA4->A4_COD,"A4_COD     = "})
		Aadd(aPriKeys, {"   ","             "})
		
	Case cProTable == "CC2"
		Aadd(aPriKeys, {CC2->CC2_EST,"CC2_EST    = "})
		Aadd(aPriKeys, {CC2->CC2_CODMUN,"CC2_CODMUN = "})
		
	Case cProTable == "DUT"
		Aadd(aPriKeys, {DUT->DUT_TIPVEI,"DUT_TIPVEI = "})		
		Aadd(aPriKeys, {DUT->DUT_DESCRI,"DUT_DESCRI = "})
		
	Case cProTable == "CTT"
		Aadd(aPriKeys, {CTT->CTT_CUSTO,"CTT_CUSTO  = "})
		Aadd(aPriKeys, {"   ","             "})
		
	Case cProTable == "CT1"
		Aadd(aPriKeys, {CT1->CT1_CONTA,"CT1_CONTA  = "})
		Aadd(aPriKeys, {"   ","             "})
	
	Case cProTable == "DAK"
		Aadd(aPriKeys, {DAK->DAK_COD,"DAK_COD    = "})
		Aadd(aPriKeys, {DAK->DAK_SEQCAR,"DAK_SEQCAR = "})
	
	Case cProTable == "SF2"
		Aadd(aPriKeys, {SF2->F2_DOC,"F2_DOC     = "})
		Aadd(aPriKeys, {SF2->F2_SERIE,"F2_SERIE   = "})
		Aadd(aPriKeys, {SF2->F2_CLIENTE,"F2_CLIENTE = "})
		Aadd(aPriKeys, {SF2->F2_LOJA,"F2_LOJA    = "})
		
	Case cProTable == "SF1"
		Aadd(aPriKeys, {aDadosSF1[3],"F1_DOC     = "})
		Aadd(aPriKeys, {aDadosSF1[4],"F1_SERIE   = "})
		Aadd(aPriKeys, {aDadosSF1[6],"F1_FORNECE = "})
		Aadd(aPriKeys, {aDadosSF1[7],"F1_LOJA    = "})
		
	Case cProTable == "DFT"
		Aadd(aPriKeys, {DFT->DFT_NUMRED,"DFT_NUMRED    = "})
		Aadd(aPriKeys, {DFT->DFT_CODFOR,"DFT_CODFOR    = "})
		Aadd(aPriKeys, {DFT->DFT_LOJFOR,"DFT_LOJFOR    = "})
EndCase

ArqvLog:Add("|"+AllTrim(cRotiProt)+" |"+aPriKeys[1][2]+SubStr(AllTrim(aPriKeys[1][1])+Space(27 -(Len( AllTrim(aPriKeys[1][1]) )) ),1,40)+"|"+AllTrim(oModelGFE:GetErrorMessage()[4]) + Space(10 - (Len( AllTrim(oModelGFE:GetErrorMessage()[4]) )))+" |"+SubStr(oModelGFE:GetErrorMessage()[6],1,57))
	
If !Empty(aPriKeys[2][2]) .Or. !Empty(SubStr(oModelGFE:GetErrorMessage()[6],58,117))
	ArqvLog:Add("|        |"+aPriKeys[2][2]+SubStr(AllTrim(aPriKeys[2][1])+Space(27 -(Len( AllTrim(aPriKeys[2][1]) )) ),1,40)+"|           |"+SubStr(oModelGFE:GetErrorMessage()[6],58,117))
EndIf
	
If cProTable == "SF1" .Or. cProTable == "SF2"
	ArqvLog:Add("|        |"+aPriKeys[3][2]+SubStr(AllTrim(aPriKeys[3][1])+Space(27 -(Len( AllTrim(aPriKeys[3][1]) )) ),1,40)+"|           |"+SubStr(oModelGFE:GetErrorMessage()[6],118,177))
	ArqvLog:Add("|        |"+aPriKeys[4][2]+SubStr(AllTrim(aPriKeys[4][1])+Space(27 -(Len( AllTrim(aPriKeys[4][1]) )) ),1,40)+"|           |"+SubStr(oModelGFE:GetErrorMessage()[6],178,317))
EndIf

ArqvLog:Add("------------------------------------------------------------------------------------------------------------------------")
ArqvLog:Save()

Return Nil

//---------------------------------------------------
/*/Intregração de Notas Fiscais
@author Felipe Machado de Oliveira
@version P11
@since 30/04/2013
/*/
//---------------------------------------------------
Function OMSM011NFS(cTipoInter,cNumNFS,cSerieNFS,cProTable,cRotiProt,ArqvLog)
Local aAreaGW1 := GW1->( GetArea() )
Local aAreaGW8 := GW8->( GetArea() )
Local aAreaGWU := GWU->( GetArea() )
Local aAreaSA2 := SA2->( GetArea() )
Local aAreaSA1 := SA1->( GetArea() )
Local lRet := .T.
Local oModelNFS := FWLoadModel("GFEA044")
Local nI := 1
Local oModelItens := oModelNFS:GetModel('GFEA044_GW8')
Local oModelTrechos := oModelNFS:GetModel('GFEA044_GWU')
Local oModelUnit := oModelNFS:GetModel('GFEA044_GWB')
Local cA1_CGC := ""
Local cA1_EST := ""
Local cA1_COD_MUN := ""
Local cA2_CGC := ""
Local cA2_TIPO := ""
Local cA2_COD_MUN := ""
Local cA2_EST := ""
Local cF2_CDTPDC := ""
Local lPula := .F.
Local cEmisDc := ""
Local nAltura := 0
Local nVolume := 0
Local cDsitem := ""
Local nPesor := 0
Local cGW1_AUTSEF := ""
Local cA1_ENDENT := ""
Local cA1_BAIRROE := ""
Local cA1_ESTE := ""
Local cA1_CODMUNE := ""
Local cCfop := ""
Local lNumProp := OMSEMITMP()
Local cA1_COD := ""
Local cA1_LOJA := ""
Local cA2_COD := ""
Local cA2_LOJA := ""
Local cF2_TPFRETE := ""
Local aStru := {}
Local nStruVolQtd := 0
Local nX := 1
Local nLine := 1
Local cCdClFrete := SuperGetMv("MV_CDCLFR",.F.,"")
Local lOm11clf := ExistBlock("OM11CLF")
Local lClEnt     := .F.
Local cBairroEnt := ''
Local cCepEnt    := ''
Local cNrcEnt    := ''
Local cEndEnt    := ''
Local cCodMun    := ''
Local lOMSM0111  := ExistBlock("OMSM0111")
Local lOMSM0113:= ExistBlock("OMSM0113")
Local lOMSM0114:= ExistBlock("OMSM0114")
Local cGFEVlIt   := SuperGetMv('MV_GFEVLIT',.F.,"1")

Default cTipoInter := "TODOS" 
Default cNumNFS := ""
Default cSerieNFS := ""

If cTipoInter <> "TODOS"
	lPula := .T.
	
	If SF2->F2_FILIAL == xFilial("SF2") .And. ;
	   AllTrim(SF2->F2_DOC) == AllTrim(cNumNFS) .And. ;
	   AllTrim(SF2->F2_SERIE) == AllTrim(cSerieNFS)	   
		//Não faz a integração caso seja nota de complemento de Preço/ICMS/IPI	   
		If (SF2->F2_TIPO $ "CIP")
			lPula := .T.
		Else
			lPula := .F.
		EndIf
	EndIf
	
EndIf

aStru := SF2->(DbStruct())

For nX := 1 To Len(aStru)

	If "F2_VOLUME" $ aStru[nX,1]
		nStruVolQtd++
	EndIf

Next

If !lPula
	cF2_CDTPDC := Posicione("SX5",1,xFilial("SX5")+"MQ"+AllTrim(SF2->F2_TIPO)+"S","X5_DESCRI")
	
	If Empty(cF2_CDTPDC)
		cF2_CDTPDC := Posicione("SX5",1,xFilial("SX5")+"MQ"+AllTrim(SF2->F2_TIPO),"X5_DESCRI")
	EndIf
	
	cF2_CDTPDC := SubStr(cF2_CDTPDC,1,TamSx3("GW1_CDTPDC")[1])
	
	cEmisDc := OMSM011COD(,,,.T.,xFilial("SF2"))
	
	If !Empty(SF2->F2_CLIENT) .AND. !Empty(SF2->F2_LOJENT) ;
		.AND. (AllTrim(SF2->F2_CLIENT) <> AllTrim(SF2->F2_CLIENTE) ;
		.OR. AllTrim(SF2->F2_LOJA)   <> AllTrim(SF2->F2_LOJENT))
		lClEnt := .T.
	EndIf  
	
	If SF2->F2_TIPO $ "DB"
		dbSelectArea("SA2")
		SA2->( dbSetOrder(1) )
		SA2->( dbSeek( xFilial("SA2")+SF2->F2_CLIENTE+SF2->F2_LOJA ) )
		If !SA2->( Eof() ) .And. SA2->A2_FILIAL == xFilial("SA2");
							 .And. AllTrim(SA2->A2_COD) == AllTrim(SF2->F2_CLIENTE);
							 .And. AllTrim(SA2->A2_LOJA) == AllTrim(SF2->F2_LOJA)
			
			If SA2->A2_TIPO == "X"
				cA2_CGC := AllTrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA)
				cA2_CGC := PadR( cA2_CGC, TamSx3("GW1_CDDEST")[1] )
			Else
				cA2_CGC := SA2->A2_CGC
			EndIf
			
			cA2_COD := SA2->A2_COD
			cA2_LOJA := SA2->A2_LOJA
			
			cA2_TIPO := SA2->A2_TIPO				
			cA2_EST := SA2->A2_EST
			cA2_COD_MUN := SA2->A2_COD_MUN			
			
			If lClEnt
				SA2->( dbSeek( xFilial("SA2")+AllTrim(SF2->F2_CLIENT)+AllTrim(SF2->F2_LOJENT) ) )
				If !SA2->( Eof() ) .And. SA2->A2_FILIAL == xFilial("SA2");
									 .And. AllTrim(SA2->A2_COD) == AllTrim(SF2->F2_CLIENT);
									 .And. AllTrim(SA2->A2_LOJA) == AllTrim(SF2->F2_LOJENT)
					cCodMun := SA2->A2_COD_MUN			
					cBairroEnt := SA2->A2_BAIRRO
					cCepEnt    := SA2->A2_CEP
					cNrcEnt    := TMS120CDUF(SA2->A2_EST, "1") + SA2->A2_COD_MUN
					cEndEnt    := SA2->A2_END
					cA1_ESTE    := SA2->A2_EST
					cA1_CODMUNE := SA2->A2_COD_MUN
				EndIf
			EndIf
			
		EndIf
	Else
		dbSelectArea("SA1")
		SA1->( dbSetOrder(1) )
		SA1->( dbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA ) )
		If !SA1->( Eof() ) .And. SA1->A1_FILIAL == xFilial("SA1");
							 .And. SA1->A1_COD == SF2->F2_CLIENTE;
							 .And. SA1->A1_LOJA == SF2->F2_LOJA
			
			If SA1->A1_TIPO == "X"
				cA1_CGC := AllTrim(SA1->A1_COD)+AllTrim(SA1->A1_LOJA)
				cA1_CGC := PadR( cA1_CGC, TamSx3("GW1_CDDEST")[1] )
			Else
				cA1_CGC := SA1->A1_CGC
			EndIf
			
			cA1_COD := SA1->A1_COD
			cA1_LOJA := SA1->A1_LOJA
			
			cA1_EST := SA1->A1_EST
			cA1_COD_MUN := SA1->A1_COD_MUN
			
			If !lClEnt
				If !Empty(SA1->A1_ENDENT) .AND. !Empty(SA1->A1_CODMUNE)
					cBairroEnt := SA1->A1_BAIRROE
					cCepEnt    := SA1->A1_CEPE
					cNrcEnt    := TMS120CDUF(SA1->A1_ESTE, "1") + SA1->A1_CODMUNE
					cEndEnt    := SA1->A1_ENDENT
					cCodMun    := SA1->A1_CODMUNE
					cA1_ESTE    := SA1->A1_ESTE
					cA1_CODMUNE := SA1->A1_CODMUNE
				EndIf
			Else
				SA1->( dbSeek(xFilial("SA1")+SF2->F2_CLIENT+SF2->F2_LOJENT ) )
				If !SA1->( Eof() ) .And. SA1->A1_FILIAL == xFilial("SA1");
									 .And. SA1->A1_COD == SF2->F2_CLIENT;
									 .And. SA1->A1_LOJA == SF2->F2_LOJENT
					cCodMun 	:= SA1->A1_COD_MUN
					cBairroEnt := SA1->A1_BAIRRO
					cCepEnt    := SA1->A1_CEP
					cNrcEnt    := TMS120CDUF(SA1->A1_EST, "1") + SA1->A1_COD_MUN
					cEndEnt    := SA1->A1_END
					cA1_ESTE    := SA1->A1_EST
					cA1_CODMUNE := SA1->A1_COD_MUN
				EndIf
			EndIf	
			
		EndIf
	EndIf

	oModelNFS:SetOperation( MODEL_OPERATION_INSERT )
	oModelNFS:Activate()
	
	//Cabeçalho do Documento de Carga
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_FILIAL', SF2->F2_FILIAL )
	
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDTPDC', cF2_CDTPDC )
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_SERDC' , SF2->F2_SERIE )
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_NRDC'  , SF2->F2_DOC )
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DTEMIS', SF2->F2_EMISSAO )
	oModelNFS:LoadValue( 'GFEA044_GW1', 'GW1_ORIGEM', "2" )
	
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDREM' , cEmisDc )
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_EMISDC', cEmisDc )
	
	If SF2->F2_TIPO $ "DB"
		If lNumProp
			oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDDEST', OMSM011COD(cA2_COD,cA2_LOJA,2,,) )
		Else
			oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDDEST', cA2_CGC )
		EndIf
	Else
		If lNumProp
			oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDDEST', OMSM011COD(cA1_COD,cA1_LOJA,1,,) )
		Else
			oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDDEST', cA1_CGC )
		EndIf
	EndIf
	
	If !Empty(SF2->F2_CARGA+SF2->F2_SEQCAR)
		dbSelectArea("GWN")
		GWN->( dbSetOrder(1) )
		GWN->( dbSeek(xFilial("GWN")+SF2->F2_CARGA+SF2->F2_SEQCAR ) )
		If !GWN->( Eof() ) .And. GWN->GWN_FILIAL == xFilial("GWN");
								.And. GWN->GWN_NRROM == SF2->F2_CARGA+SF2->F2_SEQCAR
		
			oModelNFS:LoadValue( 'GFEA044_GW1', 'GW1_SIT'   , "4" )
			oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_NRROM' , SF2->F2_CARGA+SF2->F2_SEQCAR)
		Else
			oModelNFS:LoadValue( 'GFEA044_GW1', 'GW1_SIT'   , "3" )
		EndIf
	Else
		oModelNFS:LoadValue( 'GFEA044_GW1', 'GW1_SIT'   , "3" )
	EndIf
	
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DSESP'  , SF2->F2_ESPECI1 )	//Campo referente a espécie da carga e não da espécie da NF.
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DTLIB'  , DATE() )
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_HRLIB'  , SubStr(TIME(),1,5) )

	Do Case
		Case SF2->F2_FIMP == "T" //transmitida
			cGW1_AUTSEF := "0" //Nao informado
		
		Case SF2->F2_FIMP == "S" //NF Autorizada
			cGW1_AUTSEF := "1" //Autorizado
		
		Case SF2->F2_FIMP == "D" //NF Uso Denegado
			cGW1_AUTSEF := "2" //Nao-autorizado
		
		Case SF2->F2_FIMP == "N" //NF Não-autorizada
			cGW1_AUTSEF := "2" //Nao-autorizado
			
		otherwise
			cGW1_AUTSEF := "0" //Nao informado
		
	EndCase
	
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_AUTSEF' , cGW1_AUTSEF )
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DANFE'  , SF2->F2_CHVNFE )
	
	cF2_TPFRETE := SF2->F2_TPFRETE
	

	/* ****************************************************************************************************
	 * Ponto de entrada para utilizar outros Tipos de Frete e customizar o valor que será tratado (CIF ou FOB)
	 **************************************************************************************************** */	
	If lOMSM0111
		cF2_TPFRETE := ExecBlock("OMSM0111",.f.,.f.,{SF2->F2_TPFRETE,"1",0,""})
	EndIf	
	
	If cF2_TPFRETE == "C"
		If Empty(SF2->F2_REDESP)
			oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_TPFRET', "1" )
		Else
			oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_TPFRET', "2" )
		EndIf
		
	/*Os tipos de frete 'Por conta de terceiros' e 'Sem frete' recebem o mesmo tratamento do FOB*/
	ElseIf cF2_TPFRETE == "F"  .Or. cF2_TPFRETE == "T" .Or. cF2_TPFRETE == "S" 
		If Empty(SF2->F2_REDESP)
			oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_TPFRET', "3" )
		Else
			oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_TPFRET', "4" )
		EndIf
		
	EndIf
	
	If SF2->F2_TIPO $ "DB"
		oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ORINR' , SF2->F2_NFORI )
		oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ORISER', SF2->F2_SERIORI )
	EndIf
	
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ICMSDC', IIF(SF2->F2_VALICM == 0 , "2" , "1") )
	oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_QTVOL' , SF2->F2_VOLUME1 )
	
	//Endereço de entrega
	If !Empty(cCodMun)
		oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ENTEND', cEndEnt )
		oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ENTCEP', cCepEnt )
		oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ENTBAI', cBairroEnt )
		oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ENTNRC', cNrcEnt )
	EndIf

	dbSelectArea("SD2")
	SD2->( dbSetOrder(3) )
	SD2->( dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA) )
	While !SD2->( Eof() ) .And. SD2->D2_FILIAL == xFilial("SD2");
							 .And. AllTrim(SD2->D2_DOC) == AllTrim(SF2->F2_DOC);
							 .And. AllTrim(SD2->D2_SERIE) == AllTrim(SF2->F2_SERIE);
							 .And. AllTrim(SD2->D2_CLIENTE) == AllTrim(SF2->F2_CLIENTE);
							 .And. AllTrim(SD2->D2_LOJA) == AllTrim(SF2->F2_LOJA)
		
		If nI != 1					
			oModelItens:AddLine()
			oModelItens:GoLine( nI )
		EndIf
		
		//Itens do Documento de Carga
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_CDTPDC', cF2_CDTPDC )
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_EMISDC', cEmisDc )
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_SERDC' , SF2->F2_SERIE )
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_NRDC'  , SF2->F2_DOC )
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_SEQ'   , SD2->D2_ITEM )
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_ITEM'  , SD2->D2_COD )
		
		dbSelectArea("GUK")
		GUK->( dbSetOrder(1) )
		GUK->( dbSeek(xFilial("GUK")+SD2->D2_COD) )
		If !GUK->( Eof() ) .And. GUK->GUK_FILIAL == xFilial("GUK");
							 .And. GUK->GUK_ITEM == SD2->D2_COD
		
			If !Empty(GUK->GUK_CDCLFR)
				oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_CDCLFR', GUK->GUK_CDCLFR )
			EndIf
			If !Empty(GUK->GUK_TPITEM)
				oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_TPITEM', GUK->GUK_TPITEM )
			EndIf
		
		Else
						
			If Empty(cCdClFrete) .AND. lOm11clf
				cCdClFrete := ExecBlock("OM11CLF",.F.,.F.)
			EndIf
			
			oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_CDCLFR', cCdClFrete )
			
		EndIf
		
		nAltura := Posicione("SB5",1,xFilial("SB5")+ (SD2->D2_COD),"B5_ALTURA")
		nVolume := (nAltura * SB5->B5_LARG * SB5->B5_COMPR)* (SD2->D2_QUANT)
		cDsitem := SubStr(Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD,"B1_DESC"),1,50)
		nPesor  := IIF(FindFunction("OmRtPesoIt"),OmRtPesoIt(SD2->D2_COD,SD2->D2_QUANT),(Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD,"B1_PESBRU")) * SD2->D2_QUANT )
		
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_DSITEM', cDsitem )
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_QTDE'  , SD2->D2_QUANT )
		
		If cGFEVlIt == "2"
			oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_VALOR' , SD2->D2_TOTAL )
		Else
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_VALOR' , SD2->D2_VALBRUT )
		EndIf
		
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_VOLUME', nVolume )
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_PESOR' , nPesor )
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_QTDALT', SD2->D2_PESO * SD2->D2_QUANT )
		
		cCfop := StrTran(SD2->D2_CF,".")
		cCfop := StrTran(SD2->D2_CF,",")
		
		oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_CFOP'  , SubStr(cCfop,1,TamSx3("GW8_CFOP")[1]) )
		
		If lOMSM0113
			ExecBlock("OMSM0113",.f.,.f.,{oModelItens})
		EndIf

		nI++
			
		SD2->( dbSkip() )				
	EndDo
	
	for nX := 1 to nStruVolQtd
		
		If !Empty(&('SF2->F2_ESPECI'+Alltrim(Str(nX)))) .And. !Empty(&('SF2->F2_VOLUME'+Alltrim(Str(nX)))) 
			
			If nLine != 1
				oModelUnit:AddLine()
				oModelUnit:GoLine( nLine )
			EndIf
	
			oModelNFS:SetValue( 'GFEA044_GWB', 'GWB_CDUNIT', &('SF2->F2_ESPECI'+Alltrim(Str(nX))))
			oModelNFS:SetValue( 'GFEA044_GWB', 'GWB_QTDE', &('SF2->F2_VOLUME'+Alltrim(Str(nX))))
			
			If lOMSM0114
				ExecBlock("OMSM0114",.f.,.f.,{oModelUnit})
			EndIf

			nLine++
		
		EndIf
	
	Next
			
	//Trechos do Documento de Carga
	SetTrechos(oModelNFS,oModelTrechos,cF2_CDTPDC,cEmisDc,cA2_EST,cA2_COD_MUN,cA1_EST,cA1_COD_MUN,cA1_ESTE,cA1_CODMUNE)
	
	If oModelNFS:VldData()
		oModelNFS:CommitData()
		
		If IsInCallStack("OMSM011") .And. SuperGetMv("MV_FATGFE",.F.,"2") == "2"
			//Exclui a nota da GW0
			OMSM011GW0()
		EndIf
	Else
		If IsInCallStack("OMSM011")
			CreatLog(ArqvLog, oModelNFS, cProTable,  cRotiProt)
			If SuperGetMv("MV_FATGFE",.F.,"2") == "2"
				
				If ValErro(oModelNFS)// Nao grava GW0 quando for rejeitada pelo filtro
					//Grava erro na GW0 para manter arquivado
					GravaGW0(oModelNFS) //F2_FILIAL + F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA
				Else
					//Exclui a nota da GW0
					OMSM011GW0()
				EndIf
			EndIf
		Else
			If SuperGetMv("MV_FATGFE",.F.,"2") == "1"
				If ValErro(oModelNFS)
					Help( ,, STR0035,,STR0055+CRLF+CRLF+oModelNFS:GetErrorMessage()[6]+" "+oModelNFS:GetErrorMessage()[4], 1, 0,,,,,.T. ) //"Atenção" "Inconsistência com o Frete Embarcador (SIGAGFE): "
					lRet := .F.
				EndIf
			Else
				If ValErro(oModelNFS)
					//Grava erro na GW0 para manter arquivado
					GravaGW0(oModelNFS) //F2_FILIAL + F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA
				Else
					//Exclui a nota da GW0
					OMSM011GW0()	
				EndIf
			EndIf
		EndIf
	EndIf
	
	oModelNFS:Deactivate()
	oModelNFS:Destroy()
	oModelNFS := Nil
		
EndIf

RestArea( aAreaSA1 )
RestArea( aAreaSA2 )
RestArea( aAreaGWU )
RestArea( aAreaGW8 )
RestArea( aAreaGW1 )
	
Return lRet

//---------------------------------------------------
/*/
Intregração de Documentos de Entrada
@author Felipe Machado de Oliveira
@version P11
@since 21/05/2013
/*/
//---------------------------------------------------
Function OMSM011NFE(cTipoInter,aDados,aDadosItens,cProTable,cRotiProt,ArqvLog,lCommit)
Local aAreaGW1 := GW1->( GetArea() )
Local aAreaGW8 := GW8->( GetArea() )
Local aAreaGWU := GWU->( GetArea() )
Local aAreaSA2 := SA2->( GetArea() )
Local aAreaSA1 := SA1->( GetArea() )
Local lRet := .T.
Local oModelNFE := FWLoadModel("GFEA044")
Local nI := 1
Local oModelItens := oModelNFE:GetModel('GFEA044_GW8')
Local cA1_CGC := ""
Local cA1_EST := ""
Local cA1_COD_MUN := ""
Local cA2_CGC := ""
Local cA2_TIPO := ""
Local cF1_CDTPDC := ""
Local cA1_ENDENT := ""
Local cA1_BAIRROE := ""
Local cA1_ESTE := ""
Local cA1_CODMUNE := ""
Local cEmisDc := ""
Local lNumProp := OMSEMITMP()
Local cNrCid := ""
Local cF2_TPFRETE

Local cA1_COD := ""
Local cA1_LOJA := ""
Local cA2_COD := ""
Local cA2_LOJA := ""

Local cCdTrp

Local nTamForn	:= TamSx3("A2_COD")[1]
Local nTamLojF	:= TamSx3("A2_LOJA")[1]
Local nTamCli	:= TamSx3("A1_COD")[1]
Local nTamLojC	:= TamSx3("A1_LOJA")[1]

Default cTipoInter := "TODOS" 
Default aDados := {}
Default aDadosItens := {}
Default lCommit := .T.

If lUsaNewKey == Nil
	lUsaNewKey := ( TamSX3("F1_SERIE")[1] == 14 )
EndIf
If cTipoInter == "TODOS"
	aDados := { ;
		SF1->F1_TIPO ,;   
		SF1->F1_FORMUL ,; 
		SF1->F1_DOC ,;
		SF1->F1_SERIE ,;
		SF1->F1_EMISSAO ,;
		SF1->F1_FORNECE ,;
		SF1->F1_LOJA ,;
		SF1->F1_ESPECIE ,;
		SF1->F1_NFORIG ,;
		SF1->F1_TRANSP ,;
		SF1->F1_VOLUME1 ,;
		SF1->F1_TPFRETE ,;
		SF1->F1_VALICM ,;
		SF1->F1_FILIAL ,;
		SF1->F1_SERORIG,;
		SF1->F1_CHVNFE }
EndIf


	
cF1_CDTPDC := Posicione("SX5",1,xFilial("SX5")+"MQ"+AllTrim(aDados[1])+"E","X5_DESCRI")

If Empty(cF1_CDTPDC)
	cF1_CDTPDC := Posicione("SX5",1,xFilial("SX5")+"MQ"+AllTrim(aDados[1]),"X5_DESCRI")
EndIf

cF1_CDTPDC := SubStr(cF1_CDTPDC,1,TamSx3("GW1_CDTPDC")[1])

If aDados[1] $ "DB"
	//Padronização dos Codigos de Cliente e Loja
	aDados[6] := Padr(aDados[6],nTamCli)
	aDados[7] := Padr(aDados[7],nTamLojC)
	dbSelectArea("SA1")
	SA1->( dbSetOrder(1) )
	SA1->( dbSeek(xFilial("SA1")+aDados[6]+aDados[7] ) )
	If !SA1->( Eof() ) .And. SA1->A1_FILIAL == xFilial("SA1");
						 .And. SA1->A1_COD == aDados[6];
						 .And. SA1->A1_LOJA == aDados[7]
		
		
		If SA1->A1_TIPO == "X"
			cA1_CGC := AllTrim(SA1->A1_COD)+AllTrim(SA1->A1_LOJA)
		Else
			cA1_CGC := SA1->A1_CGC
		EndIf
		cA1_EST := SA1->A1_EST
		cA1_COD_MUN := SA1->A1_COD_MUN
		
		//Endereço de entrega deve ser o da filial que esta recebendo o documento.
		cA1_ENDENT 	:= SM0->M0_ENDENT
		cA1_BAIRROE 	:= SM0->M0_BAIRENT
		cA1_ESTE 		:= SM0->M0_ESTENT
		cA1_CODMUNE 	:= SM0->M0_CODMUN
		
		If !lNumProp
			cEmisDc := cA1_CGC
		Else
			cA1_COD := SA1->A1_COD
			cA1_LOJA := SA1->A1_LOJA
		EndIf
	EndIf
Else
	//Padronização dos Codigos de Fornecedor e Loja
	aDados[6] := Padr(aDados[6],nTamForn)
	aDados[7] := Padr(aDados[7],nTamLojF)
	dbSelectArea("SA2")
	SA2->( dbSetOrder(1) )
	SA2->( dbSeek( xFilial("SA2")+aDados[6]+aDados[7] ) )
	If !SA2->( Eof() ) .And. SA2->A2_FILIAL == xFilial("SA2");
						 .And. SA2->A2_COD == aDados[6];
						 .And. SA2->A2_LOJA == aDados[7]
		
		If SA2->A2_TIPO == "X"
			cA2_CGC := AllTrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA)
		Else
			cA2_CGC := SA2->A2_CGC
		EndIf
		
		cA2_TIPO := SA2->A2_TIPO
		
		If !lNumProp
			cEmisDc := cA2_CGC
		Else
			cA2_COD := SA2->A2_COD
			cA2_LOJA := SA2->A2_LOJA
		EndIf
	EndIf
EndIf

If lNumProp
	If aDados[1] $ "DB"
		cEmisDc := OMSM011COD(cA1_COD,cA1_LOJA,1,,)
	Else
		cEmisDc := OMSM011COD(cA2_COD,cA2_LOJA,2,,)
	EndIf
EndIf

cEmisDc := PadR(cEmisDc,TamSx3("GW1_EMISDC")[1])

oModelNFE:SetOperation( MODEL_OPERATION_INSERT )
oModelNFE:Activate()

//Cabeçalho do Documento de Carga
oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_FILIAL', aDados[14] )
oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_CDTPDC', cF1_CDTPDC )

If lUsaNewKey
	aDados[4] := SerieNfId("SF1",4,"F1_SERIE",aDados[5],aDados[8],SubStr(aDados[4],1,3))
EndIf
oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_SERDC' , aDados[4] )

oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_NRDC'  , aDados[3] )
oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_DTEMIS', aDados[5] )
oModelNFE:LoadValue( 'GFEA044_GW1', 'GW1_ORIGEM', "2" )

oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_CDDEST', OMSM011COD(,,,.T.,xFilial("SF1")) )

oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_CDREM' , cEmisDc )
oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_EMISDC', cEmisDc )

oModelNFE:LoadValue( 'GFEA044_GW1', 'GW1_SIT'   , "3" )
oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_DSESP' , aDados[8] )
oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_DTLIB' , DATE() )
oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_HRLIB' , SubStr(TIME(),1,5) )

If aDados[12] == "F"
	oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_TPFRET', "3" )
Else
	//Atribui também Frete CIF quando Tipo de Frete estiver vazio
	oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_TPFRET', "1" )
EndIf

If aDados[1] $ 'DB'
	oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_ORINR' , aDados[9] )
	oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_ORISER', aDados[15] )
EndIf

oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_ICMSDC', IIF(aDados[13] == 0 , "2" , "1") )
oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_QTVOL' , aDados[11] )

//Endereço de entrega
If !Empty(cA1_CODMUNE)
	oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_ENTEND', cA1_ENDENT )
	oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_ENTBAI', cA1_BAIRROE )
	oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_ENTNRC', cA1_CODMUNE )
EndIf

// Numero da DANFE
If Len(aDados)>15 .And. GW1->(FieldPos("GW1_DANFE"))>0
	oModelNFE:SetValue( 'GFEA044_GW1', 'GW1_DANFE', aDados[16] )
EndIf	

//Itens do Documento de Carga
If cTipoInter == "TODOS"
	dbSelectArea("SD1")
	SD1->( dbSetOrder(1) )
	SD1->( dbSeek(xFilial("SD1")+aDados[3]+aDados[4]+aDados[6]+aDados[7]) )
	While !SD1->( Eof() ) .And. SD1->D1_FILIAL == xFilial("SD1");
						 .And. AllTrim(SD1->D1_DOC) == AllTrim(aDados[3]);
						 .And. AllTrim(SD1->D1_SERIE) == AllTrim(aDados[4]);
						 .And. AllTrim(SD1->D1_FORNECE) == AllTrim(aDados[6]);
						 .And. AllTrim(SD1->D1_LOJA) == AllTrim(aDados[7])
		
		SetIteDocCar(oModelNFE,oModelItens,cF1_CDTPDC,cEmisDc,aDados[4],aDados[3],nI,cTipoInter)
		
		nI++
		
		SD1->( dbSkip() )
	EndDo
Else
	For nI := 1 to Len(aDadosItens)
		SetIteDocCar(oModelNFE,oModelItens,cF1_CDTPDC,cEmisDc,aDados[4],aDados[3],nI,cTipoInter,aDadosItens)
	Next
EndIf

nI := 0

//Trecho do Documento de Carga
oModelNFE:SetValue( 'GFEA044_GWU', 'GWU_CDTPDC', cF1_CDTPDC )
oModelNFE:SetValue( 'GFEA044_GWU', 'GWU_EMISDC', cEmisDc )
oModelNFE:SetValue( 'GFEA044_GWU', 'GWU_SERDC' , aDados[4] )
oModelNFE:SetValue( 'GFEA044_GWU', 'GWU_NRDC'  , aDados[3] )
oModelNFE:SetValue( 'GFEA044_GWU', 'GWU_SEQ'   , "01" )

If lNumProp
	If Empty(aDados[10])
		cCdTrp := ""
	Else
		cCdTrp := Posicione("GU3",13,xFilial("GU3")+aDados[10],"GU3_CDEMIT")
		
		If Empty(cCdTrp)
			oModelNFE:SetErrorMessage('GFEA044','GWU_CDTRP','GFEA044_GWU','GWU_CDTRP','Transp não existe','Não existe cadastro correspondente para o transportador ' + aDados[10] + ' no GFE.')
		EndIf
	EndIf
	
	oModelNFE:SetValue( 'GFEA044_GWU', 'GWU_CDTRP' ,  cCdTrp )
Else
	oModelNFE:SetValue( 'GFEA044_GWU', 'GWU_CDTRP' , Posicione("SA4",1,xFilial("SA4")+aDados[10],"A4_CGC") )
EndIf

If Empty(cA1_ENDENT)
	If lNumProp
		cNrCid := Posicione("GU3",1,xFilial("GU3")+OMSM011COD(,,,.T.,xFilial("SF1")),"GU3_NRCID")
	Else
		cNrCid := Posicione("GU3",11,xFilial("GU3")+OMSM011COD(,,,.T.,xFilial("SF1")),"GU3_NRCID")
	EndIf

	oModelNFE:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', cNrCid )
Else
	oModelNFE:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', cA1_CODMUNE )
EndIf

oModelNFE:SetValue( 'GFEA044_GWU', 'GWU_PAGAR' , IIF(aDados[12] <> "F","2","1") )

If oModelNFE:VldData()
	If lCommit
		oModelNFE:CommitData()
	EndIf
Else
	If IsInCallStack("OMSM011")
		CreatLog(ArqvLog, oModelNFE, cProTable,  cRotiProt, aDados)
	Else
		If ValErro(oModelNFE)
			Help( ,, STR0035,,STR0055+CRLF+CRLF+oModelNFE:GetErrorMessage()[6]+" "+oModelNFE:GetErrorMessage()[4], 1, 0,,,,,.T. ) //"Atenção" "Inconsistência com o Frete Embarcador (SIGAGFE): "
			lRet := .F.
		EndIf
	EndIf
	
EndIf

oModelNFE:Deactivate()
oModelNFE:Destroy()
oModelNFE := Nil

RestArea( aAreaSA1 )
RestArea( aAreaSA2 )
RestArea( aAreaGWU )
RestArea( aAreaGW8 )
RestArea( aAreaGW1 )

Return lRet
//---------------------------------------------------
/*/
Seta os Itens do Documento de Carga
@author Felipe Machado de Oliveira
@version P11
@since 23/05/2013
/*/
//---------------------------------------------------
Static Function SetIteDocCar(oModelNFE,oModelItens,cF1_CDTPDC,cEmisDc,cSerDc,cNrDc,nI,cTipoInter,aDadosItens)
Local cCod       := IIF(cTipoInter == "TODOS",SD1->D1_COD,aDadosItens[nI][2])
Local nQuant     := IIF(cTipoInter == "TODOS",SD1->D1_QUANT,aDadosItens[nI][3])
Local cB5_altura := Posicione("SB5",1,xFilial("SB5")+(cCod),"B5_ALTURA")
Local nVolume    := (cB5_altura * SB5->B5_LARG * SB5->B5_COMPR)* (nQuant)
Local cDsitem    := SubStr(Posicione("SB1",1,xFilial("SB1")+cCod,"B1_DESC"),1,50)
Local nB1_pesbru := Posicione("SB1",1,xFilial("SB1")+cCod,"B1_PESBRU")
Local cTes       := IIF(cTipoInter == "TODOS",SD1->D1_TES,aDadosItens[nI][5])
Local cAtuatf    := Posicione("SF4",1,xFilial("SF4")+cTes,"F4_ATUATF")
Local nValor     := IIF(cTipoInter == "TODOS",SD1->D1_TOTAL,aDadosItens[nI][4])
Local nPesor     := IIF(FindFunction("OmRtPesoIt"),OmRtPesoIt(cCod,nQuant, "E",nValor),(nB1_PESBRU * nQuant) )
Local nQtdalt    := IIF(cTipoInter == "TODOS",SD1->D1_PESO,aDadosItens[nI][6])
Local cCfop      := IIF(cTipoInter == "TODOS",SD1->D1_CF,aDadosItens[nI][7])

Default aDadosItens := {}

If nI != 1
	oModelItens:AddLine()
	oModelItens:GoLine( nI )
EndIf

//Itens do Documento de Carga
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_CDTPDC', cF1_CDTPDC )
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_EMISDC', cEmisDc )
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_SERDC' , cSerDc )
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_NRDC'  , cNrDc )
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_SEQ'   , IIF(cTipoInter == "TODOS",SD1->D1_ITEM,aDadosItens[nI][1]) )
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_ITEM'  , cCod )

dbSelectArea("GUK")
GUK->( dbSetOrder(1) )
GUK->( dbSeek(xFilial("GUK")+cCod ) )
If !GUK->( Eof() ) .And. GUK->GUK_FILIAL == xFilial("GUK");
					 .And. GUK->GUK_ITEM == cCod
	
	If !Empty(GUK->GUK_CDCLFR)
		oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_CDCLFR', GUK->GUK_CDCLFR )
	EndIf
	If !Empty(GUK->GUK_TPITEM)
		oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_TPITEM', GUK->GUK_TPITEM )
	EndIf

Else
	oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_CDCLFR', SuperGetMv("MV_CDCLFR",.F.,"") )
EndIf

oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_DSITEM', cDsitem )
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_QTDE'  , nQuant )
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_VALOR' , nValor )
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_VOLUME', nVolume )
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_PESOR' , nPesor )
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_QTDALT', nQtdalt * nQuant )
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_ATUATF', cAtuatf )
oModelNFE:SetValue( 'GFEA044_GW8', 'GW8_CFOP'  , SubStr(cCfop,1,TamSx3("GW8_CFOP")[1]) )

Return Nil
//---------------------------------------------------
/*/
Seta os Trechos do Documento de Carga de sentido saída
@author Felipe Machado de Oliveira
@version P11
@since 01/07/2013
/*/
//---------------------------------------------------
Static Function SetTrechos(oModelNFS,oModelTrechos,cF2_CDTPDC,cEmisDc,cA2_EST,cA2_COD_MUN,cA1_EST,cA1_COD_MUN,cA1_ESTE,cA1_CODMUNE)
Local nI			:= 1
Local aTrechos	:= {}
Local lRedspBloc	:= ExistBlock("M461LSF2")
Local lNumProp	:= OMSEMITMP()
Local cF2_TPFRETE := ""
Local cCdTrp      := ""
Local lRetorno    := .T.
Local lOMSM0111   := ExistBlock("OMSM0111")

aAdd(aTrechos, { SF2->F2_TRANSP , AllTrim(SF2->F2_TPFRETE), "", "" })

If lRedspBloc //Integração com mais de um redespachante quando ponto de entrada para o mesmo existir
	If SF2->(ColumnPos('F2_REDESP')) > 0 .And. SF2->(ColumnPos('F2_TFRDP1')) > 0 .And. SF2->(ColumnPos('F2_ESTRDP1')) > 0 .And. SF2->(ColumnPos('F2_CMURDP1')) > 0 
		aAdd(aTrechos, { SF2->F2_REDESP  , AllTrim(SF2->F2_TFRDP1), AllTrim(SF2->F2_ESTRDP1), AllTrim(SF2->F2_CMURDP1) } )
	EndIf
	If SF2->(ColumnPos('SF2->F2_REDESP2')) > 0 .And. SF2->(ColumnPos('F2_TFRDP2')) > 0 .And. SF2->(ColumnPos('F2_ESTRDP2')) > 0 .And. SF2->(ColumnPos('F2_CMURDP2')) > 0  
		aAdd(aTrechos, { SF2->F2_REDESP2 , AllTrim(SF2->F2_TFRDP2), AllTrim(SF2->F2_ESTRDP2), AllTrim(SF2->F2_CMURDP2) } )
	EndIf
	If SF2->(ColumnPos('SF2->F2_REDESP3')) > 0 .And. SF2->(ColumnPos('F2_TFRDP3')) > 0 .And. SF2->(ColumnPos('F2_ESTRDP3')) > 0 .And. SF2->(ColumnPos('F2_CMURDP3')) > 0  
		aAdd(aTrechos, { SF2->F2_REDESP3 , AllTrim(SF2->F2_TFRDP3), AllTrim(SF2->F2_ESTRDP3), AllTrim(SF2->F2_CMURDP3) } )
	EndIf
	If SF2->(ColumnPos('SF2->F2_REDESP4')) > 0 .And. SF2->(ColumnPos('F2_TFRDP4')) > 0 .And. SF2->(ColumnPos('F2_ESTRDP4')) > 0 .And. SF2->(ColumnPos('F2_CMURDP4')) > 0 
		aAdd(aTrechos, { SF2->F2_REDESP4 , AllTrim(SF2->F2_TFRDP4), AllTrim(SF2->F2_ESTRDP4), AllTrim(SF2->F2_CMURDP4) } )
	EndIf
	If SF2->(ColumnPos('SF2->F2_REDESP5')) > 0 .And. SF2->(ColumnPos('F2_TFRDP5')) > 0 .And. SF2->(ColumnPos('F2_ESTRDP5')) > 0 .And. SF2->(ColumnPos('F2_CMURDP5')) > 0 
		aAdd(aTrechos, { SF2->F2_REDESP5 , AllTrim(SF2->F2_TFRDP5), AllTrim(SF2->F2_ESTRDP5), AllTrim(SF2->F2_CMURDP5) } )
	EndIf	
Else
	aAdd(aTrechos, { SF2->F2_REDESP , AllTrim(SF2->F2_TPFRETE), "", "" } )
EndIf

aAdd(aTrechos, {Nil,Nil} )

For nI := 1 To Len(aTrechos)
	If nI != 1
		oModelTrechos:AddLine()
		oModelTrechos:GoLine( nI )
	EndIf
	
	oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTPDC', cF2_CDTPDC )
	oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_EMISDC', cEmisDc )
	oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_SERDC' , SF2->F2_SERIE )
	oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRDC'  , SF2->F2_DOC )
	oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_SEQ'   , MsStrZero(nI,2) )
	
	If lNumProp
		If Empty(aTrechos[nI][1])
			cCdTrp := ""
		Else
			cCdTrp := Posicione("GU3",13,xFilial("GU3")+aTrechos[nI][1],"GU3_CDEMIT")
			
			If Empty(cCdTrp)
				oModelNFS:SetErrorMessage('GFEA044','GWU_CDTRP','GFEA044_GWU','GWU_CDTRP','Transp não existe','Não existe cadastro correspondente para o transportador ' + aTrechos[nI][1] + ' no GFE.')
			EndIf
		EndIf
		
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTRP' , cCdTrp )
	Else
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTRP' , Posicione("SA4",1,xFilial("SA4")+aTrechos[nI][1],"A4_CGC") )
	EndIf
	
	cF2_TPFRETE := aTrechos[nI][2]
	
	/* ****************************************************************************************************
	 * Ponto de entrada para utilizar outros Tipos de Frete e customizar o valor que será tratado (CIF ou FOB)
	 **************************************************************************************************** */	
	If lOMSM0111
		cF2_TPFRETE := ExecBlock("OMSM0111",.f.,.f.,{SF2->F2_TPFRETE,"2",nI,aTrechos[nI,1]})
	EndIf		
	
	oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_PAGAR' , IIF(cF2_TPFRETE <> "C","2","1") )
	
	If !Empty(aTrechos[nI + 1][1])
		dbSelectArea("SA4")
		SA4->( dbSetOrder(1) )
		SA4->( dbSeek(xFilial("SA4")+aTrechos[nI + 1][1] ) )
		If !SA4->( Eof() ) .And. SA4->A4_FILIAL == xFilial("SA4") ;
							 .And. AllTrim(SA4->A4_COD) == AllTrim(aTrechos[nI + 1][1])
			
			If !lRedspBloc
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', rTrim(TMS120CDUF(SA4->A4_EST, "1") + SA4->A4_COD_MUN ))
			Else
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', rTrim(TMS120CDUF(aTrechos[nI + 1][3], "1") + aTrechos[nI + 1][4] ))
			EndIf
			
		EndIf
	Else
		If SF2->F2_TIPO $ 'DB'
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', rTrim(TMS120CdUf(cA2_EST, "1") + cA2_COD_MUN ))
		Else
			If Empty(cA1_CODMUNE)
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', rTrim(TMS120CdUf(cA1_EST, "1") + cA1_COD_MUN ))
			Else
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', rTrim(TMS120CdUf(cA1_ESTE, "1") + cA1_CODMUNE ))
			EndIf
		EndIf
		
		nI := Len(aTrechos)
		
	EndIf	
		
	If !oModelTrechos:VldLineData()
		lRetorno := .F.
		exit
	EndIf
   
Next nI

Return lRetorno

//---------------------------------------------------
/*/ Grava as Notas Fiscais que não foram integradas (MV_FATGFE)
@author Felipe Machado de Oliveira
@version P11
@since 15/07/2013
/*/
//---------------------------------------------------
Static Function GravaGW0(oModelNFS,cNota)
Local aAreaGW0 := GW0->( GetArea() )
Local lExist := .F.
	
dbSelectArea("GW0")
GW0->( dbSetOrder(1) )
GW0->( dbSeek(xFilial("SF2")+PadR( "F2PEND", TamSX3("GW0_TABELA")[1] )+AllTrim(SF2->F2_DOC)+AllTrim(SF2->F2_SERIE)+AllTrim(SF2->F2_CLIENTE)+AllTrim(SF2->F2_LOJA) ) )
	
If !GW0->( EOF() ) .And. GW0->GW0_FILIAL == xFilial("GW0") ;
					 .And. AllTrim(GW0->GW0_TABELA) == "F2PEND" ;
					 .And. AllTrim(GW0->GW0_CHAVE) == AllTrim(SF2->F2_DOC)+AllTrim(SF2->F2_SERIE)+AllTrim(SF2->F2_CLIENTE)+AllTrim(SF2->F2_LOJA)
	lExist := .T.
Else
	lExist := .F.
EndIf

RecLock("GW0",!lExist)
	
If lExist
	GW0->GW0_NUM01 := GW0->GW0_NUM01 + 1
Else
	GW0->GW0_FILIAL := xFilial("SF2")
	GW0->GW0_TABELA := "F2PEND"
	GW0->GW0_CHAVE  := AllTrim(SF2->F2_DOC)+AllTrim(SF2->F2_SERIE)+AllTrim(SF2->F2_CLIENTE)+AllTrim(SF2->F2_LOJA)
	GW0->GW0_CHAR01 := SF2->F2_DOC
	GW0->GW0_CHAR02 := SF2->F2_SERIE
	GW0->GW0_CHAR03 := SF2->F2_CLIENTE
	GW0->GW0_CHAR04 := SF2->F2_LOJA
	GW0->GW0_NUM01  := 1
EndIf
	
GW0->GW0_MEMO01 := oModelNFS:GetErrorMessage()[6]+" "+oModelNFS:GetErrorMessage()[4]
GW0->GW0_DATA01 := dDataBase
	
GW0->( MsUnlock() )
	
RestArea( aAreaGW0 )

Return
//---------------------------------------------------
/*/ Exclui as Notas Fiscais, na tabela GW0, que não foram integradas (MV_FATGFE)
@author Felipe Machado de Oliveira
@version P11
@since 15/07/2013
/*/
//---------------------------------------------------
Function OMSM011GW0()
Local aAreaGW0 := GW0->( GetArea() )

dbSelectArea("GW0")
GW0->( dbSetOrder(1) )
GW0->( dbSeek(xFilial("SF2")+PadR( "F2PEND", TamSX3("GW0_TABELA")[1] )+AllTrim(SF2->F2_DOC)+AllTrim(SF2->F2_SERIE)+AllTrim(SF2->F2_CLIENTE)+AllTrim(SF2->F2_LOJA) ) )
	
If !GW0->( EOF() ) .And. GW0->GW0_FILIAL == xFilial("GW0") ;
					 .And. AllTrim(GW0->GW0_TABELA) == "F2PEND" ;
					 .And. AllTrim(GW0->GW0_CHAVE) == AllTrim(SF2->F2_DOC)+AllTrim(SF2->F2_SERIE)+AllTrim(SF2->F2_CLIENTE)+AllTrim(SF2->F2_LOJA)
	Reclock("GW0")
	dbDelete()
	GW0->( MsUnLock() )
EndIf 

RestArea( aAreaGW0 )

Return
//---------------------------------------------------
/* Valida a mensagem de retorno se realmente deve gerar GW0
@author Felipe Machado de Oliveira
@version P11
@since 17/07/2013
/*/
//---------------------------------------------------
Static Function ValErro(oModel)
Local lRet := .T.

If AllTrim(oModel:GetErrorMessage()[5]) == "REGREJEITA" .Or. AllTrim(oModel:GetErrorMessage()[5]) == "EXISTGFE"
	lRet := .F.
EndIf

Return lRet 
//---------------------------------------------------
/* Retorna o Código correspondente no GFE
@author Felipe Machado de Oliveira
@version P11
@since 09/09/2013
@param cCod = Codigo ERP (cliente ou fornecedor)
		cLoja = Loja ERP (cliente ou fornecedor)
		nForCli = 1=Cliente 2=Fornecedor
		lFilial = Se .T. retorna o codigo da Filial
		cFil = Filial que deseja retornar o código (se lFilial == .T.)
/*/
//---------------------------------------------------
Function OMSM011COD(cCod,cLoja,nForCli,lFilial,cFil)
// COMO A REGRA É DO GFE, FOI TRANSFERIDA A FUNÇÃO PARA UM FONTE DO GFE (GFEXINTA)
Return GFEXINTCOD(cCod,cLoja,nForCli,lFilial,cFil)
//---------------------------------------------------
/* Verifica se o Fornecedor é Transportador
@author Felipe Machado de Oliveira
@version P11
@since 12/09/2013
/*/
//---------------------------------------------------
Function OMSM011TRP(cA2_CGC, cA2_INSCR)
	Local cA4_COD := ""
	Local aAreaSA4 := SA4->( GetArea() )

	If Empty(cA2_CGC)
		Return ""
	EndIf
	
	If Empty(AllTrim(StrTran(cA2_CGC, "0", "")))
		Return ""
	EndIf
	
	dbSelectArea("SA4")
	SA4->( dbSetOrder(3) )
	SA4->( dbSeek( xFilial("SA4")+cA2_CGC ) )
	While SA4->( !EOF() ) .And. SA4->A4_FILIAL == xFilial("SA4");
							  .And. AllTrim(SA4->A4_CGC) == AllTrim(cA2_CGC)
						  
		If AllTrim(SA4->A4_INSEST) == AllTrim(cA2_INSCR)
			cA4_COD := SA4->A4_COD
		EndIf
		
		SA4->( dbSkip() )
	EndDo
	
	If Empty(cA4_COD)
		cA4_COD := Posicione('SA4',3,xFilial('SA4')+cA2_CGC,'A4_COD')
	EndIf
	
	RestArea( aAreaSA4 )
	
Return cA4_COD
//---------------------------------------------------
/* Verifica se í transp ou autono
@author Felipe Machado de Oliveira
@version P11
@since 19/10/2013
/*/
//---------------------------------------------------
Static function IsPJouPF(nIsTrouAut,cTab)
Local cRet := '2'
Local cTransp := OMSM011TRP(SA2->A2_CGC, SA2->A2_INSCR)
Local cTpTrans := ''

If cTab == 'SA1'
	cTransp := OMSM011TRP(SA1->A1_CGC, SA1->A1_INSCR)
ElseIf cTab == 'SA2'
	cTransp := OMSM011TRP(SA2->A2_CGC, SA2->A2_INSCR)
EndIf

If !Empty(cTransp)
	cTpTrans := Posicione('SA4',1,xFilial('SA4')+cTransp,'A4_TPTRANS')

	If nIsTrouAut == '1' //Quer saber se é transp
		If cTpTrans != '3'
			cRet := '1'
		EndIf
	ElseIf nIsTrouAut == '2' //Quer saber se é autonomo
		If cTpTrans == '3'
			cRet := '1'
		EndIf
	EndIf
ElseIf SA2->A2_PAGGFE == '1'
	If nIsTrouAut == '1' //Quer saber se é trans
		If SA2->A2_TIPO == 'J'
			cRet := '1'
		Endif
	ElseIF nIsTrouAut == '2' //Quer saber se é autonomo	
		If SA2->A2_TIPO == 'F'
			cRet := '1'
		EndIf
	EndIf
EndIf

Return cRet

//---------------------------------------------------
/* Processa Redespachos para integracao TMS x GFE
@author Katia                          
@version P11
@since 10/10/2013
/*/
//---------------------------------------------------
Function OMSM011RED(cTipoInter,cNumRed,cCodFor,cLojFor,cProTable,cRotiProt,ArqvLog,nOpc,cFilOri,cViagem,cFilRed)
Local aArea 	:= GetArea() 
Local cQuery	:= ""
Local cAliasQry	:= ""
Local cChave    := ""        
Local lRet      := .F.
Local lAtuDFV   := .T.
Local lProcessa := .T.
Local lSepRomDes:= .T.   //Considera sempre como T, pois o campo foi criado depois do projeto.
Local cChvGFE	  := ""
Local lCmpDFV   := DFV->(ColumnPos("DFV_FILORI")) > 0 .And. DFV->(ColumnPos("DFV_TIPVEI")) > 0
Local cChvGFEAtu:= ""
Local cNumRom   := ""
Local aCalcRom  := {}
Local aErrGFE   := {}
Local lCalcAut  := .T.

Default nOpc    := 3
//----- Quando executado pelo apontamento de operacao da viagem de redespacho
Default cFilOri := ""    
Default cViagem := ""
Default cFilRed := ""

//lTmsRdpU --- Com o parametro ativo, foi desabilitado o campo dft_seprom

If !lTmsRdpU .And. DFT->DFT_SEPROM == '2'  //Separa Romaneio por Destino = Não
	lSepRomDes:= .F.
EndIf
//--Composicao da aChvExt
//[1] Filial do Romaneio (GWN_FILIAL)
//[2] Numero do Romaneio (GWN_NRROM)  

//----- Verifica se sera executado o calculo automatico do romaneio apos a integração 
Pergunte("TMSAR05",.F.)
If Type("mv_par01") == "N" .And. mv_par01 == 2  //Executa o Calculo do Romaneio Automatico 1-Sim, 2-Não
	lCalcAut:= .F.
EndIf	
		
//---- ROMANEIO DE CARGA
cAliasQry := GetNextAlias()
cQuery := " SELECT DFV_FILDOC, DFV_DOC, DFV_SERIE, DFV_CDTPOP, DFV_CDCLFR, DFV_UFORI, DFV_CDMUNO, DFV_UFDES, DFV_CDMUND, DFV_CHVEXT, DFV.R_E_C_N_O_ DFVRECNO "
If lCmpDFV
	cQuery += ", DFV_FILORI "
EndIf
cQuery += " FROM " + RetSqlName('DFV') + " DFV "
cQuery += " INNER JOIN " + RetSqlName('SA2') + " SA2 "
cQuery += " ON SA2.A2_FILIAL  = '" + xFilial("SA2") + "'"
cQuery += " AND SA2.A2_COD     ='" + DFT->DFT_CODFOR + "'"
cQuery += " AND SA2.A2_LOJA    ='" + DFT->DFT_LOJFOR + "'"
cQuery += " AND SA2.A2_PAGGFE  = '1' "
cQuery += " AND SA2.D_E_L_E_T_ = ' '"
If !Empty(cFilOri) .And. !Empty(cViagem)
	cQuery += " INNER JOIN " + RetSqlName('DUD') + " DUD "
	cQuery	+= "   ON DUD.DUD_FILIAL	= '" + xFilial("DUD")  + "' "
	cQuery	+= "   AND DUD.DUD_FILDOC 	= DFV.DFV_FILDOC "
	cQuery	+= "   AND DUD.DUD_DOC    	= DFV.DFV_DOC "
	cQuery	+= "   AND DUD.DUD_SERIE   	= DFV.DFV_SERIE "
	cQuery	+= "   AND DUD.DUD_FILORI 	= '" + cFilOri + "' "
	cQuery	+= "   AND DUD.DUD_VIAGEM 	= '" + cViagem + "' "
	cQuery	+= "   AND DUD.DUD_STATUS 	<>'" + StrZero(9,Len(DUD->DUD_STATUS)) + "'"
	cQuery	+= "   AND DUD.D_E_L_E_T_ = ' ' "
EndIf
cQuery += " WHERE DFV_FILIAL ='" + xFilial('DFV') + "' "
If lCmpDFV
	cQuery += "   AND DFV_FILORI ='" + DFT->DFT_FILORI + "' "
EndIf
cQuery += "   AND DFV_NUMRED ='" + DFT->DFT_NUMRED + "' "
cQuery += "   AND DFV_CODFOR ='" + DFT->DFT_CODFOR + "' "
cQuery += "   AND DFV_LOJFOR ='" + DFT->DFT_LOJFOR + "' "
cQuery += "   AND DFV_STATUS ='" + StrZero( 2, Len( DFV->DFV_STATUS ) ) + "'"   //Indicado para Entrega
cQuery += "   AND DFV.D_E_L_E_T_ = ' ' "
cQuery += "   ORDER BY DFV_CDTPOP, DFV_CDCLFR, DFV_UFORI, DFV_CDMUNO, DFV_UFDES, DFV_CDMUND "
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
While (cAliasQry)->(!Eof())
	If !lTmsRdpU
		If lSepRomDes
			lProcessa:= (cAliasQry)->DFV_CDTPOP + (cAliasQry)->DFV_CDCLFR + (cAliasQry)->DFV_UFORI + (cAliasQry)->DFV_CDMUNO + (cAliasQry)->DFV_UFDES + (cAliasQry)->DFV_CDMUND <> cChave
		Else
			lProcessa:= (cAliasQry)->DFV_CDTPOP + (cAliasQry)->DFV_CDCLFR + (cAliasQry)->DFV_UFORI + (cAliasQry)->DFV_CDMUNO  <> cChave
		EndIf
		If lProcessa
			cChvGFEAtu:= ""
		EndIf
	EndIF	
	
	If lProcessa
		If Empty((cAliasQry)->DFV_CHVEXT)
			lAtuDFV:= .T.
			
			//--- Verifica se o Documento já foi integrado ao SIGAGFE. Caso integrado, incluir apenas o Trecho ao Docto de Carga.
			cChvGFE:= TMSDocGFE(Iif(lCmpDFV,(cAliasQry)->DFV_FILORI,''),(cAliasQry)->DFV_FILDOC,(cAliasQry)->DFV_DOC,(cAliasQry)->DFV_SERIE)
			If !Empty(cChvGFE)
				cNumRom:= TmsRomGWN(cChvGFE,'1')
				If lCalcAut .And. aScan(aCalcRom, cNumRom ) == 0
					aAdd(aCalcRom, cNumRom)
				EndIf
			ElseIf Empty(cChvGFE) .And. !Empty(cChvGFEAtu)
				cChvGFE:= cChvGFEAtu
			EndIf
						
			//---- Parametro MV_TMSRDPU ativo, gera um unico Romaneio para todos os documentos
			//---- Caso contrario gera diversos romaneios conforme a quebra de origem e ou destino. 
			
			If Empty(cChvGFE)
				lRet:= OMSM011DFT(nOpc,;
				                  @cChvGFE,;
				                  Iif(lTmsRdpU,DFT->DFT_CDTPOP,(cAliasQry)->DFV_CDTPOP),;
				                  Iif(lTmsRdpU,DFT->DFT_CDCLFR,(cAliasQry)->DFV_CDCLFR),;
				                  Iif(lTmsRdpU,DFT->DFT_UFORI,(cAliasQry)->DFV_UFORI),;
				                  Iif(lTmsRdpU,DFT->DFT_CDMUNO,(cAliasQry)->DFV_CDMUNO),;
				                  Iif(lTmsRdpU,DFT->DFT_UFDES,(cAliasQry)->DFV_UFDES),;
				                  Iif(lTmsRdpU,DFT->DFT_CDMUND,(cAliasQry)->DFV_CDMUND),;
				                  0,;
				                  Iif(lTmsRdpU,DFT->DFT_CEPORI,'' ),;
				                  Iif(lTmsRdpU,DFT->DFT_CEPDES,'' ),;
				                  @aCalcRom,;
				                  lCalcAut )
				If !lRet
					lAtuDFV:= .F.
				Else
					cChvGFEAtu:= cChvGFE
				EndIf
			EndIf		
		Else
			lAtuDFV:= .F.	
			lRet   := .T.
			If !Empty(ArqvLog)
				ArqvLog:Add("| TMSAR05| " + PadR("Filial: " + AllTrim(DFT->DFT_FILIAL) + ", Redespacho: " + DFT->DFT_NUMRED, 38) + " |           | Redespacho já integrado")
			EndIf
		EndIf	
	Else                    
		lAtuDFV:= .T.
	EndIf      
	
	If lAtuDFV
		If Empty((cAliasQry)->DFV_CHVEXT) .And. !Empty(cChvGFE)
			DFV->(MsGoto( (cAliasQry)->DFVRECNO ))
			Reclock("DFV",.F.)				
			DFV->DFV_CHVEXT:= cChvGFE
			DFV->(MsUnlock())		
			lRet:= .T.
		EndIf		
	EndIf
	
	If !lTmsRdpU
		If lSepRomDes
			cChave:= (cAliasQry)->DFV_CDTPOP + (cAliasQry)->DFV_CDCLFR + (cAliasQry)->DFV_UFORI + (cAliasQry)->DFV_CDMUNO + (cAliasQry)->DFV_UFDES + (cAliasQry)->DFV_CDMUND
		Else	
			cChave:= (cAliasQry)->DFV_CDTPOP + (cAliasQry)->DFV_CDCLFR + (cAliasQry)->DFV_UFORI + (cAliasQry)->DFV_CDMUNO
		EndIf
	EndIf				
		
	(cAliasQry)->(dbSkip())
EndDo
(cAliasQry)->( dbCloseArea() )
RestArea(aArea)

//--- DOCUMENTOS DE CARGA    
If lRet
	aArea:= GetArea() 	
	cAliasQry := GetNextAlias()
	cQuery := " SELECT DFV_FILDOC, DFV_DOC, DFV_SERIE, DFV_CHVEXT, DFV.R_E_C_N_O_ DFVRECNO "
	cQuery += " FROM " + RetSqlName('DFV')  + " DFV "
	If !Empty(cFilOri) .And. !Empty(cViagem)
		cQuery += " INNER JOIN " + RetSqlName('DUD') + " DUD "
		cQuery	+= "   ON DUD.DUD_FILIAL	= '" + xFilial("DUD")  + "' "
		cQuery	+= "   AND DUD.DUD_FILDOC 	= DFV.DFV_FILDOC "
		cQuery	+= "   AND DUD.DUD_DOC    	= DFV.DFV_DOC "
		cQuery	+= "   AND DUD.DUD_SERIE   	= DFV.DFV_SERIE "
		cQuery	+= "   AND DUD.DUD_FILORI 	= '" + cFilOri + "' "
		cQuery	+= "   AND DUD.DUD_VIAGEM 	= '" + cViagem + "' "
		cQuery	+= "   AND DUD.DUD_STATUS 	<>'" + StrZero(9,Len(DUD->DUD_STATUS)) + "'"
		cQuery	+= "   AND DUD.D_E_L_E_T_ = ' ' "
	EndIf
	cQuery += " WHERE DFV_FILIAL ='" + xFilial('DFV') + "' "
	If lCmpDFV
		cQuery += "   AND	DFV_FILORI ='" + DFT->DFT_FILORI + "' "
	EndIf
	cQuery += "   AND	DFV_NUMRED ='" + DFT->DFT_NUMRED + "' "
	cQuery += "   AND	DFV_CODFOR ='" + DFT->DFT_CODFOR + "' "
	cQuery += "   AND	DFV_LOJFOR ='" + DFT->DFT_LOJFOR + "' "
	cQuery += "   AND DFV_STATUS ='" + StrZero( 2, Len( DFV->DFV_STATUS ) ) + "'"   //Indicado para Entrega
	cQuery += "   AND DFV.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	If (cAliasQry)->(!Eof())     
		While (cAliasQry)->(!Eof())                                                                       
			lRet:= OMSM011DFV((cAliasQry)->DFVRECNO, ArqvLog, , , )					
			
			If !lRet
				Exit
			EndIf
		
			(cAliasQry)->(dbSkip())
		EndDo
	EndIf	
	(cAliasQry)->( dbCloseArea() )  
	RestArea( aArea )
EndIf

If lRet
//---- Chamada do Calculo do Romaneio que houve alteração com a inclusao do novo trecho 
	If Len(aCalcRom) > 0 .And. FindFunction('TMSCALROM')
		MsgRun( STR0060 , STR0061, {|| CursorWait(), lRet:= TMSCALROM(aCalcRom, @aErrGFE,.F.) , CursorArrow()})   //Aguarde... Recalculando o Romaneio
				
		If Len(aErrGFE) > 0
			TmsMsgErr(aErrGFE)
			aSize(aErrGFE, 0)
			aErrGFE:= {}
			lRet:= .T.   //Temporario apos definicao do calculo do GFE
		EndIf	
	EndIf
EndIf
aSize(aCalcRom, 0)
Return lRet

//-----------------------------------------------------
/*/	Integra a tabela DFT(Protheus) com GWN(SIGAGFE)
@author Katia                            
@version P11
@since 10/10/2013
/*/
//------------------------------------------------------
Static Function OMSM011DFT(nOperation,cChvGFE,cCdtpop,cCdclfr,cUfOri,cCdMunO,cUfDes,cCdMunD,nReqDTQ,cCepOri,cCepDes,aCalcRom, lCalcAut)

Local aAreaGWN 	:= GWN->( GetArea() )
Local aAreaGU3 	:= GU3->( GetArea() )
Local lRet 		:=  .T.
Local oModelGWN := FWLoadModel("GFEA050")
Local cMsg
Local cCgcTransp:= ""
Local lNumProp 	:= OMSEMITMP()
Local cTransp   := ""
Local nQtdKm		:= 0
Local lViagem		:= .F.
Local cCdrOri		:= ""
Local cCdrDes		:= ""
Local cCodMot		:= ""
Local cFornec		:= ""
Local cLojFor		:= ""
Local cFilGWN		:= ""
                                              
Default cChvGFE := ""
Default cCdtpop	:= ""
Default cCdclfr	:= ""                                         
Default cUfOri  := ""
Default cCdMunO := ""
Default cUfDes  := ""
Default cCdMunD := ""
Default nReqDTQ	:= 0   //---- Integracao Viagem TMSA144
Default cCepOri	:= ""
Default cCepDes	:= ""
Default aCalcRom	:= {}
Default lCalcAut	:= .T.

If nReqDTQ > 0
	lViagem:= .T.
	DTQ->(DbGoTo(nReqDTQ))
	cFilGWN:= DTQ->DTQ_FILORI
Else
	cFilGWN:= xFilial("DFV")
	If lTmsRdpU
		cFilGWN:= DFT->DFT_FILORI
	EndIf	
EndIf

oModelGWN:SetOperation( nOperation )	
oModelGWN:Activate()

If !oModelGWN:IsActive()
	cMsg := oModelGWN:GetErrorMessage()[6]
	lRet := .F.
Else
   	oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_FILIAL', cFilGWN )	    
	oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_ORI'   , "3" )   
		          
	If !lViagem   //Redespacho
		cTransp:= Posicione("SA2",1,xFilial('SA2')+DFT->DFT_CODFOR+DFT->DFT_LOJFOR,"A2_TRANSP")
		cFornec:= DFT->DFT_CODFOR  
		cLojFor:= DFT->DFT_LOJFOR  
	Else   //Viagem
		DTR->(dbSetOrder(3))
		If DTR->(dbSeek(xFilial('DTR')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM))
			cTransp:= Posicione("SA2",1,xFilial('SA2')+DTR->DTR_CODFOR+DTR->DTR_LOJFOR,"A2_TRANSP")
			cFornec:= DTR->DTR_CODFOR		
			cLojFor:= DTR->DTR_LOJFOR		
			DUP->(dbSetOrder(2)) //DUP_FILIAL+DUP_FILORI+DUP_VIAGEM+DUP_CODMOT
			If DUP->(MsSeek(xFilial('DUP') + DTQ->DTQ_FILORI + DTQ->DTQ_VIAGEM ))
				cCodMot:= DUP->DUP_CODMOT
			EndIf
		EndIf		
	EndIf	 
		
	If Empty(cTransp)
		SA2->( dbSetOrder(1) )
		If SA2->( dbSeek( xFilial("SA2")+cFornec+cLojFor ))
			If !lNumProp
				cCgcTransp := IIF(SA2->A2_TIPO <> 'X',SA2->A2_CGC,AllTrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA) )
			Else
				cCgcTransp := OMSM011COD(SA2->A2_COD,SA2->A2_LOJA,2,,)
			EndIf 
		EndIf
	Else
		If lNumProp
			dbSelectArea("GU3")
			GU3->( dbSetOrder(13) )
			GU3->( dbSeek( xFilial("GU3")+cTransp ) )
			If !GU3->( EOF() ) .And. GU3->GU3_FILIAL == xFilial("GU3");
										.And. GU3->GU3_CDTERP == cTransp
										
				cCgcTransp := GU3->GU3_CDEMIT
			Else
				cCgcTransp := Posicione('SA4',1,xFilial('SA4')+cTransp,'A4_CGC')
					
				If !Empty(cCgcTransp)
					GU3->( dbSetOrder(11) )
					GU3->( dbSeek( xFilial("GU3")+cCgcTransp ) )
					While !GU3->( EOF() ) .And. GU3->GU3_FILIAL == xFilial("GU3");
											  .And. GU3->GU3_IDFED == PadR(cCgcTransp, TamSx3("GU3_IDFED")[1] )
						
						cCgcTransp := GU3->GU3_CDEMIT
						
						If GU3->GU3_IE == SA4->A4_INSEST .And. GU3->GU3_SIT == "1"
							cCgcTransp := GU3->GU3_CDEMIT
						EndIf
						
						GU3->( dbSkip() )
					EndDo
				EndIf
			EndIf
		Else
			cCgcTransp := Posicione('SA4',1,xFilial('SA4')+cTransp,'A4_CGC')
		EndIf
	EndIf
	
	If GWN->(FieldPos("GWN_NRCIDO")) > 0
		oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_NRCIDO', TMS120CDUF(cUfOri, "1") + cCdMunO )
	EndIf	
		
	oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_NRCIDD', TMS120CDUF(cUfDes, "1") + cCdMunD )
	oModelGWN:LoadValue( 'GFEA050_GWN', 'GWN_SIT'   , "1" )   //Digitado
	oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDTPOP' , cCdtpop ) 
	oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDCLFR' , cCdclfr )
	oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDTRP'  , cCGCTransp )		
	oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_DTIMPL' , dDatabase )
	oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_HRIMPL' , SubStr(Time(),1,5) )

	If lViagem
		//---- Campos novos na Integração da Viagem x GFE
		If GWN->(ColumnPos('GWN_CEPO')) > 0
			oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CEPO'   , cCepOri )
			oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CEPD'   , cCepDes )
		EndIf	
	
		If GWN->(ColumnPos('GWN_CDMTR')) > 0
			oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDMTR'  , cCodMot )
		EndIf
				
		oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDTPVC' , DTQ->DTQ_TIPVEI )
		oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_PLACAD' , Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI,'DA3_PLACA') )
		oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_PLACAM' , Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODRB1,'DA3_PLACA') )
		oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_PLACAT' , Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODRB2,'DA3_PLACA') )
	
		//-- Retorna a distancia por cliente / regiao.
		cCdrOri := DA8->DA8_CDRORI   //-- Regiao de Origem
		cCdrDes := TMSRetRegD(DTQ->DTQ_SERTMS,DTQ->DTQ_FILORI,DTQ->DTQ_VIAGEM) //--Região de Destino
			
		If DTQ->DTQ_SERTMS <> StrZero(2, Len(DTQ->DTQ_SERTMS)) 
			nQtdKm := TMSDistRot(,.F.,cCdrOri,cCdrDes)
		Else
			nQtdKm := TMSDistRot(DTQ->DTQ_ROTA,.F.)
		EndIf
			
		oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_DISTAN' , nQtdKm )
	EndIf	
	If oModelGWN:VldData()
		oModelGWN:CommitData()   
		
		cChvGFE:= xFilial("GWN") + ';' + oModelGWN:GetValue(  'GFEA050_GWN','GWN_NRROM' )
		
		If lCalcAut .And. aScan(aCalcRom, PadR(oModelGWN:GetValue(  'GFEA050_GWN','GWN_FILIAL' ), TamSx3("GWN_FILIAL")[1] ) + oModelGWN:GetValue(  'GFEA050_GWN','GWN_NRROM' ) ) == 0 
			aAdd(aCalcRom, PadR(oModelGWN:GetValue(  'GFEA050_GWN','GWN_FILIAL' ), TamSx3("GWN_FILIAL")[1] ) + oModelGWN:GetValue(  'GFEA050_GWN','GWN_NRROM' ) )
		EndIf
	Else
		cMsg := STR0055+CRLF+CRLF+oModelGWN:GetErrorMessage()[6]//"Inconsistência com o Frete Embarcador (SIGAGFE): "##
		lRet := .F.
	EndIf	

	oModelGWN:Deactivate()
EndIf

If !lRet
	Help( ,, 'Atencao',,cMsg, 1, 0 ) //"Atenção"
EndIf

RestArea( aAreaGWN )
RestArea( aAreaGU3 )

Return lRet

//---------------------------------------------------
/*/Intregração TMS - Redespachantes x Documentos
@author Katia
@version P11
@since 04/10/2013
/*/
//---------------------------------------------------
Function OMSM011DFV(nRecnoDFV, ArqvLog, lViagem, nRecnoDUD, aErrGFE )                                

Local aArea          := GetArea()
Local nI             := 1
Local oModelNFS      := FWLoadModel("GFEA044")
Local oModelItens    := oModelNFS:GetModel('GFEA044_GW8')
Local oModelTrechos  := oModelNFS:GetModel('GFEA044_GWU')
Local oMdGridGXP     := oModelNFS:GetModel('GFEA044_GXP')
Local cA1_CGC        := ""
Local cEmisDc        := ""
Local nAltura        := 0
Local nVolume        := 0
Local cDsitem        := ""
Local nPesor         := 0
Local lNumProp   := OMSEMITMP()
Local cTPDCTMS   := SuperGetMV("MV_TPDCTMS",,"")   
Local cCdTpDc    := Padr(cTPDCTMS,Len(GW1->GW1_CDTPDC)) //SubStr(Posicione("SX5",1,xFilial("SX5")+"MQ"+cTPDCTMS+"S","X5_DESCRI"),1,TamSx3("GW1_CDTPDC")[1])
Local cAliasDTC  := ""
Local cQuery     := ""
Local cNota      := ""
Local aAreaDTC   := {}        
Local lRet		   := .F.
Local cTransp    := ""
Local cNumRom	   := ""
Local aChvExt    := {}
Local nOpc		   := 0
Local nTrecho    := 0
Local cSeek      := 0
Local cA1_EstDes := ""   
Local cA1_CdMuDes:= ""
Local cTipVei    := ""
Local lReentDev	:= .F.
Local cFilDoc		:= ""
Local cDoc			:= ""
Local cSerie		:= ""
Local cCHVEXT		:= ""
Local cCodFor		:= ""
Local cLojFor		:= ""
Local cA1_CEPDes	:= ""
Local lColeta		:= .F.
Local cCliRem		:= ""
Local cLojRem		:= ""
Local lSeqEnd		:= .F.
Local cCodUF		:= ""
Local cMunEnt		:= ""
Local cEmisDes	:= ""
Local aAreaSM0    := {}

Default nRecnoDFV	:= 0
Default ArqvLog 	:= ""
Default lViagem	:= .F.
Default nRecnoDUD	:= 0
Default aErrGFE   := {}
     
If nRecnoDFV > 0
	DFV->(MsGoto( nRecnoDFV ))
	lRet:= .T.
	cFilDoc:= DFV->DFV_FILDOC
	cDoc   := DFV->DFV_DOC
	cSerie := DFV->DFV_SERIE
	cCHVEXT:= DFV->DFV_CHVEXT
	cCDCLFR:= DFV->DFV_CDCLFR
	cCodFor:= DFV->DFV_CODFOR
	cLojFor:= DFV->DFV_LOJFOR
ElseIf nRecnoDUD > 0 .And. lViagem
	DUD->(MsGoto( nRecnoDUD ))
	lRet:= .T.
	cFilDoc:= DUD->DUD_FILDOC
	cDoc   := DUD->DUD_DOC
	cSerie := DUD->DUD_SERIE	
	cCHVEXT:= DUD->DUD_CHVEXT
	cCDCLFR:= DUD->DUD_CDCLFR
	cTipVei:= DUD->DUD_TIPVEI
		
	DTR->(dbSetOrder(3))
	If DTR->(dbSeek(xFilial('DTR')+DUD->DUD_FILORI+DUD->DUD_VIAGEM))
		cCodFor:= DTR->DTR_CODFOR
		cLojFor:= DTR->DTR_LOJFOR
	EndIf	
EndIf	      

If lRet		
	DT6->(dbSetOrder(1))
	If DT6->(dbSeek(xFilial('DT6')+cFilDoc+cDoc+cSerie)) .And. DT6->DT6_SERTMS <> StrZero(1,Len(DT6->DT6_SERTMS))
		//--- Documentos do DTC              
		cAliasDTC:= GetNextAlias()
		cQuery := "	SELECT * FROM ( "
		cQuery += "	SELECT DTC_FILIAL, DTC_FILORI, DTC_FILDOC, DTC_DOC, DTC_SERIE, DTC_NUMNFC, DTC_SERNFC, DTC_EMINFC, DTC_CLIREM, DTC_LOJREM, DTC_CLIDES, DTC_LOJDES, DTC_NFEID, DTC_VALICM,DTC_CODPRO,DTC_LOTNFC, DTC_SQEDES " 
		cQuery += "       FROM " + RetSqlName("DTC") + " DTC "  
		cQuery += " WHERE DTC.DTC_FILIAL = '" + xFilial('DTC') + "' " 
		cQuery += "  AND DTC.DTC_FILDOC   = '" + cFilDoc + "' " 
		cQuery += "  AND DTC.DTC_DOC      = '" + cDoc + "' " 
		cQuery += "  AND DTC.DTC_SERIE    = '" + cSerie + "' "			
		cQuery += "  AND DTC.D_E_L_E_T_   = ' ' " 				
		cQuery += " UNION "		
		cQuery += " SELECT DY4_FILIAL AS DTC_FILIAL, DY4_FILORI AS DTC_FILORI, DY4_FILDOC AS DTC_FILDOC, DY4_DOC AS DTC_DOC, DY4_SERIE AS DTC_SERIE, DY4_NUMNFC AS DTC_NUMNFC, DY4_SERNFC AS DTC_SERNFC, '' AS DTC_EMINFC, "
		cQuery += " DY4_CLIREM AS DTC_CLIREM, DY4_LOJREM AS DTC_LOJREM, '' AS DTC_CLIDES, '' AS DTC_LOJDES, '' AS DTC_NFEID, 0 AS DTC_VALICM,DY4_CODPRO AS DTC_CODPRO,DY4_LOTNFC AS DTC_LOTNFC, '' AS DTC_SQEDES " 
		cQuery += "       FROM " + RetSqlName("DY4") + " DY4 "  
		cQuery += " WHERE DY4.DY4_FILIAL = '" + xFilial('DY4') + "' " 
		cQuery += "  AND DY4.DY4_FILDOC   = '" + cFilDoc + "' " 
		cQuery += "  AND DY4.DY4_DOC      = '" + cDoc + "' " 
		cQuery += "  AND DY4.DY4_SERIE    = '" + cSerie + "' "
		
		cQuery += "  AND DY4.D_E_L_E_T_   = ' ' "
		
		cQuery += "	)AliasTmp ORDER BY DTC_FILDOC, DTC_DOC, DTC_SERIE, DTC_NUMNFC, DTC_SERNFC " 
						 
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDTC)                
		TcSetField(cAliasDTC,"DTC_EMINFC", "D", 8, 0)
		While (cAliasDTC)->(!Eof())                           
			If FindFunction("TmsPsqDY4") .And. TmsPsqDY4(cFilDoc,cDoc,cSerie)
				DbSelectArea("DTC")
				DbSetOrder(2) //Filial + Doc.Cliente + Serie Dc.Cli + Remetente + Loja Remet. + Cod. Produto				
				If DTC->(MsSeek(xFilial("DTC")+(cAliasDTC)->DTC_NUMNFC+(cAliasDTC)->DTC_SERNFC+(cAliasDTC)->DTC_CLIREM+(cAliasDTC)->DTC_LOJREM+(cAliasDTC)->DTC_CODPRO+(cAliasDTC)->DTC_FILORI+(cAliasDTC)->DTC_LOTNFC))
					lReentDev := .T.			
				Endif
			EndIf	
			
			If (cAliasDTC)->DTC_NUMNFC+(cAliasDTC)->DTC_SERNFC <> cNota
				If lNumProp
					cEmisDc:= OMSM011COD((cAliasDTC)->DTC_CLIREM,(cAliasDTC)->DTC_LOJREM,1,,) 
				Else
					cEmisDc:= Posicione("SA1",1,xFilial("SA1")+(cAliasDTC)->DTC_CLIREM+(cAliasDTC)->DTC_LOJREM,"A1_CGC") 
				EndIf
					
				lRet:= .T.	
				nOpc:= 3
				//--- Verifica se o Documento ja foi integrado ao SIGAGFE
				GW1->( dbSetOrder(1) ) 
				If GW1->( dbSeek( Iif(lViagem,DTQ->DTQ_FILORI,xFilial("GW1"))+PadR(cCDTPDC,Len(GW1_CDTPDC))+cEmisDc+PadR((cAliasDTC)->DTC_SERNFC,Len(GW1->GW1_SERDC))+PadR((cAliasDTC)->DTC_NUMNFC,Len(GW1->GW1_NRDC)) ))
					nOpc:= 4
					lRet:= TmsChkGWN(cFilDoc,cDoc,cSerie, PadR(GW1->GW1_FILIAL, TamSx3("GWN_FILIAL")[1] ) + GW1->GW1_NRROM,.T.,aErrGFE)
					
				EndIf
				//---
								
			   	If nOpc == 3  
					oModelNFS:SetOperation( MODEL_OPERATION_INSERT )
					oModelNFS:Activate()
				
					//Cabeçalho do Documento de Carga
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_FILIAL', Iif(lViagem,DTQ->DTQ_FILORI,xFilial("GW1")) )		
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDTPDC', cCdTpDc )
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_SERDC' , (cAliasDTC)->DTC_SERNFC )
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_NRDC'  , (cAliasDTC)->DTC_NUMNFC )
					If !lReentDev
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DTEMIS', (cAliasDTC)->DTC_EMINFC )
					Else
						//para casos de reentrega ou devolucao posicionou acima na DTC a partir da DY4
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DTEMIS', DTC->DTC_EMINFC )
					EndIf	
					oModelNFS:LoadValue( 'GFEA044_GW1', 'GW1_ORIGEM', "3" )
					
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDREM' , cEmisDc )
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_EMISDC', cEmisDc )
				
			          //--- Dados cliente destinatario da Nota
					SA1->( dbSetOrder(1) )
					If !lReentDev
						If SA1->( dbSeek(xFilial("SA1")+(cAliasDTC)->DTC_CLIDES+(cAliasDTC)->DTC_LOJDES ) )
							If SA1->A1_TIPO == "X"
								cA1_CGC := AllTrim(SA1->A1_COD)+AllTrim(SA1->A1_LOJA)
								cA1_CGC := PadR( cA1_CGC, TamSx3("GW1_CDDEST")[1] )
							Else
								cA1_CGC := SA1->A1_CGC   										
							EndIf	                                        
							cA1_CdMuDes := SA1->A1_COD_MUN
							cA1_EstDes  := SA1->A1_EST
							cA1_CEPDes  := SA1->A1_CEP    
						EndIf
					Else
						//para casos de reentrega ou devolucao posicionou acima na DTC a partir da DY4
						If SA1->( dbSeek(xFilial("SA1")+DTC->DTC_CLIDES+DTC->DTC_LOJDES ) )
							If SA1->A1_TIPO == "X"
								cA1_CGC := AllTrim(SA1->A1_COD)+AllTrim(SA1->A1_LOJA)
								cA1_CGC := PadR( cA1_CGC, TamSx3("GW1_CDDEST")[1] )
							Else
								cA1_CGC := SA1->A1_CGC   										
							EndIf	                                        
							cA1_CdMuDes := SA1->A1_COD_MUN
							cA1_EstDes  := SA1->A1_EST    
							cA1_CEPDes  := SA1->A1_CEP 
						EndIf
					EndIf		
														
					If lNumProp
						If !lReentDev
							oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDDEST', OMSM011COD((cAliasDTC)->DTC_CLIDES,(cAliasDTC)->DTC_LOJDES,1,,) )
						Else
							//para casos de reentrega ou devolucao posicionou acima na DTC a partir da DY4
							oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDDEST', OMSM011COD(DTC->DTC_CLIDES,DTC->DTC_LOJDES,1,,) )
						EndIf	
					Else
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDDEST', cA1_CGC )
					EndIf
					                                                    
					If !Empty(cCHVEXT)
					    aChvExt:= Str2Arr(Upper(cCHVEXT), ";")   //quebra em array por delimitador ";"
					    cNumRom:= Iif(Len(aChvExt[2])>0,aChvExt[2],'')
					
						dbSelectArea("GWN")
						GWN->( dbSetOrder(1) )
						GWN->( dbSeek(xFilial("GWN")+cNumRom ) )
						If !GWN->( Eof() ) .And. GWN->GWN_FILIAL == xFilial("GWN");
												.And. GWN->GWN_NRROM == cNumRom
						
							oModelNFS:LoadValue( 'GFEA044_GW1', 'GW1_SIT'   , "4" )
							oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_NRROM' , cNumRom)
						Else
							oModelNFS:LoadValue( 'GFEA044_GW1', 'GW1_SIT'   , "3" )
						EndIf
					Else
						oModelNFS:LoadValue( 'GFEA044_GW1', 'GW1_SIT'   , "3" )
					EndIf
		
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DTIMPL', DT6->DT6_DATEMI )
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_HRIMPL', DT6->DT6_HOREMI )
					
					dDataMaior := GW1->GW1_DTIMPL
			   		cHoraMaior := GW1->GW1_HRIMPL
			
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_AUTSEF', "0" )   //Nao Informado
					If !lReentDev
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DANFE' , (cAliasDTC)->DTC_NFEID)   
					Else
						//para casos de reentrega ou devolucao posicionou acima na DTC a partir da DY4
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DANFE' , DTC->DTC_NFEID)   	
					Endif	
						
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_TPFRET', "1" )		  //CIF 
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DTLIB' , DATE() )
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_HRLIB' , SubStr(TIME(),1,5) )

					If !lReentDev
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ICMSDC', IIF((cAliasDTC)->DTC_VALICM == 0 , "2" , "1") )
					Else
						//para casos de reentrega ou devolucao posicionou acima na DTC a partir da DY4
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ICMSDC', IIF(DTC->DTC_VALICM == 0 , "2" , "1") )
					EndIf
					
					
					//---- Endereco de Entrega
					If lViagem .Or. lTmsRdpU
						lSeqEnd:= .F.
						If !Empty((cAliasDTC)->DTC_SQEDES)
							DUL->(DbSetOrder(2))
							If DUL->(MsSeek( xFilial('DUL') + (cAliasDTC)->DTC_CLIDES + (cAliasDTC)->DTC_LOJDES + (cAliasDTC)->DTC_SQEDES ))
								lSeqEnd:= .T.
							EndIf	
						EndIf
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ENTEND', Iif(lSeqEnd, DUL->DUL_END, SA1->A1_ENDENT) )
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ENTCEP', Iif(lSeqEnd, DUL->DUL_CEP, SA1->A1_CEPE ) )
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ENTBAI', Iif(lSeqEnd, DUL->DUL_BAIRRO, SA1->A1_BAIRROE ) )
						
						cMunEnt:= Iif(lSeqEnd, DUL->DUL_CODMUN, SA1->A1_CODMUNE )
						If !Empty(cMunEnt)
							cCodUF:= TMS120CdUf(Iif(lSeqEnd, DUL->DUL_EST, SA1->A1_ESTE ), '1') 
							oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ENTNRC', cCodUF + cMunEnt )
						EndIf
					EndIf
												
					//---- Itens do Documentos DTC
					nItemDTC:= 0
					aAreaDTC:= DTC->(GetArea())
					DTC->( dbSetOrder(2) )
					If !lReentDev                                                                                                           
						cSeek:= xFilial("DTC")+(cAliasDTC)->DTC_NUMNFC+(cAliasDTC)->DTC_SERNFC+(cAliasDTC)->DTC_CLIREM+(cAliasDTC)->DTC_LOJREM					 			
						DTC->( dbSeek(cSeek))						
					Else
						//para casos de reentrega ou devolucao posicionou acima na DTC a partir da DY4
						cSeek:= xFilial("DTC")+DTC->DTC_NUMNFC+DTC->DTC_SERNFC+DTC->DTC_CLIREM+DTC->DTC_LOJREM																								
					EndIf	
					
					While !DTC->( Eof() ) .And. DTC->DTC_FILIAL+DTC->DTC_NUMNFC+DTC->DTC_SERNFC+DTC->DTC_CLIREM+DTC->DTC_LOJREM == cSeek
						If	(cAliasDTC)->DTC_FILORI <> 	DTC->DTC_FILORI		
							DTC->( dbSkip() )
							Loop
						EndIf
				
						If nI != 1					
							oModelItens:AddLine()
							oModelItens:GoLine( nI )
						EndIf
						
						//Itens do Documento de Carga
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_CDTPDC', cCdTpDc )
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_EMISDC', cEmisDc )
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_SERDC' , DTC->DTC_SERNFC )   
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_NRDC'  , DTC->DTC_NUMNFC )
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_SEQ'   , MsStrZero(nI,2) )
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_ITEM'  , DTC->DTC_CODPRO )
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_CDCLFR', cCDCLFR )				
						
						nAltura := Posicione("SB5",1,xFilial("SB5")+ (DTC->DTC_CODPRO),"B5_ALTURA")
						nVolume := (nAltura * SB5->B5_LARG * SB5->B5_COMPR)* (DTC->DTC_QTDVOL)
						cDsitem := SubStr(Posicione("SB1",1,xFilial("SB1")+DTC->DTC_CODPRO,"B1_DESC"),1,50)
						nPesor  := DTC->DTC_PESO
						
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_DSITEM', cDsitem )
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_QTDE'  , DTC->DTC_QTDVOL )
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_VALOR' , DTC->DTC_VALOR )
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_VOLUME', Iif(nVolume <> 0, nVolume, DTC->DTC_METRO3 ) )
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_PESOR' , nPesor )
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_PESOC' , DTC->DTC_PESOM3 )
						oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_CFOP'  , SubStr(DTC->DTC_CF,1,TamSx3("GW8_CFOP")[1]) )
										
						nI++
								
						DTC->( dbSkip() )				
					EndDo    
					RestArea(aAreaDTC)
				EndIf
				
				If lRet	
					cNota:= (cAliasDTC)->DTC_NUMNFC + (cAliasDTC)->DTC_SERNFC
											
					//----Trecho do Documento de Carga				
					If !lViagem			
						DVU->(DbSetOrder(1)) //DVU_FILIAL+DVU_FILORI+DVU_NUMNFC+DVU_SERNFC+DVU_CLIREM+DVU_LOJREM+DVU_ITEM
						If DVU->(DbSeek(xFilial("DVU")+(cAliasDTC)->DTC_FILORI+(cAliasDTC)->DTC_NUMNFC+(cAliasDTC)->DTC_SERNFC+(cAliasDTC)->DTC_CLIREM+(cAliasDTC)->DTC_LOJREM ))
							cTipVei:= DVU->DVU_TIPVEI   //Pegar o primeiro
						EndIf
					EndIf	
	
					cTransp:= Posicione("SA2",1,xFilial('SA2')+cCodFor+cLojFor,"A2_TRANSP")
					nTrecho:= 0 	  
					OMSM011TRE(nOpc,oModelNFS,oModelTrechos,cCdTpDc,cEmisDc,Iif(lViagem,'',DFV->DFV_UFDES),Iif(lViagem,'',DFV->DFV_CDMUND),(cAliasDTC)->DTC_NUMNFC,;
					           (cAliasDTC)->DTC_SERNFC,cTransp,@nTrecho,cA1_EstDes,cA1_CdMuDes,cTipVei,lViagem,cA1_CEPDes,cCodFor,cLojFor)
					
					If nTrecho > 1
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_TPFRET', "2" )		  //CIF COM REDESPACHO
					EndIf
								
					If oModelNFS:VldData()
						oModelNFS:CommitData()					
						If !Empty(ArqvLog) .And. !lViagem
							ArqvLog:Add("| TMSAR05| " + PadR("Filial: " + AllTrim(DFT->DFT_FILIAL) + ", Redespacho: " + DFT->DFT_NUMRED, 38) + " |           | Ok")
						EndIf
					Else
						If IsInCallStack("OMSM011")
							CreatLog(ArqvLog, oModelNFS, cProTable,  cRotiProt)
							lRet:= .F.
						Else
							If ValErro(oModelNFS) .Or. AllTrim(oModelNFS:GetErrorMessage()[5]) == "EXISTGFE"
								If !lViagem
									Help( ,, STR0035,,STR0055+CRLF+CRLF+oModelNFS:GetErrorMessage()[6]+" "+oModelNFS:GetErrorMessage()[4], 1, 0,,,,,.T. ) //"Atenção" "Inconsistência com o Frete Embarcador (SIGAGFE): "
								Else	
									If Len(aErrGFE) == 0
										Aadd(aErrGFE,{STR0055})  //"Inconsistência com o Frete Embarcador (SIGAGFE): "
									EndIf
									Aadd(aErrGFE,{STR0056 + (cAliasDTC)->DTC_FILDOC + " " + (cAliasDTC)->DTC_DOC + " " + (cAliasDTC)->DTC_SERIE + " - Nf: "  + (cAliasDTC)->DTC_NUMNFC +  " " + (cAliasDTC)->DTC_SERNFC;
										           +  " / " + (cAliasDTC)->DTC_CLIREM +  " " + (cAliasDTC)->DTC_LOJREM + " : " + oModelNFS:GetErrorMessage()[6]+" "+oModelNFS:GetErrorMessage()[4] })
								EndIf
													
								lRet := .F.
							EndIf
						EndIf
					EndIf
				EndIf
					
				oModelNFS:Deactivate()
	
			EndIf
			
			If lRet 					
				//-- Atualiza Tabela GWE (Relacionamento GW1 e DT6)
				OMSM011GWE(Iif(lViagem,DUD->DUD_FILDOC,DFV->DFV_FILDOC),;
				           Iif(lViagem,DUD->DUD_DOC,DFV->DFV_DOC),;
				           Iif(lViagem,DUD->DUD_SERIE,DFV->DFV_SERIE),;
				           Iif(lViagem,DUD->DUD_FILORI,DFV->DFV_FILORI),;
				           Iif(lViagem,DUD->DUD_VIAGEM,''),;
				           Iif(lViagem,,DFV->DFV_NUMRED))
			EndIf	              
					
			(cAliasDTC)->(DbSkip())
		EndDo
		(cAliasDTC)->(DbCloseArea())
	Else
	
		//---- Coleta
		DT5->(DbSetOrder( 4 ))
		If DT5->(MsSeek(xFilial('DT5')+DUD->DUD_FILDOC+DUD->DUD_DOC+DUD->DUD_SERIE))
		
			If DT5->(ColumnPos('DT5_CLIREM')) > 0
				cCliRem:= DT5->DT5_CLIREM
				cLojRem:= DT5->DT5_LOJREM
			EndIf
				
			If Empty(cCliRem)
				DUE->(DbSetOrder(1))
				If DUE->(dbSeek(xFilial('DUE')+DT5->DT5_CODSOL))
					cCliRem:= DUE->DUE_CODCLI
					cLojRem:= DUE->DUE_LOJCLI
				EndIf
			EndIf
				
			If Empty(cCliRem)
				cEmisDc := OMSM011COD(,,,.T.,DT5->DT5_FILORI)
			Else		
				If lNumProp
					cEmisDc:= OMSM011COD(cCliRem,cLojRem,1,,)
				Else
					cEmisDc:= Posicione("SA1",1,xFilial("SA1")+cCliRem+cLojRem,"A1_CGC") 
				EndIf
			EndIf
					
			lRet:= .T.		
			nOpc:= 3
			//--- Verifica se o Documento ja foi integrado ao SIGAGFE
			cCDTPDC:= 'COL' //- Para coleta será fixo.
				
			GW1->( dbSetOrder(1) ) 
			If GW1->( dbSeek( Iif(lViagem,DTQ->DTQ_FILORI,xFilial("GW1"))+PadR(cCDTPDC,Len(GW1_CDTPDC))+cEmisDc+PadR('COL',Len(GW1->GW1_SERDC))+PadR(DT5->DT5_NUMSOL,Len(GW1->GW1_NRDC)) ))
				nOpc:= 4
				//--- Verifica se o Documento ja foi integrado ao SIGAGFE
				lRet:= TmsChkGWN(DT5->DT5_FILORI,DT5->DT5_NUMSOL,'COL',PadR(GW1->GW1_FILIAL, TamSx3("GWN_FILIAL")[1] ) + GW1->GW1_NRROM,.T.,aErrGFE)
				//---
			EndIf
				
		   	If nOpc == 3 
				oModelNFS:SetOperation( MODEL_OPERATION_INSERT )
				oModelNFS:Activate()
				
				//Cabeçalho do Documento de Carga
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_FILIAL', xFilial("GW1") )		
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDTPDC', cCdTpDc )
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_SERDC' , 'COL' )
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_NRDC'  , DT5->DT5_NUMSOL )
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DTEMIS', DT5->DT5_DATSOL )
				oModelNFS:LoadValue( 'GFEA044_GW1', 'GW1_ORIGEM', "3" )
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDREM' , cEmisDc )
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_EMISDC', cEmisDc )
				
				cCliDes:= DT5->DT5_CLIDES
				cLojDes:= DT5->DT5_LOJDES
			       
				If Empty(cCliDes)
					cEmisDes := OMSM011COD(,,,.T.,DT5->DT5_FILORI)
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDDEST', cEmisDes )   
					
					If !Empty(DT6->DT6_CDRCAL)
						DUY->(DbSetOrder(1))
						If DUY->(MsSeek(xFilial("DUY")+DT6->DT6_CDRCAL))
							cA1_EstDes := DUY->DUY_EST
							cA1_CdMuDes:= DUY->DUY_CODMUN
						EndIf
					Else
						aAreaSM0 := SM0->(GetArea())
						cA1_CdMuDes:= NoAcentoCte(Posicione("SM0",1,cEmpAnt+DT5->DT5_FILORI,"M0_ESTENT"))
						cA1_EstDes := Substr(NoAcentoCte(Posicione("SM0",1,cEmpAnt+DT5->DT5_FILORI,"M0_CODMUN")),3)
						cA1_CEPDes := NoAcentoCte(Posicione("SM0",1,cEmpAnt+DT5->DT5_FILORI,"M0_CEPENT"))
						RestArea(aAreaSM0)
					EndIf
				Else
			      	If SA1->( dbSeek(xFilial("SA1")+cCliDes+cLojDes ) )
						If SA1->A1_TIPO == "X"
							cA1_CGC := AllTrim(SA1->A1_COD)+AllTrim(SA1->A1_LOJA)
							cA1_CGC := PadR( cA1_CGC, TamSx3("GW1_CDDEST")[1] )
						Else
							cA1_CGC := SA1->A1_CGC   										
						EndIf	                                        
						cA1_CdMuDes := SA1->A1_COD_MUN
						cA1_EstDes  := SA1->A1_EST    
						cA1_CEPDes  := SA1->A1_CEP 
					EndIf
					
					If lNumProp
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDDEST', OMSM011COD(cCliDes,cLojDes,1,,) )
					Else
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_CDDEST', cA1_CGC )
					EndIf
				EndIf
				
				If !Empty(cCHVEXT)
				    aChvExt:= Str2Arr(Upper(cCHVEXT), ";")   //quebra em array por delimitador ";"
				    cNumRom:= Iif(Len(aChvExt[2])>0,aChvExt[2],'')
					
					dbSelectArea("GWN")
					GWN->( dbSetOrder(1) )
					GWN->( dbSeek(xFilial("GWN")+cNumRom ) )
					If !GWN->( Eof() ) .And. GWN->GWN_FILIAL == xFilial("GWN");
											.And. GWN->GWN_NRROM == cNumRom
						
						oModelNFS:LoadValue( 'GFEA044_GW1', 'GW1_SIT'   , "4" )
						oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_NRROM' , cNumRom)
					Else
						oModelNFS:LoadValue( 'GFEA044_GW1', 'GW1_SIT'   , "3" )
					EndIf
				Else
					oModelNFS:LoadValue( 'GFEA044_GW1', 'GW1_SIT'   , "3" )
				EndIf
		
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DTIMPL', DT5->DT5_DATSOL )
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_HRIMPL', DT5->DT5_HORSOL )
					
				dDataMaior := GW1->GW1_DTIMPL
			   	cHoraMaior := GW1->GW1_HRIMPL
			
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_AUTSEF', "0" )   //Nao Informado
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_TPFRET', "1" )		  //CIF 
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_DTLIB' , DATE() )
				oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_HRLIB' , SubStr(TIME(),1,5) )
				
				//--- Endereco de Entrega
				If lViagem
					If !Empty(DT5->DT5_SQEDES)
						DUL->(DbSetOrder(3))
						If DUL->(MsSeek( xFilial('DUL') + DT5->DT5_CODSOL + DT5->DT5_SEQEND ))
							oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ENTEND', DUL->DUL_END ) 
							oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ENTCEP', DUL->DUL_CEP )
							oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ENTBAI', DUL->DUL_BAIRRO )
							
							If !Empty(DUL->DUL_CODMUN)
								cCodUF:= TMS120CdUf(DUL->DUL_CODMUN, '1') 
								oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_ENTNRC', cCodUF + DUL->DUL_CODMUN )
							EndIf  
						EndIf	
					EndIf
				EndIf

				//---- Itens do Documentos DUM
				nItemDUM:= 0
				DbSelectArea("DUM")
				DbSetOrder(1) //-- DUM_FILIAL+DUM_FILORI+DUM_NUMSOL+DUM_ITEM
				MsSeek(xFilial("DUM") + DT5->DT5_FILORI + DT5->DT5_NUMSOL ,.F.)
				While DUM->(!Eof()) .And.  (DUM->(DUM_FILIAL+DUM_FILORI+DUM_NUMSOL) == (xFilial("DUM") + DT5->DT5_FILORI + DT5->DT5_NUMSOL))
					If nI != 1					
						oModelItens:AddLine()
						oModelItens:GoLine( nI )
					EndIf
						
					//Itens do Documento de Carga
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_CDTPDC', cCdTpDc )
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_EMISDC', cEmisDc )
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_SERDC' , 'COL' )   
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_NRDC'  , DT5->DT5_NUMSOL )
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_SEQ'   , MsStrZero(nI,2) )
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_ITEM'  , DUM->DUM_CODPRO )
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_CDCLFR', cCDCLFR )				
						
					nAltura := Posicione("SB5",1,xFilial("SB5")+ (DUM->DUM_CODPRO),"B5_ALTURA")
					nVolume := (nAltura * SB5->B5_LARG * SB5->B5_COMPR)* (DUM->DUM_QTDVOL)
					cDsitem := SubStr(Posicione("SB1",1,xFilial("SB1")+DUM->DUM_CODPRO,"B1_DESC"),1,50)
					nPesor  := DUM->DUM_PESO
						
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_DSITEM', cDsitem )
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_QTDE'  , DUM->DUM_QTDVOL )
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_VALOR' , DUM->DUM_VALMER )
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_VOLUME', Iif( nVolume <> 0, nVolume, DUM->DUM_METRO3) )
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_PESOR' , nPesor )
					oModelNFS:SetValue( 'GFEA044_GW8', 'GW8_PESOC' , DUM->DUM_PESOM3 )
					
					nI++
					DUM->(DbSkip())
				EndDo
			EndIf	
										
			If lRet							
				//----Trecho do Documento de Carga	
				DUD->(DbSetOrder(1)) //DVU_FILIAL+DVU_FILORI+DVU_NUMNFC+DVU_SERNFC+DVU_CLIREM+DVU_LOJREM+DVU_ITEM
				If DUD->(DbSeek(xFilial("DUD")+DT6->DT6_FILDOC+DT6->DT6_DOC+DT6->DT6_SERIE+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM ))
					cTipVei:= DUD->DUD_TIPVEI
				EndIf	
	
				cTransp:= Posicione("SA2",1,xFilial('SA2')+cCodFor+cLojFor,"A2_TRANSP")
				nTrecho:= 0 	  
				OMSM011TRE(nOpc,oModelNFS,oModelTrechos,cCdTpDc,cEmisDc,'','',DT5->DT5_NUMSOL,;
				           'COL',cTransp,@nTrecho,cA1_EstDes,cA1_CdMuDes,cTipVei,.T.,cA1_CEPDes,cCodFor,cLojFor)
					
				If nTrecho > 1
					oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_TPFRET', "2" )		  //CIF COM REDESPACHO
				EndIf
									
				//---- Documentos de Origem GXP
				If AliasIndic('GXP')
					OMSM011SOL(DT5->DT5_FILORI, DT5->DT5_NUMSOL,oMdGridGXP) 
				EndIf
				If oModelNFS:VldData()
					oModelNFS:CommitData()					
				Else
					If ValErro(oModelNFS) .Or. AllTrim(oModelNFS:GetErrorMessage()[5]) == "EXISTGFE"
						If Len(aErrGFE) == 0
							Aadd(aErrGFE,{STR0055}) //"Inconsistência com o Frete Embarcador (SIGAGFE): "
						EndIf
						Aadd(aErrGFE,{STR0056 + DT5->DT5_FILORI + " " + DT5->DT5_NUMSOL  + " : " + oModelNFS:GetErrorMessage()[6]+" "+oModelNFS:GetErrorMessage()[4] })
						lRet := .F.
					EndIf
				EndIf
			EndIf
				
			oModelNFS:Deactivate()
			oModelNFS:Destroy()
			
			If lRet					
				//-- Atualiza Tabela GWE (Relacionamento GW1 e DT6)
				OMSM011GWE(DUD->DUD_FILDOC,DUD->DUD_DOC,'COL',DUD->DUD_FILORI, DUD->DUD_VIAGEM,'')
			EndIf	              
		Else
			If Len(aErrGFE) == 0
				Aadd(aErrGFE,{STR0055}) //"Inconsistência com o Frete Embarcador (SIGAGFE): "
			EndIf
			Aadd(aErrGFE,{STR0056 + DT5->DT5_FILORI + " " + DT5->DT5_NUMSOL  + ": " + STR0057 })   //"Solicitação de Coleta não localizado!"
			lRet := .F.			
		EndIf
	
	EndIf
EndIf	
     
//-- Libera o Romaneio
If lRet .And. GWN->GWN_SIT == StrZero( 1, Len( GWN->GWN_SIT ) )  //Digitado
	GFE50LbRom()
EndIf	
	
RestArea( aArea )
Return lRet

//---------------------------------------------------
/*/
Trechos do Documento de Carga 
@author Katia
@version P11
@since 14/10/2013
/*/
//---------------------------------------------------
Function OMSM011TRE(nOpc,oModelNFS,oModelTrechos,cCdTpDc,cEmisDc,cUfDes,cCdMunDes,cNumNFC,cSerNFC,cTransp,nTrecho,cA1_EstDes,cA1_CdMuDes,cTipVei,lViagem,cA1_CEPDes,cCodFor,cLojFor)
Local lNumProp   := OMSEMITMP()                                           
Local cSeq       := CriaVar('GWU_SEQ')
Local lRet       := .T.     
Local aArea      := GetArea()          
Local cEmisTra   := ""
Local cCepD      := ""
Local cTranspGWU := ""
Local lUltTrecho := .F.
Local cCepOGWU   := ""
Local cCdMunOGWU := ""
Local cGW1_EntNrc:= ""  
Local cGW1_EntCep:= ""
Local cCgcTransp := ""
Local lPrimTrech := .T.

Default cCdTpDc     := ""
Default cEmisDc     := ""
Default cUfDes      := ""
Default cCdMunDes   :=""
Default cNumNFC     := "" 
Default cSerNFC     := ""
Default cTransp     := ""                                                                                           
Default nTrecho     := 1
Default cA1_EstDes  := ""
Default cA1_CdMuDes := ""
Default cTipVei     := ""
Default lViagem     := .F.
Default cA1_CEPDes  := ""
Default cCodFor     := ""
Default cLojFor     := ""
                         
cSeq:= Soma1(cSeq)
If nOpc == 4                   
	GWN->( dbSetOrder(1) )
	If GWN->( dbSeek(xFilial("GWN") + GW1->GW1_NRROM) ) .And. GWN->GWN_SIT $ "3|4"  //Liberado e ou Encerrado
		If !lViagem .And. !lTmsRdpU
			If GWN->GWN_SIT $ "3" 
				lRet:= GFEA050REA(.T.)   //Reabre o Romaneio
				If ValType(lRet) <> 'L'
					lRet:= .F.
				EndIf	
			ElseIf GWN->GWN_SIT $ "4"
				lRet:= .F.
			EndIf	
		EndIf	      
	EndIf                                                                                              
	If lRet
		GWU->( dbSetOrder(1) )
		GWU->( dbSeek(xFilial("GWU") + cCdTpDc+ cEmisDc + PADR(cSerNFC,LEN(GWU->GWU_SERDC))+ PADR(cNumNFC,LEN(GWU->GWU_NRDC))+ 'z', .T. ) ) 
		GWU->(dbSkip( -1 ))
		If GWU->(GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC) == xFilial("GWU") + cCdTpDc+ cEmisDc + PADR(cSerNFC,LEN(GWU->GWU_SERDC))+ PADR(cNumNFC,LEN(GWU->GWU_NRDC)) 
	   		cSeq:= GWU->GWU_SEQ            
	   		cSeq:= Soma1(cSeq)
	   	EndIf	
		
		oModelNFS:SetOperation(nOpc)
		oModelNFS:Activate()

		oModelTrechos:AddLine()    
		oModelTrechos:GoLine(Val(AllTrim(cSeq)))    
	EndIf	
EndIf
         
If lRet
	oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTPDC', cCdTpDc )
	oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_EMISDC', cEmisDc )
	oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_SERDC' , cSerNFC ) 
	oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRDC'  , cNumNFC )
	oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_SEQ'   , cSeq )
	
	If Empty(cTransp)
		SA2->( dbSetOrder(1) )
		If SA2->( dbSeek( xFilial("SA2")+cCodFor+cLojFor ))
			If !lNumProp
				cCgcTransp := IIF(SA2->A2_TIPO <> 'X',SA2->A2_CGC,AllTrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA) )
			Else
				cCgcTransp := OMSM011COD(SA2->A2_COD,SA2->A2_LOJA,2,,)
			EndIf 
		EndIf
	Else	
		If lNumProp
			cCgcTransp := Posicione("GU3",13,xFilial("GU3")+cTransp,"GU3_CDEMIT")  
		Else
			cCgcTransp := Posicione("SA4",1,xFilial("SA4")+cTransp,"A4_CGC") 
		EndIf                                    
	EndIf
	
	oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTRP' , cCgcTransp )
	
	//----- Redespacho (DFT/DFV)
	If !lViagem .And. !lTmsRdpU
		//---- Primeiro Trecho 'A pagar'
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_PAGAR' , "1" )	
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', rTrim(TMS120CdUf(DFV->DFV_UFDES, "1") + DFV->DFV_CDMUND ))
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTPVC', cTipVei )
		If GWU->(ColumnPos('GWU_CHVEXT')) > 0  //Campo criado para a integração da Viagem, porem alterado para incluir chave externa do Redespacho 
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CHVEXT', 'RDPTMS;' + DFV->DFV_FILORI + ';' + DFV->DFV_NUMRED  )
		EndIf	
		
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDO', rTrim(TMS120CdUf(DFV->DFV_UFORI, "1") + DFV->DFV_CDMUNO ) )
		
	    //---- Se a regiao de destino do cliente destinatário (dtc_clides) for diferente da regiao de destino do redespacho (DFV_CDMUND),
		//---- deve-se criar um segundo Trecho como 'Nao Pagar'
		If !Empty(cA1_CdMuDes) .And. !Empty(DFV->DFV_CDMUND)
			If DFV->DFV_CDMUND <>  cA1_CdMuDes
		   		cSeq:= Soma1(cSeq)
				oModelTrechos:AddLine()    
				oModelTrechos:GoLine(Val(AllTrim(cSeq)))    
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDO', rTrim(TMS120CdUf(DFV->DFV_UFDES, "1") + DFV->DFV_CDMUND ) )
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTPDC', cCdTpDc )
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_EMISDC', cEmisDc )
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_SERDC' , cSerNFC ) 
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRDC'  , cNumNFC )
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_SEQ'   , cSeq )
				If Empty(cTransp)
					SA2->( dbSetOrder(1) )
					If SA2->( dbSeek( xFilial("SA2")+cCodFor+cLojFor ))
						If !lNumProp
							cCgcTransp := IIF(SA2->A2_TIPO <> 'X',SA2->A2_CGC,AllTrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA) )
						Else
							cCgcTransp := OMSM011COD(SA2->A2_COD,SA2->A2_LOJA,2,,)
						EndIf 
					EndIf
				Else	   
					If lNumProp
						cCgcTransp := Posicione("GU3",13,xFilial("GU3")+cTransp,"GU3_CDEMIT") 
					Else
						cCgcTransp := Posicione("SA4",1,xFilial("SA4")+cTransp,"A4_CGC") 
					EndIf
				EndIf		
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTRP' , cCgcTransp )
										 
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_PAGAR' , "2" )
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', rTrim(TMS120CdUf(cA1_EstDes, "1") + cA1_CdMuDes))		
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTPVC', cTipVei )
				
				If GWU->(ColumnPos('GWU_CHVEXT')) > 0  //Campo criado para a integração da Viagem, porem alterado para incluir chave externa do Redespacho 
					oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CHVEXT', 'RDPTMS;' + DFV->DFV_FILORI + ';' + DFV->DFV_NUMRED  )
				EndIf	
			EndIf
		EndIf
	Else	
		//Quando Redespacho sempre primeiro trecho é Pago
		If lViagem  //----- Viagem (DUD/DJN)  
			lPrimTrech:= DTQ->DTQ_PAGGFE == StrZero(1,Len(DTQ->DTQ_PAGGFE))   
		EndIf
		
		//---- Primeiro Trecho (PAGAR)
		If lPrimTrech  
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_PAGAR' , "1" )
			If GWU->(ColumnPos('GWU_CEPO')) > 0	
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CEPO', Iif(lViagem,DUD->DUD_CEPORI,DFV->DFV_CEPORI) )
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDO', rTrim(TMS120CdUf(Iif(lViagem,DUD->DUD_UFORI,DFV->DFV_UFORI), "1") + Iif(lViagem,DUD->DUD_CDMUNO,DFV->DFV_CDMUNO) ))
			EndIf
			
			If GWU->(ColumnPos('GWU_CEPD')) > 0
				If !Empty(GW1->GW1_ENTCEP)
					cCepD:= GW1->GW1_ENTCEP	
				Else
					cCepD:= DUD->DUD_CEPDES
					If Empty(cCepD)
						cCepD:= cA1_CEPDes
					EndIf	
				EndIf	
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CEPD', cCepD )
			EndIf
					
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', rTrim(TMS120CdUf(Iif(lViagem,DUD->DUD_UFDES,DFV->DFV_UFDES), "1") + Iif(lViagem,DUD->DUD_CDMUND,DFV->DFV_CDMUND) ))				
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTPVC', Iif(lViagem,DUD->DUD_TIPVEI,Iif(DFV->(ColumnPos('DFV_TIPVEI')) > 0,DFV->DFV_TIPVEI,'') )) 
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTPOP', Iif(lViagem,DUD->DUD_CDTPOP,DFV->DFV_CDTPOP) )
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDCLFR', Iif(lViagem,DUD->DUD_CDCLFR,DFV->DFV_CDCLFR) )
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CHVEXT', Iif(lViagem,'VGMTMS;' + DUD->DUD_FILORI + ';' + DUD->DUD_VIAGEM,;
			                                                             'RDPTMS;' + DFV->DFV_FILORI + ';' + DFV->DFV_NUMRED ) )
			
			nTrecho:= Val(AllTrim(cSeq))
		EndIf
		
		//--- Redespachos da Viagem
		If lViagem
			If (DTQ->DTQ_SERTMS $ '1|3')
				OMS11TRRDA(nOpc,oModelNFS,oModelTrechos,nTrecho,@cSeq,lNumProp,cA1_CEPDes,cCdTpDc,.T.)
			EndIf
		Else
			OMS11TRRDA(nOpc,oModelNFS,oModelTrechos,nTrecho,@cSeq,lNumProp,cA1_CEPDes,cCdTpDc,.F.)
		EndIf	
		
		//--- Quando Destino do Trecho for diferente do Destino do Dcto de Carga e ou Destino de Entrega, incluir um
		//--- trecho Nao Pago para o ultimo transportador do trecho.
		If !Empty(oModelNFS:GetValue( 'GFEA044_GW1', 'GW1_ENTNRC')) 
			If !Empty(cA1_EstDes) .And. !Empty(cA1_CdMuDes)
				If oModelNFS:GetValue( 'GFEA044_GW1', 'GW1_ENTNRC') <>  TMS120CDUF(cA1_EstDes, "1") + cA1_CdMuDes
					lUltTrecho:= .T.
					cGW1_EntNrc:= oModelNFS:GetValue( 'GFEA044_GW1', 'GW1_ENTNRC')  
					cGW1_EntCep:= oModelNFS:GetValue( 'GFEA044_GW1', 'GW1_ENTCEP')
				EndIf
			EndIf
		Else
			If !Empty(cA1_EstDes) .And. !Empty(cA1_CdMuDes)
				lUltTrecho:=  oModelNFS:GetValue( 'GFEA044_GWU', 'GWU_NRCIDD') <>  TMS120CDUF(cA1_EstDes, "1") + cA1_CdMuDes
			EndIF	
			If !lUltTrecho .And. !Empty(oModelNFS:GetValue( 'GFEA044_GW1', 'GW1_ENTCEP')) .And. !Empty(cA1_CEPDes)
				lUltTrecho:= oModelNFS:GetValue( 'GFEA044_GW1', 'GW1_ENTCEP') <> cA1_CEPDes
			EndIf 
		EndIf
		
		//--- Dados do ultimo Trecho
		cTranspGWU:= oModelNFS:GetValue( 'GFEA044_GWU', 'GWU_CDTRP')  //Transportador do ultimo trecho
		cCepOGWU  := oModelNFS:GetValue( 'GFEA044_GWU', 'GWU_CEPD' )  //Cep destino do ultimo trecho
		cCdMunOGWU:= oModelNFS:GetValue( 'GFEA044_GWU', 'GWU_NRCIDD') //Municipio do ultimo trecho
		
		
		If lUltTrecho 
			cSeq:= Soma1(cSeq)	   	
			oModelTrechos:AddLine()    
			oModelTrechos:GoLine(Val(AllTrim(cSeq)))    

			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_SEQ'   , cSeq )
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_EMISDC', cEmisDc )
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_SERDC' , cSerNFC ) 
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRDC'  , cNumNFC )
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTRP' , cTranspGWU ) 
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CEPO'  , cCepOGWU )   
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDO', cCdMunOGWU)  
		
			
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', Iif(Empty(cGW1_EntNrc),rTrim(TMS120CdUf(cA1_EstDes, "1") + cA1_CdMuDes),cGW1_EntNrc) )
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CEPD', Iif(Empty(cGW1_EntCep),cA1_CEPDes,cGW1_EntCep) )
			
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_PAGAR' , "2" )
				
			If lViagem
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CHVEXT', 'VGMTMS;' + DUD->DUD_FILORI + ';' + DUD->DUD_VIAGEM )
			Else
				oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CHVEXT', 'RDPTMS;' + DFV->DFV_FILORI + ';' + DFV->DFV_NUMRED )
			EndIf	
			         						
		EndIf
		
	EndIf
	
	nTrecho:= Val(AllTrim(cSeq))	
EndIf
		
RestArea(aArea)

Return lRet

//---------------------------------------------------
/*/Intregração TMS - Redespachantes x Documentos
@author Katia
@version P11
@since 04/10/2013
/*/
//---------------------------------------------------
Function OMSM011TMS(cTipoInter,cNumRed,cCodFor,cLojFor,cProTable,cRotiProt,ArqvLog,nOpc)
	Local aAreaAtu	:= GetArea()
	Local aArea		:= {}
	Local cQuery	:= ""
	Local cQueryDFV	:= ""
	Local cAliasSA2	:= ""
	Local cAliasDFV	:= ""
	Local lRet 		:= .T.
	Local lCmpDFV		:= DFV->(ColumnPos("DFV_FILORI")) > 0 .And. DFV->(ColumnPos("DFV_TIPVEI")) > 0
	
	Default cTipoInter := "TODOS" 
	Default cNumRed := ""
	Default cCodFor := ""
	Default cLojFor := ""
	
	cAliasSA2 := GetNextAlias() 
	cQuery := " SELECT A2_COD, A2_LOJA, A2_PAGGFE, A2_TRANSP "
	cQuery += " FROM " + RetSqlName('SA2') + " SA2 "
	cQuery += " WHERE SA2.A2_FILIAL  = '" + xFilial("SA2") + "'"
	cQuery += " AND SA2.A2_COD     = '" + DFT->DFT_CODFOR + "'" 
	cQuery += " AND SA2.A2_LOJA    = '" + DFT->DFT_LOJFOR + "'" 
	cQuery += " AND SA2.A2_PAGGFE  = '1' "
	cQuery += " AND SA2.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasSA2, .F., .T.)
	
	If (cAliasSA2)->(!Eof())  
	    //--- Verifica se todos os campos estao preenchidos da DFV
		cAliasDFV := GetNextAlias()
		cQueryDFV := " SELECT COUNT(*) QTDREG "
		cQueryDFV += " FROM " + RetSqlName('DFV') + " DFV "
		cQueryDFV += " WHERE DFV_FILIAL ='" + xFilial('DFV') + "' "
		If lCmpDFV
			cQueryDFV += "   AND DFV_FILORI ='" + DFT->DFT_FILORI + "' "
		EndIf
		cQueryDFV += "   AND DFV_NUMRED ='" + DFT->DFT_NUMRED + "' "
		cQueryDFV += "   AND DFV_CODFOR ='" + DFT->DFT_CODFOR + "' "
		cQueryDFV += "   AND DFV_LOJFOR ='" + DFT->DFT_LOJFOR + "' "
		cQueryDFV += "   AND DFV_STATUS ='" + StrZero( 2, Len( DFV->DFV_STATUS ) ) + "'"   //Indicado para Entrega
		cQueryDFV += "   AND (DFV_CDTPOP = '' " 
		cQueryDFV += "   OR DFV_CDCLFR = '' " 
		cQueryDFV += "   OR DFV_UFORI = '' " 
		cQueryDFV += "   OR DFV_CDMUNO = '' " 
		cQueryDFV += "   OR DFV_UFDES = '' " 
		cQueryDFV += "   OR DFV_CDMUND = '') " 	
		cQueryDFV += "   AND DFV.D_E_L_E_T_ = ' ' "
		cQueryDFV := ChangeQuery( cQueryDFV )
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQueryDFV),cAliasDFV, .F., .T.)
		If (cAliasDFV)->QTDREG > 0
			lRet:= .F.
		EndIf     
		(cAliasDFV)->( dbCloseArea() )
		
		If lRet
			aArea:= GetArea()
			lRet:= OMSM011RED(cTipoInter,,,,,,ArqvLog)
			RestArea(aArea)
		EndIf	
	EndIf
	(cAliasSA2)->( dbCloseArea() )
	
	RestArea(aAreaAtu)
Return lRet

//---------------------------------------------------
/*/
Verifica se o registro existe na base, retornando qual 
operacao sera realizada (Insert ou Update) 
@author Jefferson Tomaz
@version P11
@since 14/10/2014
/*/
//---------------------------------------------------
Static Function GetOpTab( cTab, cChave, nIndice )

	Local nOperation 	:= MODEL_OPERATION_INSERT
		
	Default cTab 		:= ""
	Default cChave		:= ""
	Default nIndice 	:= 1

	If !Empty(cTab) .And. !Empty(cChave) 
		(cTab)->(DbSetOrder((nIndice)))
		If (cTab)->(DbSeek((cChave)))
			nOperation 	:= MODEL_OPERATION_UPDATE
		EndIf
	EndIf
		
Return( nOperation )
//---------------------------------------------------
/* Processa Viagens para integracao TMS x GFE
@author Katia                          
@version P12
@since 16/11/2016
/*/
//---------------------------------------------------
Function OMSM011VGE(cFilOri, cViagem, nOpc, ArqvLog)
Local aArea 	:= GetArea() 
Local cQuery	:= ""
Local cAliasQry := ""
Local cChave    := ""        
Local lRet      := .F.
Local lProcessa := .T.
Local lAtuDUD   := .T.
Local cAliasNew := ""
Local cChvGFE   := ""
Local cChvDTQ   := ""
Local lAltVge   := .F.
Local aErrGFE   := {}
Local aChvExt   := {}
Local cNewRom   := ""
Local lRetGWN   := .F.
Local cChvExt   := ""
Local cTpOpRom  := ""
Local aCalcRom  := {}
Local cNumRom   := ""
Local lCalcAut  := .T.

Default nOpc    := 3
Default ArqvLog := ""

//----- Verifica se sera executado o calculo automatico do romaneio apos a integração 
Pergunte("TMB144",.F.)
If Type("mv_par07") == "N" .And. mv_par07 == 2  //Executa o Calculo do Romaneio Automatico 1-Sim, 2-Não
	lCalcAut:= .F.
EndIf

DTQ->( dbSetOrder(2) )
If DTQ->( dbSeek( xFilial("DTQ")+cFilOri+cViagem ) )
	lRet:= DTQ->DTQ_PAGGFE == StrZero(1,Len(DTQ->DTQ_PAGGFE))  //Sim
	
	If !lRet
		//Verifica se os Documentos da Viagem tem Redespacho informado
		cAliasNew := GetNextAlias()	
		cQuery := " SELECT COUNT(*) NREGDJN  "
		cQuery += "   FROM " + RetSqlName("DJN") + " DJN "
		cQuery += "  WHERE DJN_FILIAL  = '"+ xFilial("DJN")+"' "
		cQuery += "    AND DJN_FILORI  = '"+DTQ->DTQ_FILORI+"' "
		cQuery += "    AND DJN_VIAGEM  = '"+DTQ->DTQ_VIAGEM+"' " 
		cQuery += "    AND DJN.D_E_L_E_T_ = ' ' "
		cQuery    := ChangeQuery(cQuery)
		cAliasNew := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.T.,.T.)
		If (cAliasNew)->(!Eof()) .And. (cAliasNew)->NREGDJN > 0
			lRet:= .T.
		EndIf
		(cAliasNew)->( dbCloseArea() ) 
	EndIf
	
	cChvGFE:= DTQ->DTQ_CHVEXT
	cChvDTQ:= DTQ->DTQ_CHVEXT
	
	lAltVge:= Iif(!Empty(cChvDTQ),.T.,.F.)
	
	If lAltVge
		//---- Uma vez integrado ao GFE, verifica se o Romaneio poderá ser aberto.
		cNumRom:= TmsRomGWN(cChvDTQ,'1')
		lRetGWN:= TmsChkGWN(,,,cNumRom,.T.,@aErrGFE)
		
	EndIf
	
EndIf
	
//--- DOCUMENTOS DE CARGA    
If lRet

	cAliasQry := GetNextAlias()
	cQuery := " SELECT DUD.DUD_FILORI, DUD.DUD_FILDOC, DUD.DUD_DOC, DUD.DUD_SERIE, DUD.DUD_CHVEXT, "
	cQuery += " DUD.DUD_CDCLFR, DUD.DUD_UFORI, DUD.DUD_CDMUNO, DUD.DUD_UFDES, DUD.DUD_CDMUND, DUD.DUD_CDTPOP, DUD.R_E_C_N_O_ DUDRECNO "
	cQuery += " FROM " + RetSqlName('DUD') + " DUD "
	cQuery += " INNER JOIN " + RetSqlName('DTQ') + " DTQ " 
	cQuery += " ON DTQ_FILIAL = '" + xFilial('DTQ') + "' "
	cQuery += "   AND	DTQ_FILORI = '" + cFilOri + "' "
	cQuery += "   AND	DTQ_VIAGEM = '" + cViagem + "' "
	cQuery += "   AND DTQ.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE DUD_FILIAL = '" + xFilial('DUD') + "' "
	cQuery += "   AND	DUD_FILORI = '" + cFilOri + "' "
	cQuery += "   AND	DUD_VIAGEM = '" + cViagem + "' "
	cQuery += "   AND DUD_STATUS <> '" + StrZero( 9, Len( DUD->DUD_STATUS ) ) + "'"   //Cancelado
	cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
	cQuery += "   AND ( (EXISTS(SELECT 1 FROM " + RetSqlName('DJN') + " DJN "
	cQuery += " 					WHERE DJN.DJN_FILIAL = '" + xFilial('DJN') + "' "
	cQuery += "   				AND	DJN.DJN_FILORI = '" + cFilOri + "' "
	cQuery += "   				AND	DJN.DJN_VIAGEM = '" + cViagem + "' "
	cQuery += "   				AND	DJN.DJN_FILDOC = DUD.DUD_FILDOC "
	cQuery += "   				AND	DJN.DJN_DOC = DUD.DUD_DOC "
	cQuery += "   				AND	DJN.DJN_SERIE = DUD.DUD_SERIE "
	cQuery += "   				AND DJN.D_E_L_E_T_ = ' ' )) "
	cQuery += "   				OR DTQ.DTQ_PAGGFE = '1' )    "
	cQuery += "   ORDER BY DUD.DUD_FILORI, DUD.DUD_VIAGEM, DUD.DUD_CDTPOP "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	If (cAliasQry)->(!Eof())     
		While (cAliasQry)->(!Eof())
			     
			If Empty((cAliasQry)->DUD_CHVEXT)
				//--- Verifica se o Documento já foi integrado ao SIGAGFE. Caso integrado, incluir apenas o Trecho ao Docto de Carga.
				cChvGFE:= TMSDocGFE((cAliasQry)->DUD_FILORI,(cAliasQry)->DUD_FILDOC,(cAliasQry)->DUD_DOC,(cAliasQry)->DUD_SERIE)
				If !Empty(cChvGFE)
					//--- Guarda o Romaneio para chamada do calculo do frete			
					cNumRom:= TmsRomGWN(cChvGFE,'1')
					If lCalcAut .And. aScan(aCalcRom, cNumRom ) == 0
						aAdd(aCalcRom, cNumRom)
					EndIf
				EndIf
				
				If Empty(cChvGFE)
					
					//---- Verifica se existe um Romaneio com o mesmo Tipo de Operacao (DUD_CDTPOP) em aberto na viagem para inclusao dos novos documentos 
					If lAltVge .And. !lRetGWN
						If Empty(cNewRom) //.Or. cTpOpRom <> (cAliasQry)->DUD_CDTPOP
							lRet:= TmsGFEDUD(M->DTQ_FILORI,M->DTQ_VIAGEM,,,,.T.,@cChvExt,(cAliasQry)->DUD_CDTPOP)
						EndIf	
			
						//---- Se não existir um Romaneio, cria-se um novo romaneio		
						If lRet .And. !Empty(cChvExt)
							cNewRom:= cChvExt
						Else	
							cNewRom:= ""
						EndIf	
						aErrGFE:= {}
					EndIf 
					
					//---- Criar o Romaneio (por Viagem) somente se houver Documentos que nao foram integrados na Filial. (GW1_FILIAL) 
					If (lAltVge .And. !lRetGWN .And. Empty(cNewRom)) .Or. Empty(cChvDTQ)  	
						cChvGFE:= ""
						lRet:= OMSM011DFT(nOpc,@cChvGFE,Iif(lAltVge,(cAliasQry)->DUD_CDTPOP,DTQ->DTQ_CDTPOP),Iif(lAltVge,'',DTQ->DTQ_CDCLFR),Iif(lAltVge,'',DTQ->DTQ_UFORI),Iif(lAltVge,'',DTQ->DTQ_CDMUNO),Iif(lAltVge,'',DTQ->DTQ_UFDES),;
						       Iif(lAltVge,'',DTQ->DTQ_CDMUND), DTQ->(Recno()),Iif(lAltVge,'',DTQ->DTQ_CEPORI),Iif(lAltVge,'',DTQ->DTQ_CEPDES), @aCalcRom, lCalcAut )
						
						//---- Dados na viagem, so grava na primeira integração
						If lRet 
							If !lAltVge 
								Reclock("DTQ",.F.)				
								DTQ->DTQ_CHVEXT:= cChvGFE
								DTQ->(MsUnlock())
									
								cChvDTQ:= cChvGFE	
							Else
								cNewRom := cChvGFE
								cTpOpRom:= (cAliasQry)->DUD_CDTPOP
							EndIf	
						EndIf
					Else
						If lAltVge .And. !Empty(cNewRom)
							cChvGFE:= cNewRom
						Else
							cChvGFE:= cChvDTQ
						EndIf		
					EndIf
				EndIf	
			Else
				cChvGFE:= (cAliasQry)->DUD_CHVEXT
			EndIf

			If !Empty(cChvGFE)
				DUD->(MsGoto( (cAliasQry)->DUDRECNO ))

				If Empty(DUD->DUD_CHVEXT)
				
					lRet:= .T.
				
					Reclock("DUD",.F.)				
					DUD->DUD_CHVEXT:= cChvGFE
					If DTQ->DTQ_PAGGFE == StrZero(1, Len(DTQ->DTQ_PAGGFE) ) .And. Empty(DUD->DUD_NUMRED)  .And. DUD->DUD_SERTMS == StrZero(2,Len(DUD->DUD_SERTMS))
						//--- Os campos abaixo são atualizados na viagem de Transferencia, porem se ocorrer de estarem em branco, força a atualização 
						If Empty(DUD->DUD_UFDES) .Or. Empty(DUD->DUD_CDMUND) .Or. Empty(DUD->DUD_CEPDES)
							Tmsa210DUD()
						EndIf
					EndIf	
					DUD->(MsUnlock())
					
					//---- Viagem de Redespacho com parametro MV_TMSRDPU atualiza a chave externa
					If DTQ->DTQ_TIPVIA == StrZero(5,Len(DTQ->DTQ_TIPVIA)) .And. lTMSRDPU
						DFV->(DbSetOrder(2)) //DFV_FILIAL+DFV_FILDOC+DFV_DOC+DFV_SERIE+DFV_STATUS
						If DFV->(dBSeek(xFilial('DFV')+ DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE) )) 
							Reclock("DFV",.F.)				
							DFV->DFV_CHVEXT:= cChvGFE
							DFV->(MsUnlock())
						EndIf	
					EndIf
										
					If DTQ->DTQ_PAGGFE == StrZero(1, Len(DTQ->DTQ_PAGGFE) ) .And. Empty(DUD->DUD_NUMRED)  .And. DUD->DUD_SERTMS == StrZero(2,Len(DUD->DUD_SERTMS))
						If Empty(DUD->DUD_UFDES) .Or. Empty(DUD->DUD_CDMUND) 
							If Len(aErrGFE) == 0
								Aadd(aErrGFE,{STR0055})  //"Inconsistência com o Frete Embarcador (SIGAGFE): "
							EndIf
							Aadd(aErrGFE,{STR0056 + DUD->DUD_FILDOC + " " + DUD->DUD_DOC + " " + DUD->DUD_SERIE + " - " + STR0058})  //UF/Municipio de Destino não informado para a Filial de Descarga do Documento. "   })
							lRet:=.F. 
						EndIf	
					EndIf	
					If lRet 
						lRet:= OMSM011DFV(0, , .T., (cAliasQry)->DUDRECNO, @aErrGFE)
					EndIf	
				EndIf	
				//--- Na Alteração de um Viagem em Transito já integrada, se ocorrer erro na integração do novo docto vinculado a viagem, 
				//--- será exibido o help informando o documento e continuar a integração dos demais documentos.
				//--- No caso do Fechamento, Apontamento da Operação nao permitir o processo se pelo menos 1 documento nao foi integrado.
				If !lRet .And. lAltVge  
					Exit
				EndIf
	
			EndIf			
			(cAliasQry)->(dbSkip())
		EndDo
	EndIf	
	(cAliasQry)->( dbCloseArea() )  

EndIf

If Len(aErrGFE) > 0
	TmsMsgErr(aErrGFE)
	aErrGFE:= {}
	lRet:= .F.
Else
	//---- Chamada do Calculo do Romaneio que houve alteração com a inclusao do novo trecho 
	If Len(aCalcRom) > 0 .And. FindFunction('TMSCALROM')
		MsgRun( STR0060 , STR0061, {|| CursorWait(), lRet:= TMSCALROM(aCalcRom, @aErrGFE , .T.) , CursorArrow()})   //Aguarde... Recalculando o Romaneio
		If Len(aErrGFE) > 0
			TmsMsgErr(aErrGFE)
			aSize(aErrGFE,0)
			aErrGFE:= {}
			lRet:= .T.   //Temporario apos definicao do calculo do GFE
		EndIf	
	EndIf
EndIf

aSize(aCalcRom, 0)
RestArea( aArea )
Return lRet

//------------------------------------------------------------------
/*/{Protheus.doc} OMS11TRRDA
Função que grava os Trechos dos Redespachos Adicionais
da Viagem (DTQ/DUD) e do Redespacho (DFT/DFV) 
@author	Katia 
@version	1.0
@since		13/12/2016
@sample    Esta função tem por objetivo gravar os trechos
			do Itinerario com base nos Redespachos da Viagem (DJN)
			e Redespachos Adicionais do Redespacho (DJO)
/*/
//-------------------------------------------------------------------
Function OMS11TRRDA(nOpc,oModelNFS,oModelTrechos,nTrecho,cSeq,lNumProp,cA1_CEPDes,cCdTpDc,lViagem)
Local cAliasRDA := GetNextAlias()  //Redespacho Adicional
Local cQuery    := ""	
Local cTransp   := ""
Local cCepDes   := ""
Local cCgcTransp:= ""
Local aArea     := GetArea()
Local lContinua := .F.

Default nOpc          := 3
Default oModelNFS     := Nil	
Default oModelTrechos := Nil
Default nTrecho       := 0
Default lNumProp      := .F.
Default cSeq          := CriaVar('GWU_SEQ')
Default lViagem       := .F.

//Redespacho Adicional DJN - Viagem,  DJO - Redespacho
If lViagem
	cQuery := " SELECT DJN_FILORI FILORI, DJN_VIAGEM VIAGEM, '' AS NUMRED, DJN_FILDOC FILDOC, DJN_DOC DOC, DJN_SERIE SERIE, DJN_SEQRDP SEQRDP, DJN_CODFOR CODFOR, DJN_LOJFOR LOJFOR," 
	cQuery += "        DJN_UFORI UFORI, DJN_CDMUNO CDMUNO, DJN_CEPORI CEPORI, DJN_UFDES UFDES, DJN_CDMUND CDMUND, DJN_CEPDES CEPDES, DJN_TPFRRD TPFRRD, DJN_TIPVEI TIPVEI, "
	cQuery += "        DJN_CDTPOP CDTPOP, DJN_CDCLFR CDCLFR"
	cQuery += "  FROM " + RetSqlName("DJN") + " DJN "
	cQuery += "  WHERE DJN_FILIAL  = '"+ xFilial("DJN")+"' "
	cQuery += "    AND DJN_FILORI  = '" + DUD->DUD_FILORI + "' "
	cQuery += "    AND DJN_VIAGEM  = '" + DUD->DUD_VIAGEM + "' " 
	cQuery += "    AND DJN_FILDOC  = '" + DUD->DUD_FILDOC + "' "
	cQuery += "    AND DJN_DOC = '" + DUD->DUD_DOC + "' "
	cQuery += "    AND DJN_SERIE = '" + DUD->DUD_SERIE + "' "
	cQuery += "    AND DJN.D_E_L_E_T_ = ' ' "
	cQuery += "   ORDER BY DJN_FILORI, DJN_VIAGEM, DJN_FILDOC, DJN_DOC, DJN_SERIE, DJN_SEQRDP " 
Else
	cQuery := " SELECT DJO_FILORI FILORI, '' VIAGEM, DJO_NUMRED NUMRED, DJO_FILDOC FILDOC, DJO_DOC DOC, DJO_SERIE SERIE, DJO_SEQRDP SEQRDP, DJO_CODFOR CODFOR, DJO_LOJFOR LOJFOR," 
	cQuery += "        DJO_UFORI UFORI, DJO_CDMUNO CDMUNO, DJO_CEPORI CEPORI, DJO_UFDES UFDES, DJO_CDMUND CDMUND, DJO_CEPDES CEPDES, DJO_TPFRRD TPFRRD, DJO_TIPVEI TIPVEI, "
	cQuery += "        DJO_CDTPOP CDTPOP, DJO_CDCLFR CDCLFR"
	cQuery += "  FROM " + RetSqlName("DJO") + " DJO "
	cQuery += "  WHERE DJO_FILIAL  = '"+ xFilial("DJO")+"' "
	cQuery += "    AND DJO_FILORI  = '" + DFV->DFV_FILORI + "' "
	cQuery += "    AND DJO_NUMRED  = '" + DFV->DFV_NUMRED + "' " 
	cQuery += "    AND DJO_FILDOC  = '" + DFV->DFV_FILDOC + "' "
	cQuery += "    AND DJO_DOC = '" + DFV->DFV_DOC + "' "
	cQuery += "    AND DJO_SERIE = '" + DFV->DFV_SERIE + "' "
	cQuery += "    AND DJO.D_E_L_E_T_ = ' ' "
	cQuery += "   ORDER BY DJO_FILORI, DJO_NUMRED, DJO_FILDOC, DJO_DOC, DJO_SERIE, DJO_SEQRDP " 
EndIf	
cQuery    := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasRDA,.T.,.T.)
While (cAliasRDA)->(!Eof())

	If nTrecho == 0
		If Empty(cSeq)
			cSeq:= Soma1(cSeq)
		EndIf	

		//--- Primeiro Trecho nao pago - Quando a viagem foi realizada por um TAC.
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTPDC', cCdTpDc )
		
		dbSelectArea("SA2")
		SA2->( dbSetOrder(1) )
		If lViagem
			DTR->(dbSetOrder(3))
			If DTR->(dbSeek(xFilial('DTR')+DUD->DUD_FILORI+DUD->DUD_VIAGEM))
				If SA2->( dbSeek( xFilial("SA2")+DTR->DTR_CODFOR+DTR->DTR_LOJFOR) )
					lContinua:= .T.
				EndIf
			EndIf	
		Else
			If SA2->( dbSeek( xFilial("SA2")+DFT->DFT_CODFOR+DFT->DTR_LOJFOR) )
				lContinua:= .T.
			EndIf
		EndIf
		
		If lContinua
			If Empty(SA2->A2_TRANSP)
				If !lNumProp
					cCgcTransp := IIF(SA2->A2_TIPO <> 'X',SA2->A2_CGC,AllTrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA) )
				Else
					cCgcTransp := OMSM011COD(SA2->A2_COD,SA2->A2_LOJA,2,,)
				EndIf 
			Else
				If lNumProp
					cCgcTransp := Posicione("GU3",13,xFilial("GU3")+SA2->A2_TRANSP,"GU3_CDEMIT")
				Else
					cCgcTransp := Posicione("SA4",1,xFilial("SA4")+SA2->A2_TRANSP,"A4_CGC")
				EndIf
			EndIf	
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTRP' , cCgcTransp )
			
			//---- Destino do primeiro trecho do TAC considera a Origem do Primeiro Redespacho Adicional
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', TMS120CDUF((cAliasRDA)->UFORI, "1") + (cAliasRDA)->CDMUNO )
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_UFD'   , (cAliasRDA)->UFORI )
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CEPD'  , (cAliasRDA)->CEPORI )
				
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CHVEXT' , Iif(lViagem,'VGMTMS;'+ DUD->DUD_FILORI + ';' + DUD->DUD_VIAGEM,;
			                                                              'RDPTMS;'+ DFV->DFV_FILORI + ';' + DFV->DFV_NUMRED  ))
			
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_PAGAR' , "2" )   //Nao
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_SEQ'   , cSeq )        
		EndIf
	EndIf
		
	//--- Inclusao do Trecho adicional do Redespacho da Viagem (DJN) 	
	cSeq:= Soma1(cSeq)	   	
	oModelTrechos:AddLine()     
	oModelTrechos:GoLine(Val(AllTrim(cSeq)))    
	nTrecho:= Val(AllTrim(cSeq))
	
	SA2->( dbSetOrder(1) )
	If SA2->( dbSeek( xFilial("SA2")+(cAliasRDA)->CODFOR+(cAliasRDA)->LOJFOR) )
	
		If nTrecho > 1    //Mais de um TRecho
			oModelNFS:SetValue( 'GFEA044_GW1', 'GW1_TPFRET', "2" )		  //CIF COM REDESPACHO
		EndIf	
	
		If GWU->(ColumnPos('GWU_NRCIDO')) > 0
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDO', TMS120CDUF((cAliasRDA)->UFORI, "1") + (cAliasRDA)->CDMUNO )
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_UFO'   , (cAliasRDA)->UFORI )
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CEPO'  , (cAliasRDA)->CEPORI )
		EndIf	
		
		If Empty(SA2->A2_TRANSP)
			If !lNumProp
				cCgcTransp := IIF(SA2->A2_TIPO <> 'X',SA2->A2_CGC,AllTrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA) )
			Else
				cCgcTransp := OMSM011COD(SA2->A2_COD,SA2->A2_LOJA,2,,)
			EndIf 
		Else	
			If lNumProp
				cCgcTransp := Posicione("GU3",13,xFilial("GU3")+SA2->A2_TRANSP,"GU3_CDEMIT")
			Else
				cCgcTransp := Posicione("SA4",1,xFilial("SA4")+SA2->A2_TRANSP,"A4_CGC") 
			EndIf
		EndIf
		
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTRP' , cCgcTransp  )
		
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_NRCIDD', TMS120CDUF((cAliasRDA)->UFDES, "1") + (cAliasRDA)->CDMUND )
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_UFD'   , (cAliasRDA)->UFDES )
					
		If GWU->(ColumnPos('GWU_CEPD')) > 0
			If !Empty(GW1->GW1_ENTCEP)
				cCepDes:= GW1->GW1_ENTCEP	
			Else
				cCepDes:= (cAliasRDA)->CEPDES
				If Empty(cCepDes)
					cCepDes:= cA1_CEPDes
				EndIf
			EndIf	
			
			oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CEPD'   , cCepDes )
		EndIf
		
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_PAGAR'    , (cAliasRDA)->TPFRRD )  //1-Pagar, 2=Nao Pagar
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTPVC'   , (cAliasRDA)->TIPVEI )  
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDTPOP'   , (cAliasRDA)->CDTPOP )
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CDCLFR'   , (cAliasRDA)->CDCLFR )
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_CHVEXT'   , Iif(lViagem,'VGMTMS;' + DUD->DUD_FILORI + ';' + DUD->DUD_VIAGEM,;
		                                                                'RDPTMS;' + DFV->DFV_FILORI + ';' + DFV->DFV_NUMRED) )
					
		oModelNFS:SetValue( 'GFEA044_GWU', 'GWU_SEQ'   , cSeq )	
	EndIf

	(cAliasRDA)->(DbSkip())
EndDo
(cAliasRDA)->( dbCloseArea() ) 

RestArea(aArea)				
Return Nil


//---------------------------------------------------
/*/{Protheus.doc} OMSM011GWE
Função que atualiza Relacionamento Documento de Carga GFE
e Documento de Transporte TMS
@author	Katia 
@version	1.0
@since		14/12/2016
@sample    Esta função tem por objetivo gravar a tabela
			GWE 
/*/
//----------------------------------------------------

Function OMSM011GWE(cFilDoc,cDoc,cSerie,cFilOri,cViagem,cNumRed)

Local cSeek		:= ""
Local aArea		:= GetArea()
Local lCmpGWE		:= GWE->(ColumnPos('GWE_CHVEXT')) > 0

Default cFilDoc	:= ""
Default cDoc		:= ""
Default cSerie	:= ""
Default cFilOri	:= ""
Default cViagem	:= ""
Default cNumRed   := ""

GWE->(dbSetOrder(1))        
cSeek:= xFilial("GWE")+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC+cFilDoc+cDoc+cSerie
If !GWE->(DbSeek(cSeek))
	RecLock("GWE", .T.)
	GWE->GWE_FILIAL:= xFilial("GWE")
	GWE->GWE_CDTPDC:= GW1->GW1_CDTPDC
	GWE->GWE_EMISDC:= GW1->GW1_EMISDC
	GWE->GWE_SERDC := GW1->GW1_SERDC
	GWE->GWE_NRDC  := GW1->GW1_NRDC
	GWE->GWE_FILDT := cFilDoc
	GWE->GWE_NRDT  := cDoc
	GWE->GWE_SERDT := cSerie
	If lCmpGWE
		If !Empty(cViagem)
			GWE->GWE_CHVEXT:= 'VGMTMS;'+cFilOri+';'+cViagem
		Else
			GWE->GWE_CHVEXT:= 'RDPTMS;'+ cFilOri+';'+cNumRed
		EndIf	
	EndIf					
	GWE->(MsUnlock())
EndIf	

RestArea(aArea)
Return Nil
//-------------------------------------------------------------------------
/*/{Protheus.doc} OMSM011SOL
Função que carrega as Notas de Cliente vinculada a SC  
@author	Katia 
@version	1.0
@since		06/03/2017
@sample    Esta função tem por objetivo pesquisar as 
			Notas vinculadas a SC para atualizar a tabela no SIGAGFE - GXP
/*/
//-------------------------------------------------------------------------
Function OMSM011SOL(cFilOri,cNumSol,oMdGridGXP)

Local cQuery   := ""
Local cAliasQry:= GetNextAlias()
Local aArea    := GetArea()
Local nLinGXP  := 0
Local cEmisDTC := ""
Local lNumProp := OMSEMITMP()

Default cFilOri   := ""
Default cNumSol   := ""
Default oMdGridGXP:= Nil

If oMdGridGXP <> Nil
	cQuery := " SELECT DISTINCT DTC_CLIREM, DTC_LOJREM, DTC_NUMNFC, DTC_SERNFC, DTC_FILORI, DTC_NFEID "
	cQuery += "   FROM " + RetSqlName("DTC")
	cQuery += "   WHERE DTC_FILIAL = '" + xFilial("DTC") + "' "
	cQuery += "     AND DTC_FILORI = '" + cFilOri + "' "
	cQuery += "     AND DTC_NUMSOL = '" + cNumSol + "' "
	cQuery += "     AND DTC_NFEID  <> ' ' "
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., 'TOPCONN', TCGENQRY(,,cQuery), cAliasQry, .T., .T.)
	Do While (cAliasQry)->( !Eof() )
		If lNumProp
			cEmisDTC:= OMSM011COD((cAliasQry)->DTC_CLIREM,(cAliasQry)->DTC_LOJREM,1,,) 
		Else
			cEmisDTC:= Posicione("SA1",1,xFilial("SA1")+(cAliasQry)->DTC_CLIREM+(cAliasQry)->DTC_LOJREM,"A1_CGC") 
		EndIf
		
		OMSM011GXP(oMdGridGXP,(cAliasQry)->DTC_NFEID,(cAliasQry)->DTC_FILORI,cEmisDTC,(cAliasQry)->DTC_SERNFC, (cAliasQry)->DTC_NUMNFC  )
		
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->( DbCloseArea() )
EndIf
	
RestArea(aArea)
Return Nil

//---------------------------------------------------
/*/{Protheus.doc} OMSM011GXP
Função que atualiza o Documento de Origem no SIGAGFE 
@author	Katia 
@version	1.0
@since		06/03/2017
@sample    Esta função tem por objetivo gravar a tabela
			GXP
/*/
//----------------------------------------------------
Function OMSM011GXP(oMdGridGXP,cNfeId,cFilOri,cEmisDTC,cSerNfc,cNumNfc,oMdGridGXP )

Local nLinGXP:= 0
Local lRet   := .F.
Local aArea  := GetArea()

If oMdGridGXP <> Nil
	nLinGXP:= oMdGridGXP:Length()
								       
	If oMdGridGXP:Length() > 1 	.Or. (oMdGridGXP:Length() == 1 .And. !Empty(oMdGridGXP:GetValue('GXP_DANFE'))) 		
		nLinGXP := oMdGridGXP:AddLine()	
	EndIf
	If nLinGXP > 0 
		oMdGridGXP:GoLine( nLinGXP )			
		oMdGridGXP:SetValue( 'GXP_DANFE' ,  cNfeId )
		oMdGridGXP:SetValue( 'GXP_FILORI', cFilOri )
		oMdGridGXP:SetValue( 'GXP_EMIORI', cEmisDTC )
		oMdGridGXP:SetValue( 'GXP_SERORI', cSerNfc )
		oMdGridGXP:SetValue( 'GXP_DOCORI', cNumNfc )
		lRet:= .T.
	EndIf
EndIf

RestArea(aArea)
Return lRet

//---------------------------------------------------
/*/{Protheus.doc} OMSEMITMP
Função que verifica o controle do codigo de emitente  (GU3)
@author	Katia 
@version	1.0
@since		12/07/2017
@sample    Esta função tem por objetivo verificar a 
regra utilizada para o controle da Numeração do Codigo
do Emitente entre TMS x GFE (MV_EMITMP)
/*/
//----------------------------------------------------
Function OMSEMITMP()

Return GFEXIEMITM()
