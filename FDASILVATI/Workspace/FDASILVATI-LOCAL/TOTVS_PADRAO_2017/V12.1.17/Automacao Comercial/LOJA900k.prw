#Include 'Protheus.ch'
#Include "TCBROWSE.CH"
#Include "Font.ch"
#Include "LOJA900k.ch"

Static aLegenda1 := {}

//-------------------------------------------------------------------
/*/{Protheus.doc} LOJA900K
Função para envio e gravação dados do rastreio CiaShop integracao Protheus e-commerce CiaShop 
@param   sem parâmetros
@author  Varejo
@version 	P11.8
@since   	07/08/2016
@obs     
@sample LOJA900k()
/*/
//-------------------------------------------------------------------
Function LOJA900k()
Local lMarkAll 	:= .F.
Local cNomInd   	:= CriaTrab(NIL, .F.)
Local aTrabStru 	:= {}
Local cIndChAve 	:= "PED_FIL+Dtos(PED_EMIS)+PED_CLIE+PED_LOJA+PED_NUMPR"
Local cNomArq   	:= ""
Local cDir 			:= ""
Local cEmpr 		:= ""
Local nI
Local aRet     	:= {}
Local aVetor   	:= {}
Local oChkMar  	:= NIL
Local oLbx     	:= NIL
Local oButInv  	:= NIL
Local oSay     	:= NIL
Local oOk      	:= LoadBitmap( GetResources(), "LBOK" )
Local oNo      	:= LoadBitmap( GetResources(), "LBNO" )
Local lChk     	:= .F.
Local lTeveMarc	:= .F.
Local cVar     	:= ""
Local aMarcadas  	:= {}
Local cAliasTrb	:= GetNextAlias()
Local oNota	 
Local cNota 		:= Space(06)
Local oSerie 
Local cSerie		:= Space(03) 
Local cCliente 	:= Space(06)
Local oCliente
Local oLoja 
Local cLoja		:= Space(02)
Local oPedProt 
Local cPedProt	:= Space(06)
Local oPedEcomm 
Local cPedEcomm 	:= Space(06)
Local _nOpc 		:= 0
Local oColumn    := Nil
Local afieldsSC5 := {}
Local cMark		:= GetMark()
Local bDados     := { || IIF(TRB->PED_OK,'LBOK', 'LBNO') }
Local bMarkLin   := { || IIF(!TRB->PED_STAT $ '90', (MarkLin(/*.T.*/.F.,cMark)), NIL)}
Local bMarkAll   := { || MsgRun(STR0005, , {|| (AllMark(lMarkAll), oBrowse:Refresh(.T.))})} // "Aguarde... Trocando MARK dos registros."
Local cRast 	   := Space(TamSx3("C5_RASTR")[1])
Local aFieldRast := {}
Local bLeg			:= {|| LJI9LEGE() }
Local cPerg 		:= "LJ900K"
Local oBrowse 	:= NIL
Local cCadastro	:= STR0006 // "Fecha Pedido Ecommerce"
Local aRotina 	:= {{ STR0007 , 'LJI9FPED()' , 0, 1 }} // "Fecha Ped.Ecomm."
Local oDlg     	:= NIL
Local cMsgStop  := STR0031 + chr(13) + chr(10) + STR0032  //"Perguntas não cadastradas" / "Programa será finalizado"
Local lVldMH6   := AliasIndic("MH6") 
Local cStatusPed	:= SuperGetMv("MV_LJECST1",.F., "30")  
Local bRotina :=    { ||  'LJI9FPED()' } // "Fecha Ped.Ecomm."
Local nPos 		:= 0
  
//instancia a classe
oBrowse:=FWMBrowse():New()
//descrição do browse
oBrowse:SetDescription(STR0006)	// "Fecha Pedido E-commerce"
If !Pergunte(cPerg,.t.)
	MsgStop(cMsgStop)
	Return()
EndIf

If !lVldMH6
	MsgStop(STR0033)   //"Nesta Versão de Fonte é necessário criar a Tabela MH6 e MH8" / " ou aplique o compatibilizador 'UPDLOJ148' superior a Data de 16/12/2016"
	Return()	
EndIf
//+------------------------------------+
//| Define estrutura arquivo de traba- |
//| lho para apresentação na Mbrowse.  |
//+------------------------------------+
AADD( aTrabStru , { "PED_OK"   		, "L" , 1 	, 00 })							
AADD( aTrabStru , { "PED_FIL" 		, "C" , TamSX3("C5_FILIAL")[1] 	, 00 })		
AADD( aTrabStru , { "PED_NOTA" 		, "C" , TamSX3("C5_NOTA")[1] 	, 00 })		
AADD( aTrabStru , { "PED_SERIE"	 	, "C" ,	TamSX3("C5_SERIE")[1] 	, 00 })		
AADD( aTrabStru , { "PED_CLIE" 		, "C" , TamSX3("C5_CLIENTE")[1] , 00 })		
AADD( aTrabStru , { "PED_LOJA"		, "C" , TamSX3("C5_LOJACLI")[1]	, 00 })		
AADD( aTrabStru , { "PED_NUMPR"		, "C" , TamSX3("C5_NUM")[1] 	, 00 })		
AADD( aTrabStru , { "PED_NUMEC"		, "C" , TamSX3("C5_PEDECOM")[1] , 00 })		
AADD( aTrabStru , { "PED_TIPO" 		, "C" , TamSX3("C5_TIPO")[1] 	, 00 })		
AADD( aTrabStru , { "PED_STAT" 		, "C" , TamSX3("C5_STATUS")[1] 	, 00 })		
AADD( aTrabStru , { "PED_EMIS"		, "D" , TamSX3("C5_EMISSAO")[1]	, 00 })		
AADD( aTrabStru , { "PED_DTRAST"	, "D" , TamSX3("MH6_DTRAST")[1]	, 00 })		
AADD( aTrabStru , { "PED_HRRAST"	, "C" , TamSX3("MH6_HRRAST")[1]	, 00 })		
AADD( aTrabStru , { "PED_RASTR"		, "C" , TamSX3("C5_RASTR")[1]	, 00 })		
//| Cria arquivo temporario de trabalho|
cNomArq    := CriaTrab(aTrabStru)
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIF
dbUseArea(.T.,,cNomArq,"TRB",.F.,.F.)
IndRegua("TRB", cNomInd, cIndChave,,," ")
dbClearIndex()
dbSetIndex(cNomInd+OrdBagExt())
dbSetOrder(1)
dbGoTop()
// monta condição sql
// -1=Volta passo;05=Em analise;10=Pagamento confirmado;15=Embalado;21=Parcialmente enviado;30=Enviado;90=cancelado;91=Devolvido
_cQuery := " SELECT C5_FILIAL, C5_CLIENTE, C5_LOJACLI, C5_NUM, C5_PEDECOM, C5_TIPO, C5_STATUS, C5_EMISSAO, C5_NOTA, C5_SERIE, C5_RASTR,'' C5_DTRASTR,'' C5_HRRASTR "
_cQuery += " FROM " + RetSqlName("SC5") 
_cQuery += " WHERE D_E_L_E_T_ <> '*' " 
_cQuery += " AND C5_FILIAL = '"+xFilial("SC5")+"' " 
_cQuery += " AND C5_NOTA <> '' "		// somente pedidos faturados
_cQuery += " AND C5_STATUS = '" + AllTrim(cStatusPed) + "' "		// somente pedidos enviados / empacotado ?!?
_cQuery += " AND C5_PEDECOM <> '' "		// somente pedidos ecommerce
_cQuery += " AND C5_RASTR = '' "		// somente pedidos sem rastreio

If !Empty(mv_par01)
	_cQuery += " AND C5_NOTA = '"+mv_par01+"' "
EndIf
If !Empty(mv_par02)
	_cQuery += " AND C5_SERIE = '"+mv_par02+"' "
EndIf
If !Empty(mv_par03)
	_cQuery += " AND C5_CLIENTE = '"+mv_par03+"' "
EndIf
If !Empty(mv_par04)
	_cQuery += " AND C5_LOJACLI = '"+mv_par04+"' "
EndIf
If !Empty(mv_par05)
	_cQuery += " AND C5_NUM = '"+mv_par05+"' "
EndIf
If !Empty(mv_par06)
	_cQuery += " AND C5_PEDECOM = '"+mv_par06+"' "
EndIf

_cQuery := ChangeQuery(_cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),cAliasTrb,.T.,.T.)	

CursorWait()
 
ProcRegua((cAliasTrb)->(RecCount()))

(cAliasTrb)->(dbGotop())
While (cAliasTrb)->(!Eof())

	IncProc(STR0008 + AllTrim((cAliasTrb)->C5_NUM)+"...") // "Processando Pedido " 

	//+------------------------------------+
	//| Grava no arquivo temporario os ar- |
	//| quivos de log que serão processados|
	//+------------------------------------+
	RecLock("TRB",.T.)
	TRB->PED_FIL		:= (cAliasTrb)->C5_FILIAL
	TRB->PED_CLIE		:= (cAliasTrb)->C5_CLIENTE
	TRB->PED_LOJA		:= (cAliasTrb)->C5_LOJACLI
	TRB->PED_NUMPR		:= (cAliasTrb)->C5_NUM
	TRB->PED_NUMEC		:= (cAliasTrb)->C5_PEDECOM
	TRB->PED_TIPO		:= (cAliasTrb)->C5_TIPO
	TRB->PED_STAT		:= (cAliasTrb)->C5_STATUS
	TRB->PED_EMIS		:= Stod((cAliasTrb)->C5_EMISSAO)
	TRB->PED_NOTA		:= (cAliasTrb)->C5_NOTA
	TRB->PED_SERIE		:= (cAliasTrb)->C5_SERIE
	TRB->PED_DTRAST		:= If(Empty(mv_par07),dDataBase,mv_par07)
	TRB->PED_HRRAST		:= If(Empty(mv_par08),Time(),mv_par08)
	TRB->PED_RASTR		:= (cAliasTrb)->C5_RASTR
	MsUnlock()
	
	(cAliasTrb)->(DbSkip())
EndDo

CursorArrow()

//+-----------------------------------------+
//| Mostra os arquivos de log na markbrowse |
//+-----------------------------------------+
dbSelectArea("TRB")
dbGoTop()
If !Eof()
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  	//³ Endere‡a a fun‡„o de BROWSE                                  ³
  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//instancia a classe
		oBrowse:=FWMarkBrowse():New()
		
		//descrição do browse
		oBrowse:SetDescription(STR0009)	// "Relação de Pedidos - Rastreio"
		
		//tabela temporaria
		oBrowse:SetAlias('TRB')
		
		oBrowse:AddButton("Legenda", bLeg )
	
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_FIL })
		oColumn:SetTitle( RetTitle("C5_FILIAL")  )
		oColumn:SetSize(  aTrabStru[02, 03] )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_NOTA })
		oColumn:SetTitle( RetTitle("C5_NOTA") )
		oColumn:SetSize( aTrabStru[03, 03] )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_SERIE })
		oColumn:SetTitle(  RetTitle("C5_SERIE") )
		oColumn:SetSize( aTrabStru[04, 03] )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_CLIE })
		oColumn:SetTitle(  RetTitle("C5_CLIENTE"))
		oColumn:SetSize( aTrabStru[05, 03] )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_LOJA })
		oColumn:SetTitle( RetTitle("C5_LOJACLI"))
		oColumn:SetSize( aTrabStru[06, 03] )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_NUMPR })
		oColumn:SetTitle( RetTitle("C5_NUM") )
		oColumn:SetSize( aTrabStru[07, 03] )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_NUMEC })
		oColumn:SetTitle( RetTitle("C5_PEDECOM"))
		oColumn:SetSize( aTrabStru[08, 03] )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_TIPO })
		oColumn:SetTitle( RetTitle("C5_TIPO") )
		oColumn:SetSize( aTrabStru[09, 03] )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_STAT })
		oColumn:SetTitle( RetTitle("C5_STATUS") )
		oColumn:SetSize( aTrabStru[10, 03] )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_EMIS })
		oColumn:SetTitle( RetTitle("C5_EMISSAO") )
		oColumn:SetSize( aTrabStru[11, 03] )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@D" )
		
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| PED_DTRAST })
		oColumn:SetTitle( "Dt.Rastr." )
		oColumn:SetSize( aTrabStru[12, 03] )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@D" )
		
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| PED_HRRAST })
		oColumn:SetTitle( "Hr.Rastr." )
		oColumn:SetSize( aTrabStru[13, 03] )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		aAdd(aFieldsSC5, oColumn)
		

		 Aadd(aFieldRast,{RetTitle("C5_RASTR"),;
		 	{|| TRB->PED_RASTR },;
		 	"C",;
		 	"@!",;
		 	1,;
		 	aTrabStru[14, 03],;
		 	0,;
		 	.T.,;
		 	{|| !Empty(TRB->PED_RASTR) },;
		 	.f.,;
		 	{|| LJI9TPED(TRB->PED_NUMPR,oBrowse)},;
		 	cRast,;
		 	{|| },;
		 	.f.,;
		 	.t. } )
		
		
		oBrowse:AddMarkColumns(bDados,bMarkLin,bMarkAll)

		nPos := aScan(aLegenda1, { |l| Rtrim(l[1]) == "10"})
		oBrowse:AddLegend({|| TRB->PED_STAT == '10' }, "BR_VERDE"		, IIF(nPos > 0, aLegenda1[nPos, 02], STR0050)) //"Aprovado"
		nPos := aScan(aLegenda1, { |l| Rtrim(l[1]) == "90"})
		oBrowse:AddLegend({|| TRB->PED_STAT == '90' }, "BR_VERMELHO"		, IIF(nPos > 0, aLegenda1[nPos, 02], STR0051)) //"Cancelado"
		nPos := aScan(aLegenda1, { |l| Rtrim(l[1]) == "15"})
		oBrowse:AddLegend({|| TRB->PED_STAT == '15' }, "BR_AZUL"		, IIF(nPos > 0, aLegenda1[nPos, 02],STR0053)) //"Embalado"
		nPos := aScan(aLegenda1, { |l| Rtrim(l[1]) == "30"})
		oBrowse:AddLegend({|| TRB->PED_STAT == '30' }, "BR_AMARELO"		, IIF(nPos > 0,aLegenda1[nPos, 02], STR0052) ) // "Enviado"
		oBrowse:SetColumns(aFieldsSC5)
		oBrowse:SetColumns(aFieldRast)		
		oBrowse:SetDoubleClick(bMarkLin)
		
		//abre o browse
		oBrowse:Activate()
		
Else
	MsgAlert(STR0001)	// "Não existem pedidos para enviar."	
EndIf

//+-----------------------------------------+
//| Fecha arquivo temporarios.              |
//+-----------------------------------------+
dbSelectArea("TRB")
dbCloseArea()
Ferase(cNomInd+OrdBagExt())  // Deleta Indice
Ferase(cNomArq)              // Deleta Arquivo

aLegenda1 := {}

Return Nil

///-------------------------------------------------------------------
/*/{Protheus.doc} MarkLin
Função MarkLin
@param   sem parâmetros
@author  Varejo
@version 	P11.8
@since   	07/08/2016
@obs     
@sample MarkLin()
/*/
//-------------------------------------------------------------------
Static Function MarkLin(lAll,lMarkAll)

Local lMarca := IIF(!lAll, !TRB->PED_OK, lMarkAll)
//Atualiza coluna MARK
	Reclock("TRB",.F.)
	TRB->PED_OK := lMarca
	TRB->(MsUnLock())
	
Return Nil

///-------------------------------------------------------------------
/*/{Protheus.doc} AllMark
Função AllMark
@param   sem parâmetros
@author  Varejo
@version 	P11.8
@since   	07/08/2016
@obs     
@sample AllMark()
/*/
//-------------------------------------------------------------------
Static Function AllMark(lMarkAll)
lMarkAll := !lMarkAll
TRB->(dbGotop())
TRB->(dbEval({ || MarkLin(.T.,lMarkAll) },, { || !EOF() }))
TRB->(dbGotop())
Return Nil
  
//-------------------------------------------------------------------
/*/{Protheus.doc} LJI9FPED
Função fecha pedido CiaShop integracao Protheus e-commerce CiaShop 
@param   sem parâmetros
@author  Varejo
@version 	P11.8
@since   	07/08/2016
@obs     
@sample LJI9FPED()
/*/
//-------------------------------------------------------------------
Function LJI9FPED()

Local lMarc		:= .F.
Local lRet		:= .F.

//+-----------------------------------------+
//| Inicia processo de geração arquivos log |
//+-----------------------------------------+

CursorWait()

ProcRegua(TRB->(LastRec()))

TRB->(DbGotop())
While .Not. TRB->(Eof())
	If .Not. Empty(TRB->PED_OK)

		IncProc(STR0054 + TRB->PED_NUMPR) //"Enviando pedido => "
		
		SC5->(DbSetOrder(3))	// C5_FILIAL+C5_CLIENTE+C5_LOJACLI+C5_NUM
		If SC5->(DbSeek(xFilial("SC5")+TRB->(PED_CLIE+PED_LOJA+PED_NUMPR)))

			If !lRet
				// chama tela para entrada do rastreio
				cRastr := TRB->PED_RASTR

				SC5->(RecLock("SC5",.F.))
				SC5->C5_STATUS := SuperGetMv("MV_LJECSTF",,"30")	// "30" - Enviado	// "10"	// 10=Pagamento confirmado
				SC5->C5_RASTR	 := cRastr
				SC5->(MsUnLock())

				// Grava dados complementares pedido de venda
				If !Empty(SC5->C5_PEDECOM)
					MH6->(dbSetOrder(1))	// MH6_FILIAL+MH6_PDECOM
					If MH6->(DbSeek(xFilial("MH6")+SC5->C5_PEDECOM))
						MH6->(RecLock("MH6",.F.))
					Else
						MH6->(RecLock("MH6",.T.))
						MH6->MH6_FILIAL := xFilial("MH6")
						MH6->MH6_PDECOM := SC5->C5_PEDECOM						
					EndIf
					MH6->MH6_NUM    := SC5->C5_NUM
					MH6->MH6_STATUS := SC5->C5_STATUS
					MH6->MH6_RASTRE	:= SC5->C5_RASTR
					MH6->MH6_HRRAST	:= TRB->PED_HRRAST
					MH6->MH6_DTRAST	:= TRB->PED_DTRAST
					MH6->(MsUnLock())
				EndIf
							
				// grava o log de alteração armazem
				LjGrvLog( "CiaShop",STR0002+SC5->C5_NUM,,)	// "Status do pedido Protheus alterado e enviado "
			Else

				ApMsgInfo(STR0003,STR0055)	// "Pedidos não pode ser enviado à CiaShop!"##"Atenção!"
			EndIf
			
			lMarc := .t.
		EndIf
	EndIf
	TRB->(DbSkip())
EndDo

	CursorArrow()
	If lMarc 
		ApMsgInfo(STR0004,STR0049)	// "Pedidos enviados com Sucesso!" /"Atenção!"
	EndIf

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} LJI9TPED
Função LJI9TPED
@param   pedido
@author  Varejo
@version 	P11.8
@since   	07/08/2016
@obs     
@sample LJI9TPED()
/*/
//-------------------------------------------------------------------
Static Function LJI9TPED(cPedido,oBrowse)

Local lCheck := .T.    // Usando New
Local oCheck1   
Local oCheck2

Private cRastr := CriaVar("C5_RASTR")

//+------------------------------------+
//| Define a janela parâmetros.        |
//+------------------------------------+
Define MSDialog  oDlg Title STR0010 From 0, 0 To /*360*/ 200, /*496*/400 Pixel // "Rastreio"

// Marca/Desmarca por mascara
@ 020, 010 Say  oSay Prompt STR0011+cPedido+": " Size  110, 08 Of oDlg Pixel // "Digite o Rastreio para o Pedido "
@ 020, 120 MSGet  oRastr Var  cRastr Size  80, 08 Pixel Picture("@S20!")	// Picture "@!"

oCheck1 := TCheckBox():New(040,010,STR0012,{|u|if(PCount()>0,lCheck:=u,lCheck)} ,oDlg,150,210,,,,,,,,.T.,,,) // 'Enviar status (enviado) de pedido para CiaShop'

Define SButton From 050, 125 Type 1 Action ( oDlg:End() , LJI9GRVR(lCheck,cRastr,oBrowse) ) OnStopg STR0013  Enable Of oDlg // "Confirma Rastreio"
Define SButton From 050, 158 Type 2 Action ( oDlg:End() ) OnStop STR0014 Enable Of oDlg // Abandona Rastreio

Activate MSDialog  oDlg Center

oBrowse:Refresh()

Return( cRastr )

//-------------------------------------------------------------------
/*/{Protheus.doc} LJ900LEG
Função LJ900LEG
@param   sem parâmetros
@author  Varejo
@version 	P11.8
@since   	07/08/2016
@obs     
@sample LJ900LEG()
/*/
//-------------------------------------------------------------------
Function LJI9LEGE()

Local cCadastro := STR0056 //"Legenda"
Local aLegenda := {}
Local aLegendTmp := StrToKarr( GetSx3Cache("C5_STATUS","X3_CBOX"),";")

aLegenda1 := {}
aEval(aLegendTmp, {|l| IIF( Len(l) >=4,  aAdd(aLegenda1, { Left(AllTrim(l), 2), Substr(AllTrim(l), 4)}), )})

nPos := aScan(aLegenda1, { |l| Rtrim(l[1]) == "10"})
AADD(aLegenda,{"BR_VERDE" 		, IIF(nPos > 0, aLegenda1[nPos, 02], STR0050) })	//"Aprovado"
nPos := aScan(aLegenda1, { |l| Rtrim(l[1]) == "90"})
AADD(aLegenda,{"BR_VERMELHO" 	, IIF(nPos > 0, aLegenda1[nPos, 02], STR0051) })	//"Cancelado"	
nPos := aScan(aLegenda1, { |l| Rtrim(l[1]) == "15"})
AADD(aLegenda,{"BR_AZUL" 		, IIF(nPos > 0, aLegenda1[nPos, 02],STR0053) })	//"Aprovado"
nPos := aScan(aLegenda1, { |l| Rtrim(l[1]) == "30"})
AADD(aLegenda,{"BR_AMARELO"		, IIF(nPos > 0, aLegenda1[nPos, 02], STR0052 )})	//"Enviado"



BrwLegenda(cCadastro, STR0056, aLegenda) //"Legenda"

Return Nil




//-------------------------------------------------------------------
/*/{Protheus.doc} LJI9GRVR
Função grava rastreio na tabela temporaria
@param   	cPerg - Pergunta
@author  Varejo
@version 	P11.8
@since   	28/10/2014
@obs     
@sample LJI9GRVR
/*/
//+-----------------------------------------------------------------------------------------------+
Function LJI9GRVR(lCheck,cRastr,oBrowse)

If lCheck
	TRB->(RecLock("TRB",.F.))
	TRB->PED_RASTR := cRastr
	TRB->(MsUnLock())
	
	oBrowse:Refresh()

	LJI9FPED()
EndIf

Return Nil


