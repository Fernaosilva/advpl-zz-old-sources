#INCLUDE "GFEA051.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEA051 
Confirmação de Entrega
Generico

@sample
GFEA051()

@author Felipe M.
@since 14/10/09
@version 1.0
/*///------------------------------------------------------------------------------------------------


Function GFEA051()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("GWU")							             // Alias da tabela utilizada
oBrowse:SetMenuDef("GFEA051")					             // Nome do fonte onde esta a função MenuDef
oBrowse:SetDescription(STR0001)	     // Descrição do browse    //"Trechos do Documento de Carga"

//Filtro de Trechos do Documento de Carga a pagar   
If !(SuperGetMV("MV_RENTNP",.F.,"1") == "2")
	oBrowse:SetFilterDefault("GWU_PAGAR == '1' ")
EndIf

oBrowse:Activate()

Return(Nil)

///------------------------------------------------------------------------------------------------                                                                    

Static Function MenuDef()
Local aRotina := {}
// Adiciona botões do browse
ADD OPTION aRotina TITLE STR0002 ACTION "AxPesqui"        OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.GFEA051" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0004 ACTION "GFEA051A(.T.)"   OPERATION 2 ACCESS 0 //"Documento"
ADD OPTION aRotina TITLE STR0005 ACTION "GFEA051TL()"     OPERATION 4 ACCESS 0 //"Entrega"
ADD OPTION aRotina TITLE STR0006 ACTION "GFEA051CL()"     OPERATION 4 ACCESS 0 //"Cancelar Entrega"
ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.GFEA051" OPERATION 8 ACCESS 0 //"Imprimir"

Return aRotina

///------------------------------------------------------------------------------------------------

Static Function ModelDef()

Local oModel

// cID     Identificador do modelo 
// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
// bPost   Code-Block de validação do formulário de edição
// bCommit Code-Block de persistência do formulário de edição
// bCancel Code-Block de cancelamento do formulário de edição
oModel := MPFormModel():New("GFEA051", /*bPre*/,/*bPost*/,/*{|oModel|GFEA051C(oModel)} /*bCommit*/, /*bCancel*/)
// cId          Identificador do modelo
// cOwner       Identificador superior do modelo
// oModelStruct Objeto com  a estrutura de dados
// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
// bPost        Code-Block de validação do formulário de edição
// bLoad        Code-Block de carga dos dados do formulário de edição
oModel:AddFields("GFEA051_GWU", Nil, FWFormStruct(1,"GWU"),/*bPre*/,/*bPost*/,/*bLoad*/)
oModel:SetPrimaryKey({"GWU_FILIAL", "GWU_CDTPDC", "GWU_EMISDC", "GWU_SERDC", "GWU_NRDC", "GWU_SEQ"}) 

Return oModel

///------------------------------------------------------------------------------------------------

Static Function ViewDef()

Local oModel := FWLoadModel("GFEA051")
Local oView  := Nil

oView := FWFormView():New()
// Objeto do model a se associar a view.
oView:SetModel(oModel)
// cFormModelID - Representa o ID criado no Model que essa FormField irá representar
// oStruct - Objeto do model a se associar a view.
// cLinkID - Representa o ID criado no Model ,Só é necessári o caso estamos mundando o ID no View.
oView:AddField( "GFEA051_GWU", FWFormStruct(2, "GWU"), /*cLinkID*/ )	//
// cID		  	Id do Box a ser utilizado 
// nPercHeight  Valor da Altura do box( caso o lFixPixel seja .T. é a qtd de pixel exato)
// cIdOwner 	Id do Box Vertical pai. Podemos fazer diversas criações uma dentro da outra.
// lFixPixel	Determina que o valor passado no nPercHeight é na verdade a qtd de pixel a ser usada.
// cIDFolder	Id da folder onde queremos criar o o box se passado esse valor, é necessário informar o cIDSheet
// cIDSheet     Id da Sheet(Folha de dados) onde queremos criar o o box.
oView:CreateHorizontalBox("MASTER" , 100,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
// Associa um View a um box
oView:SetOwnerView("GFEA051_GWU", "MASTER")

Return oView

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEA051TL
Cria a tela de cadastro
Generico

@param  oModel  	OBJETO MODELO

@sample
GFEA051TL(oModel)

@author Felipe M.
@since 14/10/09
@version 1.0
/*///------------------------------------------------------------------------------------------------ 
                                      
Function GFEA051TL()                      

	Local oDlgEnt
	//Local nAlt := 170//(GetScreenRes()[2]-560)
	//Local nLrg := 700//(GetScreenRes()[1]-400)
	Local cDSTRAN
	Local lRet := .T.  
	Local cGWU_DTENT, cGWU_HRENT
	Local cControle := SUBSTR(GetVersao(),1,10)
	Local oSize
	cGWU_DTENT := GWU->GWU_DTENT
	cGWU_HRENT := GWU->GWU_HRENT
	
	If !Empty(GWU->GWU_DTENT)
		dbSelectArea('GW1')
		If Posicione("GW1",1,xFilial("GW1")+GWU->(GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC),"GW1_SIT") == '6'
			If !MsgYesNo("Este registro já contém data/hora de entrega e pertence a um documento retornado.Deseja atualizar a data/hora de entrega?")
				dbSelectArea('GWU')
				Return
			EndIf
		Else
			dbSelectArea('GWU')
			Alert(STR0008) //"Este registro já contém data de entrega"
			Return
		EndIf
	EndIf

	Private cCadastro := STR0009 //"Cadastro de Trecho de Documento de Frete"
	
	//--------------------------
	// Montagem da tela        
	//--------------------------
	
	oSize := FWDefSize():New(.T.)
	oSize:AddObject( "ENCHOICE", 100, 20, .T., .T. ) // Adiciona enchoice
	
	If cControle == "TOTVS 2012"
		oSize:SetWindowSize({000, 000, 180, 720})
	Else
		oSize:SetWindowSize({000, 000, 180, 300})
	EndIF
	oSize:lLateral     := .F.  // Calculo vertical	
	oSize:Process() //executa os calculos
	
	DEFINE MSDIALOG oDlgEnt TITLE cCadastro ;
							FROM oSize:aWindSize[1],oSize:aWindSize[2] ;
							TO oSize:aWindSize[3],oSize:aWindSize[4] ; 
							COLORS 0, 16777215 PIXEL
	oDlgEnt:lEscClose := .F.
	

	// ----- Criacao dos fields referente ao romaneio no painel superior da tela principal -----//
	If cControle == "TOTVS 2012"
		@ 47,130  Say STR0010 Of oDlgEnt COLOR CLR_BLACK Pixel //"Data Entrega: "
		@ 45,175  MSGET cGWU_DTENT Picture "@!" Of oDlgEnt /*Valid ValidDic()*/ When .T.   Pixel hasbutton 
	   	  
		@ 63,130  Say STR0011 Of oDlgEnt COLOR CLR_BLACK Pixel //"Hora Entrega: "
	   	@ 61,175  MSGET cGWU_HRENT Picture "99:99" Of oDlgEnt Valid GFE51VLDHR(cGWU_HRENT) When .T. Pixel  			
	Else
		@ 27,30  Say STR0010 Of oDlgEnt COLOR CLR_BLACK Pixel //"Data Entrega: "                      
		@ 25,65  MSGET cGWU_DTENT Picture "@!" Of oDlgEnt /*Valid ValidDic()*/ When .T.   Pixel hasbut
                                                                                               
		@ 43,30  Say STR0011 Of oDlgEnt COLOR CLR_BLACK Pixel //"Hora Entrega: "                      
		@ 41,65  MSGET cGWU_HRENT Picture "99:99" Of oDlgEnt Valid GFE51VLDHR(cGWU_HRENT) When .T. Pixel
	EndIf
	//---------Fim da criacao dos fields ----------//
	
	//----- Processa os registros e carrega os browses -----//	

	ACTIVATE MSDIALOG oDlgEnt ON INIT EnchoiceBar(oDlgEnt,{|| IIf(GFEA051PV(cGWU_DTENT,cGWU_HRENT), oDlgEnt:End(), NIL)},;
		{||If(APMSGYESNO(STR0012),oDlgEnt:End(),)},,) CENTERED  //"Deseja cancelar esse processo?"
	
Return

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEA051PV
Validação
Generico

@param  cGWU_DTENT  	Data de entrega
@param  cGWU_HRENT  	Hora de entrega

@sample
GFEA051PV(cGWU_DTENT,cGWU_HRENT)

@author Felipe M.                       
@since 14/10/09
@version 1.0
/*///------------------------------------------------------------------------------------------------      

Function GFEA051PV(cGWU_DTENT, cGWU_HRENT)
	Local cSeek, cSeekTot
	Local aAreaGWU := GWU->(GetArea())
	Local nTotal   := 0
	Local nTrecho  := 0
	Local cSeqTre  := ''
	Local cNrRom   := ''
	Local lEncerra := .T.
    
    If cGWU_DTENT > Date()
    	Help(,, 'HELP',, "A data informada não pode ser maior que hoje.", 1, 0)
    	Return .F.
    ElseIf cGWU_DTENT == Date() .And. SubStr(cGWU_HRENT, 1, 2) > SubStr(Time(), 1, 2)
    	Help(,, 'HELP',, "A hora informada não pode ser maior que a hora atual.", 1, 0)
		Return .F.
	ElseIf cGWU_DTENT == Date() .And. SubStr(cGWU_HRENT, 1, 2) == SubStr(Time(), 1, 2) .And. SubStr(cGWU_HRENT, 4, 2) > SubStr(Time(), 4, 2)
		Help(,, 'HELP',, "A hora informada não pode ser maior que a hora atual.", 1, 0)
		Return .F.
    EndIf
    
	cSeek 		:= 	xFilial("GWU")
	cSeek 		+= 	GWU->GWU_CDTPDC
	cSeek 		+= 	GWU->GWU_EMISDC
	cSeek 		+= 	GWU->GWU_SERDC
	cSeek 		+= 	GWU->GWU_NRDC
     
	cSeekTot 	:=	GWU->GWU_FILIAL
	cSeekTot 	+=	GWU->GWU_CDTPDC
	cSeekTot 	+=	GWU->GWU_EMISDC
	cSeekTot 	+=	GWU->GWU_SERDC
	cSeekTot 	+=	GWU->GWU_NRDC 
	cSeekTot	+=	GWU->GWU_SEQ
	 
	cSeqTre	:=	GWU->GWU_SEQ
	 
	dbSelectArea("GWU")  
	GWU->( dbSetOrder(1) )
	GWU->( dbSeek(xFilial("GWU") + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC) )
	While !GWU->( Eof() ) .And. GWU->GWU_FILIAL + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC == cSeek   		
	    
		nTotal++
	
		If !Empty(GWU->GWU_DTENT) .And. GWU->GWU_SEQ > cSeqTre
			If GWU->GWU_DTENT < cGWU_DTENT
				Help(,,'HELP',,STR0013,1,0) //"A data/hora deve ser menor que a data/hora do Trecho Anterior."
				RestArea(aAreaGWU)
   				Return .F.
			ElseIf GWU->GWU_DTENT == cGWU_DTENT
				If GWU->GWU_HRENT < cGWU_HRENT
					Help(,,'HELP',,STR0013,1,0) //"A data/hora deve ser menor que a data/hora do Trecho Anterior."
					RestArea(aAreaGWU)
   					Return .F.
				EndIf
			EndIf  		
		ElseIf !Empty(GWU->GWU_DTENT) .And. GWU->GWU_SEQ < cSeqTre
		
			If GWU->GWU_DTENT > cGWU_DTENT				
				Help(,,'HELP',,STR0014,1,0) //"A data/hora deve ser maior que a data/hora do Trecho Anterior."
				RestArea(aAreaGWU)
   				Return .F.
			ElseIf GWU->GWU_DTENT == cGWU_DTENT
				If GWU->GWU_HRENT > cGWU_HRENT
					Help(,,'HELP',,STR0014,1,0) //"A data/hora deve ser maior que a data/hora do Trecho Anterior."
					RestArea(aAreaGWU)
   					Return .F.
				EndIf
			EndIf  							
		EndIf

		dbSelectArea("GWU")
		GWU->( dbSkip() )
	EndDo
	
	RestArea(aAreaGWU)
	
  	//VALIDAÇÃO: Não permitir atribuir entrega a trechos relacionados a documentos de carga na situação Cancelado
	dbSelectArea("GW1")  
	GW1->( dbSetOrder(1) )
	If GW1->( dbSeek(xFilial("GW1") + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC) )

		cNrRom := GW1->GW1_NRROM

		If GW1->GW1_SIT == "8"
			Help(,,'HELP',,STR0015,1,0) //"Não é permitido atribuir entrega a trechos relacionados a documentos de carga na situação Cancelado"
			Return .F.
		EndIf
		
		//Permitir informar os dados da confirmação de entrega apenas para Documentos de Carga de tipos de documento com sentido "Saída" ou "Externo"
		dbSelectArea("GV5")  
		GV5->( dbSetOrder(1) )
		If GV5->( dbSeek(xFilial("GV5") + GW1->GW1_CDTPDC) )
	    	If (GV5->GV5_SENTID $ "1/4")
	    		//Help(,,'HELP',,STR0016,1,0) //"informar os dados da confirmação de entrega apenas para Documentos de Carga de tipos de documento com sentido 'Saída' ou 'Externo'"
	    		Help(,,'HELP',,"informar os dados da confirmação de entrega apenas para Documentos de Carga de tipos de documento com sentido 'Indiferente', 'Saída' ou 'Externo'",1,0) //"informar os dados da confirmação de entrega apenas para Documentos de Carga de tipos de documento com sentido 'Indiferente', 'Saída' ou 'Externo'"
				Return .F.
			EndIf
		EndIf
		
		//Permitir informar apenas uma data/hora maior que a data/hora de emissão do Documento de Carga do trecho
		If cGWU_DTENT < GW1->GW1_DTEMIS
			Help(,,'HELP',,"A data deve ser maior ou igual que a data de emissão do Documento de Carga do trecho",1,0) //"A data deve ser maior que a data de emissão do Documento de Carga do trecho"
	   		Return .F.
		EndIf
		
		//Permitir informar apenas uma data/hora maior que a data/hora de liberação do Romaneio de Cargas do trecho quando o Documento de Cargas estiver relacionado a um Romaneio.
		If Empty(GW1->GW1_DTSAI) .And. Empty(GW1->GW1_HRSAI)
			Help(,,'HELP',,STR0021,1,0) //"Não há data de saída no Documento de Carga deste trecho. Verifique se o Documento de Carga possui Romaneio com situação 'liberado'."
   			Return .F.
		ElseIf (cGWU_DTENT <= GW1->GW1_DTSAI) .AND. (cGWU_HRENT <= GW1->GW1_HRSAI)
			Help(,,'HELP',,STR0018,1,0) //"A data/hora informadas devem ser maior que a data/hora de saída do documento de carga."
   			Return .F.
		EndIf
		
	EndIf
	
	dbSelectArea("GWU")
	GWU->( dbSetOrder(1) )
	If GWU->( dbSeek(cSeekTot) )
    	RecLock ("GWU", .F.)
			GWU->GWU_DTENT := cGWU_DTENT
			GWU->GWU_HRENT := cGWU_HRENT
		MsUnlock("GWU")
	EndIf
	
	//Ponto de Entrada
	If ExistBlock( "GFEA0511" )
		ExecBlock( "GFEA0511",.F.,.F.)
	EndIf
	
 	//Verificando se a quantidade de trechos existentes tem data de entrega
	dbSelectArea("GWU")
	GWU->( dbSetOrder(1) )
	GWU->( dbSeek(xFilial("GWU") + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC) )
	While !GWU->( Eof() ) .And. GWU->GWU_FILIAL + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC == cSeek
		If !Empty(GWU->GWU_DTENT) //.And. !Empty(GWU->GWU_HRENT)
			nTrecho++
		ElseIf GWU->GWU_PAGAR == '2' .Or. SuperGetMV("MV_RENTNP",.F.,"1") == "2"
			nTrecho++
		EndIf
		dbSelectArea("GWU")
 		GWU->( dbSkip() )
	EndDo
	
	RestArea(aAreaGWU)
	
	//Se todos tiverem data de entrega , documento ficara setado com "entregue"
	If nTrecho == nTotal
		dbSelectArea("GW1")
		GW1->( dbSetOrder(1) )
		If GW1->( dbSeek(xFilial("GW1") + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC) ) .And. GW1->GW1_SIT != "6"
			RecLock ("GW1", .F.)
	   			GW1->GW1_SIT := "5"
	   		MsUnlock("GW1")
		EndIf
	EndIf    
    
	RestArea(aAreaGWU)
	
	dbSelectArea("GW1")
	GW1->( dbSetOrder(9) )
	GW1->( dbSeek(xFilial("GW1") + cNrRom) )
	While !GW1->( Eof() ) .And. GW1->GW1_FILIAL == xFilial("GW1") .And. GW1->GW1_NRROM == cNrRom
		
		If GW1->GW1_SIT != "5" .And. GW1->GW1_SIT != "6"
			lEncerra := .F.
			Exit
		EndIf
		
		dbSelectArea("GW1")
		GW1->( dbSkip() )
	EndDo
	
	If lEncerra
		dbSelectArea("GWN")
		GWN->( dbSetOrder(1) )
		If GWN->( dbSeek(xFilial("GWN") + cNrRom) )
			
			RecLock("GWN", .F.)
				GWN->GWN_SIT := "4"
			MSUnlock()
			
		EndIf		
	EndIf
      
Return .T.

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEA051A
Visualisar Documentos de Carga
Generico

@sample
GFEA051A(lFlag)

@author Felipe M.
@since 14/10/09
@version 1.0
/*///------------------------------------------------------------------------------------------------       

Function GFEA051A(lFlag)

dbSelectArea("GW1")
dbSetOrder(1)
if lFlag == .T. .And. dbSeek(xFilial("GWU")+GWU->GWU_CDTPDC+GWU->GWU_EMISDC+GWU->GWU_SERDC+GWU->GWU_NRDC)
	FWExecView("",'GFEA044',1,,{||.T.})
EndIf

Return .T.

/*------------------------------------------------------------------------------
{Protheus.doc} GFEA051CL
Cancelar entrega
Generico

@sample
GFEA051CL()

@author Felipe M.
@since 14/10/09
@version 1.0
------------------------------------------------------------------------------*/

Function GFEA051CL() 
	Local aAreaGWL 
	Local aAreaGWD
	
	dbSelectArea("GWL")
	aAreaGWL := GWL->(GetArea())
	GWL->(dbSetOrder(3))
	
	dbSelectArea("GWD")
	aAreaGWD := GWD->(GetArea())
	GWD->(dbSetOrder(1))
	
	If !MsgNoYes("Deseja cancelar a entrega deste trecho?", "Cancelamento")
		Return
	EndIf
		
	If Empty(GWU->GWU_DTENT) .And. Empty(GWU->GWU_HRENT)
		Help(,,'HELP',,STR0019,1,0) //"Registro não contém Data de Entrega cadastrado."
		Return
	EndIf
	
	//Verifica se há alguma ocorrência de registro de entrega para a mesma transportadora
	GWL->(dbSeek(GWU->(GWU_FILIAL+GWU_EMISDC+GWU_CDTPDC+GWU_SERDC+GWU_NRDC)))
	While !GWL->( Eof() ) .And. GWL->(GWL_FILDC + GWL_EMITDC + GWL_TPDC + GWL_SERDC + GWL_NRDC) == GWU->(GWU_FILIAL+GWU_EMISDC+GWU_CDTPDC+GWU_SERDC+GWU_NRDC)   		
		dbSelectArea("GU5")
		GWD->(dbSeek(GWL->(GWL_FILIAL+GWL_NROCO)))
		If GWD->GWD_CDTRP == GWU->GWU_CDTRP
			If Posicione("GU5",1,xFilial("GU5") + GWD->GWD_CDTIPO,"GU5_EVENTO") == "4"
				Help(,,'HELP',,"O registro possui a ocorrência de entrega : " + GWD->GWD_NROCO + ", portanto a entrega não pode ser cancelada.",1,0) 
				Return
			EndIf
			
			If GU5->(FieldPos("GU5_DEVTOT")) > 0 .And. GU5->GU5_EVENTO == "1" .And. GU5->GU5_TPCALC == "2" .And. GU5->GU5_DEVTOT == "1"
				Help(,,'HELP',,"O registro possui a ocorrência de retorno com devolução total : " + GWD->GWD_NROCO + ", portanto a entrega não pode ser cancelada.",1,0) 
				Return
			EndIf
			
		EndIf

		dbSelectArea("GWL")
		GWL->( dbSkip() )
	EndDo
	
	RecLock ("GWU", .F.)
		GWU->GWU_DTENT := CToD(" / / ")
		GWU->GWU_HRENT := ""
	MsUnlock("GWU")	 
	
	dbSelectArea("GW1")  
	GW1->( dbSetOrder(1) )
	If GW1->( dbSeek(GWU->GWU_FILIAL + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC) )
		If GW1->GW1_SIT == "5"
	   		RecLock ("GW1", .F.)
				GW1->GW1_SIT := "4"
	   		MsUnlock("GW1")
	   		
	   		dbSelectArea("GWN")
			GWN->( dbSetOrder(1) )
			If GWN->( dbSeek(GW1->GW1_FILIAL + GW1->GW1_NRROM) )
				
				If GWN->GWN_SIT == "4"
					RecLock("GWN", .F.)
						GWN->GWN_SIT := "3"
					MSUnlock()
				EndIf
				
			EndIf
		EndIf
	EndIf
	
	MsgInfo(STR0020) //"Registro de Entrega cancelado"
	RestArea(aAreaGWL)
	RestArea(aAreaGWD)
Return

/*
{Protheus.doc}
GFEVLDHR()

Função para validar a hora informada em valid de campos, pois, cria mensagem de help.

Parâmetros: Recebe uma hora no formato "08:30" ou "0830"

@author Octávio Augusto Felippe de Macedo
@since 21/02/2011
@version 1.0
*/
Function GFE51VLDHR(cHr)

	If At(":", cHr) > 0

		cHr := AllTrim(StrTran(cHr, ":", ""))

	EndIf
	
	If !Empty(cHr)

		If (!(SubStr(cHr,1,2) <= "23" .And. SubStr(cHr,1,2) >= "00" .And. SubStr(cHr,3,2) <= "59" .And. SubStr(cHr,3,2) >= "00") .Or. ;
		   Len(AllTrim(cHr)) < 4 .Or. Len(AllTrim(SubStr(cHr,1,2))) != 2 .Or. Len(AllTrim(SubStr(cHr,3,2))) != 2)
			Help( ,, 'HELP',, "Hora inválida.", 1, 0,) //"Hora inválida."
			Return .F.
		EndIf
		
	EndIf

Return .T.
