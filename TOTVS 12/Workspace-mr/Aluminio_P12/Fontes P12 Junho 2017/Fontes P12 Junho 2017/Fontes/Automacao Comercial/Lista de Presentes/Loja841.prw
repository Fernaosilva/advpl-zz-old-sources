#INCLUDE "Loja841.ch"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWADAPTEREAI.CH"

#DEFINE VISUALIZAR	2
#DEFINE INCLUIR		3
#DEFINE ALTERAR	 	4
#DEFINE EXCLUIR	  	5

Static aAlias			:= {"ME3","MEG"}  // Array das tabelas
Static aLstCmp01		:= {}								//Lista de campos da enchoice
Static aLstCmp01Ob		:= {}								//Lista de campos da enchoice obrigatorios
Static aLstCmp02		:= {}								//Lista de campos da getdados
Static aLstCmp02Ob		:= {}								//Lista de campos da getdados obrigatorios
Static lR7				:= GetRpoRelease("R7")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออออออปฑฑ
ฑฑบPrograma  ณLOJA841   บAutor  ณPablo Gollan Carreras บ Data ณ16/02/11         บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de cadastro de tipos de eventos e seus tipos de atores     บฑฑ
ฑฑบ          ณpossiveis relacionados.                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGALOJA                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Loja841()

Local bErro			:= {}								//Bloco de codigo para tratamento de erro
Local cErro			:= ""								//Mensagem de erro
Local lErro			:= .F.								//Aponta existencia de erro no processamento
Local ni				:= 0								//Contador
Local lOk				:= .T.								//Controle fluxo
Local lLstPre			:= SuperGetMV("MV_LJLSPRE",.T.,.F.) .AND. IIf(FindFunction("LjUpd78Ok"),LjUpd78Ok(),.F.)  // Verifica aplicacao FNC lista
Local lExecuta			:= .T.	// Indica se a funcao pode ser executada

Private cCadastro		:= OemToAnsi(STR0021)           
Private aRotina 		:= MenuDef()

If !lLstPre
	Help('',1,'LISTPREINVLD') //"O recurso de lista de presente nใo estแ ativo ou nใo foi devidamente aplicado e/ou configurado, impossํvel continuar!"
	lExecuta := .F.
Endif

If !AliasInDic("ME3") .and. lExecuta
	Help('',1,'TABELAINVLD',,STR0022,1,0) //"A tabela ME3 nใo pode ser encontrada no dicionแrio de dados!"
	lExecuta := .F.
EndIf

If !AliasInDic("MEG") .and. lExecuta
	Help('',1,'TABELAINVLD',,STR0023,1,0) //"A tabela MEG nใo pode ser encontrada no dicionแrio de dados!"
	lExecuta := .F.
EndIf

//Bloco de tratamento de erro
bErro := ErrorBlock({|e| VerErro(e,@lErro,@cErro)})
//Definicao da MBrowse
DbSelectArea("ME3")
ME3->(DbSetOrder(1))
ME3->(DbGoTop())

Begin Sequence
	If lR7 .and. lExecuta
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias('ME3')
		oBrowse:SetDescription(OemToAnsi(STR0021))
		oBrowse:Activate()
	ElseIf lExecuta
		MBrowse(,,,,"ME3")
	EndIf
	Recover
End Sequence

If lErro
	Alert(cErro)
Endif

Return Nil

//-------------------------------------------------------------------
/* {Protheus.doc} ModelDef
Definicao do Modelo de dados.

@author 	Vendas & CRM
@since 		10/08/2012
@version 	11
@return  	oModel - Retorna o model com todo o conteudo dos campos preenchido

*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStructME3 	:= FWFormStruct(1,"ME3") 	// Estrutura da tabela ME3
Local oStructMEG 	:= FWFormStruct(1,"MEG") 	// Estrutura da tabela MEG
Local oModel 		:= Nil						// Objeto com o modelo de dados

// Seta a propriedade como nao obrigatoria
oStructMEG:SetProperty("MEG_CODEVE",MODEL_FIELD_OBRIGAT,.F.)

//-----------------------------------------
//Monta o modelo do formulแrio 
//-----------------------------------------
oModel:= MPFormModel():New("LOJA841",/*Pre-Validacao*/,/*Pos-Validacao*/,/*Commit*/,/*Cancel*/)
oModel:AddFields("ME3MASTER", Nil/*cOwner*/, oStructME3 ,/*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)
oModel:GetModel("ME3MASTER"):SetDescription(STR0021) //"Cadastro de Tipos de Eventos"

oModel:AddGrid("MEGDETAIL","ME3MASTER"/*cOwner*/,oStructMEG,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:SetRelation("MEGDETAIL",{{"MEG_FILIAL",'xFilial("MEG")'} , {"MEG_CODEVE","ME3_CODIGO"}}, MEG->(IndexKey(1)))
oModel:GetModel("MEGDETAIL"):SetUniqueLine({"MEG_CODATO"})

Return oModel

//-------------------------------------------------------------------
/* {Protheus.doc} ViewDef
Definicao da Interface do programa.

@author		Vendas & CRM
@version	11
@since 		10/08/2012
@return		oView - Retorna o objeto que representa a interface do programa

*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView      := Nil																	// Objeto da interface
Local oModel     := FWLoadModel("LOJA841")												// Objeto com o modelo de dados
Local oStructME3 := FWFormStruct(2,"ME3")												// Estrutura da tabela ME3
Local oStructMEG := FWFormStruct(2,"MEG",{|cCampo|AllTrim(cCampo) != "MEG_CODEVE"})	// Estrutura da tabela MEG

//-----------------------------------------
//Monta o modelo da interface do formulแrio
//-----------------------------------------
oView := FWFormView():New()
oView:SetModel(oModel)   
oView:EnableControlBar(.T.)  
oView:AddField( "VIEW_ME3" , oStructME3,"ME3MASTER" )
oView:CreateHorizontalBox( "HEADER" , 60 )
oView:SetOwnerView( "VIEW_ME3" , "HEADER" )

oView:AddGrid( "VIEW_MEG" , oStructMEG,"MEGDETAIL" )
oView:CreateHorizontalBox( "ITENS" , 40 )
oView:SetOwnerView( "VIEW_MEG" , "ITENS" )
                
Return oView

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออออออปฑฑ
ฑฑบPrograma  ณLoja841AltบAutor  ณPablo Gollan Carreras บ Data ณ16/02/11         บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para manipulacao de dados das tabelas SZX e SZY atraves do บฑฑ
ฑฑบ          ณmodelo 3.                                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGALOJA                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Loja841Alt(cAlias,nReg,nOpcx)

Local ni				:= 0                                // variavel para contagem no for
Local nx				:= 0								// variavel para contagem no for
Local cLinOk			:= "Loja841LOK()"					//Validacao de linha
Local cTudoOk			:= "Loja841TOK()"					//Validacao de todas linhas
Local cTudoOkE			:= "Loja841ETOK()"					//Validacao de todas linhas e enchoice
Local cFieldOk			:= "AllwaysTrue()"					//Validacao de campo
Local nUsado			:= 0                                // contagem 
Local nOpc01			:= 0								//Opcao de edicao da enchoice
Local nOpc02			:= 0								//Opcao de edicao da getdados
Local cChave			:= ""								//Chave de pesquisa
Local aAreaSX3			:= SX3->(GetArea())                // array das tabelas
Local cTMP				:= ""                               // 
Local cCmpAt			:= ""								//Controle de campo atual

Default cAlias 			:= ""                				// tabela em uso
Default nReg			:= 0								// registro da tabela
Default nOpcx			:= 0								// opcao de tratamento

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefinir o modo de edicao  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nOpc01 := nOpcx
nOpc02 := nOpcx
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVariaveis da enchoice  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RegToMemory("ME3",(nOpcx == INCLUIR))	//Inclusao
If Len(aLstCmp01) == 0
	DbSelectArea("SX3")
	SX3->(DbSetOrder(1))
	If !SX3->(DbSeek("ME3"))
		MsgAlert(STR0002 + "ME3" + STR0003) //"Nenhum campo da tabela "###" pode ser encontrada no dicionแrio de dados!"
		Return Nil
	Endif
	Do While !SX3->(Eof()) .AND. AllTrim(SX3->X3_ARQUIVO) == aAlias[1]
		If X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
			//Montar lista de campos da enchoice
			aAdd(aLstCmp01,RTrim(SX3->X3_CAMPO))
			//Montar lista de campos obrigatorios
			If X3Uso(SX3->X3_USADO) .AND. ((SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x") .OR. VerByte(SX3->X3_RESERV,7))
				aAdd(aLstCmp01Ob,SX3->X3_CAMPO)
			Endif		
		Endif
		SX3->(DbSkip())
	EndDo
Endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMontar aHeader e aCols para a GetDados ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea(aAlias[2])
(aAlias[2])->(DbSetOrder(1))
aHeader := {}
aCols 	:= {}
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
If !SX3->(DbSeek(aAlias[2]))
	MsgAlert(STR0002 + aAlias[2] + STR0003) //"Nenhum campo da tabela "###" pode ser encontrada no dicionแrio de dados!"
	Return Nil
Endif
Do While !SX3->(Eof()) .AND. AllTrim(SX3->X3_ARQUIVO) == aAlias[2]
	If X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
		If !Upper(AllTrim(SX3->X3_CAMPO)) $ "MEG_CODEVE"
			nUsado++
			aAdd(aHeader,{RTrim(SX3->X3_TITULO),;
							SX3->X3_CAMPO,;
							SX3->X3_PICTURE,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							SX3->X3_VALID,;
							SX3->X3_USADO,;
							SX3->X3_TIPO,;
							SX3->X3_ARQUIVO,;
							SX3->X3_CONTEXT})
			//Adicionar a lista de campos editaveis da getdados
			If Len(aLstCmp02) == 0
				aAdd(aLstCmp02,SX3->X3_CAMPO)
				//Montar lista de campos obrigatorios
				If X3Uso(SX3->X3_USADO) .AND. ((SubStr(Bin2Str(SX3->X3_OBRIGAT),1,1) == "x") .OR. VerByte(SX3->X3_RESERV,7))
					aAdd(aLstCmp02Ob,SX3->X3_CAMPO)
				Endif
			Endif
		Endif
	Endif
	SX3->(DbSkip())
EndDo
If nOpcx == INCLUIR	//Inclusao
	aCols := {Array(nUsado + 1)}
	aCols[1,nUsado + 1] := .F.
	For ni := 1 to nUsado
		aCols[1,ni] := CriaVar(aHeader[ni,2])
	Next ni
Else
	cChave := xFilial(aAlias[2]) + (aAlias[1])->ME3_CODIGO
	(aAlias[2])->(DbSeek(cChave))
	If (aAlias[2])->(Found())
		Do While !(aAlias[2])->(Eof()) .AND. RTrim((aAlias[2])->(MEG_FILIAL + MEG_CODEVE)) == cChave
			aAdd(aCols,Array(nUsado + 1))
			For ni := 1 to nUsado
				If Upper(AllTrim(aHeader[ni,2])) == "MEG_DESCRI"
					aCols[Len(aCols),ni] := GetAdvFVal("ME5","ME5_DESCRI",xFilial("ME5") + (aAlias[2])->MEG_CODATO,1)
				Else
					aCols[Len(aCols),ni] := (aAlias[2])->(FieldGet(FieldPos(aHeader[ni,2])))
				Endif
			Next ni
			aCols[Len(aCols),nUsado + 1] := .F.
			(aAlias[2])->(DbSkip())
		EndDo
	Else
		aCols := {Array(nUsado + 1)}
		aCols[1,nUsado + 1] := .F.
		For ni := 1 to nUsado
			aCols[1,ni] := CriaVar(aHeader[ni,2])
		Next ni	
	Endif
Endif
If Len(aCols) > 0
	lRet := LjModelo3(cCadastro,aAlias[1],aAlias[2],aLstCmp01,cLinOk,cTudoOk,nOpc01,nOpc02,cFieldOk,.T.,,aLstCmp01,aLstCmp02,,,,.F.,cTudoOkE)
	If lRet
		//Verificar se algum item foi digitado
		If nUsado == 0
			MsgAlert(STR0004) //"Nenhum supervisor foi associado ao usuแrio, opera็ใo cancelada!"
			lRet := .F.
		Else
			Do Case 
				Case nOpcx == INCLUIR		//Inclusao
					lRet := ApMsgYesNo(STR0005) //"Confirma a inclusใo deste registro?"
				Case nOpcx == ALTERAR		//Alteracao
					lRet := ApMsgYesNo(STR0006) //"Confirma a altera็ใo deste registro?"
				Case nOpcx == EXCLUIR		//Exclusao
					If !Lj841VldExc(aAlias[1],{"ME3_CODIGO"},.T.)
						lRet := .F.
					Else
						lRet := ApMsgYesNo(STR0007) //"Confirma a exclusใo deste registro?"
					Endif
				Otherwise
					lRet := .F.
			EndCase
		Endif
		If lRet
			Begin Transaction
			//ฺฤฤฤฤฤฟ
			//ณ ME3 ณ
			//ภฤฤฤฤฤู
			RecLock(aAlias[1],IIf(nOpcx == INCLUIR,.T.,.F.))
			If nOpcx == EXCLUIR
				(aAlias[1])->(DbDelete())
			Else
				(aAlias[1])->ME3_FILIAL	:= xFilial(aAlias[1])
				For nx := 1 to Len(aLstCmp01)
					//Gravar apenas campos nao virtuais
					If Upper(AllTrim(GetSx3Cache(aLstCmp01[nx],"X3_CONTEXT"))) # "V"				
						(aAlias[1])->&(aLstCmp01[nx]) := M->&(aLstCmp01[nx])
					Endif
				Next nx				
			Endif
			MsUnlock()
			//ฺฤฤฤฤฤฟ
			//ณ MEG ณ
			//ภฤฤฤฤฤู
			(aAlias[2])->(DbSeek(cChave))
			If nOpcx == EXCLUIR
				Do While !(aAlias[2])->(Eof()) .AND. RTrim((aAlias[2])->(MEG_FILIAL + MEG_CODEVE)) == cChave
					If !(aAlias[2])->(Deleted())
						RecLock(aAlias[2],.F.)
						(aAlias[2])->(DbDelete())
						MsUnLock()
						(aAlias[2])->(DbSkip())
					Endif
				EndDo
			Else
				For ni := 1 to Len(aCols)
					lNovo := .T.
					If nOpcx # INCLUIR
						If (aAlias[2])->(DbSeek(cChave + GdFieldGet("MEG_CODATO",ni)))
							lNovo := .F.
						Endif
					Endif				
					If !aCols[ni][Len(aHeader) + 1]
						RecLock(aAlias[2],lNovo)
						(aAlias[2])->MEG_FILIAL		:= xFilial(aAlias[2])
						(aAlias[2])->MEG_CODEVE		:= (aAlias[1])->ME3_CODIGO
						For nx := 1 to Len(aLstCmp02)
							//Gravar apenas campos nao virtuais
							If Upper(AllTrim(GetSx3Cache(aLstCmp02[nx],"X3_CONTEXT"))) # "V"
								(aAlias[2])->&(aLstCmp02[nx]) := aCols[ni][nx]
							Endif
						Next nx
						MsUnlock()
					Else
						If !lNovo
							RecLock(aAlias[2],.F.)
							(aAlias[2])->(DbDelete())
							MsUnLock()						
						Endif
					Endif
				Next ni
			Endif
			End Transaction
		Endif
	Endif
Endif
RestArea(aAreaSX3)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVerErro    บAutor  ณPablo Gollan Carreras บ Data ณ16/02/11     บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTratamento de erro                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerErro(e,lErro,cErro)

Local lRet 		:= .F.		//Retorno

Default e       := 0        // objeto
Default lErro	:= .T.		// retorno do erro
Default cErro	:= ""		// mensagem do erro

If e:Gencode > 0  
	If InTransaction()
		cErro := STR0008 //"Houve um erro no processamento de gravacao : "
	Else
		cErro := STR0009 //"Houve um erro no levantamento de registros : "
	Endif
    cErro += STR0010 + e:Description + CHR(13) + CHR(10)  //"Descri็ใo : "
    cErro += e:ErrorStack
    lErro := .T.
	lRet := .T.
	Break
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออออออปฑฑ
ฑฑบPrograma  ณLoja841TOKบAutor  ณPablo Gollan Carreras บ Data ณ16/02/11         บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para validacao da GetDados                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExp01[C] : Mensagem de alerta                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGALOJA                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function Loja841TOK(lHelp)

Local lRet				:= .T.		// retorno da funcao
Local ni               	:= 0		// variavel para contagem no for
Local nLinhas			:= 0		// contagem de linhas da tabela

Default lHelp			:= .T. 		// retorno do help

nLinhas := 0
For ni := 1 to Len(aCols)
	If !aCols[ni,Len(aCols[ni])]
		If !Loja841LOK(ni)
			lRet := !lRet
			Exit
		Else
			nLinhas++
		Endif
	Endif
Next ni
If lRet
	If nLinhas == 0
		If lHelp
			Help(" ",1,"NVAZIO",,STR0011,4,0) //"Lista de tipos de atores"
		Endif
		lRet := !lRet
	Endif
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออออออปฑฑ
ฑฑบPrograma  ณLoja841LOKบAutor  ณPablo Gollan Carreras บ Data ณ16/02/11         บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para validacao de linha da getdados                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExp01[N] : Linha atual                                            บฑฑ
ฑฑบ          ณExp02[L] : Apresentar help                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGALOJA                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Loja841LOK(nLinha,lHelp)

Local lRet				:= .T.		// retorno da funcao
Local ni               	:= 0		// contagem do for
Local nPosCmpChv		:= aScan(aHeader,{|x| AllTrim(Upper(x[2])) == "MEG_CODATO"})  // posicionamento na tabela MEG do campo

Default nLinha			:= n		// numero de linhas na tabela
Default lHelp			:= .T.		// retorno do help

If !aCols[nLinha][Len(aHeader) + 1]
	//Validar campos obrigatorios
	For ni := 1 to Len(aCols[nLinha]) - 1
		If aScan(aLstCmp02Ob,{|x| AllTrim(Upper(x)) == AllTrim(Upper(aHeader[ni][2]))}) > 0 .AND. Empty(aCols[nLinha][ni])
			If lHelp
				Help(" ",1,"OBRIGAT",,RetTitle(aHeader[ni][2]),4,0)
				lRet := !lRet
				Exit
			Endif
		Else
		Endif
	Next ni
	//Validar registros duplicados ou codigo de supervisor igual ao usuario
	If lRet
		For ni := 1 to Len(aCols)
			If !aCols[ni][Len(aHeader) + 1] .AND. ni # nLinha .AND. AllTrim(aCols[ni][nPosCmpChv]) == AllTrim(aCols[nLinha][nPosCmpChv])
				If lHelp
					Help( " ",1,"JAGRAVADO")
				Endif
				lRet := !lRet
				Exit
			Endif
		Next ni
	Endif
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัออออออออออออออออปฑฑ
ฑฑบPrograma  ณLoja841ETOKบAutor  ณPablo Gollan Carreras บ Data ณ16/02/11        บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯออออออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para validacao total, da enchoice e da getdados            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGALOJA                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Loja841ETOK(lHelp)

Local lRet				:= .T.		//retorno da funcao
Local ni				:= 0		// contagem do for

Default lHelp			:= .T.		// retorno do help

For ni := 1 to Len(aLstCmp01Ob)
	If Empty(M->&(aLstCmp01Ob[ni]))
		If lHelp
			Help(" ",1,"OBRIGAT",,RetTitle(aHeader[nPosTaxa][2]),4)
		Endif
		lRet := !lRet
		Exit
	Endif
Next ni

//Fazer validacao das linhas
If lRet
	lRet := Loja841TOK()
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัออออออออออออออออปฑฑ
ฑฑบPrograma  ณLj841VldExcบAutor  ณVendas Clientes       บ Data ณ16/02/11        บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯออออออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para validar a exclusao de tipo de eventos                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExp01[C] : Alias da tabela de origem                              บฑฑ
ฑฑบ          ณExp02[A] : Campos de composicao da chave de pesquisa              บฑฑ
ฑฑบ          ณExp03[L] : Apresentar mensagem de alerta                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณlRet[L] : Determinar se o registro pode ser excluido              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGALOJA                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Lj841VldExc(cAlias01,aCmpChv,lMens)

Local lRet				:= .T.			// retorno da funcao
Local cFiltro			:= ""			// filtro da tabela
Local aArea				:= {}			// array com as tabelas utilizadas
Local aTabs				:= {{"ME1","ME1_TPEVEN"}}		// array de campos na tabela
Local ni				:= 0							// contagem do for
Local cChave			:= ""							// chave de procura
Local cAlias02			:= ""							// area auxiliar
Local cAliasTMP			:= GetNextAlias()				// area temporaria para o select
Local cQry				:= ""							// Query
Local cMens				:= STR0012 //"Este registro nใo pode ser apagado pois possui registros associados com a tabela "
Local lOk				:= .T.							// retorno

Default cAlias01		:= ""							// tabela principal
Default aCmpChv			:= {}							// array com campos chaves
Default lMens			:= .F.							// retorno mensagem

//Validacao dos parametros
If Empty(cAlias01) .OR. ValType(aCmpChv) # "A" .OR. Len(aCmpChv) == 0
	Return !lRet
Endif
//Validacao dos dados do registro posicionado
If Select(cAlias01) == 0 .OR. (cAlias01)->(Eof())
	Return !lRet
Endif
aEval(aCmpChv,{|x| IIf(lOk,IIf(Empty((cAlias01)->&(x)),lOk := !lOk,lOk := lOk),lOk := lOk),cChave += (cAlias01)->&(x)})
If !lOk
	Return !lRet
Endif	
CursorWait()
//Armazenado dados da area de trabalho
For ni := 1 to Len(aTabs)
	aAdd(aArea,(aTabs[ni][1])->(GetArea()))
Next ni
#IFNDEF TOP
	For ni := 1 to Len(aTabs)
		cAlias02 := aTabs[ni][1]
		cFiltro := aTabs[ni][2] + " == '" + cChave + "'"
		DbSelectArea(cAlias02)
		(cAlias02)->(DbSetOrder(1))
		(cAlias02)->(DbSetFilter({|| &cFiltro},cFiltro))
		(cAlias02)->(DbGoTop())
		If !(cAlias02)->(Eof())
			lRet := !lRet
			If lMens
				MsgAlert(cMens + cAlias02) 
			Endif
			Exit
		Endif
		(cAlias02)->(DbClearFilter())
	Next ni
#ELSE
	For ni := 1 to Len(aTabs)
		cAlias02 := aTabs[ni][1]
		cQry := "SELECT COUNT(" + cAlias02 + "." + aTabs[ni][2] + ") AS TOTAL "
		cQry += "FROM " + RetSQLName(cAlias02) + " " + cAlias02 + " "
		cQry += "WHERE " + RetSQLDel(cAlias02) + " AND " + cAlias02 + "." + aTabs[ni][2] + " = '" + cChave + "' "
		DbUseArea(.T.,__cRDD,TcGenQry(,,ChangeQuery(cQry)),cAliasTMP,.T.,.F.)
		(cAliasTMP)->(DbGoTop())
		If !(cAliasTMP)->(Eof())
			If (cAliasTMP)->(FieldGet(1)) > 0
				lRet := !lRet
				If lMens
					MsgAlert(cMens + cAlias02) 
				Endif
				Exit
			Endif
		Endif
		FechaArqT(cAliasTMP)
	Next ni
#ENDIF
CursorArrow()
aEval(aArea,{|x| RestArea(x)})

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออออออปฑฑ
ฑฑบPrograma  ณMenuDef   บAutor  ณPablo Gollan Carreras บ Data ณ16/02/11         บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para definicao de menu da MBrowse                          บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                                  บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                  บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGALOJA                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()

Local aRot				:= {}		// array com as rotinas a serem executadas

If lR7
	ADD OPTION aRot TITLE STR0013 ACTION "PesqBrw"                                          OPERATION 0                                                                                                     ACCESS 0 //"Pesquisar"
	ADD OPTION aRot TITLE STR0014 ACTION "VIEWDEF.LOJA841"     OPERATION MODEL_OPERATION_VIEW         ACCESS 0 //"Visualizar"
	ADD OPTION aRot TITLE STR0015 ACTION "VIEWDEF.LOJA841"     OPERATION MODEL_OPERATION_INSERT      ACCESS 0 //"Incluir"
	ADD OPTION aRot TITLE STR0016 ACTION "VIEWDEF.LOJA841"     OPERATION MODEL_OPERATION_UPDATE    ACCESS 0 //"Alterar"
	ADD OPTION aRot TITLE STR0017 ACTION "VIEWDEF.LOJA841"     OPERATION MODEL_OPERATION_DELETE     ACCESS 0 //"Excluir"
Else
	aAdd(aRot,{STR0013	,"AxPesqui"		,0	,1})           //"Pesquisar"
	aAdd(aRot,{STR0014	,"Loja841Alt"	,0	,VISUALIZAR})  //"Visualizar"
	aAdd(aRot,{STR0015	,"Loja841Alt"	,0	,INCLUIR})     //"Incluir"
	aAdd(aRot,{STR0016	,"Loja841Alt"	,0	,ALTERAR})     //"Alterar"
	aAdd(aRot,{STR0017	,"Loja841Alt"	,0	,EXCLUIR})	   //"Excluir"
EndIf

Return aRot
