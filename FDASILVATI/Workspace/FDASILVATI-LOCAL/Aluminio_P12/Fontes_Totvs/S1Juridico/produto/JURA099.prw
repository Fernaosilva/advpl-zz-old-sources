#INCLUDE "JURA099.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA099
Despesa / Honorario

@author Raphael Zei Cartaxo Silva
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA099( cProcesso, cNumPro )
Local oBrowse   
Local aArea    := GetArea()
Local aAreaNSZ := NSZ->( GetArea() ) 

/*IF __cUserID <> "000000"
	Dbselectarea("NZY")
	DbSetOrder(2)
	If !DbSeek(xFilial("NZY")+__cUserID)
		Help(2,"SEMPERM","Usuario não possui perfil configurado.","Solicite ao Administrador do sistema, a configuração do seu perfil de acesso.")
		Return
	Endif	
Endif*/


oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NT3" )
oBrowse:SetLocate()
If !Empty( cProcesso )
	oBrowse:SetFilterDefault( "NT3_CAJURI == '" + cProcesso + "'" )
Else	
//	IF __CUSERID <> "000000"  
  //	cTpAs :=JurAsJProc(__CUSERID,.F.)
	//cTpAs :=STRTRAN(cTpAs,"'",,,)
	  //	oBrowse:SetFilterDefault( "NT3_CAJURI $ ('"+cTpAs+"')")
//	ENDIF 
EndIf	
oBrowse:SetMenuDef( 'JURA099' )   
JurSetBSize( oBrowse, '70,70,70' )
JurSetLeg( oBrowse, "NT3" )       
oBrowse:Activate()
                            
RestArea( aAreaNSZ )
RestArea( aArea )
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Raphael Zei Cartaxo Silva
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA099", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA099", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA099", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA099", 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { "Documentos", "MsDocument", 0, 4, 0, NIL } )
Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Despesa / Honorario

@author Raphael Zei Cartaxo Silva
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel   := FWLoadModel( "JURA099" )
Local oStruct  := FWFormStruct( 2, "NT3" )

JurSetAgrp( 'NT3',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA099_VIEW", oStruct, "NT3MASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA099_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Despesa / Honorario"
oView:EnableControlBar( .T. )
//oView:AddUserButton( STR0010, "CLIPS", {| oView | JURANEXDOC("NT3","NT3MASTER","NT3_CAJURI","NT3_COD") } )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Despesa / Honorario

@author Raphael Zei Cartaxo Silva
@since 27/05/09
@version 1.0

@obs NT3MASTER - Dados do Despesa / Honorario

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NT3" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA099", /*Pre-Validacao*/, {|oModel| JURA099TOK(oModel)}/*Pos-Validacao*/, /*Commit*/, /*Cancel*/)
oModel:AddFields( "NT3MASTER", NIL, oStruct, /*Pre-Validacao*/,/*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Despesa / Honorario"
oModel:GetModel( "NT3MASTER" ):SetDescription( STR0009 ) // "Dados de Despesa / Honorario"

JurSetRules( oModel, 'NT3MASTER',, 'NT3' )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA099TOK
Verifica se os 3 campos de data, moeda e valor foram preenchidos
  
@param 	oModel  	Model a ser verificado	
@Return lTudoOk	    Valor lógico de retorno

@sample
{|oModel| JURA099TOK(oModel)}

@author Raphael Zei
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA099TOK( oModel )
Local lTudoOk := .T.
Local nOpc    := oModel:GetOperation()
Local nX
Local aRet:={}
Local cRet:=""

If nOpc > 2
	
	lTudoOk := JURSITPROC(oModel:GetValue("NT3MASTER","NT3_CAJURI"), 'MV_JTVENDP')
	
	If lTudoOk
		
		If nOpc == 5
			
			lTudoOk := .T. // efetuar a exclusão do anexo ----- JurExcAnex ('NT3',oModel:GetValue("NT3MASTER","NT3_COD"))
			
		EndIf	
		
	EndIf                  
	
	If lTudoOk .And. (nOpc == 3 .Or. nOpc == 4)
		lTudoOk := JurVDtDist("NT3_CAJURI","NT3_DATA")	
	EndIf	
	
	If lTudoOk .And. nOpc == 3
		If Empty(M->NT3_CAJURI)
			Help(2,"ERRO", "O campo NT3_CAJURI não foi preenchido.","Informe o número do processo através da consulta padrão")
			lTudoOk := .F.
		EndIf
	EndIf	
	
EndIf

Return lTudoOk

//-------------------------------------------------------------------
/*/{Protheus.doc} JA099CAJUR
Verifica o preenchimento do campo de código de assunto jurídico

@Return cRet	 	Código do assunto jurídico

@author Juliana Iwayama Velho
@since 24/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA099CAJUR(cOpc)
Local cRet := ''   

Default cOpc :="1"
If IsInCallStack( 'JURA095' ) .Or. IsInCallStack( 'JURA162' ) .Or. FWIsInCallStack( 'JS1A095' )
	If cOpc == '1'
		cRet := If (!Empty(M->NSZ_COD),M->NSZ_COD,NSZ->NSZ_COD)
	Else                                                       
		cRet := If (!Empty(M->NSZ_NUMPRO),M->NSZ_NUMPRO,NSZ->NSZ_NUMPRO)
	Endif	
EndIf                                  

Return cRet            

//-------------------------------------------------------------------
/*/{Protheus.doc} JA099HABCJ
Verifica se a tela não está sendo chamada a partir de Assunto Jurídico
e se a operação é de inclusão, para habilitar o campo de
Código de Assunto Jurídico para preenchimento pelo usuário

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 24/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA099HABCJ()
Local lRet  := .F.
lRet:= !IsInCallStack( 'JURA095' ) .AND. !IsInCallStack( 'JURA162' ) .AND. INCLUI             
Return lRet




// Importa despesas - JuridicoWEb
//-------------------------------------------------------------------
Function ImpNT3(  cMaster, aCpoMaster  )
Local  oModel, oAux, oStruct
Local  nI        := 0   
Local  nII  	 := 0
Local  nJ        := 0
Local  nPos      := 0
Local  lRet      := .T.
Local  aAux	     := {}
Local  aC  	     := {}
Local  aH        := {}
Local  nItErro   := 0
Local  lAux      := .T.   

Local  cCodigo   	:= ""    
Local  cCodInterno  := ""
Local  cProcesso    := ""
Local  cPrazo		:= ""

cMaster := "NT3"

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JURA099' )
oModel:SetOperation( 3 )

lRet := oModel:Activate()    
lRet:=omodel:lactivate

If lRet
	oAux    := oModel:GetModel( cMaster + 'MASTER' )
	oStruct := oAux:GetStruct()
	aAux	:= oStruct:GetFields()
	
	If lRet
		For nI := 1 To Len( aCpoMaster )   
		
		
				lRet    := .T.                   
				cCodigo := GetSXENum("NT3","NT3_COD")  // contador
				
				
				If Len(aCpoMaster[nI]) < 9  // numero de colunas do TXT
					lRet    := .F. 
					LogErro(oModel,aCpoMaster[nI][1],"NT3","Faltam campos na Linha!")
				Endif				

				If aCpoMaster[nI][9] <> "D"  // se diferente de DESPESAS não incluir.
					lRet    := .F. 
				Endif					
				
				
			   	 ///////////////////  Localiza o PROCESSO e retorna o numero interno.
				                
				DbSelectArea( "NSZ" ) // tabela de TRIBUNAL e FORO
				DbSetOrder( 15 ) 
    
		               	cCodInterno     	:= "" 
               			cProcesso     		:= ""
                                                
				If !DbSeek(xFilial("NSZ")+STRZERO(VAL(aCpoMaster[nI][1]),10))  // Localiza o processo pelo código interno do JURIDICOWEB.
					LogErro(oModel,aCpoMaster[nI][1],"NT2","Processo não encontrado!")
					lRet:=.F.    
				else
		               		cCodInterno     	:= NSZ->NSZ_COD      // novo codigo interno
                        		cProcesso     		:= NSZ->NSZ_NUMPRO   // numero do processo					
				Endif                                                             
               
 				If lRet
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT3_COD', cCodigo ) ) .And. lRet  // Novo código contador .
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])
						EndIf     
						
						
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT3_NUMPRO', cProcesso ) ) .And. lRet  // Código do Processo.NT3_CAJURI
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1],,cProcesso,)
						EndIf     

//						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT3_CAJURI', cCodInterno ) ) .And. lRet // Novo código INTERNO.
//							lRet    := .F.  
 //							LogErro(oModel,aCpoMaster[nI][1])            
  //						EndIf    
  
  
  						If  aCpoMaster[nI][8] == ""
  						    cTipoCod := ""
  						    Else
  						    cTipoCod := STRZERO(VAL(aCpoMaster[nI][8]),3)
  						Endif
						
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT3_CTPDES', cTipoCod ) ) .And. lRet // Código do TIPO.
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])
						EndIf  


 						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT3_DATA', Ctod(aCpoMaster[nI][2]) ) ) .And. lRet // DATA
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])
						EndIf  

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT3_CMOEDA', '01'  ) ) .And. lRet // 02= R$
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])      
						EndIf						

						
						nVlr:=aCpoMaster[nI][3]
  //						nVlr := strtran(nVlr, ".", "")
						nVlr := strtran(nVlr, ",", ".")
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT3_VALOR', VAL(nVlr) ) ).And. lRet // VALOR.
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])       //NT3_PRAZO  
						EndIf  


						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT3_DESC', aCpoMaster[nI][5] ) ).And. lRet // Descricao.
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])         
						EndIf  

						
						If lRet
							If ( lRet := oModel:VldData() ) 
								lRet := oModel:CommitData() 
								else
								LogErro(oModel,aCpoMaster[nI][1],"NT3",aCpoMaster[nI][1])
							EndIf
						EndIf	  

   				Endif		

				If !lRet 
					ApagaTabelaNT3()
					lRet    := .F.
					Exit		
				Endif		

		Next
	EndIf
EndIf     



// Apaga numeração de sequência para assumir a nova numeração

	//Numero inicial
	DbSelectArea("SXF")
	DbGoTop()
	While !Eof()
		If XF_ALIAS == cMaster
			MsRLock(Recno())	
			DbDelete()
			MsRUnlock(Recno())
			Exit
		EndIf
		DbSkip()
	End
	
	//Proximo numero
	DbSelectArea("SXE")
	DbGoTop()
	While !Eof()
		If XE_ALIAS == cMaster
			MsRLock(Recno())	
			DbDelete()
			MsRUnlock(Recno())
			Exit
		EndIf
		DbSkip()	
	End
	
oModel:DeActivate()
Return lRet



/// --------------------------------------------------------------------
// Gera Log de erro.
Static Function LogErro(oModel,cCodigo, cTabela , cMsg)  

		Default cTabela := ""  
		Default cMsg	:= ""
		
		aErro   := oModel:GetErrorMessage()
		//fazer a gravação do erro no arquivo de log
		//criar estrutura para gerar um arquivo (DBF) de log.   
		AutoGrLog( "Código do registro         :" + ' [' + AllToChar( cCodigo  ) + ']' )
		AutoGrLog( "Id do formulário de origem:" + ' [' + AllToChar( aErro[1] + cTabela  ) + ']' )
		AutoGrLog( "Id do campo de origem:     " + ' [' + AllToChar( aErro[2]  ) + ']' )
		AutoGrLog( "Id do formulário de erro:  " + ' [' + AllToChar( aErro[3]  ) + ']' )
		AutoGrLog( "Id do campo de erro:       " + ' [' + AllToChar( aErro[4]  ) + ']' )
		AutoGrLog( "Id do erro:                " + ' [' + AllToChar( aErro[5]  ) + ']' )
		AutoGrLog( "Mensagem do erro:          " + ' [' + AllToChar( aErro[6] + cMsg  ) + ']' )
		AutoGrLog( "Mensagem da solução:       " + ' [' + AllToChar( aErro[7]  ) + ']' )
		AutoGrLog( "Valor atribuido:           " + ' [' + AllToChar( aErro[8]  ) + ']' )
		AutoGrLog( "Valor anterior:            " + ' [' + AllToChar( aErro[9]  ) + ']' )
Return                                                                                                          

/// --------------------------------------------------------------------

Static Function ApagaTabelaNT3 

	DbSelectArea( "NT3" ) 
	DbSetOrder( 1 )      
	DbGoTop("NT3")      
	
		
	DO While NT3->(!EOF()) 
		RecLock("NT3",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		NT3->(DbSkip())
	EndDo 
Return     