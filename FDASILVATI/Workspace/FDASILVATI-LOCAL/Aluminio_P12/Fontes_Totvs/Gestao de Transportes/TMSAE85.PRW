#INCLUDE 'Protheus.ch'
#INCLUDE 'FWMVCDEF.ch'
#INCLUDE 'TOPConn.ch' 
#INCLUDE 'TMSAE85.ch'

#DEFINE DIRXML  "XMLNFE\"
#DEFINE DIRALER "NEW\"
#DEFINE DIRLIDO "OLD\"
#DEFINE DIRERRO "ERR\" 

//-----------------------------------------------------
/*	Monitor de Notas Fiscais não importadas ao EDI
{Protheus.doc} TMSAE85
@author  	Leandro Paulino
@version 	P11 R1.7
@build		7.00.111010P
@since 		15/06/2012
@return 	Nil	  												  */
//------------------------------------------------------
                                     
Function TMSAE85()

Private oMark
Private cCadastro 	:= STR0001//--"Notas Fiscais não importadas ao EDI"

If !ExistDir(DIRXML)
	MakeDir(DIRXML)
	MakeDir(DIRXML +DIRALER)
	MakeDir(DIRXML +DIRLIDO)
	MakeDir(DIRXML +DIRERRO)
EndIf

// Instanciamento do classe
oMark := FWMarkBrowse():New()

// Definição da tabela a ser utilizada
oMark:SetAlias('DEV')

// Define se utiliza controle de marcação exclusiva do
oMark:SetSemaphore(.T.)

// Define a titulo do browse de marcacao
oMark:SetDescription(STR0002) //--'NFes não Importadas para o EDI'

// Define o campo que sera utilizado para a marcação
oMark:SetFieldMark( 'DEV_OK' ) 

// Definição do filtro de aplicacao
oMark:SetFilterDefault( "DEV_STATUS=='1'" )

// Ativacao da classe
oMark:Activate()

Return NIL    

//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina 	:= {}               
Local lUsaColab	:= Findfunction("ColUsaColab") .And. ColUsaColab('6')

If lUsaColab
	ADD OPTION aRotina TITLE STR0003	ACTION 'TMSE85PRC()'								OPERATION 2 ACCESS 0    //Reprocessar
	ADD OPTION aRotina TITLE STR0005	ACTION 'TMSAE85Vis(Recno())'						OPERATION 2 ACCESS 0 	//Mais Informações
Else
	ADD OPTION aRotina TITLE STR0003	ACTION 'TMSE85PRC()'								OPERATION 2 ACCESS 0    //Reprocessar
	ADD OPTION aRotina TITLE STR0004	ACTION 'MATA140IRe()'								OPERATION 3 ACCESS 0 	//Remessa
	ADD OPTION aRotina TITLE STR0005	ACTION 'TMSAE85Vis(Recno())'						OPERATION 2 ACCESS 0 	//Mais Informações
EndIf	

Return aRotina

//-----------------------------------------------------
/*	Visualiza o detalhe do Erro na Importacao da Nf-e
{Protheus.doc} TMSAE85Vis
@author  	Leandro Paulino
@version 	P11 R1.7
@build		7.00.111010P
@since 		15/06/2012
@return 		Nil										  */
//------------------------------------------------------
Function TMSAE85Vis(nRecno)
Local cNoAcho:= 'DEV_OK,DEV_STATUS'
Local aVisualiza  := {}

Default nRecno := 0

dbSelectArea("SX3")
DbSetOrder(1)
MsSeek( "DEV" )
While SX3->(!Eof()) .And. X3_ARQUIVO == "DEV"
	If X3USO(SX3->X3_Usado) .And. cNivel >= SX3->X3_NIVEL .And. !AllTrim(X3_CAMPO) $ cNoAcho
		AAdd( aVisualiza, X3_CAMPO )
	EndIf	
	SX3->(dbSkip())
End

AxVisual("DEV",Recno(),2,aVisualiza)

Return (Nil)

//-----------------------------------------------------
/*	Reprocessa o XML com Erro na Nf-e
{Protheus.doc} TMSAE85Prc
@author  	Leandro Paulino
@version 	P11 R1.7
@build		7.00.111010P
@since 		15/06/2012
@return 	Nil 			  			                        */
//------------------------------------------------------
Function TMSE85Prc()

Local aArea 	:= GetArea()
Local cMarca 	:= oMark:Mark()
Local aDoctos	:= {}            
Local nDocto 	:= 0
Local lUsaColab	:= Findfunction("ColUsaColab") .And. ColUsaColab('6')
Local cFlag		:= 2

If lUsaColab

	DEV->(dbSetOrder(2))   
	DEV->(dbSeek(xFilial('DEV')+'1'))
	While !DEV->(Eof()) .And. DEV->DEV_STATUS == '1'	
		If oMark:IsMark(cMarca)
			Aadd(aDoctos,{DEV->(Recno()), DEV->DEV_ARQUIV})
		EndIf	
		DEV->(dbSkip())	
	EndDo
	For nDocto:= 1 To Len(aDoctos)			

		lAviso 			:= .T. //Exibe o Aviso se pelo menos um arquivo for selecionado
		oColab 			:= ColaboracaoDocumentos():New()
		oColab:cQueue 	:= SubStr(aDoctos[nDocto,2],1,3)
		oColab:cModelo 	:= ""
		oColab:cTipoMov := '2'
		oColab:cFlag 	:= cFlag
		oColab:cNomeArq := aDoctos[nDocto,2]
		oColab:Consultar()
		oColab:cFlag 	:= '0'
		oColab:FlegaDocumento()

		DEV->(DbGoTo(aDoctos[nDocto,1]))	
		RecLock("DEV",.F.)	
		DEV->(DbDelete())
		MsUnLock()            
		
	Next nDocto	

Else
	DEV->(dbSetOrder(2))   
	DEV->(dbSeek(xFilial('DEV')+'1'))
	While !DEV->(Eof()) .And. DEV->DEV_STATUS == '1'	
		If oMark:IsMark(cMarca)
			Aadd(aDoctos,{DEV->(Recno())})
		EndIf	
		DEV->(dbSkip())	
	EndDo
	For nDocto:= 1 To Len(aDoctos)			
		DEV->(DbGoTo(aDoctos[nDocto,1]))	
		RecLock("DEV",.F.)	
		//-- Move arquivo para pasta new
		Copy File &(DIRXML+DIRERRO+DEV->DEV_ARQUIV) To &(DIRXML+DIRALER+DEV->DEV_ARQUIV)
		FErase(DIRXML+DIRERRO+DEV->DEV_ARQUIV)
		DEV->DEV_STATUS := '3'
		MsUnLock()            
	Next nDocto	
EndIf

RestArea( aArea )

oMark:Refresh()
	
Return ( Nil )