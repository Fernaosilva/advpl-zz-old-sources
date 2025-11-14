#INCLUDE "UPDSGACH1.CH"
#Include "Protheus.ch"

#define UPDVERSAO nVersao
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA48
Inclusão de campos de descrição para tabela TCH - Medições Executadas 

@author  Gabriel Augusto Werlich
@since   03/08/2015
@version P11
@return  
/*/
//---------------------------------------------------------------------
User Function UPDSGA48()

	Local cModulo := "SGA"
	Local bPrepar := {|| UPDSGA48INI()}
	Local nVersao := 1
	Local bFinish := {|| fVerStatus()}

	NGCriaUpd( cModulo,bPrepar,nVersao, bFinish )

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA48INI
Funcao que carrega variaveis para inclusão de dados no dicionario. 

@author  Gabriel Augusto Werlich
@since   03/08/2015
@version P11
/*/
//---------------------------------------------------------------------
Static Function UPDSGA48INI()

	aSX2 := {}
	aSX3 	  := {}
	aHelp	  := {}
	aAdd(aSX2,{"TCO"})
	
	cCombo := "1=" + STR0336 + ";2=" + STR0337 + ";3=" + STR0338 + ";4=" + STR0339 //"Pendente" + "Em Processo" + "Finalizada" + "Cancelada"

	aAdd(aSX3,{"TCO",Nil,"TCO_STATUS","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0334,STR0334,STR0334,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//"Status"
				STR0335,STR0335,STR0335,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//"Status da oportunidade de melhoria."
				"@!",;									//Picture
				"Pertence('1234')",;					//Valid
				X3_EMUSO_USADO,;						//Usado
				"If(Inclui,'1',TAA->TAA_STATUS)",;	//Relacao
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				cCombo,cCombo,cCombo,;				//Box Port.,Box Esp.,Box Ing.
				"","!Inclui","","","",;				//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aHelp,{"TCO_STATUS",STR0335}) //"Status da oportunidade de melhoria."
			
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fVerStatus
Caso existe registros TCO_STATUS vazio, ele atualiza o campo conforme o
plano de ação vinculado.

@author  Gabriel Augusto Werlich
@since   05/08/2015
@version P11/P12
/*/
//---------------------------------------------------------------------
Static Function fVerStatus()

Local cFiltro :=  "TCO->TCO_FILIAL == '" + xFilial( "TCO" ) + "' .And. Empty(TCO->TCO_STATUS)"
Local lFound := .F.

dbSelectArea("TCO")
Set Filter to &( cFiltro )   
dbGoTop()
While TCO->( !Eof() )
	cStatus := "" //Limpa varável
	cCodPla := TCO->TCO_CODACA
	aAreaStat := GetArea()
	dbSelectArea("TAA")
	dbSetOrder(1)
	If dbSeek(xFilial("TAA")+cCodPla)
		lFound := .T.	
		cStatus := fGetStat(TAA->TAA_STATUS)		
	EndIf
	RestArea(aAreaStat)
	If lFound //Se encontrou o plano de ação referente ao registro de oport. de melhoria
		Reclock("TCO",.F.)
		TCO->TCO_STATUS := cStatus
		MsUnlock("TCO")
		lFound := .F.
	EndIf
	dbSkip()
EndDo 

Set Filter to

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fGetStat
Função simples para verificar o status real a ser passado para tabela TCO.

TAA - STATUS
1. Pendente
2. Finalizado
3. Cancelado

TCO - STATUS
1. Pendente
2. Em Processo
3. Finalizada
4. Cancelada

@param cStatus - Status do registro da tabela TAA
@author  Gabriel Augusto Werlich
@since   05/08/2015
@version P11/P12
/*/
//---------------------------------------------------------------------
Static Function fGetStat(cStatus)

	If cStatus == "2" //Se 2-TAA_STATUS estiver Finalizado, retorna "3"-Finalizada para TCO_STATUS
		cStatus := "3"
	ElseIf cStatus == "3"//Se 3-TAA_STATUS estiver Cancelado, retorna "4"-Cancelada para TCO_STATUS
		cStatus := "4"
	EndIf	

Return cStatus