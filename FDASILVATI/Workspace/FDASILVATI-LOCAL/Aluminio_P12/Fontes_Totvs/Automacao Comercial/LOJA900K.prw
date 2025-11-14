#Include 'Protheus.ch'
#Include "TCBROWSE.CH"
#Include "Font.ch"
#Include "LOJA900k.ch"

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
Local lMarkAll 		:= .F.
Local cNomInd   	:= CriaTrab(NIL, .F.)
Local aTrabStru 	:= {}
Local cIndChAve 	:= "PED_FIL+Dtos(PED_EMIS)+PED_CLIE+PED_LOJA+PED_NUMPR"
Local cNomArq   	:= ""
Local cDir 			:= ""
Local cEmpr 		:= ""
Local nI
Local aRet     		:= {}
Local aVetor   		:= {}
Local oChkMar  		:= NIL
Local oLbx     		:= NIL
Local oButInv  		:= NIL
Local oSay     		:= NIL
Local oOk      		:= LoadBitmap( GetResources(), "LBOK" )
Local oNo      		:= LoadBitmap( GetResources(), "LBNO" )
Local lChk     		:= .F.
Local lTeveMarc		:= .F.
Local cVar     		:= ""
Local aMarcadas  	:= {}
Local cAliasTrb		:= GetNextAlias()
Local oNota	 
Local cNota 		:= Space(06)
Local oSerie 
Local cSerie		:= Space(03) 
Local cCliente 		:= Space(06)
Local oCliente
Local oLoja 
Local cLoja			:= Space(02)
Local oPedProt 
Local cPedProt		:= Space(06)
Local oPedEcomm 
Local cPedEcomm 	:= Space(06)
Local _nOpc 		:= 0
Local oColumn    	:= Nil
Local afieldsSC5 	:= {}
Local cMark			:= GetMark()
Local bDados     	:= { || IIF(TRB->PED_OK,'LBOK', 'LBNO') }
Local bMarkLin   	:= { || IIF(!TRB->PED_STAT $ '90', (MarkLin(/*.T.*/.F.,cMark)), NIL)}
Local bMarkAll   	:= { || MsgRun(STR0005, , {|| (AllMark(lMarkAll), oBrowse:Refresh(.T.))})} // "Aguarde... Trocando MARK dos registros."
Local cRast 	 	:= Space(TamSx3("C5_RASTR")[1])
Local aFieldRast 	:= {}
Local bLeg			:= {|| LJI9LEGE() }
Local cPerg 		:= "LJ900I"
Local oBrowse 		:= NIL
Local cCadastro		:= STR0006 // "Fecha Pedido Ecommerce"
Local aRotina 		:= {{ STR0007 , 'LJI9FPED()' , 0, 1 }} // "Fecha Ped.Ecomm."
Local oDlg     		:= NIL
Local cMsgStop  	:= STR0031 + chr(13) + chr(10) + STR0032  //"Perguntas não cadastradas" / "Programa será finalizado"
Local lVldMH6   	:= IIf( MH6->(FieldPos("MH6_DTRAST") > 0) , .T. , .F.  )
Local cMsgTab   	:= STR0033 + chr(13) + chr(10) + STR0034		//"Nesta Versão de Fonte é necessário criar a Tabela MH6 e MH8" / " ou aplique o compatibilizador 'UPDLOJ148' superior a Data de 16/12/2016"
Local cStatusPed	:= SuperGetMv("MV_LJECST1",.F., "30")  

// cria arquivo de perguntas
criaSx1(cPerg)

//instancia a classe
oBrowse:=FWMBrowse():New()

//descrição do browse
oBrowse:SetDescription(STR0006)	// "Fecha Pedido E-commerce"

If !Pergunte(cPerg,.t.)
	MsgStop(cMsgStop)
	Return()
EndIf

If !lVldMH6
	MsgStop(cMsgTab)
	Return()	
EndIf

//+------------------------------------+
//| Define estrutura arquivo de traba- |
//| lho para apresentação na Mbrowse.  |
//+------------------------------------+
AADD( aTrabStru , { STR0035   		, "L" , 1 	, 00 })							//"PED_OK" 
AADD( aTrabStru , { STR0036  		, "C" , TamSX3("C5_FILIAL")[1] 	, 00 })		//"PED_FIL" 
AADD( aTrabStru , { STR0037 		, "C" , TamSX3("C5_NOTA")[1] 	, 00 })		//"PED_NOTA"
AADD( aTrabStru , { STR0038		 	, "C" ,	TamSX3("C5_SERIE")[1] 	, 00 })		//"PED_SERIE"
AADD( aTrabStru , { STR0039 		, "C" , TamSX3("C5_CLIENTE")[1] , 00 })		//"PED_CLIE"
AADD( aTrabStru , { STR0040 		, "C" , TamSX3("C5_LOJACLI")[1]	, 00 })		//"PED_LOJA"
AADD( aTrabStru , { STR0041			, "C" , TamSX3("C5_NUM")[1] 	, 00 })		//"PED_NUMPR"
AADD( aTrabStru , { STR0042			, "C" , TamSX3("C5_PEDECOM")[1] , 00 })		//"PED_NUMEC"
AADD( aTrabStru , { STR0043 		, "C" , TamSX3("C5_TIPO")[1] 	, 00 })		//"PED_TIPO"
AADD( aTrabStru , { STR0044 		, "C" , TamSX3("C5_STATUS")[1] 	, 00 })		//"PED_STAT"
AADD( aTrabStru , { STR0045			, "D" , TamSX3("C5_EMISSAO")[1]	, 00 })		//"PED_EMIS"
AADD( aTrabStru , { STR0046			, "D" , TamSX3("MH6_DTRAST")[1]	, 00 })		//"PED_DTRAST"
AADD( aTrabStru , { STR0047			, "C" , TamSX3("MH6_HRRAST")[1]	, 00 })		//"PED_HRRAST"
AADD( aTrabStru , { STR0048			, "C" , TamSX3("C5_RASTR")[1]	, 00 })		//"PED_RASTR"

//+------------------------------------+
//| Cria arquivo temporario de trabalho|
//+------------------------------------+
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
		
		//oBrowse:AddButton("Legenda", U_LJENVLEG(), , 6 , )	// < nOption > = Alterar sem inclusão de novas linhas
		oBrowse:AddButton("Legenda", bLeg )
		
		aColumns := {	{"Mrk",,"C","@!",,2,0,.f.},;
						{"Filial",,"C","@!",,2,0,.f.},;
						{"Nota",,"C","@!",,6,0,.f.},;
						{"Serie",,"C","@!",,3,0,.f.},;
						{"Cliente",,"C","@!",,6,0,.f.},;
						{"Loja",,"C","@!",,6,0,.f.},;
						{"Ped.Prot.",,"C","@!",,6,0,.f.},;
						{"Ped.Ecomm",,"C","@!",,6,0,.f.},;
						{"Tipo",,"C","@!",,1,0,.f.},;
						{"Status",,"C","@!",,2,0,.f.},;
						{"Emissao",,"D","@D",,8,0,.f.},;
						{"Dt.Rastr.",,"D","@D",,8,0,.f.},;
						{"Hr.Rastr.",,"C","@!",,8,0,.f.},;
						{"Rastreio",,"C","@!",,40,0,.f.} }
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_FIL })
		oColumn:SetTitle( "Filial" )
		oColumn:SetSize( 2 )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		// aAdd(aColumns, oColumn)
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_NOTA })
		oColumn:SetTitle( "Nota" )
		oColumn:SetSize( 6 )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		// aAdd(aColumns, oColumn)
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_SERIE })
		oColumn:SetTitle( "Serie" )
		oColumn:SetSize( 6 )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		// aAdd(aColumns, oColumn)
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_CLIE })
		oColumn:SetTitle( "Cliente" )
		oColumn:SetSize( 6 )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		// aAdd(aColumns, oColumn)
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_LOJA })
		oColumn:SetTitle( "Loja" )
		oColumn:SetSize( 2 )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		// aAdd(aColumns, oColumn)
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_NUMPR })
		oColumn:SetTitle( "Ped.Protheus" )
		oColumn:SetSize( 6 )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		// aAdd(aColumns, oColumn)
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_NUMEC })
		oColumn:SetTitle( "Ped.Ecomm" )
		oColumn:SetSize( 6 )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		// aAdd(aColumns, oColumn)
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_TIPO })
		oColumn:SetTitle( "Tipo" )
		oColumn:SetSize( 1 )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		// aAdd(aColumns, oColumn)
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_STAT })
		oColumn:SetTitle( "Status" )
		oColumn:SetSize( 2 )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		// aAdd(aColumns, oColumn)
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| TRB->PED_EMIS })
		oColumn:SetTitle( "Emissão" )
		oColumn:SetSize( 8 )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@D" )
		
		// aAdd(aColumns, oColumn)
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| PED_DTRAST })
		oColumn:SetTitle( "Dt.Rastr." )
		oColumn:SetSize( 8 )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@D" )
		
		// aAdd(aColumns, oColumn)
		aAdd(aFieldsSC5, oColumn)
		
		oColumn:= FWBrwColumn():New()
		oColumn:SetData( {|| PED_HRRAST })
		oColumn:SetTitle( "Hr.Rastr." )
		oColumn:SetSize( 8 )
		oColumn:SetDecimal( 0 )
		oColumn:SetPicture( "@!" )
		
		// aAdd(aColumns, oColumn)
		aAdd(aFieldsSC5, oColumn)
		

		 Aadd(aFieldRast,{"Rastreio",;
		 	{|| TRB->PED_RASTR },;
		 	"C",;
		 	"@!",;
		 	1,;
		 	40,;
		 	0,;
		 	.T.,;
		 	{|| !Empty(TRB->PED_RASTR) },;
		 	.f.,;
		 	{|| /*alert('duplo-clique')*/ LJI9TPED(TRB->PED_NUMPR,oBrowse)},;
		 	cRast,;
		 	{|| alert('clique no header')},;
		 	.f.,;
		 	.t. } )
		
		
		oBrowse:AddMarkColumns(bDados,bMarkLin,bMarkAll)
		
		oBrowse:AddLegend({|| TRB->PED_STAT =='10' }, "BR_VERDE"		, "Aprovado")
		oBrowse:AddLegend({|| TRB->PED_STAT =='90' }, "BR_VERMELHO"		, "Cancelado")
		oBrowse:AddLegend({|| TRB->PED_STAT == SuperGetMv("MV_LJECSTF",,"30" )/*'30'*/ }, "BR_AMARELO"		, "A Enviar") // 30=Enviado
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

		IncProc("Enviando pedido => " + TRB->PED_NUMPR) //'Processando NF seq. '
		
		SC5->(DbSetOrder(3))	// C5_FILIAL+C5_CLIENTE+C5_LOJACLI+C5_NUM
		If SC5->(DbSeek(xFilial("SC5")+TRB->(PED_CLIE+PED_LOJA+PED_NUMPR)))

			If !lRet
				// chama tela para entrada do rastreio
				cRastr := TRB->PED_RASTR	// LJENTRAS(TRB->PED_NUMPR)

				SC5->(RecLock("SC5",.F.))
				SC5->C5_STATUS := SuperGetMv("MV_LJECSTF",,30)	// "30" - Enviado	// "10"	// 10=Pagamento confirmado
				SC5->C5_RASTR	 := cRastr	// Left(Padr(cRastr,TamSx3("C5_RASTR")[1]),TamSx3("C5_RASTR")[1]-16)+Dtoc(dDtEnvio)+" "+Left(cHoraEnvio,6)+"00" // desconto de 16 posição para gravação da data/hora 2016031212:25:00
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

				ApMsgInfo(STR0003,"Atenção!")	// "Pedidos não pode ser enviado à CiaShop!"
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

Local cCadastro := "Legenda"
Local aLegenda := {}


AADD(aLegenda,{"BR_VERDE" 		, STR0050 })	//"Aprovado"
AADD(aLegenda,{"BR_VERMELHO" 	, STR0051 })	//"Cancelado"	
AADD(aLegenda,{"BR_AMARELO"		, STR0052 })	//"A Enviar"

BrwLegenda(cCadastro, "Legenda", aLegenda)

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} CriaSX1
Função para criação das perguntas (se não existirem)
@param   	cPerg - Pergunta
@author  Varejo
@version 	P11.8
@since   	28/10/2014
@obs     
@sample CriaSX1(cPerg)
/*/
//+-----------------------------------------------------------------------------------------------+
Static Function criaSX1(cPerg)

Local aHelpPor	:= {}							// Help da pergunta em portugues
Local aHelpEng	:= {}							// Help da pergunta em ingles
Local aHelpSpa	:= {}							// Help da pergunta em espanhol

aAdd(aHelpPor, STR0015) // "Informe número da nota fiscal do pedido " 
 

aHelpEng := aClone( aHelpPor)    
aHelpSpa := aClone( aHelpPor) 


putSx1(cPerg, '01', STR0016, STR0016, STR0016, 'mv_ch1', 'C', TamSx3("C5_NOTA")[1], 0, 0, 'G', '', ''   , '', '', 'mv_par01',"","","","",; // "Nota Fiscal ?"
		"","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)           
		
aHelpPor := {}
aHelpEng := {}    
aHelpSpa := {}
		
aAdd(aHelpPor, STR0017) // "Informe a serie da nota fiscal do pedido de venda."
aHelpEng := aClone( aHelpPor)    
aHelpSpa := aClone( aHelpPor) 

putSx1(cPerg, '02', STR0018, STR0018, STR0018, 'mv_ch2', 'C', TamSx3("C5_SERIE")[1], 0, 0, 'G', '', ''   , '', '', 'mv_par02',"","","","",; // "Serie NF ?"
		"","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) 
		
aHelpPor := {}
aHelpEng := {}    
aHelpSpa := {}
		
aAdd(aHelpPor, STR0019) // "Informe o cliente do pedido"
aAdd(aHelpPor, "de venda.") 
aHelpEng := aClone( aHelpPor)    
aHelpSpa := aClone( aHelpPor) 

putSx1(cPerg, '03', STR0020, STR0020, STR0020, 'mv_ch3', 'C', TamSx3("C5_CLIENTE")[1], 0, 0, 'G', '', 'SA1'   , '', '', 'mv_par03',"","","","",; // "Cliente ?"
		"","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) 
		
aHelpPor := {}
aHelpEng := {}    
aHelpSpa := {}
		
aAdd(aHelpPor, STR0021 )	// "Informe a loja do cliente do pedido de venda."
aHelpEng := aClone( aHelpPor)    
aHelpSpa := aClone( aHelpPor) 

putSx1(cPerg, '04', STR0022, STR0022, STR0022, 'mv_ch4', 'C', TamSx3("C5_LOJACLI")[1], 0, 0, 'G', '', ''   , '', '', 'mv_par04',"","","","",; // "Loja Cliente ?"
		"","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) 

aHelpPor := {}
aHelpEng := {}    
aHelpSpa := {}
		
aAdd(aHelpPor, STR0023) // "Informe o pedido de venda."

aHelpEng := aClone( aHelpPor)    
aHelpSpa := aClone( aHelpPor) 

putSx1(cPerg, '05', STR0024, STR0024, STR0024, 'mv_ch5', 'C', TamSx3("C5_NUM")[1], 0, 0, 'G', '', ''   , '', '', 'mv_par05',"","","","",; // "Pedido de Venda ?"
		"","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) 

aHelpPor := {}
aHelpEng := {}    
aHelpSpa := {}
		
aAdd(aHelpPor, STR0025) // "Informe o pedido ecommerce."

aHelpEng := aClone( aHelpPor)    
aHelpSpa := aClone( aHelpPor) 

putSx1(cPerg, '06', STR0026, STR0026, STR0026, 'mv_ch6', 'C', TamSx3("C5_PEDECOM")[1], 0, 0, 'G', '', ''   , '', '', 'mv_par06',"","","","",; // "Pedido  ecommerce ?"
		"","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) 

aHelpPor := {}
aHelpEng := {}    
aHelpSpa := {}
		
aAdd(aHelpPor, STR0027) // "Informe a data de envio."

aHelpEng := aClone( aHelpPor)    
aHelpSpa := aClone( aHelpPor) 

putSx1(cPerg, '07', STR0028, STR0028, STR0028, 'mv_ch7', 'D', TamSx3("C5_EMISSAO")[1], 0, 0, 'G', '', ''   , '', '', 'mv_par07',"","","","",; // "Data de Envio ?"
		"","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) 

aHelpPor := {}
aHelpEng := {}    
aHelpSpa := {}
		
aAdd(aHelpPor, STR0029) // "Informe a hora de envio."

aHelpEng := aClone( aHelpPor)    
aHelpSpa := aClone( aHelpPor) 

putSx1(cPerg, '08', STR0030, STR0030, STR0030, 'mv_ch8', 'C', 8, 0, 0, 'G', '', ''   , '', '', 'mv_par08',"","","","",; // "Hora de Envio ?"
		"","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) 

return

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
	TRB->PED_RASTR := cRastr	// PadR(cRastr,TamSx3("C5_RASTR")[1]-20)+Dtoc(mv_par07)+" "+Left(mv_par08,6)+"00"	// cRastr		// Padl(cRastr,TamSx3("C5_RASTR")[1])+Dtoc(dDtEnvio)+" "+Left(cHoraEnvio,5)+"00"
	TRB->(MsUnLock())
	
	oBrowse:Refresh()

	LJI9FPED()
EndIf

Return Nil